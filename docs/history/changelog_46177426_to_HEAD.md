# 46177426 → HEAD 提交与文件变更记录

> 自动生成：每个 commit 的改动文件、增删行数。按时间顺序。

总计 **53 个 commit**。

| # | commit | 日期 | 说明 | 文件 | + | − |
|---|---|---|---|---|---|---|
| 1 | `65e7ce69` | 2026-12-01 | game_scene: 动画帧事件纯数据化(闭包 -> op 列表 + 解释器) | 14 | 4897 | 16157 |
| 2 | `7eed37f4` | 2026-12-01 | game_scene: 应用队列命令化 + VFX/投物 update 行为外置 | 15 | 572 | 1624 |
| 3 | `2dc9faf7` | 2026-12-01 | game_scene: VFX draw/draw_sync 行为外置 + 相机命令 op 化修复 | 22 | 459 | 1794 |
| 4 | `5fd2f8bf` | 2026-12-01 | game_scene: 行为 op 修复(mcall/elseif/upvalue 盒) + 动画 upvalue 盒 | 23 | 400 | 393 |
| 5 | `c7837f8e` | 2026-12-01 | game_scene: 动画/行为改为可读源 + 生成物 | 10 | 21850 | 0 |
| 6 | `93020f95` | 2026-12-01 | game_scene: 可读源改成按角色分目录(自动发现), 不再硬编码 TRM | 10 | 72 | 54 |
| 7 | `758e9c23` | 2026-12-01 | game_scene: VFX 也改成可读源 + 生成物 | 11 | 5758 | 19 |
| 8 | `b0b34170` | 2026-12-01 | -- | 121 | 74444 | 0 |
| 9 | `77dd8087` | 2026-12-01 | game_scene: UDP 传输层 + 联机会话 + 双实例回滚联调通过 | 9 | 967 | 5 |
| 10 | `9a81a668` | 2026-12-01 | game_scene: box 赋值端复制 + 快照对象登记表 + HUD 移出仿真 | 16 | 493 | 262 |
| 11 | `06e1fa0b` | 2026-12-01 | game_scene: overdrive 亮度改成跟随 VFX(不绘制, 只更新 brightness) | 8 | 135 | 72 |
| 12 | `7e323653` | 2026-12-01 | game_scene: 联机状态 dump/快照对比工具 + desync 检查改成 snap_hash | 1 | 124 | 9 |
| 13 | `50731f8d` | 2026-12-01 | game_scene: box 复制写进可读源(应用端显式), 去掉编译器隐式规则 | 13 | 762 | 687 |
| 14 | `5352f2df` | 2026-12-01 | game_scene: 互相命中时特效只留一边的问题修复 + desync 检查改快照内容 hash | 7 | 90 | 80 |
| 15 | `842463b9` | 2026-12-01 | game_scene: desync 检查改用快照序列化文本 hash(GC 时计算) | 1 | 35 | 0 |
| 16 | `82151047` | 2026-12-01 | game_scene: 快照窗口可配置 + 开局重置判定 RNG + 表现层隔离随机流 | 2 | 22 | 4 |
| 17 | `230ef3b7` | 2026-12-01 | game_scene: desync 检查收口(GC 时重算最终快照 hash), 记录回滚距离 | 1 | 9 | 4 |
| 18 | `aad03d60` | 2026-12-02 | game_scene: 修复 GC 内存上限导致的每帧全量回收(FPS 下降) | 2 | 24 | 2 |
| 19 | `ffe73e95` | 2026-12-02 | game_scene: 快照窗口缩到 10 帧, 输入历史保留用于回放 | 2 | 11 | 1 |
| 20 | `3087c92f` | 2026-12-02 | game_scene: UDP 输入 ACK + 重传(修复真实网络丢包导致的 desync) | 3 | 78 | 2 |
| 21 | `ddec8922` | 2026-12-02 | game_scene: 一帧内追帧(最多 8 步) + 输入延迟(默认关) | 4 | 32 | 4 |
| 22 | `85836d6e` | 2026-12-02 | game_scene: 输入冗余从 1 份改为 8 份(修复真实网络单包丢失导致的分叉) | 1 | 2 | 1 |
| 23 | `7afb01ad` | 2026-12-02 | game_scene: 加 NETPLAY_NO_CATCHUP 开关(排查本地指令不生效) | 1 | 3 | 0 |
| 24 | `f4c966ef` | 2026-12-02 | game_scene: 协议版本号检查(防止两边构建不一致造成的神秘 desync) | 1 | 6 | 1 |
| 25 | `00a8374c` | 2026-12-02 | game_scene: 加 NETPLAY_ROOTDUMP(每个根对象一行 hash, 用于双机定位分叉) | 1 | 26 | 0 |
| 26 | `1a0fd452` | 2026-12-02 | game_scene: 加 NETPLAY_FPTEST(跨机器浮点一致性自检) | 1 | 12 | 0 |
| 27 | `5e8a6d39` | 2026-12-02 | input_sys: 联机时不再用本地键盘驱动输入状态机(修复本地出不了招) | 1 | 8 | 2 |
| 28 | `da8350b7` | 2026-12-02 | game_scene: 角色特效 RNG 改成固定种子(跨机器一致, 可回放) | 2 | 4 | 4 |
| 29 | `bf416e55` | 2026-12-02 | game_scene: 构建号握手检查(BUILD=4) | 1 | 5 | 2 |
| 30 | `a45712e9` | 2026-12-02 | game_scene: 构建号检查接到 ACK(build 而非 header version) | 1 | 5 | 5 |
| 31 | `3830ea05` | 2026-12-02 | game_scene: 旧构建(ACK 无 build 字段)也报 BUILD MISMATCH | 1 | 4 | 0 |
| 32 | `ee2a47d2` | 2026-12-02 | game_scene: 快照/回滚恢复函数字段(修复投技后状态残留) | 2 | 5 | 1 |
| 33 | `080096c2` | 2026-12-02 | game_scene: 联机时按实际边设置 NETWORK_MATCH_SIDE(修复非 L 侧 hold 指令抖成按下/松开) | 2 | 9 | 1 |
| 34 | `15ab918e` | 2026-12-02 | game_scene: 小键盘 0 关闭游戏; 联机启动时打印控制器分配 | 1 | 9 | 0 |
| 35 | `5eb8069f` | 2026-12-02 | game_scene: kp0 关闭游戏(轮询, 避免覆盖 lurker 的 keypressed) | 1 | 5 | 0 |
| 36 | `2c11cc24` | 2026-12-02 | game_scene: 输入轨迹环形缓冲, kp0 时落盘(排查 hold 指令抖动) | 2 | 30 | 0 |
| 37 | `2e0e30ca` | 2026-12-02 | game_scene: 回滚重算时不再重新采样本地输入(修复按住方向键动作反复切换) | 2 | 12 | 4 |
| 38 | `3df04ede` | 2026-12-02 | game_scene: 回退 state 传输实验, 保留输入历史修复(BUILD 9) | 4 | 64 | 10 |
| 39 | `9a34b9c3` | 2026-12-02 | game_scene: 投技方向日志(NETPLAY_THROWLOG) + BUILD 10 | 3 | 9 | 3 |
| 40 | `a2b39ff4` | 2026-12-02 | game_scene: 投技日志补充 VFX 函数/参数/cache(BUILD 11) | 3 | 12 | 5 |
| 41 | `7e63d9c0` | 2026-12-02 | game_scene: 输入轨迹加 side/local 标记, 重算帧不再重复记录(BUILD 12) | 2 | 7 | 3 |
| 42 | `9cee7ab5` | 2026-12-02 | game_scene: 补上 resimulating 标记(轨迹不记录重算帧) | 1 | 2 | 0 |
| 43 | `bf22b05e` | 2026-12-02 | game_scene: 自检增加 input_sys_state 快照恢复往返检查(19 项) | 1 | 10 | 0 |
| 44 | `b726f68f` | 2026-12-02 | game_scene: 投技日志移到 VFX 赋值之后(能看到真正的命中特效函数) BUILD 13 | 3 | 16 | 16 |
| 45 | `20594cea` | 2026-12-02 | game_scene: 加 NETPLAY_LOCAL_TEST(离线训练快捷启动, 跳过片头/选人) | 2 | 7 | 2 |
| 46 | `f76d1359` | 2026-12-02 | game_scene: 投技位移诊断日志(throw0/throw27) BUILD 14 | 3 | 12 | 4 |
| 47 | `fa27794e` | 2026-12-02 | game_scene: 投技后收击方朝向跟随投技方(地面 4_6Launcher + 空投 j4_6Launcher) | 3 | 8 | 4 |
| 48 | `9a20d268` | 2026-12-02 | game_scene: 加 NETPLAY_ANIMDBG(诊断走/冲刺动画帧卡 0) | 1 | 25 | 0 |
| 49 | `7aa7694b` | 2026-12-02 | game_scene: 动画卡帧诊断只统计帧动画(排除点线性/滑步), 附带 LCT[1] | 1 | 7 | 3 |
| 50 | `1ed2bd54` | 2026-12-02 | game_scene: 动画诊断补充 LCT/LCD/game_speed 字段 | 1 | 13 | 1 |
| 51 | `0b7538fd` | 2026-12-02 | game_scene: 远端输入预测改为 hold-last(GGPO 风格), 不再默认全松开 | 2 | 6 | 1 |
| 52 | `1c859931` | 2026-12-02 | game_scene: 动画卡帧诊断阈值提高到 20 帧(走路动画本身帧时长较长) | 1 | 2 | 1 |
| 53 | `8c2e650a` | 2026-12-02 | docs: 46177426 到 HEAD 的回滚联机改造总览 | 1 | 292 | 0 |

