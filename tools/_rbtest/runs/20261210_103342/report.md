# 批量测试报告

- 结果目录: `H:\_love\BLAZBLUE_STRIVE\tools\_rbtest\runs\20261210_103342`
- 开始时间: 2026-12-10 10:33:42, 基准种子: `1796870022`(用 `-BaseSeed 1796870022` 可以重跑同一批)
- 参数: 每种 20 次, 并发 2, 本地 3600 帧, 联机 2400 帧, 丢包 0.02, 延迟 40ms, 资源加满间隔 120

## 总览

| 类型 | 次数 | 通过 | 有问题 |
|---|---|---|---|
| local | 20 | 20 | 0 |
| net | 20 | 20 | 0 |
| wallbreak | 20 | 19 | 1 |

## 问题汇总

### 1. [卡住(超时被结束)] 超过 900s 被强制结束

- 出现: 1 次测试, 类型: wallbreak
- 种子: wallbreak:1799488247
- 复现: `$env:SEED = 1799488247; $env:FRAMES = 3600; $env:DEPTH = 6; $env:WB_EVERY = 300; $env:REFILL = 120; .\tools\_rbtest\run_wallbreak.bat`
- 详情: 最后一行: 	[C]: in function 'xpcall'

### 2. [Lua 错误] draw_general_use_functions.lua:126: attempt to index local 'frame' (a nil value)

- 位置: `draw_general_use_functions.lua:126`
- 出现: 1 次测试, 类型: wallbreak
- 种子: wallbreak:1799488247
- 复现: `$env:SEED = 1799488247; $env:FRAMES = 3600; $env:DEPTH = 6; $env:WB_EVERY = 300; $env:REFILL = 120; .\tools\_rbtest\run_wallbreak.bat`
- 详情: draw_general_use_functions.lua:126 in function 'draw_3d_image_sprite_batch' <- scenes/game_scene/characters/TRM/right.lua:10333 in function 'draw_game_scene_char_RP_attachment_front' <- scenes/game_scene/_common/draw_functions.lua:162 in function 'current_draw_block' <- main.lua:186 in function 'draw' <- main.lua:63 in function <main.lua:30>

> 本地测试(local / wallbreak)给定种子结果是确定的, 用上面的命令可以原样复现; 联机测试受网络时序影响, 同一个种子不一定每次都出现。
> 复现命令会在当前 pwsh 窗口里留下 $env:SEED 等变量, 用完记得清掉。

## 每次测试

