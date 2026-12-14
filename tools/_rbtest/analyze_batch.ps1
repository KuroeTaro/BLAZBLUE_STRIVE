<#
.SYNOPSIS
  Analyze run_batch.ps1 results: find issues and record category / location / seed / test type
.EXAMPLE
  .\tools\_rbtest\analyze_batch.ps1                                        # analyze the latest batch
  .\tools\_rbtest\analyze_batch.ps1 -RunDir .\tools\_rbtest\runs\20261210_103500
.NOTES
  Written to the result dir:
    report.md   issue summary (sorted by count, with location / seed / repro command) + one line per run
    issues.csv  one line per issue occurrence (category, signature, location, frame, count, type, seed, side, run, detail)
    reports\    online desync reports (copied from the LOVE save dir)
  Recognized issues:
    lua_error          Lua runtime error (location = file:line, with traceback)
    rollback_mismatch  local rollback verify mismatch (location = field path, frame = first frame)
    no_wallbreak       wallbreak test never broke a wall
    desync             confirmed online desync (frame = divergence frame, with report file)
    rollback_fail      online rollback failed (no snapshot for target frame)
    rollback_window    online rollback target beyond the snapshot window
    link_timeout       online link timeout (usually the other side crashed first)
    hash_skip          online hash check skipped
    build_mismatch     BUILD differs between the two sides
    hang               killed after the time limit
    not_finished       log has no normal end marker
    abnormal_exit      non-zero exit code, but no cause found in the log
