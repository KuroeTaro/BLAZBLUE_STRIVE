<#
.SYNOPSIS
  Batch test: run each test type Count times, each with a different seed (derived from system time by default), at most Parallel at once
.EXAMPLE
  .\tools\_rbtest\run_batch.ps1                                   # local / wallbreak / net, 10 runs each
  .\tools\_rbtest\run_batch.ps1 -Count 5 -Parallel 4 -Types local,wallbreak
  .\tools\_rbtest\run_batch.ps1 -BaseSeed 1765334400             # rerun the same batch with the same base seed
  .\tools\_rbtest\run_batch.ps1 -LP 4 -RP 4 -Stage alpha           # test characters (character id) and stage
.NOTES
  Results go to tools\_rbtest\runs\<time>\:
    <type>_<index>_s<seed>[_L|_R].out.log / .err.log   output of each run
    manifest.csv                                       type / seed / exit code / duration of each run
    batch.json                                         parameters of this batch
  When done, analyze_batch.ps1 runs automatically and writes report.md / issues.csv (skip with -NoAnalyze)
  An online (net) run uses 2 processes but counts as 1 parallel slot. Each net run gets its own ports and session.
  NETWORK_* / DEV_MODE environment variables of this window are changed while running and restored at the end (or on Ctrl+C).
