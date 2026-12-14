<#
.SYNOPSIS
  分析 run_batch.ps1 的结果: 找出问题, 记录 问题类别 / 出现位置 / 种子 / 测试类型
.EXAMPLE
  .\tools\_rbtest\analyze_batch.ps1                                        # 分析最新一批
  .\tools\_rbtest\analyze_batch.ps1 -RunDir .\tools\_rbtest\runs\20261210_103500
.NOTES
  输出到结果目录:
    report.md   问题汇总(按出现次数排序, 带位置 / 种子 / 复现命令) + 每次测试一行
    issues.csv  每个问题每次出现一行(类别, 签名, 位置, 帧, 次数, 类型, 种子, 侧, 测试名, 详情)
    reports\    联机 desync 报告(从 LOVE 存档目录复制过来)
  能识别的问题:
    lua_error          Lua 运行时错误(位置 = 报错的 文件:行, 附调用栈)
    rollback_mismatch  本地回滚校验不一致(位置 = 字段路径, 帧 = 第一次出现的帧)
    no_wallbreak       碎墙测试一次都没碎成
    desync             联机确认 desync(帧 = 分叉帧, 附报告文件)
    rollback_fail      联机回滚失败(目标帧没有快照)
    rollback_window    联机回滚目标超出快照窗口
    link_timeout       联机超时断开(通常是对面先崩了)
    hash_skip          联机 hash 校验被跳过
    build_mismatch     两端 BUILD 不一致
    hang               超过时限被强制结束
    not_finished       日志没有正常结束的标记
    abnormal_exit      退出码不为 0, 但日志里没找到原因
#>
param([string]$RunDir = '')
$ErrorActionPreference = 'Stop'
if ($RunDir -eq '') {
    $runsRoot = Join-Path $PSScriptRoot 'runs'
    $latest = $null
    if (Test-Path $runsRoot) { $latest = Get-ChildItem $runsRoot -Directory | Sort-Object Name | Select-Object -Last 1 }
    if ($null -eq $latest) { throw '没有找到 tools\_rbtest\runs\ 下的测试结果' }
    $RunDir = $latest.FullName
}
$RunDir = (Resolve-Path $RunDir).Path
$Manifest = Join-Path $RunDir 'manifest.csv'
if (-not (Test-Path $Manifest)) { throw "找不到 $Manifest" }
$rows = @(Import-Csv $Manifest)
$batch = $null
$batchFile = Join-Path $RunDir 'batch.json'
if (Test-Path $batchFile) { $batch = Get-Content $batchFile -Raw -Encoding UTF8 | ConvertFrom-Json }

$CategoryName = @{
    lua_error = 'Lua 错误'; rollback_mismatch = '回滚不一致'; no_wallbreak = '没有碎墙'
    desync = 'DESYNC'; rollback_fail = '回滚失败'; rollback_window = '回滚超出窗口'
    link_timeout = '联机超时'; hash_skip = 'hash 校验跳过'; build_mismatch = 'BUILD 不一致'
    hang = '卡住(超时被结束)'; not_finished = '没有正常结束'; abnormal_exit = '异常退出码'
}

function Read-LogLines([string]$base) {
    $lines = @()
    foreach ($ext in @('.out.log','.err.log')) {
        $p = Join-Path $RunDir ($base + $ext)
        if (Test-Path $p) {
            $lines += @(Get-Content -Path $p -Encoding UTF8 |
                Where-Object { $_ -notmatch '^\[(frame|require_queue|thread|order_load|call)\]' })
        }
    }
    return ,$lines
}