---

## 每个 commit 的改动文件

### `65e7ce69` game_scene: 动画帧事件纯数据化(闭包 -> op 列表 + 解释器)

日期 2026-12-01，14 个文件，+4897 / −16157

- `scenes/game_scene/characters/TRM/_anim.lua` (+818/−9009)
- `scenes/game_scene/_common/_anim.lua` (+512/−4899)
- `tools/netplay/vendor/luaparse.js` (+2743/−0)
- `scenes/game_scene/_common/_projectile.lua` (+109/−1100)
- `scenes/game_scene/characters/TRM/_projectile.lua` (+119/−1038)
- `docs/netplay_rollback_data_audit.md` (+115/−94)
- `scenes/game_scene/netplay/anim.lua` (+197/−0)
- `tools/netplay/compile_animations.js` (+160/−0)
- `scenes/game_scene/netplay/state.lua` (+55/−3)
- `scenes/game_scene/netplay/selftest.lua` (+44/−6)
- `__update_general_use_functions/animator.lua` (+19/−6)
- `draw_general_use_functions.lua` (+4/−1)
- ……另有 2 个文件

### `7eed37f4` game_scene: 应用队列命令化 + VFX/投物 update 行为外置

日期 2026-12-01，15 个文件，+572 / −1624

- `scenes/game_scene/_common/_VFX.lua` (+58/−543)
- `scenes/game_scene/characters/TRM/_projectile.lua` (+10/−377)
- `scenes/game_scene/characters/TRM/_VFX.lua` (+18/−249)
- `scenes/game_scene/_common/_projectile.lua` (+13/−178)
- `scenes/game_scene/_common/common_functions.lua` (+12/−166)
- `tools/netplay/compile_behaviors.js` (+145/−0)
- `scenes/game_scene/netplay/commands.lua` (+132/−0)
- `scenes/game_scene/_common/main_blocks.lua` (+8/−79)
- `tools/netplay/patch_camera_calls.js` (+53/−0)
- `scenes/game_scene/netplay/session.lua` (+50/−1)
- `docs/netplay_rollback_data_audit.md` (+39/−3)
- `scenes/game_scene/netplay/anim.lua` (+24/−2)
- ……另有 3 个文件

