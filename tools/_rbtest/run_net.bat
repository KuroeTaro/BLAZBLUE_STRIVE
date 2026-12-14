@echo off
setlocal
rem online reconnect test: two local processes over UDP, both sides drop all incoming packets for DROP_MS after DROP_AFTER seconds
rem optional (pwsh: $env:NAME = value): FRAMES / SEED / LATENCY / DROP_AFTER / DROP_MS / LOSS / DESYNC_AT
set LOVE=H:\_love\_11.5\lovec.exe
set GAME=H:\_love\BLAZBLUE_STRIVE
set OUT=%GAME%\tools\_rbtest
if "%FRAMES%"=="" set FRAMES=2400
if "%SEED%"=="" set SEED=0
if "%LATENCY%"=="" set LATENCY=40
if "%DROP_AFTER%"=="" set DROP_AFTER=12
if "%DROP_MS%"=="" set DROP_MS=3000
if "%LOSS%"=="" set LOSS=0
if "%DESYNC_AT%"=="" set DESYNC_AT=
del /q "%OUT%\net_*.log" 2>nul
del /q "%OUT%\done.txt" 2>nul
set DEV_MODE=1
rem test characters / stage (optional, pwsh: $env:LP / $env:RP / $env:STAGE; empty = 4 / 4 / alpha)
set NETWORK_TEST_LP=%LP%
set NETWORK_TEST_RP=%RP%
set NETWORK_TEST_STAGE=%STAGE%
set NETWORK_ONLINE_TEST=1
set NETWORK_UDP_FUZZ=1
set NETWORK_UDP_FUZZ_FRAMES=%FRAMES%
set NETWORK_UDP_FUZZ_SEED=%SEED%
set NETWORK_UDP_HASHCHECK=1
set NETWORK_UDP_LOG=1
set NETWORK_UDP_LATENCY_MS=%LATENCY%
set NETWORK_UDP_LOSS=%LOSS%
set NETWORK_UDP_SESSION=4660
set NETWORK_UDP_DROP_AFTER=%DROP_AFTER%
set NETWORK_UDP_DROP_MS=%DROP_MS%
set NETWORK_DESYNC_INJECT=%DESYNC_AT%
start "net_L" /min cmd /c "set NETWORK_UDP_SIDE=L&& set NETWORK_UDP_BIND=127.0.0.1:28961&& set NETWORK_UDP_PEER=127.0.0.1:28962&& "%LOVE%" "%GAME%" > "%OUT%\net_L.log" 2>&1"
cmd /c "set NETWORK_UDP_SIDE=R&& set NETWORK_UDP_BIND=127.0.0.1:28962&& set NETWORK_UDP_PEER=127.0.0.1:28961&& "%LOVE%" "%GAME%" > "%OUT%\net_R.log" 2>&1"
:wait
tasklist /fi "imagename eq lovec.exe" | find /i "lovec.exe" >nul
if not errorlevel 1 (
  timeout /t 1 /nobreak >nul
  goto wait
)
> "%OUT%\done.txt" echo done