| 类型 | # | 种子 | 结果 | 问题数 | 退出码 | 用时(s) | 统计 |
|---|---|---|---|---|---|---|---|
| local | 1 | 1796974751 | PASS | 0 | 0 | 70 | fail=0 |
| local | 2 | 1797079480 | PASS | 0 | 0 | 71 | fail=0 |
| local | 3 | 1797184209 | PASS | 0 | 0 | 70 | fail=0 |
| local | 4 | 1797288938 | PASS | 0 | 0 | 69 | fail=0 |
| local | 5 | 1797393667 | PASS | 0 | 0 | 70 | fail=0 |
| local | 6 | 1797498396 | PASS | 0 | 0 | 70 | fail=0 |
| local | 7 | 1797603125 | PASS | 0 | 0 | 69 | fail=0 |
| local | 8 | 1797707854 | PASS | 0 | 0 | 69 | fail=0 |
| local | 9 | 1797812583 | PASS | 0 | 0 | 70 | fail=0 |
| local | 10 | 1797917312 | PASS | 0 | 0 | 70 | fail=0 |
| local | 11 | 1798022041 | PASS | 0 | 0 | 69 | fail=0 |
| local | 12 | 1798126770 | PASS | 0 | 0 | 70 | fail=0 |
| local | 13 | 1798231499 | PASS | 0 | 0 | 70 | fail=0 |
| local | 14 | 1798336228 | PASS | 0 | 0 | 69 | fail=0 |
| local | 15 | 1798440957 | PASS | 0 | 0 | 70 | fail=0 |
| local | 16 | 1798545686 | PASS | 0 | 0 | 70 | fail=0 |
| local | 17 | 1798650415 | PASS | 0 | 0 | 69 | fail=0 |
| local | 18 | 1798755144 | PASS | 0 | 0 | 69 | fail=0 |
| local | 19 | 1798859873 | PASS | 0 | 0 | 70 | fail=0 |
| local | 20 | 1798964602 | PASS | 0 | 0 | 69 | fail=0 |
| net | 1 | 1801163911 | PASS | 0 | L=0;R=0 | 96 | L: rb=343 desync=0 maxdist=10 reconnect=26 / R: rb=321 desync=0 maxdist=10 reconnect=26 |
| net | 2 | 1801268640 | PASS | 0 | L=0;R=0 | 108 | L: rb=247 desync=0 maxdist=10 reconnect=44 / R: rb=333 desync=0 maxdist=10 reconnect=45 |
| net | 3 | 1801373369 | PASS | 0 | L=0;R=0 | 104 | L: rb=327 desync=0 maxdist=10 reconnect=29 / R: rb=313 desync=0 maxdist=10 reconnect=29 |
| net | 4 | 1801478098 | PASS | 0 | L=0;R=0 | 127 | L: rb=321 desync=0 maxdist=10 reconnect=61 / R: rb=293 desync=0 maxdist=10 reconnect=61 |
| net | 5 | 1801582827 | PASS | 0 | L=0;R=0 | 92 | L: rb=340 desync=0 maxdist=10 reconnect=33 / R: rb=353 desync=0 maxdist=10 reconnect=33 |
| net | 6 | 1801687556 | PASS | 0 | L=0;R=0 | 81 | L: rb=294 desync=0 maxdist=10 reconnect=22 / R: rb=356 desync=0 maxdist=10 reconnect=22 |
| net | 7 | 1801792285 | PASS | 0 | L=0;R=0 | 79 | L: rb=358 desync=0 maxdist=10 reconnect=18 / R: rb=311 desync=0 maxdist=10 reconnect=18 |
| net | 8 | 1801897014 | PASS | 0 | L=0;R=0 | 94 | L: rb=357 desync=0 maxdist=10 reconnect=35 / R: rb=313 desync=0 maxdist=10 reconnect=35 |
| net | 9 | 1802001743 | PASS | 0 | L=0;R=0 | 86 | L: rb=367 desync=0 maxdist=10 reconnect=25 / R: rb=313 desync=0 maxdist=10 reconnect=24 |
| net | 10 | 1802106472 | PASS | 0 | L=0;R=0 | 80 | L: rb=365 desync=0 maxdist=10 reconnect=21 / R: rb=351 desync=0 maxdist=10 reconnect=21 |
| net | 11 | 1802211201 | PASS | 0 | L=0;R=0 | 89 | L: rb=261 desync=0 maxdist=10 reconnect=27 / R: rb=368 desync=0 maxdist=10 reconnect=27 |
| net | 12 | 1802315930 | PASS | 0 | L=0;R=0 | 100 | L: rb=317 desync=0 maxdist=10 reconnect=36 / R: rb=333 desync=0 maxdist=10 reconnect=36 |
| net | 13 | 1802420659 | PASS | 0 | L=0;R=0 | 88 | L: rb=327 desync=0 maxdist=10 reconnect=26 / R: rb=363 desync=0 maxdist=10 reconnect=27 |
| net | 14 | 1802525388 | PASS | 0 | L=0;R=0 | 104 | L: rb=347 desync=0 maxdist=10 reconnect=36 / R: rb=298 desync=0 maxdist=10 reconnect=35 |
| net | 15 | 1802630117 | PASS | 0 | L=0;R=0 | 108 | L: rb=326 desync=0 maxdist=10 reconnect=39 / R: rb=296 desync=0 maxdist=10 reconnect=42 |
| net | 16 | 1802734846 | PASS | 0 | L=0;R=0 | 95 | L: rb=305 desync=0 maxdist=10 reconnect=25 / R: rb=347 desync=0 maxdist=10 reconnect=25 |
| net | 17 | 1802839575 | PASS | 0 | L=0;R=0 | 104 | L: rb=354 desync=0 maxdist=10 reconnect=41 / R: rb=316 desync=0 maxdist=10 reconnect=40 |
| net | 18 | 1802944304 | PASS | 0 | L=0;R=0 | 101 | L: rb=287 desync=0 maxdist=10 reconnect=33 / R: rb=304 desync=0 maxdist=10 reconnect=33 |
| net | 19 | 1803049033 | PASS | 0 | L=0;R=0 | 101 | L: rb=311 desync=0 maxdist=10 reconnect=35 / R: rb=370 desync=0 maxdist=10 reconnect=36 |
| net | 20 | 1803153762 | PASS | 0 | L=0;R=0 | 93 | L: rb=379 desync=0 maxdist=10 reconnect=35 / R: rb=319 desync=0 maxdist=10 reconnect=35 |
| wallbreak | 1 | 1799069331 | PASS | 0 | 0 | 70 | fail=0 wallbreaks=12 |
| wallbreak | 2 | 1799174060 | PASS | 0 | 0 | 70 | fail=0 wallbreaks=12 |
| wallbreak | 3 | 1799278789 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 4 | 1799383518 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 5 | 1799488247 | FAIL | 2 | -1 | 900 | fail= wallbreaks= |
| wallbreak | 6 | 1799592976 | PASS | 0 | 0 | 70 | fail=0 wallbreaks=12 |
| wallbreak | 7 | 1799697705 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 8 | 1799802434 | PASS | 0 | 0 | 68 | fail=0 wallbreaks=12 |
| wallbreak | 9 | 1799907163 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 10 | 1800011892 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 11 | 1800116621 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 12 | 1800221350 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 13 | 1800326079 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 14 | 1800430808 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 15 | 1800535537 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 16 | 1800640266 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 17 | 1800744995 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 18 | 1800849724 | PASS | 0 | 0 | 69 | fail=0 wallbreaks=12 |
| wallbreak | 19 | 1800954453 | PASS | 0 | 0 | 71 | fail=0 wallbreaks=12 |
| wallbreak | 20 | 1801059182 | PASS | 0 | 0 | 71 | fail=0 wallbreaks=12 |