### `2dc9faf7` game_scene: VFX draw/draw_sync 行为外置 + 相机命令 op 化修复

日期 2026-12-01，22 个文件，+459 / −1794

- `scenes/game_scene/_common/_VFX.lua` (+111/−1387)
- `scenes/game_scene/characters/TRM/_VFX.lua` (+36/−387)
- `scenes/game_scene/netplay/vfxtest.lua` (+75/−0)
- `tools/netplay/patch_camera_ops.js` (+54/−0)
- `tools/netplay/analyze_draw.js` (+32/−0)
- `tools/netplay/compile_behaviors.js` (+19/−4)
- `scenes/game_scene/netplay/commands.lua` (+15/−5)
- `scenes/game_scene/netplay/anim.lua` (+15/−0)
- `tools/netplay/dump_camera_ops.js` (+11/−0)
- `tools/netplay/fix_camera_key.js` (+11/−0)
- `tools/netplay/fix_setm.js` (+11/−0)
- `main.lua` (+8/−2)
- ……另有 10 个文件

### `5fd2f8bf` game_scene: 行为 op 修复(mcall/elseif/upvalue 盒) + 动画 upvalue 盒

日期 2026-12-01，23 个文件，+400 / −393

- `scenes/game_scene/characters/TRM/_projectile.lua` (+9/−195)
- `tools/netplay/compile_animations.js` (+82/−52)
- `scenes/game_scene/_common/_projectile.lua` (+10/−81)
- `scenes/game_scene/characters/TRM/_anim.lua` (+45/−42)
- `tools/netplay/compile_behaviors.js` (+54/−12)
- `scenes/game_scene/netplay/anim.lua` (+54/−4)
- `scenes/game_scene/netplay/vfxtest.lua` (+20/−1)
- `tools/netplay/dump_smoke.js` (+14/−0)
- `tools/netplay/list_back_vfx.js` (+13/−0)
- `tools/netplay/dump_common_back2.js` (+12/−0)
- `tools/netplay/check_setid.js` (+10/−0)
- `tools/netplay/count_calls.js` (+9/−0)
- ……另有 11 个文件

