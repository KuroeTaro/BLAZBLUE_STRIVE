# 批量测试报告

- 结果目录: `H:\_love\BLAZBLUE_STRIVE\tools\_rbtest\runs\20261210_100730`
- 开始时间: 2026-12-10 10:07:30, 基准种子: `1796868450`(用 `-BaseSeed 1796868450` 可以重跑同一批)
- 参数: 每种 10 次, 并发 2, 本地 3600 帧, 联机 2400 帧, 丢包 0.02, 延迟 40ms, 资源加满间隔 120

## 总览

| 类型 | 次数 | 通过 | 有问题 |
|---|---|---|---|
| local | 10 | 10 | 0 |
| net | 10 | 9 | 1 |
| wallbreak | 10 | 10 | 0 |

## 问题汇总

### 1. [回滚超出窗口] 回滚目标超出快照窗口

- 出现: 1 次测试, 类型: net
- 种子: net:1799381946
- 复现: `$env:SEED = 1799381946; $env:FRAMES = 2400; $env:LOSS = 0.02; $env:LATENCY = 40; .\tools\_rbtest\run_net.bat`

> 本地测试(local / wallbreak)给定种子结果是确定的, 用上面的命令可以原样复现; 联机测试受网络时序影响, 同一个种子不一定每次都出现。
> 复现命令会在当前 pwsh 窗口里留下 $env:SEED 等变量, 用完记得清掉。

## 每次测试

| 类型 | # | 种子 | 结果 | 问题数 | 退出码 | 用时(s) | 统计 |
|---|---|---|---|---|---|---|---|
| local | 1 | 1796973179 | PASS | 0 | 0 | 77 | fail=0 |
| local | 2 | 1797077908 | PASS | 0 | 0 | 78 | fail=0 |
| local | 3 | 1797182637 | PASS | 0 | 0 | 70 | fail=0 |
| local | 4 | 1797287366 | PASS | 0 | 0 | 70 | fail=0 |
| local | 5 | 1797392095 | PASS | 0 | 0 | 70 | fail=0 |
| local | 6 | 1797496824 | PASS | 0 | 0 | 70 | fail=0 |
| local | 7 | 1797601553 | PASS | 0 | 0 | 70 | fail=0 |
| local | 8 | 1797706282 | PASS | 0 | 0 | 70 | fail=0 |
| local | 9 | 1797811011 | PASS | 0 | 0 | 70 | fail=0 |
| local | 10 | 1797915740 | PASS | 0 | 0 | 70 | fail=0 |
| net | 1 | 1799067759 | PASS | 0 | L=0;R=0 | 95 | L: rb=331 desync=0 maxdist=10 / R: rb=321 desync=0 maxdist=10 |
| net | 2 | 1799172488 | PASS | 0 | L=0;R=0 | 111 | L: rb=295 desync=0 maxdist=10 / R: rb=331 desync=0 maxdist=10 |
| net | 3 | 1799277217 | PASS | 0 | L=0;R=0 | 91 | L: rb=350 desync=0 maxdist=10 / R: rb=288 desync=0 maxdist=10 |
| net | 4 | 1799381946 | FAIL | 1 | L=0;R=0 | 143 | L: rb=254 desync=0 maxdist=12 / R: rb=260 desync=0 maxdist=10 |
| net | 5 | 1799486675 | PASS | 0 | L=0;R=0 | 104 | L: rb=330 desync=0 maxdist=10 / R: rb=343 desync=0 maxdist=10 |
| net | 6 | 1799591404 | PASS | 0 | L=0;R=0 | 108 | L: rb=321 desync=0 maxdist=10 / R: rb=252 desync=0 maxdist=10 |
| net | 7 | 1799696133 | PASS | 0 | L=0;R=0 | 99 | L: rb=313 desync=0 maxdist=10 / R: rb=359 desync=0 maxdist=10 |
| net | 8 | 1799800862 | PASS | 0 | L=0;R=0 | 97 | L: rb=318 desync=0 maxdist=10 / R: rb=313 desync=0 maxdist=10 |
| net | 9 | 1799905591 | PASS | 0 | L=0;R=0 | 106 | L: rb=300 desync=0 maxdist=10 / R: rb=336 desync=0 maxdist=10 |
| net | 10 | 1800010320 | PASS | 0 | L=0;R=0 | 80 | L: rb=392 desync=0 maxdist=10 / R: rb=388 desync=0 maxdist=10 |
| wallbreak | 1 | 1798020469 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 2 | 1798125198 | PASS | 0 | 0 | 70 | fail=0 wallbreaks=12 |
| wallbreak | 3 | 1798229927 | PASS | 0 | 0 | 70 | fail=0 wallbreaks=12 |
| wallbreak | 4 | 1798334656 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 5 | 1798439385 | PASS | 0 | 0 | 70 | fail=0 wallbreaks=12 |
| wallbreak | 6 | 1798544114 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 7 | 1798648843 | PASS | 0 | 0 | 70 | fail=0 wallbreaks=12 |
| wallbreak | 8 | 1798753572 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 9 | 1798858301 | PASS | 0 | 0 | 70 | fail=0 wallbreaks=12 |
| wallbreak | 10 | 1798963030 | PASS | 0 | 0 | 70 | fail=0 wallbreaks=12 |