#>
param(
    [int]$Count = 10,
    [int]$Parallel = 3,
    [string[]]$Types = @('local','wallbreak','net'),
    [long]$BaseSeed = 0,
    [int]$Frames = 3600,
    [int]$NetFrames = 2400,
    [double]$NetLoss = 0.02,
    [int]$NetLatency = 40,
    [int]$Refill = 120,
    [int]$TimeoutSec = 900,
    [int]$BasePort = 30100,
    [int]$LP = 4,
    [int]$RP = 4,
    [string]$Stage = 'alpha',
    [switch]$NoAnalyze
)
$ErrorActionPreference = 'Stop'
$Love = 'H:\_love\_11.5\lovec.exe'
$Game = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
if (-not (Test-Path $Love)) { throw "LOVE not found: $Love" }
$Types = @($Types | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' })
foreach ($t in $Types) {
    if (@('local','wallbreak','net') -notcontains $t) { throw "Unknown test type: $t (valid: local / wallbreak / net)" }
}
if ($BaseSeed -eq 0) { $BaseSeed = [DateTimeOffset]::Now.ToUnixTimeSeconds() }
$Inv = [Globalization.CultureInfo]::InvariantCulture
$RunDir = Join-Path $PSScriptRoot ('runs\' + (Get-Date -Format 'yyyyMMdd_HHmmss'))
New-Item -ItemType Directory -Path $RunDir -Force | Out-Null
$Manifest = Join-Path $RunDir 'manifest.csv'
[ordered]@{
    BaseSeed = $BaseSeed; Count = $Count; Parallel = $Parallel; Types = $Types
    Frames = $Frames; NetFrames = $NetFrames; NetLoss = $NetLoss.ToString($Inv); NetLatency = $NetLatency
    Refill = $Refill; TimeoutSec = $TimeoutSec; LP = $LP; RP = $RP; Stage = $Stage; Started = (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
} | ConvertTo-Json | Set-Content -Path (Join-Path $RunDir 'batch.json') -Encoding UTF8

# ---- Environment: clear test variables before each launch, then set what is needed; the child process inherits it ----
function Test-IsTestEnv($name) { return ($name -like 'NETWORK_*' -or $name -eq 'DEV_MODE') }
$SavedEnv = @{}
Get-ChildItem env: | Where-Object { Test-IsTestEnv $_.Name } | ForEach-Object { $SavedEnv[$_.Name] = $_.Value }
function Clear-TestEnv {
    Get-ChildItem env: | Where-Object { Test-IsTestEnv $_.Name } | ForEach-Object { Remove-Item -Path ('env:' + $_.Name) }
}
function Start-Love([hashtable]$Vars, [string]$LogBase) {
    Clear-TestEnv
    foreach ($k in $Vars.Keys) { Set-Item -Path ('env:' + $k) -Value ([string]$Vars[$k]) }
    # test characters / stage: same for every type (read by boot_select in dev/mode.lua)
    $env:NETWORK_TEST_LP = [string]$LP
    $env:NETWORK_TEST_RP = [string]$RP
    $env:NETWORK_TEST_STAGE = $Stage
    $p = Start-Process -FilePath $Love -ArgumentList ('"' + $Game + '"') -NoNewWindow -PassThru `
        -RedirectStandardOutput ($LogBase + '.out.log') -RedirectStandardError ($LogBase + '.err.log')
    $null = $p.Handle   # Windows PowerShell 5.1: touch the handle once, otherwise ExitCode is unavailable after exit
    return $p
}

# ---- Job list: seed = (base seed + index * 104729) mod 2^31-1, unique within the batch ----
$jobs = New-Object System.Collections.ArrayList
$k = 0
$netIndex = 0
foreach ($t in $Types) {
    for ($i = 1; $i -le $Count; $i++) {
        $k++
        $seed = ($BaseSeed + [long]$k * 104729) % 2147483647
        $job = [pscustomobject][ordered]@{
            Type = $t; Index = $i; Seed = $seed
            Name = ('{0}_{1:00}_s{2}' -f $t,$i,$seed)
            Session = 20000 + $k; Port = 0
        }
        if ($t -eq 'net') {
            $job.Port = $BasePort + 2 * $netIndex
            $netIndex++
        }
        [void]$jobs.Add($job)
    }
}

function Start-TestJob($job) {
    $base = Join-Path $RunDir $job.Name
    $procs = @()
    $sides = @()
    if ($job.Type -eq 'net') {
        $common = @{
            DEV_MODE = '1'; NETWORK_ONLINE_TEST = '1'; NETWORK_UDP_FUZZ = '1'
            NETWORK_UDP_FUZZ_FRAMES = $NetFrames; NETWORK_UDP_FUZZ_SEED = $job.Seed
            NETWORK_UDP_HASHCHECK = '1'; NETWORK_UDP_LOG = '1'
            NETWORK_UDP_LATENCY_MS = $NetLatency; NETWORK_UDP_LOSS = $NetLoss.ToString($Inv)
            NETWORK_UDP_SESSION = $job.Session
            NETWORK_UDP_DROP_AFTER = '12'; NETWORK_UDP_DROP_MS = '3000'
        }
        $pl = $job.Port
        $pr = $job.Port + 1
        foreach ($side in @('L','R')) {
            $v = $common.Clone()
            $v['NETWORK_UDP_SIDE'] = $side
            if ($side -eq 'L') {
                $v['NETWORK_UDP_BIND'] = "127.0.0.1:$pl"; $v['NETWORK_UDP_PEER'] = "127.0.0.1:$pr"
            } else {
                $v['NETWORK_UDP_BIND'] = "127.0.0.1:$pr"; $v['NETWORK_UDP_PEER'] = "127.0.0.1:$pl"
            }
            $procs += Start-Love $v ($base + '_' + $side)
            $sides += $side
        }
    } else {
        $v = @{
            DEV_MODE = '1'; NETWORK_ROLLBACK_TEST = '1'
            NETWORK_UDP_FUZZ_FRAMES = $Frames; NETWORK_UDP_FUZZ_SEED = $job.Seed
            NETWORK_REFILL_EVERY = $Refill
        }
        if ($job.Type -eq 'wallbreak') {
            $v['NETWORK_VERIFY_ROLLBACK'] = '6'; $v['NETWORK_WALLBREAK_EVERY'] = '300'
        } else {
            $v['NETWORK_VERIFY_ROLLBACK'] = '3'; $v['NETWORK_WALLBREAK_EVERY'] = '0'
        }
        $procs += Start-Love $v $base
        $sides += ''
    }
    return [pscustomobject]@{ Job = $job; Procs = $procs; Sides = $sides; Start = (Get-Date) }
}

function Complete-TestJob($r, [string]$status, [double]$elapsed) {
    $codes = @()
    $logs = @()
    for ($n = 0; $n -lt $r.Procs.Count; $n++) {
        $c = $r.Procs[$n].ExitCode
        $s = $r.Sides[$n]
        if ($s -eq '') { $codes += [string]$c; $logs += $r.Job.Name }
        else { $codes += ($s + '=' + $c); $logs += ($r.Job.Name + '_' + $s) }
    }
    [pscustomobject][ordered]@{
        Type = $r.Job.Type; Index = $r.Job.Index; Seed = $r.Job.Seed; Name = $r.Job.Name
        Status = $status; ExitCodes = ($codes -join ';'); DurationSec = [int]$elapsed
        Logs = ($logs -join ';'); Session = $r.Job.Session; Port = $r.Job.Port
    } | Export-Csv -Path $Manifest -Append -NoTypeInformation -Encoding UTF8
    return ($codes -join ';')
}

$total = $jobs.Count
$done = 0
$queue = New-Object System.Collections.Queue
foreach ($j in $jobs) { $queue.Enqueue($j) }
$running = New-Object System.Collections.ArrayList
Write-Host ('[batch] {0} runs (types: {1}, {2} each), up to {3} in parallel, base seed {4}' -f `
    $total,($Types -join ','),$Count,$Parallel,$BaseSeed) -ForegroundColor Cyan
Write-Host ('[batch] characters LP={0} RP={1}, stage {2}' -f $LP,$RP,$Stage)
Write-Host "[batch] result dir: $RunDir"
$batchStart = Get-Date
try {
    while ($queue.Count -gt 0 -or $running.Count -gt 0) {
        while ($running.Count -lt $Parallel -and $queue.Count -gt 0) {
            $r = Start-TestJob ($queue.Dequeue())
            [void]$running.Add($r)
            Write-Host ('[batch] start {0}' -f $r.Job.Name) -ForegroundColor DarkGray
        }
        Start-Sleep -Milliseconds 500
        foreach ($r in @($running)) {
            $elapsed = ((Get-Date) - $r.Start).TotalSeconds
            $alive = @($r.Procs | Where-Object { -not $_.HasExited })
            $status = $null
            if ($alive.Count -eq 0) {
                $status = 'exited'
            } elseif ($elapsed -gt $TimeoutSec) {
                foreach ($p in $alive) { try { $p.Kill() } catch {} }
                foreach ($p in $alive) { try { [void]$p.WaitForExit(5000) } catch {} }
                $status = 'killed_timeout'
            }
            if ($null -ne $status) {
                $codeText = Complete-TestJob $r $status $elapsed
                $running.Remove($r)
                $done++
                $color = 'Green'
                if ($status -ne 'exited' -or ($codeText -match '(^|=)-?[1-9]')) { $color = 'Yellow' }
                Write-Host ('[batch] {0}/{1} {2} {3} exit={4} ({5}s)' -f `
                    $done,$total,$r.Job.Name,$status,$codeText,[int]$elapsed) -ForegroundColor $color
            }
        }
    }
} finally {
    foreach ($r in @($running)) {
        foreach ($p in $r.Procs) { if (-not $p.HasExited) { try { $p.Kill() } catch {} } }
    }
    Clear-TestEnv
    foreach ($name in $SavedEnv.Keys) { Set-Item -Path ('env:' + $name) -Value $SavedEnv[$name] }
}
Write-Host ('[batch] all done in {0:N0}s' -f ((Get-Date) - $batchStart).TotalSeconds) -ForegroundColor Cyan
if (-not $NoAnalyze) {
    & (Join-Path $PSScriptRoot 'analyze_batch.ps1') -RunDir $RunDir
}