### `c7837f8e` game_scene: 动画/行为改为可读源 + 生成物

日期 2026-12-01，10 个文件，+21850 / −0

- `scenes/game_scene/_source/anim/char_anim.lua` (+10457/−0)
- `scenes/game_scene/_source/anim/common_anim.lua` (+6457/−0)
- `scenes/game_scene/_source/anim/char_projectile.lua` (+2513/−0)
- `scenes/game_scene/_source/anim/common_projectile.lua` (+2284/−0)
- `tools/netplay/build_game_scene_ops.js` (+73/−0)
- `docs/netplay_rollback_data_audit.md` (+30/−0)
- `scenes/game_scene/_common/_anim.lua` (+9/−0)
- `scenes/game_scene/_common/_projectile.lua` (+9/−0)
- `scenes/game_scene/characters/TRM/_anim.lua` (+9/−0)
- `scenes/game_scene/characters/TRM/_projectile.lua` (+9/−0)

### `93020f95` game_scene: 可读源改成按角色分目录(自动发现), 不再硬编码 TRM

日期 2026-12-01，10 个文件，+72 / −54

- `tools/netplay/build_game_scene_ops.js` (+47/−30)
- `docs/netplay_rollback_data_audit.md` (+9/−4)
- `scenes/game_scene/_common/_anim.lua` (+3/−4)
- `scenes/game_scene/_common/_projectile.lua` (+3/−4)
- `scenes/game_scene/characters/TRM/_anim.lua` (+3/−4)
- `scenes/game_scene/characters/TRM/_projectile.lua` (+3/−4)
- `scenes/game_scene/_source/{anim/common_anim.lua => _common/_anim.lua}` (+1/−1)
- `scenes/game_scene/_source/{anim/common_projectile.lua => _common/_projectile.lua}` (+1/−1)
- `scenes/game_scene/_source/{anim/char_anim.lua => characters/TRM/_anim.lua}` (+1/−1)
- `scenes/game_scene/_source/{anim/char_projectile.lua => characters/TRM/_projectile.lua}` (+1/−1)

### `758e9c23` game_scene: VFX 也改成可读源 + 生成物

日期 2026-12-01，11 个文件，+5758 / −19

- `scenes/game_scene/_source/_common/_VFX.lua` (+4355/−0)
- `scenes/game_scene/_source/characters/TRM/_VFX.lua` (+1376/−0)
- `tools/netplay/find_long_lines.js` (+12/−0)
- `scenes/game_scene/_common/_VFX.lua` (+5/−1)
- `tools/netplay/build_game_scene_ops.js` (+4/−2)
- `scenes/game_scene/_common/_anim.lua` (+0/−4)
- `scenes/game_scene/_common/_projectile.lua` (+0/−4)
- `scenes/game_scene/characters/TRM/_VFX.lua` (+4/−0)
- `scenes/game_scene/characters/TRM/_anim.lua` (+0/−4)
- `scenes/game_scene/characters/TRM/_projectile.lua` (+0/−4)
- `docs/netplay_rollback_data_audit.md` (+2/−0)

### `b0b34170` --