#>
param([string]$RunDir = '')
$ErrorActionPreference = 'Stop'
if ($RunDir -eq '') {
    $runsRoot = Join-Path $PSScriptRoot 'runs'
    $latest = $null
    if (Test-Path $runsRoot) { $latest = Get-ChildItem $runsRoot -Directory | Sort-Object Name | Select-Object -Last 1 }
    if ($null -eq $latest) { throw 'No test results found under tools\_rbtest\runs\' }
    $RunDir = $latest.FullName
}
$RunDir = (Resolve-Path $RunDir).Path
$Manifest = Join-Path $RunDir 'manifest.csv'
if (-not (Test-Path $Manifest)) { throw "Not found: $Manifest" }
$rows = @(Import-Csv $Manifest)
$batch = $null
$batchFile = Join-Path $RunDir 'batch.json'
if (Test-Path $batchFile) { $batch = Get-Content $batchFile -Raw -Encoding UTF8 | ConvertFrom-Json }

$CategoryName = @{
    lua_error = 'Lua error'; rollback_mismatch = 'rollback mismatch'; no_wallbreak = 'no wallbreak'
    desync = 'DESYNC'; rollback_fail = 'rollback failed'; rollback_window = 'rollback beyond window'
    link_timeout = 'link timeout'; hash_skip = 'hash check skipped'; build_mismatch = 'BUILD mismatch'
    hang = 'hang (killed on timeout)'; not_finished = 'not finished'; abnormal_exit = 'abnormal exit code'
}

function Read-LogLines([string]$base) {
    $lines = @()
    foreach ($ext in @('.out.log','.err.log')) {
        $p = Join-Path $RunDir ($base + $ext)
        if (Test-Path $p) {
            # log patterns below that match the game's Chinese output are written as \uXXXX escapes (script stays pure ASCII)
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
        if ($l -match '^\[verify\] \u6C47\u603B frames=(\d+) verified=(\d+) fail=(\d+)') { $r.VerifyFail = [int]$matches[3]; continue }
        if ($l -match '^\[verify\] \u4E0D\u4E00\u81F4\u5B57\u6BB5') { $inTable = $true; $r.Mismatch = @(); continue }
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
        if ($l -match '^\[net\] DESYNC \u786E\u8BA4: \u5E27 (\d+) \((\w+)\)') { $r.DesyncConfirm = [pscustomobject]@{ Frame = [int]$matches[1]; Source = $matches[2] }; continue }
        if ($l -match '^\[net\] desync \u62A5\u544A: (.+)$') { $r.Reports += $matches[1].Trim(); continue }
        if ($l -match 'rollback beyond window target=(-?\d+) cur=(-?\d+)') {
            $r.Beyond++
            if ($null -eq $r.BeyondAt) { $r.BeyondAt = [pscustomobject]@{ Target = [int]$matches[1]; Cur = [int]$matches[2] } }
            continue
        }
        if ($l -match '1s \u65E0\u5305') { $r.Reconnect++; continue }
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
    # batch.json of old batches has no character / stage fields: use the then-hardcoded 4 / 4 / alpha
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
                Add-Issue $row 'rollback_mismatch' '(no field details)' '' $p.FirstVerifyFrame $p.VerifyFail '' $side
            }
            if ($row.Type -eq 'wallbreak' -and $p.Wallbreaks -eq 0) {
                Add-Issue $row 'no_wallbreak' 'no wallbreak was triggered' '' $null 1 '' $side
            }
            if ($null -eq $p.Result -and $row.Status -ne 'killed_timeout' -and $p.Errors.Count -eq 0) {
                Add-Issue $row 'not_finished' 'rollback test printed no PASS/FAIL' '' $null 1 ('last line: ' + $p.LastLine) $side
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
                    } else { $copied += ($rp + ' (not found)') }
                }
                Add-Issue $row 'desync' 'DESYNC' ('frame ' + $p.DesyncConfirm.Frame) $p.DesyncConfirm.Frame 1 `
                    (('source {0}; {1}; report {2}' -f $p.DesyncConfirm.Source,$hashes,($copied -join ', '))) $side
            } elseif ($p.Desync.Count -gt 0) {
                Add-Issue $row 'desync' 'DESYNC (ended before confirmation)' ('frame ' + $p.Desync[0].Frame) $p.Desync[0].Frame $p.Desync.Count '' $side
            }
            if ($null -ne $p.Fuzz -and $p.Fuzz.Fail -gt 0) {
                Add-Issue $row 'rollback_fail' 'rollback failed (no snapshot for target frame)' ('target frames ' + (($p.RbFail | Select-Object -First 5) -join ',')) `
                    ($p.RbFail | Select-Object -First 1) $p.Fuzz.Fail '' $side
            }
            if ($p.Beyond -gt 0) {
            $loc = ''; $fr = $null; $det = ''
            if ($null -ne $p.BeyondAt) {
                $loc = ('frame {0} -> rollback to {1}' -f $p.BeyondAt.Cur,$p.BeyondAt.Target); $fr = $p.BeyondAt.Target
                $det = ('rollback distance {0} frames' -f ($p.BeyondAt.Cur - $p.BeyondAt.Target))
            }
            Add-Issue $row 'rollback_window' 'rollback target beyond the snapshot window' $loc $fr $p.Beyond $det $side
        }
            if ($null -ne $p.Link -and $p.Link.Reason -eq 'timeout') {
                Add-Issue $row 'link_timeout' 'link timeout' ('frame ' + $p.Link.Frame) $p.Link.Frame 1 'the real cause is usually in the other side''s log' $side
            }
            if (($p.HSkip + $p.CSkip) -gt 0) {
                Add-Issue $row 'hash_skip' 'hash check skipped' ('hskip={0} cskip={1}' -f $p.HSkip,$p.CSkip) $null ($p.HSkip + $p.CSkip) '' $side
            }
            if ($p.Build) { Add-Issue $row 'build_mismatch' 'BUILD differs between the two sides' '' $null 1 '' $side }
            if ($null -ne $p.Handshake) {
                Add-Issue $row 'handshake' 'handshake timeout' '' $null 1 $p.Handshake $side
            } elseif (-not $p.Matched -and $p.Errors.Count -eq 0) {
                Add-Issue $row 'handshake' 'match never started (handshake not finished)' '' $null 1 ('last line: ' + $p.LastLine) $side
            }
            if (-not $p.FuzzDone -and $null -eq $p.Link -and $null -eq $p.DesyncConfirm -and $p.Matched -and $null -eq $p.Handshake -and
                $row.Status -ne 'killed_timeout' -and $p.Errors.Count -eq 0) {
                Add-Issue $row 'not_finished' 'online test did not run to the end' '' $null 1 ('last line: ' + $p.LastLine) $side
            }
            if ($null -ne $p.Fuzz) {
                $stats += ('{0}: rb={1} desync={2} maxdist={3} reconnect={4}' -f $side,$p.Fuzz.Rollbacks,$p.Fuzz.Desync,$p.Fuzz.MaxDist,$p.Reconnect)
            } else { $stats += ($side + ': -') }
        }
        $code = $null
        if ($codes.ContainsKey($side)) { $code = $codes[$side] }
        if ($row.Status -eq 'exited' -and $null -ne $code -and $code -ne 0 -and $issues.Count -eq $sideBefore) {
            Add-Issue $row 'abnormal_exit' ('exit code ' + $code) '' $null 1 ('last line: ' + $p.LastLine) $side
        }
        if ($row.Status -eq 'killed_timeout') {
            Add-Issue $row 'hang' ('killed after {0}s' -f $row.DurationSec) '' $null 1 ('last line: ' + $p.LastLine) $side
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

# ---- Output ----
$issuesCsv = Join-Path $RunDir 'issues.csv'
if ($issues.Count -gt 0) {
    $issues | Export-Csv -Path $issuesCsv -NoTypeInformation -Encoding UTF8
} else {
    'Category,Signature,Location,Frame,Count,Type,Seed,Side,Run,Detail' | Set-Content -Path $issuesCsv -Encoding UTF8
}
function Esc([string]$s) { if ($null -eq $s) { return '' }; return ($s -replace '\|','\|' -replace "`r?`n",' ') }

$md = New-Object System.Collections.Generic.List[string]
$md.Add('# Batch test report')
$md.Add('')
$md.Add(('- Result dir: `{0}`' -f $RunDir))
if ($null -ne $batch) {
    $md.Add(('- Started: {0}, base seed: `{1}` (rerun the same batch with `-BaseSeed {1}`)' -f $batch.Started,$batch.BaseSeed))
    $md.Add(('- Parameters: {0} runs per type, parallel {1}, local {2} frames, net {3} frames, loss {4}, latency {5}ms, refill every {6}' -f `
        $batch.Count,$batch.Parallel,$batch.Frames,$batch.NetFrames,$batch.NetLoss,$batch.NetLatency,$batch.Refill))
    if ($null -ne $batch.LP) { $md.Add(('- Characters: LP={0} RP={1}, stage: {2}' -f $batch.LP,$batch.RP,$batch.Stage)) }
}
$md.Add('')
$md.Add('## Overview')
$md.Add('')
$md.Add('| Type | Runs | Pass | With issues |')
$md.Add('|---|---|---|---|')
foreach ($g in ($perRun | Group-Object Type)) {
    $pass = @($g.Group | Where-Object { $_.Result -eq 'PASS' }).Count
    $md.Add(('| {0} | {1} | {2} | {3} |' -f $g.Name,$g.Count,$pass,($g.Count - $pass)))
}
$md.Add('')
$md.Add('## Issues')
$md.Add('')
$groups = @()
if ($issues.Count -gt 0) {
    $groups = @($issues | Group-Object Category,Signature |
        Sort-Object -Property @{ Expression = { @($_.Group | ForEach-Object { $_.Run } | Select-Object -Unique).Count }; Descending = $true })
}
if ($groups.Count -eq 0) {
    $md.Add('No issues found.')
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
        if ($locs.Count -gt 0) { $md.Add(('- Location: `{0}`' -f (($locs | Select-Object -First 3) -join '`, `'))) }
        $md.Add(('- Seen in: {0} runs, types: {1}' -f $runs.Count,($typesList -join ', ')))
        if ($frames.Count -gt 0) {
            $mn = ($frames | Measure-Object -Minimum).Minimum
            $md.Add(('- Earliest frame: {0}' -f $mn))
        }
        $md.Add(('- Seeds: {0}' -f (($seedList | Select-Object -First 12) -join ', ')))
        if ($seedList.Count -gt 12) { $md.Add(('  ({0} in total, full list in issues.csv)' -f $seedList.Count)) }
        $md.Add(('- Repro: `{0}`' -f (Get-Repro $first.Type $first.Seed)))
        $details = @($g.Group | Where-Object { $_.Detail -ne '' } | ForEach-Object { $_.Detail } | Select-Object -Unique)
        if ($details.Count -gt 0) { $md.Add(('- Detail: {0}' -f (Esc ($details | Select-Object -First 1)))) }
        $md.Add('')
    }
    $md.Add('> Local tests (local / wallbreak) are deterministic for a given seed and reproduce exactly with the command above; net tests depend on network timing, so the same seed may not always reproduce.')
    $md.Add('> Repro commands leave $env:SEED / $env:LP etc. in the current pwsh window; clear them afterwards.')
}
$md.Add('')
$md.Add('## Runs')
$md.Add('')
$md.Add('| Type | # | Seed | Result | Issues | Exit code | Time(s) | Stats |')
$md.Add('|---|---|---|---|---|---|---|---|')
foreach ($r in ($perRun | Sort-Object Type,Index)) {
    $md.Add(('| {0} | {1} | {2} | {3} | {4} | {5} | {6} | {7} |' -f $r.Type,$r.Index,$r.Seed,$r.Result,$r.Issues,(Esc $r.ExitCodes),$r.DurationSec,(Esc $r.Stats)))
}
$reportMd = Join-Path $RunDir 'report.md'
$md | Set-Content -Path $reportMd -Encoding UTF8

# ---- Console summary ----
Write-Host ''
Write-Host '[analyze] overview' -ForegroundColor Cyan
foreach ($g in ($perRun | Group-Object Type)) {
    $pass = @($g.Group | Where-Object { $_.Result -eq 'PASS' }).Count
    $color = 'Green'
    if ($pass -lt $g.Count) { $color = 'Yellow' }
    Write-Host ('  {0,-10} {1}/{2} passed' -f $g.Name,$pass,$g.Count) -ForegroundColor $color
}
if ($groups.Count -gt 0) {
    Write-Host ('[analyze] {0} kinds of issues:' -f $groups.Count) -ForegroundColor Yellow
    foreach ($g in ($groups | Select-Object -First 10)) {
        $first = $g.Group[0]
        $runs = @($g.Group | ForEach-Object { $_.Run } | Select-Object -Unique).Count
        Write-Host ('  [{0}] {1}  @ {2}  ({3} times, e.g. {4} seed {5})' -f `
            $CategoryName[$first.Category],$first.Signature,$first.Location,$runs,$first.Type,$first.Seed)
    }
} else {
    Write-Host '[analyze] no issues found' -ForegroundColor Green
}
Write-Host "[analyze] report: $reportMd"
Write-Host "[analyze] details: $issuesCsv"
