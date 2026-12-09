@echo off
setlocal enabledelayedexpansion
rem 本地回滚校验(单进程, 不走 UDP): legacy 和 graph 各跑一轮
set LOVE=H:\_love\_11.5\lovec.exe
set GAME=H:\_love\BLAZBLUE_STRIVE
set OUT=%GAME%\tools\_rbtest
if "%FRAMES%"=="" set FRAMES=3600
if "%DEPTH%"=="" set DEPTH=3
if "%MODES%"=="" set MODES=legacy graph
del /q "%OUT%\local_*.log" 2>nul
del /q "%OUT%\done.txt" 2>nul
for %%M in (%MODES%) do (
  set DEV_MODE=1
  set NETWORK_ROLLBACK_TEST=1
  set NETWORK_UDP_FUZZ_FRAMES=%FRAMES%
  set NETWORK_VERIFY_ROLLBACK=%DEPTH%
  set NETWORK_SNAPSHOT_MODE=%%M
  "%LOVE%" "%GAME%" > "%OUT%\local_%%M.log" 2>&1
  >> "%OUT%\done.txt" echo %%M exit=!errorlevel!
)
>> "%OUT%\done.txt" echo done
