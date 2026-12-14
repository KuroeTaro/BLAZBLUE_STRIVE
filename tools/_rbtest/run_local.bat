@echo off
setlocal
rem local rollback verify (single process, no UDP)
rem optional: set FRAMES=3600 / set DEPTH=3 / set SEED=0 before running / REFILL
set LOVE=H:\_love\_11.5\lovec.exe
set GAME=H:\_love\BLAZBLUE_STRIVE
set OUT=%GAME%\tools\_rbtest
if "%FRAMES%"=="" set FRAMES=3600
if "%DEPTH%"=="" set DEPTH=3
if "%SEED%"=="" set SEED=0
if "%REFILL%"=="" set REFILL=120
del /q "%OUT%\local*.log" 2>nul
del /q "%OUT%\done.txt" 2>nul
set DEV_MODE=1
rem test characters / stage (optional, pwsh: $env:LP / $env:RP / $env:STAGE; empty = 4 / 4 / alpha)
set NETWORK_TEST_LP=%LP%
set NETWORK_TEST_RP=%RP%
set NETWORK_TEST_STAGE=%STAGE%
set NETWORK_ROLLBACK_TEST=1
set NETWORK_UDP_FUZZ_FRAMES=%FRAMES%
set NETWORK_UDP_FUZZ_SEED=%SEED%
set NETWORK_VERIFY_ROLLBACK=%DEPTH%
set NETWORK_REFILL_EVERY=%REFILL%
"%LOVE%" "%GAME%" > "%OUT%\local.log" 2>&1
> "%OUT%\done.txt" echo exit=%errorlevel%