日期 2026-12-01，121 个文件，+74444 / −0

- `tools/_scratch/trm_anim_head.lua` (+10453/−0)
- `tools/_scratch/trm_orig.lua` (+10453/−0)
- `tools/_scratch/anim_head.lua` (+6453/−0)
- `tools/_scratch/head_anim.lua` (+6453/−0)
- `tools/_scratch/V2.lua` (+4351/−0)
- `tools/_scratch/luaparse.js` (+2742/−0)
- `tools/_scratch/VFX_c.lua` (+2590/−0)
- `tools/_scratch/build/_common___VFX.lua` (+2590/−0)
- `tools/_scratch/build/_anim.lua` (+2269/−0)
- `tools/_scratch/TA_c.lua` (+2265/−0)
- `tools/_scratch/build/characters__TRM___anim.lua` (+2265/−0)
- `tools/_scratch/lua-in-js.cjs.js` (+2146/−0)
- ……另有 109 个文件

### `77dd8087` game_scene: UDP 传输层 + 联机会话 + 双实例回滚联调通过

日期 2026-12-01，9 个文件，+967 / −5

- `scenes/game_scene/netplay/udptest.lua` (+250/−0)
- `scenes/game_scene/netplay/net_session.lua` (+226/−0)
- `scenes/game_scene/netplay/transport.lua` (+178/−0)
- `scenes/game_scene/netplay/session.lua` (+144/−3)
- `scenes/game_scene/netplay/protocol.lua` (+88/−0)
- `docs/netplay_rollback_data_audit.md` (+38/−1)
- `scenes/game_scene/netplay/input.lua` (+26/−0)
- `main.lua` (+14/−1)
- `draw_general_use_functions.lua` (+3/−0)

### `9a81a668` game_scene: box 赋值端复制 + 快照对象登记表 + HUD 移出仿真

日期 2026-12-01，16 个文件，+493 / −262

- `scenes/game_scene/_common/_anim.lua` (+133/−133)
- `scenes/game_scene/netplay/session.lua` (+83/−18)
- `scenes/game_scene/_common/_projectile.lua` (+36/−36)
- `scenes/game_scene/netplay/state.lua` (+48/−21)
- `scenes/game_scene/characters/TRM/_projectile.lua` (+28/−28)
- `scenes/game_scene/characters/TRM/_anim.lua` (+23/−23)
- `docs/netplay_rollback_data_audit.md` (+33/−0)
- `tools/netplay/compile_animations.js` (+16/−1)
- `tools/netplay/find_box_assign.js` (+17/−0)
- `tools/netplay/find_data_assign.js` (+17/−0)
- `tools/netplay/find_hurtbox_alias.js` (+16/−0)
- `tools/netplay/compile_behaviors.js` (+12/−0)
- ……另有 4 个文件

### `06e1fa0b` game_scene: overdrive 亮度改成跟随 VFX(不绘制, 只更新 brightness)

日期 2026-12-01，8 个文件，+135 / −72

- `scenes/game_scene/netplay/session.lua` (+41/−14)
- `scenes/game_scene/_common/main_blocks.lua` (+2/−50)
- `scenes/game_scene/_source/_common/_VFX.lua` (+48/−1)
- `scenes/game_scene/netplay/selftest.lua` (+23/−0)
- `scenes/game_scene/_common/_VFX.lua` (+13/−2)
- `scenes/game_scene/_common/_anim.lua` (+3/−3)
- `scenes/game_scene/netplay/net_session.lua` (+3/−2)
- `scenes/game_scene/_source/_common/_anim.lua` (+2/−0)

### `7e323653` game_scene: 联机状态 dump/快照对比工具 + desync 检查改成 snap_hash

日期 2026-12-01，1 个文件，+124 / −9

- `scenes/game_scene/netplay/session.lua` (+124/−9)

### `50731f8d` game_scene: box 复制写进可读源(应用端显式), 去掉编译器隐式规则

日期 2026-12-01，13 个文件，+762 / −687

