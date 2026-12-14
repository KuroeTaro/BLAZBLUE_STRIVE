@echo off
setlocal
rem online disconnect test (visible windows, no fuzz, so the process does NOT quit on timeout):
rem   MODE=drop  (default) after DROP_AFTER s both sides drop incoming packets for DROP_MS (default 9000 > 1s + 7s)
rem              -> RECONNECTING -> timeout -> HUD "DISCONNECTED" for 2s -> placeholder_scene (DEV_MODE)
rem   MODE=close no injection; close ONE window yourself during the match, watch the other one
rem optional (pwsh: $env:NAME = value): MODE / LATENCY / DROP_AFTER / DROP_MS
rem logs: tools\_rbtest\disc_L.log / disc_R.log (run_net.bat deletes net_*.log, so a different prefix is used)
set LOVE=H:\_love\_11.5\lovec.exe
set GAME=H:\_love\BLAZBLUE_STRIVE
set OUT=%GAME%\tools\_rbtest
if "%MODE%"=="" set MODE=drop
if "%LATENCY%"=="" set LATENCY=40
if "%DROP_AFTER%"=="" set DROP_AFTER=12
if "%DROP_MS%"=="" set DROP_MS=9000
if /i "%MODE%"=="close" set DROP_AFTER=
del /q "%OUT%\disc_*.log" 2>nul
set DEV_MODE=1
rem test characters / stage (optional, pwsh: $env:LP / $env:RP / $env:STAGE; empty = 4 / 4 / alpha)
set NETWORK_TEST_LP=%LP%
set NETWORK_TEST_RP=%RP%
set NETWORK_TEST_STAGE=%STAGE%
set NETWORK_ONLINE_TEST=1
set NETWORK_UDP_FUZZ=
set NETWORK_UDP_BOT=1
set NETWORK_UDP_HASHCHECK=1
set NETWORK_UDP_LOG=1
set NETWORK_UDP_LATENCY_MS=%LATENCY%
set NETWORK_UDP_SESSION=4661
set NETWORK_UDP_DROP_AFTER=%DROP_AFTER%
set NETWORK_UDP_DROP_MS=%DROP_MS%
set NETWORK_DESYNC_INJECT=
start "disc_L" cmd /c "set NETWORK_UDP_SIDE=L&& set NETWORK_UDP_BIND=127.0.0.1:28961&& set NETWORK_UDP_PEER=127.0.0.1:28962&& "%LOVE%" "%GAME%" > "%OUT%\disc_L.log" 2>&1"
start "disc_R" cmd /c "set NETWORK_UDP_SIDE=R&& set NETWORK_UDP_BIND=127.0.0.1:28962&& set NETWORK_UDP_PEER=127.0.0.1:28961&& "%LOVE%" "%GAME%" > "%OUT%\disc_R.log" 2>&1"
echo started disc_L / disc_R (MODE=%MODE%). close the windows when done.
