# Batch test report

- Result dir: `H:\_love\BLAZBLUE_STRIVE\tools\_rbtest\runs\20261216_151723`
- Started: 2026-12-16 15:17:23, base seed: `1797405443` (rerun the same batch with `-BaseSeed 1797405443`)
- Parameters: 1 runs per type, parallel 2, local 3600 frames, net 2400 frames, loss 0.02, latency 40ms, refill every 120
- Characters: LP=4 RP=4, stage: alpha

## Overview

| Type | Runs | Pass | With issues |
|---|---|---|---|
| local | 1 | 1 | 0 |
| net | 1 | 1 | 0 |
| wallbreak | 1 | 1 | 0 |

## Issues

No issues found.

## Runs

| Type | # | Seed | Result | Issues | Exit code | Time(s) | Stats |
|---|---|---|---|---|---|---|---|
| local | 1 | 1797510172 | PASS | 0 | 0 | 72 | fail=0 |
| net | 1 | 1797719630 | PASS | 0 | L=0;R=0 | 55 | L: rb=205 desync=0 maxdist=10 reconnect=0 / R: rb=429 desync=0 maxdist=10 reconnect=0 |
| wallbreak | 1 | 1797614901 | PASS | 0 | 0 | 73 | fail=0 wallbreaks=12 |