- `scenes/game_scene/_source/_common/_anim.lua` (+255/−255)
- `scenes/game_scene/_common/_anim.lua` (+169/−169)
- `scenes/game_scene/_source/_common/_projectile.lua` (+63/−63)
- `scenes/game_scene/_source/characters/TRM/_projectile.lua` (+56/−56)
- `scenes/game_scene/_common/_projectile.lua` (+43/−43)
- `scenes/game_scene/_source/characters/TRM/_anim.lua` (+37/−37)
- `scenes/game_scene/characters/TRM/_projectile.lua` (+36/−36)
- `scenes/game_scene/characters/TRM/_anim.lua` (+25/−25)
- `tools/netplay/inline_box_copy.js` (+44/−0)
- `tools/netplay/find_od.js` (+17/−0)
- `tools/netplay/check_hud_writes.js` (+15/−0)
- `tools/netplay/compile_animations.js` (+0/−3)
- ……另有 1 个文件

### `5352f2df` game_scene: 互相命中时特效只留一边的问题修复 + desync 检查改快照内容 hash

日期 2026-12-01，7 个文件，+90 / −80

- `scenes/game_scene/netplay/session.lua` (+52/−8)
- `scenes/game_scene/_common/_VFX.lua` (+2/−36)
- `scenes/game_scene/_source/_common/_VFX.lua` (+1/−35)
- `scenes/game_scene/netplay/vfxtest.lua` (+11/−1)
- `tools/netplay/show_char_refs.js` (+9/−0)
- `tools/netplay/count_char_refs.js` (+8/−0)
- `tools/netplay/count_vfx_clear.js` (+7/−0)

### `842463b9` game_scene: desync 检查改用快照序列化文本 hash(GC 时计算)

日期 2026-12-01，1 个文件，+35 / −0

- `scenes/game_scene/netplay/session.lua` (+35/−0)

### `82151047` game_scene: 快照窗口可配置 + 开局重置判定 RNG + 表现层隔离随机流

日期 2026-12-01，2 个文件，+22 / −4

- `scenes/game_scene/netplay/session.lua` (+13/−3)
- `scenes/game_scene/_common/main_blocks.lua` (+9/−1)

### `230ef3b7` game_scene: desync 检查收口(GC 时重算最终快照 hash), 记录回滚距离

日期 2026-12-01，1 个文件，+9 / −4

- `scenes/game_scene/netplay/session.lua` (+9/−4)

### `aad03d60` game_scene: 修复 GC 内存上限导致的每帧全量回收(FPS 下降)

日期 2026-12-02，2 个文件，+24 / −2

- `scenes/game_scene/netplay/vfxtest.lua` (+22/−1)
- `main.lua` (+2/−1)

### `ffe73e95` game_scene: 快照窗口缩到 10 帧, 输入历史保留用于回放

日期 2026-12-02，2 个文件，+11 / −1

- `scenes/game_scene/netplay/session.lua` (+9/−1)
- `scenes/game_scene/netplay/selftest.lua` (+2/−0)

### `3087c92f` game_scene: UDP 输入 ACK + 重传(修复真实网络丢包导致的 desync)

日期 2026-12-02，3 个文件，+78 / −2

- `scenes/game_scene/netplay/net_session.lua` (+39/−0)
- `scenes/game_scene/netplay/vfxtest.lua` (+29/−0)
- `scenes/game_scene/netplay/protocol.lua` (+10/−2)

### `ddec8922` game_scene: 一帧内追帧(最多 8 步) + 输入延迟(默认关)

日期 2026-12-02，4 个文件，+32 / −4

- `scenes/game_scene/netplay/session.lua` (+18/−2)
- `scenes/game_scene/netplay/input.lua` (+9/−2)
- `scenes/game_scene/netplay/net_session.lua` (+4/−0)
- `scenes/game_scene/netplay/selftest.lua` (+1/−0)

### `85836d6e` game_scene: 输入冗余从 1 份改为 8 份(修复真实网络单包丢失导致的分叉)

日期 2026-12-02，1 个文件，+2 / −1

- `scenes/game_scene/netplay/net_session.lua` (+2/−1)

### `7afb01ad` game_scene: 加 NETPLAY_NO_CATCHUP 开关(排查本地指令不生效)

日期 2026-12-02，1 个文件，+3 / −0

- `scenes/game_scene/netplay/session.lua` (+3/−0)

### `f4c966ef` game_scene: 协议版本号检查(防止两边构建不一致造成的神秘 desync)

日期 2026-12-02，1 个文件，+6 / −1

- `scenes/game_scene/netplay/net_session.lua` (+6/−1)