function Parse-Log([object[]]$lines) {
    $r = [ordered]@{
        VerifyFail = $null; Mismatch = @(); FirstVerifyFrame = $null; Errors = @(); Wallbreaks = $null
        Result = $null; Fuzz = $null; FuzzDone = $false; Link = $null; Desync = @(); DesyncConfirm = $null
        Reports = @(); Diag = @(); Beyond = 0; Reconnect = 0; BeyondAt = $null; RbFail = @(); Build = $false; Matched = $false; Handshake = $null; HSkip = 0; CSkip = 0; LastLine = ''
    }
    $inTable = $false
    $seenErr = @{}
    for ($n = 0; $n -lt $lines.Count; $n++) {
        $l = [string]$lines[$n]
        if ($l.Trim() -ne '') { $r.LastLine = $l }
        if ($inTable) {
            if ($l -match '^\s{4}(\S+)\s+(\d+)\s+f=(\d+)\s*$') {
                $r.Mismatch += [pscustomobject]@{ Field = $matches[1]; Count = [int]$matches[2]; Frame = [int]$matches[3] }
                continue
            }
            $inTable = $false
        }
        if ($l -match '^\[verify\] 汇总 frames=(\d+) verified=(\d+) fail=(\d+)') { $r.VerifyFail = [int]$matches[3]; continue }
        if ($l -match '^\[verify\] 不一致字段') { $inTable = $true; $r.Mismatch = @(); continue }
        if ($null -eq $r.FirstVerifyFrame -and $l -match '^\[verify\] f=(\d+) ') { $r.FirstVerifyFrame = [int]$matches[1]; continue }
        if ($l -match '^\[rollback test\] wallbreaks=(\d+)') { $r.Wallbreaks = [int]$matches[1]; continue }
        if ($l -match '^\[rollback test\] (PASS|FAIL) exit=(\d+)') { $r.Result = $matches[1]; continue }
        if ($l -match '^(?:Error: |\[rollback test\] ERROR )(.+)$') {
            $msg = $matches[1].Trim()
            if ($seenErr.ContainsKey($msg)) { continue }
            $seenErr[$msg] = $true
            $tb = @()
            for ($m = $n + 1; $m -lt [Math]::Min($lines.Count,$n + 40); $m++) {
                $t = [string]$lines[$m]
                if ($t -match '^\s+([^\s\[\]]+\.lua):(\d+):\s*(.*)$' -and $t -notmatch 'boot\.lua') {
                    $tb += ('{0}:{1} {2}' -f $matches[1],$matches[2],$matches[3].Trim())
                }
                if ($tb.Count -ge 5) { break }
            }
            $loc = ''
            if ($msg -match '^([^\s:]+\.lua):(\d+):') { $loc = $matches[1] + ':' + $matches[2] }
            elseif ($tb.Count -gt 0) { $loc = ($tb[0] -split ' ')[0] }
            $r.Errors += [pscustomobject]@{ Message = $msg; Location = $loc; Traceback = ($tb -join ' <- ') }
            continue
        }
        if ($l -match '^\[fuzz\] rollbacks=(\d+) fail=(\d+) desync=(\d+) maxdist=(\d+)') {
            $r.Fuzz = [pscustomobject]@{ Rollbacks = [int]$matches[1]; Fail = [int]$matches[2]; Desync = [int]$matches[3]; MaxDist = [int]$matches[4] }
            continue
        }
        if ($l -match '^\[fuzz\] side=\w+ frames=(\d+)') { $r.FuzzDone = $true; continue }
        if ($l -match '^\[fuzz\] link (\w+) at frame (\d+)') { $r.Link = [pscustomobject]@{ Reason = $matches[1]; Frame = [int]$matches[2] }; continue }
        if ($l -match '^\[net\] DESYNC f=(\d+) local=(\w+) remote=(\w+)') {
            $r.Desync += [pscustomobject]@{ Frame = [int]$matches[1]; Local = $matches[2]; Remote = $matches[3] }
            continue
        }
        if ($l -match '^\[net\] DESYNC 确认: 帧 (\d+) \((\w+)\)') { $r.DesyncConfirm = [pscustomobject]@{ Frame = [int]$matches[1]; Source = $matches[2] }; continue }
        if ($l -match '^\[net\] desync 报告: (.+)$') { $r.Reports += $matches[1].Trim(); continue }
        if ($l -match 'rollback beyond window target=(-?\d+) cur=(-?\d+)') {
            $r.Beyond++
            if ($null -eq $r.BeyondAt) { $r.BeyondAt = [pscustomobject]@{ Target = [int]$matches[1]; Cur = [int]$matches[2] } }
            continue
        }
        if ($l -match '1s 无包') { $r.Reconnect++; continue }
        if ($l -match '^\[net\] rollback fail target=(-?\d+)') { $r.RbFail += [int]$matches[1]; continue }
        if ($l -match '^\[diag\] (.+)$') { $r.Diag += $matches[1]; continue }
        if ($l -match 'BUILD MISMATCH') { $r.Build = $true; continue }
        if ($l -match '^\[network\] input match=') { $r.Matched = $true; continue }
        if ($l -match '^\[net\] handshake timeout (.+)$') { $r.Handshake = $matches[1]; continue }
        if ($l -match '^\[net\] conf=\d+ .*hskip=(\d+) cskip=(\d+)') { $r.HSkip = [int]$matches[1]; $r.CSkip = [int]$matches[2]; continue }
    }
    return [pscustomobject]$r
}

