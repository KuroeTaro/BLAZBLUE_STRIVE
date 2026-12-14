<#
.SYNOPSIS
  Real-machine online test: two PCs (e.g. on a Tailscale virtual LAN) each run the game, real players fight
.DESCRIPTION
  Run the same command on both PCs. The script decides whether this PC is L or R from its IPv4 addresses,
  binds 0.0.0.0:<Port> and connects to <peer IP>:<Port>.
  The side that starts first waits on the black screen for the handshake; both start once the other side launches.
.EXAMPLE
  .\tools\_rbtest\run_online.ps1 -IpL 100.64.35.24 -IpR 100.107.251.49
  .\tools\_rbtest\run_online.ps1 -IpL 100.64.35.24 -IpR 100.107.251.49 -Side R      # set this PC's side by hand if auto-detect fails
  .\tools\_rbtest\run_online.ps1 -IpL 100.64.35.24 -IpR 100.107.251.49 -Latency 60  # add 60ms artificial latency
  LOVE defaults to lovec.exe in the current directory (then love.exe / PATH); or pass -Love <path>
.NOTES
  Both sides must run the same build (a different BUILD in protocol.lua prints BUILD MISMATCH); character / stage parameters must match too.
  Both PCs must allow inbound UDP <Port> (Windows Firewall), otherwise the handshake never receives packets.
  Log: tools\_rbtest\online_<L|R>.log (desync reports go to the LOVE save dir: desync_<frame>_<L|R>_s<session>.txt)
  NETWORK_* / DEV_MODE environment variables of this window are changed while running and restored at the end (or on Ctrl+C).
#>
param(
    [Parameter(Mandatory = $true)][string]$IpL,
    [Parameter(Mandatory = $true)][string]$IpR,
    [ValidateSet('','L','R')][string]$Side = '',
    [int]$Port = 28961,
    [int]$LP = 4,
    [int]$RP = 4,
    [string]$Stage = 'alpha',
    [int]$Latency = 0,
    [switch]$NoLog,
    [string]$Love = ''
)
$ErrorActionPreference = 'Stop'
$Game = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
# ---- LOVE: without -Love, try lovec.exe in the current directory -> love.exe in the current directory -> lovec.exe on PATH ----
if ($Love -eq '') {
    $here = (Get-Location).Path
    foreach ($name in @('lovec.exe','love.exe')) {
        $candidate = Join-Path $here $name
        if (Test-Path $candidate) { $Love = $candidate; break }
    }
    if ($Love -eq '') {
        $cmd = Get-Command lovec.exe -ErrorAction SilentlyContinue
        if ($null -ne $cmd) { $Love = $cmd.Source }
    }
    if ($Love -eq '') {
        throw "No lovec.exe / love.exe in the current directory ($here) or on PATH: cd to the LOVE folder first, or pass -Love <path>"
    }
}
if (-not (Test-Path $Love)) { throw "LOVE not found: $Love" }
Write-Host "[online] LOVE: $Love"
if ($IpL -eq $IpR) { throw "IpL and IpR must be different" }

# ---- Which side is this PC: look for IpL / IpR among this PC's IPv4 addresses ----
if ($Side -eq '') {
    $localIps = @(Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue | ForEach-Object { $_.IPAddress })
    if ($localIps -contains $IpL) { $Side = 'L' }
    elseif ($localIps -contains $IpR) { $Side = 'R' }
    else {
        throw ("Neither {0} nor {1} is an IPv4 address of this PC (this PC: {2}); check that Tailscale is connected, or pass -Side L / -Side R" -f `
            $IpL,$IpR,($localIps -join ', '))
    }
}
if ($Side -eq 'L') { $SelfIp = $IpL; $PeerIp = $IpR } else { $SelfIp = $IpR; $PeerIp = $IpL }
Write-Host ('[online] this PC {0} = {1}, peer = {2}:{3}' -f $Side,$SelfIp,$PeerIp,$Port) -ForegroundColor Cyan
Write-Host ('[online] characters LP={0} RP={1}, stage {2}, artificial latency {3}ms' -f $LP,$RP,$Stage,$Latency)
if (-not (Test-Connection -ComputerName $PeerIp -Count 1 -Quiet -ErrorAction SilentlyContinue)) {
    Write-Host "[online] cannot ping $PeerIp (peer is off / Tailscale not connected / peer blocks ping), starting anyway" -ForegroundColor Yellow
}

# ---- Environment: clear test variables before launch, set them, restore at the end ----
function Test-IsTestEnv($name) { return ($name -like 'NETWORK_*' -or $name -eq 'DEV_MODE') }
$SavedEnv = @{}
Get-ChildItem env: | Where-Object { Test-IsTestEnv $_.Name } | ForEach-Object { $SavedEnv[$_.Name] = $_.Value }
function Clear-TestEnv {
    Get-ChildItem env: | Where-Object { Test-IsTestEnv $_.Name } | ForEach-Object { Remove-Item -Path ('env:' + $_.Name) }
}
$Vars = [ordered]@{
    DEV_MODE               = '1'
    NETWORK_ONLINE_TEST    = '1'            # GAME_MODE = online training, turns on the online master switch
    NETWORK_UDP_SIDE       = $Side
    NETWORK_UDP_BIND       = "0.0.0.0:$Port"
    NETWORK_UDP_PEER       = "${PeerIp}:$Port"
    NETWORK_UDP_HASHCHECK  = '1'            # compare state hashes of both sides periodically, print DESYNC on mismatch
    NETWORK_UDP_LOG        = '1'            # print rollback / disconnect logs
    NETWORK_UDP_LATENCY_MS = [string]$Latency
    NETWORK_TEST_LP        = [string]$LP
    NETWORK_TEST_RP        = [string]$RP
    NETWORK_TEST_STAGE     = $Stage
}
$Log = Join-Path $PSScriptRoot ('online_' + $Side + '.log')
$SavedOutputEncoding = [Console]::OutputEncoding
try {
    Clear-TestEnv
    foreach ($k in $Vars.Keys) { Set-Item -Path ('env:' + $k) -Value $Vars[$k] }
    # the game writes UTF-8 to stdout: decode it as UTF-8 so the log file is not garbled
    [Console]::OutputEncoding = [Text.Encoding]::UTF8
    # Windows PowerShell 5.1: in Stop mode, merging a native program's stderr throws (LOVE writes AL lib notes to stderr on exit)
    $ErrorActionPreference = 'Continue'
    if ($NoLog) {
        & $Love $Game
    } else {
        Write-Host "[online] log: $Log"
        & $Love $Game 2>&1 | ForEach-Object { "$_" } | Tee-Object -FilePath $Log
    }
    Write-Host ('[online] finished, exit code {0}' -f $LASTEXITCODE)
} finally {
    [Console]::OutputEncoding = $SavedOutputEncoding
    Clear-TestEnv
    foreach ($name in $SavedEnv.Keys) { Set-Item -Path ('env:' + $name) -Value $SavedEnv[$name] }
}