### `00a8374c` game_scene: 加 NETPLAY_ROOTDUMP(每个根对象一行 hash, 用于双机定位分叉)

日期 2026-12-02，1 个文件，+26 / −0

- `scenes/game_scene/netplay/session.lua` (+26/−0)

### `1a0fd452` game_scene: 加 NETPLAY_FPTEST(跨机器浮点一致性自检)

日期 2026-12-02，1 个文件，+12 / −0

- `main.lua` (+12/−0)

### `5e8a6d39` input_sys: 联机时不再用本地键盘驱动输入状态机(修复本地出不了招)

日期 2026-12-02，1 个文件，+8 / −2

- `__update_general_use_functions/input_sys.lua` (+8/−2)

### `da8350b7` game_scene: 角色特效 RNG 改成固定种子(跨机器一致, 可回放)

日期 2026-12-02，2 个文件，+4 / −4

- `scenes/game_scene/characters/TRM/left.lua` (+2/−2)
- `scenes/game_scene/characters/TRM/right.lua` (+2/−2)

### `bf416e55` game_scene: 构建号握手检查(BUILD=4)

日期 2026-12-02，1 个文件，+5 / −2

- `scenes/game_scene/netplay/protocol.lua` (+5/−2)

### `a45712e9` game_scene: 构建号检查接到 ACK(build 而非 header version)

日期 2026-12-02，1 个文件，+5 / −5

- `scenes/game_scene/netplay/net_session.lua` (+5/−5)

### `3830ea05` game_scene: 旧构建(ACK 无 build 字段)也报 BUILD MISMATCH

日期 2026-12-02，1 个文件，+4 / −0

- `scenes/game_scene/netplay/net_session.lua` (+4/−0)

### `ee2a47d2` game_scene: 快照/回滚恢复函数字段(修复投技后状态残留)

日期 2026-12-02，2 个文件，+5 / −1

- `scenes/game_scene/netplay/state.lua` (+4/−0)
- `scenes/game_scene/netplay/protocol.lua` (+1/−1)

### `080096c2` game_scene: 联机时按实际边设置 NETWORK_MATCH_SIDE(修复非 L 侧 hold 指令抖成按下/松开)

日期 2026-12-02，2 个文件，+9 / −1

- `scenes/game_scene/netplay/session.lua` (+8/−0)
- `scenes/game_scene/netplay/protocol.lua` (+1/−1)

### `15ab918e` game_scene: 小键盘 0 关闭游戏; 联机启动时打印控制器分配

日期 2026-12-02，1 个文件，+9 / −0

- `scenes/game_scene/netplay/session.lua` (+9/−0)

### `5eb8069f` game_scene: kp0 关闭游戏(轮询, 避免覆盖 lurker 的 keypressed)

日期 2026-12-02，1 个文件，+5 / −0

- `main.lua` (+5/−0)

### `2c11cc24` game_scene: 输入轨迹环形缓冲, kp0 时落盘(排查 hold 指令抖动)

日期 2026-12-02，2 个文件，+30 / −0

- `scenes/game_scene/netplay/input.lua` (+27/−0)
- `main.lua` (+3/−0)

### `2e0e30ca` game_scene: 回滚重算时不再重新采样本地输入(修复按住方向键动作反复切换)

日期 2026-12-02，2 个文件，+12 / −4

- `scenes/game_scene/netplay/session.lua` (+11/−3)
- `scenes/game_scene/netplay/protocol.lua` (+1/−1)

### `3df04ede` game_scene: 回退 state 传输实验, 保留输入历史修复(BUILD 9)

日期 2026-12-02，4 个文件，+64 / −10

- `scenes/game_scene/netplay/input.lua` (+24/−0)
- `scenes/game_scene/netplay/net_session.lua` (+18/−4)
- `scenes/game_scene/netplay/protocol.lua` (+16/−6)
- `scenes/game_scene/netplay/session.lua` (+6/−0)

### `9a34b9c3` game_scene: 投技方向日志(NETPLAY_THROWLOG) + BUILD 10

日期 2026-12-02，3 个文件，+9 / −3

- `scenes/game_scene/_source/characters/TRM/_anim.lua` (+6/−0)
- `scenes/game_scene/characters/TRM/_anim.lua` (+2/−2)
- `scenes/game_scene/netplay/protocol.lua` (+1/−1)

