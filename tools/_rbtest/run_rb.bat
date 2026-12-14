@echo off
setlocal
set LOVE=H:\_love\_11.5\lovec.exe
set GAME=H:\_love\BLAZBLUE_STRIVE
set OUT=%GAME%\tools\_rbtest
if "%FRAMES%"=="" set FRAMES=1500
if "%MODES%"=="" set MODES=legacy graph
del /q "%OUT%\*.log" 2>nul
del /q "%OUT%\done.txt" 2>nul
for %%M in (%MODES%) do call :pair %%M
echo done> "%OUT%\done.txt"
exit /b
:pair
set DEV_MODE=1
rem test characters / stage (optional, pwsh: $env:LP / $env:RP / $env:STAGE; empty = 4 / 4 / alpha)
set NETWORK_TEST_LP=%LP%
set NETWORK_TEST_RP=%RP%
set NETWORK_TEST_STAGE=%STAGE%
set NETWORK_ONLINE_TEST=1
set NETWORK_UDP_FUZZ=1
set NETWORK_UDP_FUZZ_FRAMES=%FRAMES%
set NETWORK_FRAMEHASH=1
set NETWORK_UDP_HASHCHECK=1
set NETWORK_UDP_LOG=1
set NETWORK_UDP_LATENCY_MS=40
set NETWORK_UDP_SESSION=4660
set NETWORK_SNAPSHOT_MODE=%1
set NETWORK_VERIFY_ROLLBACK=3
start "rbtest_L" /min cmd /c "set NETWORK_UDP_SIDE=L&& set NETWORK_UDP_BIND=127.0.0.1:28961&& set NETWORK_UDP_PEER=127.0.0.1:28962&& "%LOVE%" "%GAME%" > "%OUT%\%1_L.log" 2>&1"
cmd /c "set NETWORK_UDP_SIDE=R&& set NETWORK_UDP_BIND=127.0.0.1:28962&& set NETWORK_UDP_PEER=127.0.0.1:28961&& "%LOVE%" "%GAME%" > "%OUT%\%1_R.log" 2>&1"
:waitL
tasklist /fi "imagename eq lovec.exe" | find /i "lovec.exe" >nul
if not errorlevel 1 (
  timeout /t 1 /nobreak >nul
  goto waitL
)
echo %1 finished>> "%OUT%\progress.txt"
exit /b