function Normalize-Field([string]$f) { return ($f -replace '(_table)\.\d+','$1.#') }
function Normalize-Error([string]$m) { return ($m -replace '0x[0-9a-fA-F]+','0x?') }

function Get-Repro($type,$seed) {
    $frames = 3600; $netFrames = 2400; $loss = '0.02'; $lat = 40; $refill = 120
    $lp = 4; $rp = 4; $stage = 'alpha'
    if ($null -ne $batch) { $frames = $batch.Frames; $netFrames = $batch.NetFrames; $loss = $batch.NetLoss; $lat = $batch.NetLatency; $refill = $batch.Refill }
    # 旧批次的 batch.json 没有角色 / 关卡字段, 按当时写死的 4 / 4 / alpha
    if ($null -ne $batch -and $null -ne $batch.LP) { $lp = $batch.LP; $rp = $batch.RP; $stage = $batch.Stage }
    $chars = ('$env:LP = {0}; $env:RP = {1}; $env:STAGE = ''{2}''; ' -f $lp,$rp,$stage)
    switch ($type) {
        'local'     { return $chars + ('$env:SEED = {0}; $env:FRAMES = {1}; $env:DEPTH = 3; $env:REFILL = {2}; .\tools\_rbtest\run_local.bat' -f $seed,$frames,$refill) }
        'wallbreak' { return $chars + ('$env:SEED = {0}; $env:FRAMES = {1}; $env:DEPTH = 6; $env:WB_EVERY = 300; $env:REFILL = {2}; .\tools\_rbtest\run_wallbreak.bat' -f $seed,$frames,$refill) }
        'net'       { return $chars + ('$env:SEED = {0}; $env:FRAMES = {1}; $env:LOSS = {2}; $env:LATENCY = {3}; .\tools\_rbtest\run_net.bat' -f $seed,$netFrames,$loss,$lat) }
    }
    return ''
}

$issues = New-Object System.Collections.ArrayList
function Add-Issue($row,[string]$cat,[string]$sig,[string]$loc,$frame,$count,[string]$detail,[string]$side) {
    [void]$issues.Add([pscustomobject][ordered]@{
        Category = $cat; Signature = $sig; Location = $loc; Frame = $frame; Count = $count
        Type = $row.Type; Seed = $row.Seed; Side = $side; Run = $row.Name; Detail = $detail
    })
}