### `a2b39ff4` game_scene: 投技日志补充 VFX 函数/参数/cache(BUILD 11)

日期 2026-12-02，3 个文件，+12 / −5

- `scenes/game_scene/_source/characters/TRM/_anim.lua` (+9/−2)
- `scenes/game_scene/characters/TRM/_anim.lua` (+2/−2)
- `scenes/game_scene/netplay/protocol.lua` (+1/−1)

### `7e63d9c0` game_scene: 输入轨迹加 side/local 标记, 重算帧不再重复记录(BUILD 12)

日期 2026-12-02，2 个文件，+7 / −3

- `scenes/game_scene/netplay/input.lua` (+6/−2)
- `scenes/game_scene/netplay/protocol.lua` (+1/−1)

### `9cee7ab5` game_scene: 补上 resimulating 标记(轨迹不记录重算帧)

日期 2026-12-02，1 个文件，+2 / −0

- `scenes/game_scene/netplay/session.lua` (+2/−0)

### `bf22b05e` game_scene: 自检增加 input_sys_state 快照恢复往返检查(19 项)

日期 2026-12-02，1 个文件，+10 / −0

- `scenes/game_scene/netplay/selftest.lua` (+10/−0)

### `b726f68f` game_scene: 投技日志移到 VFX 赋值之后(能看到真正的命中特效函数) BUILD 13

日期 2026-12-02，3 个文件，+16 / −16

- `scenes/game_scene/_source/characters/TRM/_anim.lua` (+13/−13)
- `scenes/game_scene/characters/TRM/_anim.lua` (+2/−2)
- `scenes/game_scene/netplay/protocol.lua` (+1/−1)

### `20594cea` game_scene: 加 NETPLAY_LOCAL_TEST(离线训练快捷启动, 跳过片头/选人)

日期 2026-12-02，2 个文件，+7 / −2

- `main.lua` (+4/−1)
- `scenes/game_scene/netplay/session.lua` (+3/−1)

### `f76d1359` game_scene: 投技位移诊断日志(throw0/throw27) BUILD 14

日期 2026-12-02，3 个文件，+12 / −4

- `scenes/game_scene/_source/characters/TRM/_anim.lua` (+8/−0)
- `scenes/game_scene/characters/TRM/_anim.lua` (+3/−3)
- `scenes/game_scene/netplay/protocol.lua` (+1/−1)

### `fa27794e` game_scene: 投技后收击方朝向跟随投技方(地面 4_6Launcher + 空投 j4_6Launcher)

日期 2026-12-02，3 个文件，+8 / −4

- `scenes/game_scene/characters/TRM/_anim.lua` (+3/−3)
- `scenes/game_scene/_source/characters/TRM/_anim.lua` (+4/−0)
- `scenes/game_scene/netplay/protocol.lua` (+1/−1)

### `9a20d268` game_scene: 加 NETPLAY_ANIMDBG(诊断走/冲刺动画帧卡 0)

日期 2026-12-02，1 个文件，+25 / −0

- `scenes/game_scene/netplay/session.lua` (+25/−0)

### `7aa7694b` game_scene: 动画卡帧诊断只统计帧动画(排除点线性/滑步), 附带 LCT[1]

日期 2026-12-02，1 个文件，+7 / −3

- `scenes/game_scene/netplay/session.lua` (+7/−3)

### `1ed2bd54` game_scene: 动画诊断补充 LCT/LCD/game_speed 字段

日期 2026-12-02，1 个文件，+13 / −1

- `scenes/game_scene/netplay/session.lua` (+13/−1)

### `0b7538fd` game_scene: 远端输入预测改为 hold-last(GGPO 风格), 不再默认全松开

日期 2026-12-02，2 个文件，+6 / −1

- `scenes/game_scene/netplay/net_session.lua` (+5/−0)
- `scenes/game_scene/netplay/protocol.lua` (+1/−1)

### `1c859931` game_scene: 动画卡帧诊断阈值提高到 20 帧(走路动画本身帧时长较长)

日期 2026-12-02，1 个文件，+2 / −1

- `scenes/game_scene/netplay/session.lua` (+2/−1)

### `8c2e650a` docs: 46177426 到 HEAD 的回滚联机改造总览

日期 2026-12-02，1 个文件，+292 / −0

- `docs/netplay_changes_46177426_to_HEAD.md` (+292/−0)

