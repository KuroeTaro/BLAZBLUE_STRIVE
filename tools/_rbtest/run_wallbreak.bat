@echo off
setlocal
rem local rollback verify with forced wallbreaks (single process, no UDP)
rem optional (pwsh: $env:NAME = value): FRAMES / DEPTH / SEED / WB_EVERY / REFILL
set LOVE=H:\_love\_11.5\lovec.exe
set GAME=H:\_love\BLAZBLUE_STRIVE
set OUT=%GAME%\tools\_rbtest
if "%FRAMES%"=="" set FRAMES=3600
if "%DEPTH%"=="" set DEPTH=6
if "%SEED%"=="" set SEED=0
if "%REFILL%"=="" set REFILL=120
if "%WB_EVERY%"=="" set WB_EVERY=300
del /q "%OUT%\wallbreak.log" 2>nul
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
set NETWORK_WALLBREAK_EVERY=%WB_EVERY%
"%LOVE%" "%GAME%" > "%OUT%\wallbreak.log" 2>&1
> "%OUT%\done.txt" echo exit=%errorlevel%