$reportDir = Join-Path $RunDir 'reports'
$perRun = New-Object System.Collections.ArrayList
foreach ($row in $rows) {
    $bases = @($row.Logs -split ';')
    $codes = @{}
    foreach ($c in ($row.ExitCodes -split ';')) {
        if ($c -match '^(L|R)=(-?\d+)$') { $codes[$matches[1]] = [int]$matches[2] }
        elseif ($c -match '^-?\d+$') { $codes[''] = [int]$c }
    }
    $before = $issues.Count
    $stats = @()
    foreach ($b in $bases) {
        $side = ''
        if ($b -match '_(L|R)$') { $side = $matches[1] }
        $p = Parse-Log (Read-LogLines $b)
        $sideBefore = $issues.Count
        $diagFrame = $null
        foreach ($dl in $p.Diag) { if ($dl -match '^frame=(\d+)') { $diagFrame = [int]$matches[1] } }
        foreach ($e in $p.Errors) {
            $det = $e.Traceback
            if ($p.Diag.Count -gt 0) { $det = $det + ' || ' + ($p.Diag -join ' || ') }
            Add-Issue $row 'lua_error' (Normalize-Error $e.Message) $e.Location $diagFrame 1 $det $side
        }
        if ($row.Type -ne 'net') {
            foreach ($mm in $p.Mismatch) {
                Add-Issue $row 'rollback_mismatch' (Normalize-Field $mm.Field) $mm.Field $mm.Frame $mm.Count '' $side
            }
            if ($p.VerifyFail -gt 0 -and $p.Mismatch.Count -eq 0) {
                Add-Issue $row 'rollback_mismatch' '(没有字段明细)' '' $p.FirstVerifyFrame $p.VerifyFail '' $side
            }
            if ($row.Type -eq 'wallbreak' -and $p.Wallbreaks -eq 0) {
                Add-Issue $row 'no_wallbreak' '碎墙一次都没触发' '' $null 1 '' $side
            }
            if ($null -eq $p.Result -and $row.Status -ne 'killed_timeout' -and $p.Errors.Count -eq 0) {
                Add-Issue $row 'not_finished' '回滚测试没有输出 PASS/FAIL' '' $null 1 ('最后一行: ' + $p.LastLine) $side
            }
            $s = 'fail=' + $p.VerifyFail
            if ($row.Type -eq 'wallbreak') { $s += ' wallbreaks=' + $p.Wallbreaks }
            $stats += $s
        } else {
            if ($null -ne $p.DesyncConfirm) {
                $first = $p.Desync | Select-Object -First 1
                $hashes = ''
                if ($null -ne $first) { $hashes = ('local={0} remote={1}' -f $first.Local,$first.Remote) }
                $copied = @()
                foreach ($rp in $p.Reports) {
                    if (Test-Path -LiteralPath $rp) {
                        New-Item -ItemType Directory -Path $reportDir -Force | Out-Null
                        Copy-Item -LiteralPath $rp -Destination $reportDir -Force
                        $copied += ('reports\' + (Split-Path $rp -Leaf))
                    } else { $copied += ($rp + '(未找到)') }
                }
                Add-Issue $row 'desync' 'DESYNC' ('帧 ' + $p.DesyncConfirm.Frame) $p.DesyncConfirm.Frame 1 `
                    (('来源 {0}; {1}; 报告 {2}' -f $p.DesyncConfirm.Source,$hashes,($copied -join ', '))) $side
            } elseif ($p.Desync.Count -gt 0) {
                Add-Issue $row 'desync' 'DESYNC(未确认就结束了)' ('帧 ' + $p.Desync[0].Frame) $p.Desync[0].Frame $p.Desync.Count '' $side
            }
            if ($null -ne $p.Fuzz -and $p.Fuzz.Fail -gt 0) {
                Add-Issue $row 'rollback_fail' '回滚失败(目标帧没有快照)' ('目标帧 ' + (($p.RbFail | Select-Object -First 5) -join ',')) `
                    ($p.RbFail | Select-Object -First 1) $p.Fuzz.Fail '' $side
            }
            if ($p.Beyond -gt 0) {
            $loc = ''; $fr = $null; $det = ''
            if ($null -ne $p.BeyondAt) {
                $loc = ('帧 {0} -> 回滚到 {1}' -f $p.BeyondAt.Cur,$p.BeyondAt.Target); $fr = $p.BeyondAt.Target
                $det = ('回滚距离 {0} 帧' -f ($p.BeyondAt.Cur - $p.BeyondAt.Target))
            }
            Add-Issue $row 'rollback_window' '回滚目标超出快照窗口' $loc $fr $p.Beyond $det $side
        }
            if ($null -ne $p.Link -and $p.Link.Reason -eq 'timeout') {
                Add-Issue $row 'link_timeout' '联机超时断开' ('帧 ' + $p.Link.Frame) $p.Link.Frame 1 '另一侧日志里通常有真正的原因' $side
            }
            if (($p.HSkip + $p.CSkip) -gt 0) {
                Add-Issue $row 'hash_skip' 'hash 校验被跳过' ('hskip={0} cskip={1}' -f $p.HSkip,$p.CSkip) $null ($p.HSkip + $p.CSkip) '' $side
            }
            if ($p.Build) { Add-Issue $row 'build_mismatch' '两端 BUILD 不一致' '' $null 1 '' $side }
            if ($null -ne $p.Handshake) {
                Add-Issue $row 'handshake' '握手超时' '' $null 1 $p.Handshake $side
            } elseif (-not $p.Matched -and $p.Errors.Count -eq 0) {
                Add-Issue $row 'handshake' '没有进入对局(握手未完成)' '' $null 1 ('最后一行: ' + $p.LastLine) $side
            }
            if (-not $p.FuzzDone -and $null -eq $p.Link -and $null -eq $p.DesyncConfirm -and $p.Matched -and $null -eq $p.Handshake -and
                $row.Status -ne 'killed_timeout' -and $p.Errors.Count -eq 0) {
                Add-Issue $row 'not_finished' '联机测试没有跑到结束' '' $null 1 ('最后一行: ' + $p.LastLine) $side
            }
            if ($null -ne $p.Fuzz) {
                $stats += ('{0}: rb={1} desync={2} maxdist={3} reconnect={4}' -f $side,$p.Fuzz.Rollbacks,$p.Fuzz.Desync,$p.Fuzz.MaxDist,$p.Reconnect)
            } else { $stats += ($side + ': -') }
        }
        $code = $null
        if ($codes.ContainsKey($side)) { $code = $codes[$side] }
        if ($row.Status -eq 'exited' -and $null -ne $code -and $code -ne 0 -and $issues.Count -eq $sideBefore) {
            Add-Issue $row 'abnormal_exit' ('退出码 ' + $code) '' $null 1 ('最后一行: ' + $p.LastLine) $side
        }
        if ($row.Status -eq 'killed_timeout') {
            Add-Issue $row 'hang' ('超过 {0}s 被强制结束' -f $row.DurationSec) '' $null 1 ('最后一行: ' + $p.LastLine) $side
        }
    }
    $n = $issues.Count - $before
    $result = 'PASS'
    if ($n -gt 0) { $result = 'FAIL' }
    [void]$perRun.Add([pscustomobject][ordered]@{
        Type = $row.Type; Index = [int]$row.Index; Seed = $row.Seed; Result = $result; Issues = $n
        ExitCodes = $row.ExitCodes; DurationSec = $row.DurationSec; Stats = ($stats -join ' / '); Name = $row.Name
    })
}

# ---- 输出 ----
$issuesCsv = Join-Path $RunDir 'issues.csv'
if ($issues.Count -gt 0) {
    $issues | Export-Csv -Path $issuesCsv -NoTypeInformation -Encoding UTF8
} else {
    'Category,Signature,Location,Frame,Count,Type,Seed,Side,Run,Detail' | Set-Content -Path $issuesCsv -Encoding UTF8
}
function Esc([string]$s) { if ($null -eq $s) { return '' }; return ($s -replace '\|','\|' -replace "`r?`n",' ') }

$md = New-Object System.Collections.Generic.List[string]
$md.Add('# 批量测试报告')
$md.Add('')
$md.Add(('- 结果目录: `{0}`' -f $RunDir))
if ($null -ne $batch) {
    $md.Add(('- 开始时间: {0}, 基准种子: `{1}`(用 `-BaseSeed {1}` 可以重跑同一批)' -f $batch.Started,$batch.BaseSeed))
    $md.Add(('- 参数: 每种 {0} 次, 并发 {1}, 本地 {2} 帧, 联机 {3} 帧, 丢包 {4}, 延迟 {5}ms, 资源加满间隔 {6}' -f `
        $batch.Count,$batch.Parallel,$batch.Frames,$batch.NetFrames,$batch.NetLoss,$batch.NetLatency,$batch.Refill))
    if ($null -ne $batch.LP) { $md.Add(('- 角色: LP={0} RP={1}, 关卡: {2}' -f $batch.LP,$batch.RP,$batch.Stage)) }
}
$md.Add('')
$md.Add('## 总览')
$md.Add('')
$md.Add('| 类型 | 次数 | 通过 | 有问题 |')
$md.Add('|---|---|---|---|')
foreach ($g in ($perRun | Group-Object Type)) {
    $pass = @($g.Group | Where-Object { $_.Result -eq 'PASS' }).Count
    $md.Add(('| {0} | {1} | {2} | {3} |' -f $g.Name,$g.Count,$pass,($g.Count - $pass)))
}
$md.Add('')
$md.Add('## 问题汇总')
$md.Add('')
$groups = @()
if ($issues.Count -gt 0) {
    $groups = @($issues | Group-Object Category,Signature |
        Sort-Object -Property @{ Expression = { @($_.Group | ForEach-Object { $_.Run } | Select-Object -Unique).Count }; Descending = $true })
}
if ($groups.Count -eq 0) {
    $md.Add('没有发现问题。')
} else {
    $no = 0
    foreach ($g in $groups) {
        $no++
        $first = $g.Group[0]
        $runs = @($g.Group | ForEach-Object { $_.Run } | Select-Object -Unique)
        $typesList = @($g.Group | ForEach-Object { $_.Type } | Select-Object -Unique)
        $seedList = @($g.Group | ForEach-Object { $_.Type + ':' + $_.Seed } | Select-Object -Unique)
        $locs = @($g.Group | Where-Object { $_.Location -ne '' } | Group-Object Location | Sort-Object Count -Descending | ForEach-Object { $_.Name })
        $frames = @($g.Group | Where-Object { $null -ne $_.Frame -and [string]$_.Frame -ne '' } | ForEach-Object { [int]$_.Frame })
        $md.Add(('### {0}. [{1}] {2}' -f $no,$CategoryName[$first.Category],(Esc $first.Signature)))
        $md.Add('')
        if ($locs.Count -gt 0) { $md.Add(('- 位置: `{0}`' -f (($locs | Select-Object -First 3) -join '`, `'))) }
        $md.Add(('- 出现: {0} 次测试, 类型: {1}' -f $runs.Count,($typesList -join ', ')))
        if ($frames.Count -gt 0) {
            $mn = ($frames | Measure-Object -Minimum).Minimum
            $md.Add(('- 最早出现的帧: {0}' -f $mn))
        }
        $md.Add(('- 种子: {0}' -f (($seedList | Select-Object -First 12) -join ', ')))
        if ($seedList.Count -gt 12) { $md.Add(('  (共 {0} 个, 完整列表见 issues.csv)' -f $seedList.Count)) }
        $md.Add(('- 复现: `{0}`' -f (Get-Repro $first.Type $first.Seed)))
        $details = @($g.Group | Where-Object { $_.Detail -ne '' } | ForEach-Object { $_.Detail } | Select-Object -Unique)
        if ($details.Count -gt 0) { $md.Add(('- 详情: {0}' -f (Esc ($details | Select-Object -First 1)))) }
        $md.Add('')
    }
    $md.Add('> 本地测试(local / wallbreak)给定种子结果是确定的, 用上面的命令可以原样复现; 联机测试受网络时序影响, 同一个种子不一定每次都出现。')
    $md.Add('> 复现命令会在当前 pwsh 窗口里留下 $env:SEED / $env:LP 等变量, 用完记得清掉。')
}
$md.Add('')
$md.Add('## 每次测试')
$md.Add('')
$md.Add('| 类型 | # | 种子 | 结果 | 问题数 | 退出码 | 用时(s) | 统计 |')
$md.Add('|---|---|---|---|---|---|---|---|')
foreach ($r in ($perRun | Sort-Object Type,Index)) {
    $md.Add(('| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} |' -f $r.Type,$r.Index,$r.Seed,$r.Result,$r.Issues,(Esc $r.ExitCodes),$r.DurationSec,(Esc $r.Stats)))
}
$reportMd = Join-Path $RunDir 'report.md'
$md | Set-Content -Path $reportMd -Encoding UTF8

# ---- 控制台摘要 ----
Write-Host ''
Write-Host '[analyze] 总览' -ForegroundColor Cyan
foreach ($g in ($perRun | Group-Object Type)) {
    $pass = @($g.Group | Where-Object { $_.Result -eq 'PASS' }).Count
    $color = 'Green'
    if ($pass -lt $g.Count) { $color = 'Yellow' }
    Write-Host ('  {0,-10} {1}/{2} 通过' -f $g.Name,$pass,$g.Count) -ForegroundColor $color
}
if ($groups.Count -gt 0) {
    Write-Host ('[analyze] {0} 类问题:' -f $groups.Count) -ForegroundColor Yellow
    foreach ($g in ($groups | Select-Object -First 10)) {
        $first = $g.Group[0]
        $runs = @($g.Group | ForEach-Object { $_.Run } | Select-Object -Unique).Count
        Write-Host ('  [{0}] {1}  @ {2}  ({3} 次, 例: {4} 种子 {5})' -f `
            $CategoryName[$first.Category],$first.Signature,$first.Location,$runs,$first.Type,$first.Seed)
    }
} else {
    Write-Host '[analyze] 没有发现问题' -ForegroundColor Green
}
Write-Host "[analyze] 报告: $reportMd"
Write-Host "[analyze] 明细: $issuesCsv"
