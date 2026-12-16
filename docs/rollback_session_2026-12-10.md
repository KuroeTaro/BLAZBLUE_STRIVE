# 回滚同步重构记录（2026-12-10）

> 基线提交：`before source switch`（切回人类可读源之前手动提交的那一次）。
> 本文件之后的所有改动都还**没有提交**，读完确认没问题后记得 commit。
> **12-10 上午追加**：飞行道具进判定 hash、真 desync 兜底（停止对局 + 报告）、fuzz 出招改成本作的必杀技输入，以及 fuzz 打出必杀技后暴露的几个 bug（6SP_P 光环随机数没回滚、6SP_K 替身相杀卡死、RC / burst 冲击波朝向只在 draw 里更新）。见第 9 节。
> **12-10 下午追加**：批量测试（`run_batch.ps1`）跑出来的 4 个问题：预测上限按错了帧、5H 准星图集被淡入动画覆盖导致崩溃、准星图集的修改统一收进 `_character_function.lua`（BUILD 20 → 21）、握手 ACK 只回一次导致卡在握手；另加了自动测试的崩溃诊断和握手超时。见第 10 节。

---

## 0. 一句话总结

把"按字段名 / 纯不纯来决定深拷贝还是存引用"的旧快照规则，整个换成了**图快照**（每张可达的可变表按身份浅拷贝、回滚时就地还原）。在这个基础上：

- 修好了 `shot_sys_oroboros_animation_table` 不同步、`["shot_sys_reticle"][8]` 出界的问题；
- 修好了 VFX 位置残留、相机抖动回滚后错位的问题；
- 动画 / VFX / 投物代码切回了人类可读的闭包写法，删掉了整条 op 编译流程；
- 断线重连改成"冻结 → 收到包就恢复 → 回滚修正"，删掉了会互相卡死的增量对齐和全量重同步；
- 新增了一套回滚校验工具和 3 个测试脚本。

---

## 1. 最初的问题和根因

### 1.1 `shot_sys_oroboros_animation_table` 不同步 / `shot_sys_reticle[8]` 出界

旧 `snapshot_obj` 的规则：
- key 以 `_animation` / `_function` / `_SFX` 结尾 → 存引用
- 纯表（无函数 / 无元表 / 深度 ≤ 6）→ 深拷贝
- 其他 → 存引用

这两张"动画槽位表"名字是 `*_animation_table`，不匹配 behavior 规则，于是**纯不纯会随内容变化**：

- 准星的动画捕获了 `obj_char` 和 `move_SFX_table` → 永远不纯 → **存引用**。快照和活对象共用同一张表，之后状态机原地换槽位（如 `[2] = locked`），快照也跟着变。回滚后计数器、图集、`[8]` 都回到旧值，槽位里却装着"未来"的动画 → `f_8` 继续推进把 `[8]` 写到 locking 图集没有的帧号 → `frames[quad_name]` 为 nil → 崩溃。
- oroboros 的槽位表时纯时不纯（`chain_ease_out` 嵌套超过深度 6，`[6]` 开枪动画捕获闭包且从不清空）。深拷贝时快照里的子表换了身份，op 里 `{"v",obj}` 捕获的还是旧身份；恢复走 `common_table_deepcopy` 分支时动画开始写孤儿副本。
- 另外 `shot_sys_oroboros_front/mid/back` 会被整表替换（ease_out 结束时、wallbreak 初始化时），回滚到替换之前时，恢复写进新表，动画还在写旧表。

这些字段都在 `NETWORK_HASH_IGNORE` 里，所以 hashcheck 一直发现不了。

### 1.2 后来测出来的其他问题

| 问题 | 根因 |
|---|---|
| VFX 停在原地 / 位置错 | 约 20 种 VFX 的 `draw_sync` 只在**第一次绘制**时读角色位置然后把自己换成空函数。回滚重算 / 追帧时生成帧没有被画，等画的时候角色已经走远 |
| 第 92 帧相机 `3d_pos_x` 不一致 | 相机抖动由全局 `anim_stage_point_linear_game_scene_camera_shake_x/y` 指向"当前在播哪段动画"，这些全局不在根集里，回滚后对象的进度属于旧动画、全局却指着新动画 |
| 联机第 54 帧 hash 不一致 | 断线冻结时两边停在同一帧，那一帧含有对对方输入的预测，hash 必然不同 → 每次断线都被误判成状态不一致 |
| 第 0 帧重同步卡死 | 两边帧号相同、都认为自己落后，同时请求全量；第 0 帧快照已被 GC，`network_hash_u32(0)` 返回 nil，无限循环 |
| 断线 HUD 过渡期间可能回滚超窗 | pending_freeze 期间还在推进，但没有 9 帧预测上限 |
| 种子不生效 | 实际在用的 `fuzz_rand` 初始值写死，`NETWORK_UDP_FUZZ_SEED` 只传给了没人调用的 `input_fuzz_bits` |
| fuzz 测试到帧数不退出 | 退出判断被嵌在 `if DEV_enabled() then` 里，没开诊断开关就不执行 |

---

## 2. 图快照（新的同步方式）

代码在 `__UNILIB/match/state/main.lua` 的"图快照"一节，世界快照入口是 `__UNILIB/match/main.lua` 的 `network_snapshot_world` / `network_restore_world`。

### 2.1 规则只有一条

从根对象出发，**每张能走到的可变表各存一份浅拷贝，以表本身为键**（`index[表] = 副本`）。恢复时把每张表就地还原成副本的内容。

```lua
-- 快照
index[char] = {x = 1, velocity = V}   -- 存的是 V 这个引用
index[V]    = {0, 0}                  -- V 自己也有一份

-- 之后 update 无论怎么改:
char.x = 5            -- 改活表, 副本不受影响
V[1] = 3              -- 改活表, 副本不受影响
char.velocity = {9,9} -- 换成新表 W, 副本里记的仍是 V

-- 回滚: char.x = 1, char.velocity = V, V = {0,0}; W 变成垃圾
```

副本永远不会挂到活对象上，回滚是"把内容抄回活表"，所以同一份快照可以反复用。"谁指向谁"和"每张表里是什么"一起回到那一帧，闭包捕获的对象、槽位里装的是哪个动画天然一致，不再需要逐字段写规则。

### 2.2 不进图的东西（只按引用保存，不还原内容）

- **冻结表**：动画表在 `init_character_anim_with/without`、`init_stage_anim_with/without` 时自动冻结（`network_wrap_anim_freeze`）。动画播放进度存在对象的 `prop_f` 上，动画表本身只读。
- **不透明表**：`_G`、`UNILIB`、`UNILIB._global` 及其 MATCH/SIMULATION/NETWORK、`UNILIB`、`package.loaded`（`STATE.mark_opaque`）。
- 有元表的表。
- behavior key：`audio` / `sprite_batch` / `state_machine` / `texture` / `*_SFX` / `*_animation` / `*_function`。
- `NETWORK_GRAPH_OPAQUE_KEYS` 里登记的 key（目前为空）。

### 2.3 必须遵守的约束

1. **冻结后的动画表不能再改。**
2. **闭包（动画帧 / VFX / 投物 update）里不要给外层 `local` 重新赋值**：upvalue 不在任何表里，不会被回滚。需要可变状态就放在对象（表）上。
   目前 TRM 的 `6K/6S/fS` 里 `hit_side_velocity_cache` 只在 `res[0]` 钳位、后续帧只读，回滚结果一样，不用改。
3. **会被回滚的可变状态必须能从根对象走到**，或者登记成根标量。
4. **application_table 里放闭包**（12-16 起改回 7fdca65 的写法，删除了 `simulation/commands.lua`）：图快照只遍历表的字段，**不遍历闭包的 upvalue**。所以闭包只能捕获从根可达的对象（角色 / 飞行道具 / `obj_camera` / `obj_wallstick` 等）、不可变的值（数字 / 字符串）和冻结的动画表；要读的动画在执行时从对象上取。闭包要在同一帧的 `update_game_scene_application_table` 里执行掉，不要长期留在表里。函数值在回滚校验 / hash 里只按"是函数"计，不比较身份。

### 2.4 根集

`network_build_roots`：
- 根对象：两侧角色、所有 `obj_stage_game_scene_*`、`ROUND_TIMER`、`WIN_MARK`、`MATCH_POINT`、`INPUT_SYS_CURRENT_COMMAND`、`INPUT_SYS_CURRENT_COMMAND_STATE`。
- 根标量：`SCENE_TIMER`、`obj_stage_game_scene_mid_collision_anchor`，以及**新增的 28 个动画指针全局**（所有 `anim_stage_*` / `anim_state_*` / `anim_char_*`，按名字排序）。这些全局只回滚"指向哪张表"，表本身冻结按引用保存。
- 投物 / VFX 容器就是角色身上普通的可达表，不再单独快照；恢复快照后预测帧里生成的 VFX / 投物自然消失。

快照体量：一般局面 176 张表 / 1366 字段；有碎墙物件时 181 / 1433。

### 2.5 判定 hash

- `network_snapshot_world` 在抓快照那一刻按 `STATE.hash_obj` 算好每个根的 hash（存在 `world.objs_hash`），`network_hash_snapshot` 只读这个值。
- 以前每帧算两遍（`network_hash_world` 一次、抓快照一次），现在 `network_step` / `network_resim_frames` 都是先抓快照，再从快照算一次 hash。
- 根标量里只有数字参与 hash，动画指针全局不影响 hash 值。
- **投物已经进了判定 hash**（上午追加，见 9.1）。`NETWORK_CONTAINER_KEYS`（投物 + VFX 容器）在 `hash_obj` 里仍被排除，投物由 `network_hash_projectiles()` 单独按固定顺序计算。VFX 不进 hash。

---

## 3. 改动清单（按文件）

### 3.1 `__UNILIB/match/state/main.lua`
- 新增：`freeze` / `is_frozen` / `mark_opaque` / `graph_capture` / `graph_restore` / `graph_materialize`（12-16 挪到 `dev/diagnostics.lua`）/ `graph_count` / `graph_profile`，以及校验用的 `graph_digest_roots` / `graph_digest_diff`。
- 删除：`snapshot_obj`、`restore_obj`、`restore_pure_table`、`restore_pure_in_place`、`key_is_ref_list`、`assert_no_shared_data`。
- 保留：`key_is_container`、`key_is_behavior`、`table_is_pure`、各 `hash_*`。

### 3.2 `__UNILIB/match/main.lua`
- `network_snapshot_world(frame, hash_only)` / `network_restore_world` 改为只走图快照；根对象本身也按身份还原。
- 删除 legacy 快照相关：`network_snapshot_projectiles` / `restore_projectiles` / `snapshot_vfx` / `restore_vfx` / `stamp_vfx`（`__frame`）/ `remove_vfx_after` / `audit_world` / `snapshot_is_graph`，以及 `M` 表里指向不存在函数的 `update` / `poll`。
- 新增 `network_wrap_anim_freeze`：包装 4 个 `init_*_anim_*` 函数，自动冻结动画表。
- 新增 `network_sync_vfx_spawn`：每个仿真帧（含回滚重算）结束时对所有 VFX 调一次 `draw_sync`，让"首次绘制时锁定位置"的 VFX 锁在生成帧。全部 73 个 `draw_sync` 只做位置计算。可用 `NETWORK_VFX_SIM_SYNC=0` 关闭做对照。
- `network_build_roots`：动画指针全局加入根标量（见 2.4）。
- 新增 `network_verify_rollback` / `network_verify_summary`（见第 5 节）。
- fuzz 到 `fuzz_frames` 的退出判断移出 `DEV_enabled()`；退出前打印 `[fuzz] rollbacks= fail= desync= maxdist=`，有回滚失败或 desync 时退出码 1。fuzz 模式进入超时断连时打印 `[fuzz] link timeout` 并以退出码 2 退出。（**这条改完后还没跑过**）
- 断线重连见第 4 节。

### 3.3 `__UNILIB/_global.lua`
- 新增：`NETWORK_OPTIONS.verify_rollback`（`NETWORK_VERIFY_ROLLBACK`）、`NETWORK_OPTIONS.vfx_sim_sync`（`NETWORK_VFX_SIM_SYNC`）、`NETWORK_GRAPH_OPAQUE_KEYS`、`NETWORK_VERIFY_IGNORE`（`basic_prop_cache`）、`NETWORK_VERIFY_CONTAINER_IGNORE`（投物/VFX 的 `[1][2]`）、`NETWORK_VERIFY_PRESYNC`（两侧 `logic_graphic_pos_sync`）、`NETWORK_VERIFY_TRACE_KEYS`、`G.NETWORK.root_ref_scalars`。
- `NETWORK_CONTAINER_KEYS` 改为由 `NETWORK_PROJECTILE_TABLES` + `NETWORK_VFX_TABLES` 自动生成。
- 删除：`snapshot_mode`、`NETWORK_REF_LIST_KEYS`、`G.NETWORK.initial_snapshot`。

### 3.4 `__UNILIB/match/network/session.lua` / `protocol.lua`
- 删除所有 RESYNC 包处理（类型 9–14：RESYNC_REQ / RESYNC_INPUT / RESYNC_ACK / SNAP_CHUNK / RESYNC_RESET_REQ / RESYNC_RESET）及其编解码函数，以及因此没人用的 `u16` / `r16`。编号 9–14 留空，新类型从 15 开始。
- 删除 `S.new` 里重复定义的 `fuzz_rand` 和重复的 fuzz 初始化。
- **`protocol.BUILD` 17 → 18**（上午又升到 19、20，见第 9 节；下午升到 21，见 10.3），两台机器都要用新代码。

### 3.5 `__UNILIB/match/simulation/`
- 删除 `anim.lua`（op 解释器），`simulation/main.lua` 不再导出 `anim`。
- `input.lua`：`fuzz_rand` 的初始值加上 `NETWORK_UDP_FUZZ_SEED`（`seed*7919`），种子为 0 时和原来一样。
- `events.lua`：只改了注释（VFX 不再靠 `__frame` 删除）。

### 3.6 `__UNILIB/dev/`
- `test/rollbacktest.lua`（新增）：本地回滚校验，见第 5 节。
- `dev/main.lua`、`dev/mode.lua`：注册 `NETWORK_ROLLBACK_TEST`（GAME_MODE 5）。
- `test/selftest.lua`：往返测试改用 `graph_capture` / `graph_restore`；删掉 `audit_world` 输出。
- `diagnostics.lua`：删掉读 `world.proj` 的部分（投物现在在根对象的快照里）。
- `options.lua`：删掉 `assert_shared`。

### 3.7 项目根 / 游戏代码
- `main.lua`：`NETWORK_ROLLBACK_TEST_MODE` 时跳过 `update_input()`（和 selftest / vfxtest 同样的处理），否则离线模式会在仿真外推进 `INPUT_SYS_CURRENT_COMMAND_STATE`。
- `__update_general_use_functions/animator.lua`：`character_animator` / `stage_animator` 直接调用帧函数，去掉 op 分支。

---

## 4. 断线重连（新流程）

```
connected --1s 无包--> reconnecting(冻结, 只收包)
          --重新收到包--> connected(下一帧恢复推进)
          --7s 仍未恢复--> timeout
```

> 2026-12-12 更新：联机状态 HUD 改成常驻文字后，去掉了 `pending_freeze` / `pending_resume` 和 `network_hud_log_is_animating`（原来用来等提示图淡入/淡出播完再冻结/恢复）。断线下一帧直接冻结，恢复下一帧直接推进。

- 新增 `network_step_capped()`：领先对方最远输入超过 `PREDICT_MAX = 9` 帧就停住等包。正常推进时用它，保证任何迟到输入要回滚到的帧都在快照窗口里。
- 恢复时**不做状态对齐**：冗余发送 / 重传补齐缺的输入，恢复推进后 `network_step` 照常回滚修正，和平时网络抖动的处理完全一样。
- 删除：增量对齐（`resync_send_req` / `on_req` / `on_input` / `on_ack` / `pump_serve` / `network_hash_u32` / `"resyncing"` 状态）、全量重同步（`requesting_full` / `serving_full` / `replaying_full` 三个状态、`resync_send_reset_req` / `on_reset_req` / `on_reset`、`network_link_is_resyncing`、`RESYNC_FULL_BATCH`、`initial_snapshot`、`network_step` 里的 replaying 特判）。
- 真 desync 的处理见 9.2：确认后停止对局并写报告，**不做修复**（状态里有闭包，没法序列化发给对方；从第 0 帧重放的方案决定不做）。

---

## 5. 动画 / VFX / 投物切回人类可读源

- 旧 `diff` 确认：`_source` 编译出来的结果和实际运行的生成物之间，去掉函数名差异（`simulation_game_scene_*` vs `UNILIB.match.simulation.*`）和文件头注释之后，差异为 0。
- 6 个 `_source` 文件已原地替换掉生成物（加载路径不变），`scenes/game_scene/_source/` 目录已删除。
- 搬过来时去掉了顶部"人类可读源"说明，并把 7 处 `table.insert(...["camera_active_application_table"], function() ... end)` 改成 `UNILIB.match.simulation.commands.cmd_camera(source, with_enclose)`，和原来编译后的行为一致。`TRM/_anim.lua` 里有 1 处找不到 source 的保持原样（`cmd_execute` 本来就支持直接执行函数）。
- 以后改动画直接改 `scenes/game_scene/**/_anim.lua` 等文件即可，**不用再跑 `build_game_scene_ops.js`**（编译脚本还在 `tools/simulation/` 里，但已经没用了）。
- 换回闭包后 LuaJIT 直接执行，开着回滚校验时 update 从中位数约 55ms 降到基本 ≤16ms。

---

## 6. 删除的旧函数（20 个，零引用）

`draw_sector`、左右各 4 个 `state_gate_*_common_ground_to_dash_move_PP/NH`、`*_common_air_to_dash_move_PP`、`*_common_air_to_normal_move`、`common_game_scene_projectile_hit_function`、`unload_game_scene_all`、`unload_placeholder_scene_all`、`update_game_scene_match_animation_ease_in/out`、`update_game_scene_round_black_solid_ease_out`、`update_game_scene_round_annoucer_ease_out`、`game_scene_replay_match_update`、`get_global_val_num`、`test_input_sys_hold`、`load_input_sys_cache_negative_edge_recache`。

---

## 7. 回滚校验和测试脚本

### 7.1 回滚校验（`NETWORK_VERIFY_ROLLBACK=k`，只在 DEV_MODE 生效）
每帧跑完后回滚 k 帧再用同样输入重算回来，比较前后**全部状态**（包括不进判定 hash 的视觉字段），定位到 `根.key.子key`，投物 / VFX 列表再展开到 `根.key.i.字段`。
- 比较前先跑 `NETWORK_VERIFY_PRESYNC` 里的函数（逻辑 → 绘制坐标），避免"上一次绘制"不同造成误报。
- 递归中遇到别的根对象只比身份。
- 冻结表（动画）比较结构签名；函数一律视为相同，所以**抓不到"闭包写错了表"这类问题**（现在的写法下这类问题也不会出现）。
- 结束时 `network_verify_summary` 打印汇总、每个不一致字段的次数和首次帧，以及 `NETWORK_VERIFY_TRACE_KEYS` 的状态覆盖统计。
- 开着校验比实时慢一些，是正常的。

### 7.2 测试脚本（都在 `tools/_rbtest/`）

pwsh 里设环境变量用 `$env:NAME = 值`（不是 `%env:`）。

| 脚本 | 内容 | 日志 | 可调参数 |
|---|---|---|---|
| `run_local.bat` | 单进程本地回滚校验，双方 fuzz 输入，3600 帧 | `local.log` | `FRAMES` `DEPTH`(默认 3) `SEED` `REFILL`(默认 120) |
| `run_wallbreak.bat` | 同上，每 N 帧强制碎一次墙（左右轮流） | `wallbreak.log` | `FRAMES` `DEPTH`(默认 6) `SEED` `WB_EVERY`(默认 300) `REFILL`(默认 120) |
| `run_net.bat` | 本机 L/R 两个进程走 UDP，40ms 延迟，第 12 秒两边同时断 3 秒 | `net_L.log` `net_R.log` | `FRAMES` `SEED` `LATENCY` `DROP_AFTER` `DROP_MS` `LOSS` `DESYNC_AT` |

每个脚本结束后写 `done.txt`（本地脚本里是退出码：0 通过 / 1 有不一致 / 2 运行时错误）。每次运行会覆盖同名日志。

**批量多开**（12-10 上午追加，pwsh 脚本）：

| 脚本 | 内容 |
|---|---|
| `run_batch.ps1` | 每种测试跑 N 次（默认 local / wallbreak / net 各 10 次），种子由系统时间派生、整批不重复，同时最多 `-Parallel` 个（默认 3，联机一组算 1 个）。结果在 `tools/_rbtest/runs/<时间>/`：每次测试的 `*.out.log` / `*.err.log`、`manifest.csv`（类型 / 种子 / 退出码 / 用时）、`batch.json`（参数）。跑完自动调用分析脚本 |
| `analyze_batch.ps1` | 读一批结果，识别 Lua 错误（带 `[diag]` 准星 / 状态诊断）、回滚不一致、DESYNC、回滚失败 / 超窗（带位置和回滚距离）、联机超时、握手未完成 / 握手超时、卡住、异常退出等，按问题归类，记录位置（文件:行 / 字段路径 / 帧）、种子、测试类型和复现命令。输出 `report.md`、`issues.csv`，并把 desync 报告复制到 `reports/` |

```powershell
.\tools\_rbtest\run_batch.ps1                                  # 默认
.\tools\_rbtest\run_batch.ps1 -Count 5 -Parallel 4 -Types local,wallbreak
.\tools\_rbtest\run_batch.ps1 -BaseSeed 1765334400            # 重跑同一批
.\tools\_rbtest\analyze_batch.ps1 -RunDir .\tools\_rbtest\runs\<时间>   # 单独重新分析
```
其他参数：`-Frames`、`-NetFrames`、`-NetLoss`（默认 0.02）、`-NetLatency`、`-Refill`、`-TimeoutSec`（默认 900，超时强制结束并记为卡住）、`-BasePort`、`-NoAnalyze`。
每组联机的统计里有 `reconnect=`（"1s 无包"次数）。批量多开时 CPU 被抢，联机每组会有几十次重连，强度比单跑高；想看正常网络下的表现可以用 `-Parallel 1` 或 `-Types net -Parallel 2`。
自动测试的退出码：0 通过 / 1 不一致或 desync / 2 运行时错误（本地脚本）/ **3 Lua 崩溃**（自定义错误处理，不再停在 LOVE 错误画面）/ **4 握手 20 秒未完成**（只在 fuzz 模式）。
联机 desync 报告文件名现在带 session（`desync_<帧>_<侧>_s<session>.txt`），多组联机同时跑不会互相覆盖。

相关环境变量：`DEV_MODE=1`、`NETWORK_ROLLBACK_TEST=1`、`NETWORK_VERIFY_ROLLBACK`、`NETWORK_UDP_FUZZ_FRAMES`、`NETWORK_UDP_FUZZ_SEED`、`NETWORK_WALLBREAK_EVERY`、`NETWORK_VFX_SIM_SYNC`、`NETWORK_UDP_DROP_AFTER`、`NETWORK_UDP_DROP_MS`、`NETWORK_DESYNC_INJECT`、`NETWORK_REFILL_EVERY`。

pwsh 里设过的环境变量会一直留在这个窗口里，测完记得清掉，例如 `Remove-Item Env:DESYNC_AT, Env:DROP_AFTER`。

### 7.3 最终测试结果

| 测试 | 结果 |
|---|---|
| 本地回滚 seed=0，3600 帧，深度 3 | 0 处不一致，exit=0 |
| 本地回滚 seed=2，3600 帧，深度 3 | 0 处不一致，exit=0 |
| 本地回滚 + 碎墙 12 次（左右各 6），深度 6，seed=2 | 0 处不一致，exit=0 |
| 联机断线 3 秒后恢复 | L 帧 687 / R 帧 694 恢复，之后约 16000 帧 `desync=0` `fail=0`，最大回滚距离 9/10 |
| 联机 + 飞行道具 hash + 丢包（上午） | 2400 帧自动退出，断线后在帧 690/692 恢复，回滚 514/515 次，`desync=0` `fail=0` |
| 联机 desync 注入（帧 300，上午） | 两边都在帧 900 确认 `DESYNC f=300`，hash 正好互换，各自写出 `desync_300_L/R.txt`，退出码 1 |
| 本地回滚 + 必杀技 + 资源加满，seed=0（上午，修完后） | 0 处不一致，exit=0；覆盖到全部 4SP/6SP、4SP_S 派生、UA、OD、RC 各色、burst |
| 碎墙 12 次 + 必杀技 + 资源加满，深度 6（上午，修完后） | 0 处不一致，exit=0 |
| 联机 + 必杀技（上午） | 断线后在帧 690/683 恢复，2400 帧自动退出，回滚 321/446 次，`desync=0` `fail=0` |

| 批量（下午，4 处修复全部完成后） | local / wallbreak / net 各 20 次，全部通过 |

两侧 5H 准星（ease_in / locking / locked / unlocking / shot / ease_out）、oroboros 各状态、OD、击倒起身、防御都覆盖到了。

---

## 8. 还没做 / 需要注意的

- [x] ~~fuzz 到帧数自动退出~~：已确认正常。
- [x] ~~投物不在判定 hash 里~~：已完成（9.1）。
- [x] ~~没有真 desync 的兜底~~：已完成停止对局 + 报告（9.2），不做修复。
- [x] ~~fuzz 必杀技输入改完还没跑过~~：已验证（9.3）。
- [ ] 现在没有任何飞行道具会真正触发相杀（只有 6SP_K 替身 `clash_type ≠ 0`，但它没有 hitbox）。要让某个攻击型飞行道具能打掉替身，需要给它设非 0 的 `projectile_clash_type`（9.5）。
- [ ] 其他飞行道具 / VFX 如果有"只在 draw 里更新、但参与判定"的字段，同样会出问题（9.6）；新写飞行道具时注意 `[5]` 等判定字段要在 update 里写。
- [ ] desync 通知包（`DESYNC = 15`）这条路径还没被测到：测试里两边是同一帧各自确认的。
- [x] ~~desync 时 HUD 显示的是"已断连"图~~：联机状态 HUD 改成思源黑体（Noto Sans SC）文字绘制（2026-12-12），desync 单独显示"同步错误"，美术资产 `HUD_log.*` 已删除。
- [ ] HUD / 播报 / UI（`obj_HUD_` / `obj_UI_` / `obj_annoucer_`）不参与回滚：预测错的那几帧触发的播报不会被撤回。
- [ ] 没有用的 local 函数（先不动）：`main_blocks.lua` 里 8 个 `update_game_scene_*_ease_in/out_offline/online`，`input.lua` 里的 `input_fuzz_bits`。
- [ ] 做好了但没接上的 16 个功能（保留）：`_common/_anim.lua` 11 个受击 / 防御动画，`_common/_VFX.lua` 4 个 VFX，`collision.lua` 的 `collision_projectile_clash_test`。
- [ ] tools 和根目录杂项、已经没用的编译脚本（`build_game_scene_ops.js` 等）、`tools/_rbtest/` 里的 `_luatool.py` / `gen.diff` / `run_rb.bat` / 旧日志：先不动。
- [ ] `tools/simulation/syntax_check.js` 不检查 `__UNILIB`。
- [ ] 准星图集只在 `_character_function.lua` 里切换（10.3）；以后加新的 shot_sys 动画也要遵守：动画只推进 `[8]` / `[4]`，换图集用 `character_function_game_scene_TRM_shot_sys_reticle_set_sprite_sheet`。`left/right.lua` 第 281 行创建角色时的初始值仍是直接赋值。
- [ ] 准星图集改动后，`init_without` 加载和 hitstop 中切换时新图集会提前一帧出现（从第 0 帧开始），手动训练模式里还可以再看一下 5H / 4SP_S 的锁定、射击、收回。
- [ ] 崩溃诊断 `[diag]` 只打印准星和角色状态，别的系统崩溃时需要按需扩充 `dev/mode.lua` 的 `test_reticle_line`。
- [ ] 加新角色时确认遵守 2.3 的约束，跑一遍 `run_local.bat` 和 `run_wallbreak.bat`。

---

## 9. 12-10 上午追加

### 9.1 飞行道具进判定 hash（BUILD 18 → 19）
- `match/main.lua` 新增 `network_hash_projectiles()`，在 `network_snapshot_world` 里算好存到 `world.proj_hash`，`network_hash_snapshot` 把它混进世界 hash。
- 顺序固定：L → R，`NETWORK_PROJECTILE_TABLES` 的三张表，列表下标。每张列表的长度也混进去（多一个 / 少一个都能发现），每个元素带表和下标的盐值（互换位置也能发现）。
- 每个飞行道具用 `hash_obj`，规则和角色一样：只看纯数据字段，数字键只看 `[5][6][8]`（`[1][2]` 是 draw 写的屏幕坐标）。飞行道具 draw 也写 `[5]`，但 update 每帧写同样的值，回滚校验和联机测试都确认一致。
- 测试：开丢包跑 2400 帧，两边 `desync=0`，说明飞行道具里没有只靠 fx 随机决定的字段。

### 9.2 真 desync 兜底：停止对局 + 报告（BUILD 19 → 20）
流程：复核确认（分叉帧过了快照窗口后再等 600 帧仍不同）→ 写报告 → 通知对方 → 停止对局 → 走现有的断连提示和超时离场（DEV 进占位场景，正式版停在提示）。fuzz 模式直接以退出码 1 退出。

- `network_desync_abort(f, local_hash, remote_hash, source)`：`link.state = "timeout"`、`link.reason = "desync"`。停住后每 0.25 秒给对方重发一次 DESYNC 包，防止丢包。普通超时现在标记 `link.reason = "timeout"`。
- `network_write_desync_report`：写到存档目录 `%APPDATA%\LOVE\BLAZBLUE_STRIVE\desync_<帧>_<L|R>.txt`，内容：
  - 分叉帧之前约 10 次（每 60 帧一次）的 hash 明细：每个根对象一行、飞行道具一行、各数字标量一行（12-16 起随机流不再进 hash，见 11.2）；
  - 双方已确认的输入日志（`帧 L R`），可以用来离线复现。

  两边的报告逐行对比，**第一行不同的根对象就是最先分叉的地方**：
  ```powershell
  cd "$env:APPDATA\LOVE\BLAZBLUE_STRIVE"
  Compare-Object (Get-Content desync_300_L.txt) (Get-Content desync_300_R.txt) | Select-Object -First 20
  ```
- `network_record_hash_detail`：每 60 帧记录一份明细，和 `snap_hash` 一起被回收。
- 删掉了从来没被调用过的 `net.on_hash`（session 收到 HASH 包只会放进 `pending_hash`）。
- `protocol.lua` 新增 `DESYNC = 15`（`frame u32`），`session.lua` 收到后调用 `on_desync`，对方随之停下。
- 测试用注入：`NETWORK_DESYNC_INJECT=帧号`（只在 DEV_MODE 生效），只在 L 侧这一帧扣 1 点血，原始推进和回滚重算都会执行，是确定的分叉。`run_net.bat` 用 `DESYNC_AT` 传入：
  ```powershell
  $env:DESYNC_AT = 300; $env:DROP_AFTER = 999; .\tools\_rbtest\run_net.bat
  ```

### 9.3 fuzz 出招改成本作的必杀技输入（未测）
原来的 fuzz 招式表里只有搓招（236P / 214P / 623P / 22P 等），而本作的必杀技是 **按住 SP + 方向（4/1 或 6）+ 按下 P/S/K**（`state_gate_*_common_ground_to_special_move`），所以 fuzz 从来没出过必杀技。

`match/simulation/input.lua` 的 `FUZZ_PATTERNS`：
- 删掉 8 个搓招模式。
- 新增 `4SP_P/S/K`、`6SP_P/S/K`：先单按 SP 两帧，再按住 SP 同时按攻击键（保证攻击键是按下沿）。
- 新增 `4SP_S_4S`、`4SP_S_H` 两个派生尝试，以及 `4SP_P_6SP_K`（必杀技互相取消）。派生时机靠多次随机覆盖，不保证每次都成功。
- 每个模式在"招式袋"里出现的概率相同，所以必杀技大约占一半出招。
- UA 需要热量满（`heat_gauge[1] >= heat_gauge[2]`），OD 需要 OD 槽满并在被打 / 防御状态下按 burst。本地测试用 9.4 的资源加满来覆盖；联机测试没有加满，能不能出现看这局资源。
- 已验证：两边都打出了 `4SP_P/S/K`、`6SP_P/S/K`、`4SP_S_4S`、`4SP_S_H`，准星的 `at_the_steady_*` 全套也第一次覆盖到。

### 9.4 本地测试的辅助改动
- **资源加满**：`rollbacktest.lua` 新增 `NETWORK_REFILL_EVERY`（脚本参数 `REFILL`，默认 120），每 N 帧把双方热量和 OD 槽加满（OD 发动中不加）。在仿真帧内部按帧号执行，回滚重算结果一致。`$env:REFILL = 0` 关闭。
- **退出码**：上次把 fuzz 自动退出移出 `DEV_enabled()` 后，它在本地回滚测试里先 `quit(0)`，把 rollbacktest 的 `FAIL` 退出码盖掉了（日志写 FAIL、`done.txt` 却是 0）。现在 `NETWORK_ROLLBACK_TEST_MODE` 下跳过这一步。

### 9.5 6SP_K 替身相杀（游戏逻辑 bug，不是回滚问题）
- **现象**：两个 6SP_K 替身被命中后不消失，一直发出命中那一下的音效。
- **原因**：替身 `projectile_clash_type = -1`。两个替身重叠时双方调用 `projectile_clashed_function`，它把 hurt 动画从头播、播音效，但**没有关掉相杀判定**。下一帧还重叠，又相杀一次，hurt 动画永远播不完，`life` 永远到不了 0。
- **改法 1**（`TRM/_projectile.lua`）：`projectile_clashed_function` 里加上 `projectile_clash_type = 0`、`projectile_clash_box_table = {}`、`projectile_active = false`，相杀只触发一次。
- **改法 2**（`_common/common_functions.lua` 的 `common_update_game_scene_projetile_clash`，按你的要求）：相杀的触发条件从"双方 clash_box 重叠"改成"**一方激活中的 hitbox 命中另一方的 clash_box**"（任一方向成立即可），新增局部函数 `common_game_scene_projectile_hitbox_touch_clash_box`。谁消失的规则不变。
- 按现在的数据，改法 2 之后不会再有任何相杀发生（见第 8 节）。

### 9.6 6SP_P 诅咒光环随机数没回滚
- 光环粒子出生位置 / `noise_offset` 用的 `config_game_scene_*["6SP_P_arua_RNG"]`（以及 `5UA_100_heat_follow_arua_RNG`）是 `love.math.newRandomGenerator` 建的 **userdata**。快照代码读的是 `rng.s`，对 userdata 永远是 nil，等于从来没回滚过。回滚后粒子长在别的位置，而这些粒子固定在世界坐标，看起来像残留。
- `network_snapshot_side_rng` / `network_restore_side_rng` 改用 `getState()` / `setState()`。这两个随机数只影响 VFX，明确不进判定 hash（以前实际也没贡献过值，hash 不变，不用升 BUILD）。
- 光环 draw 里复用的 `corner_point` / `area_origin` / `area_size` 加进了 `NETWORK_VERIFY_CONTAINER_IGNORE`（只在绘制时写）。

### 9.7 RC / burst 冲击波的朝向只在 draw 里更新
- RC 冲击波（红 / 蓝 / 紫 / 黄）和 burst 冲击波这 5 种飞行道具，朝向 `[5]` 只在 draw 里跟随释放方。但 `[5]` 参与碰撞（`collision_box_to_real_world_box` 用 `box[1]*obj[5]` 换算 hitbox）。释放方在冲击波存在期间转身时：回滚重算不跑 draw → hitbox 朝向不对；联机时两端画的帧不同，可能真的 desync。
- 碎墙测试（深度 6）抓到：`LP.projectile_burst_RC_table.1.5`，47 帧。
- 改法（`_common/_projectile.lua`）：这 5 种飞行道具在 `update` 和 `update_sub_frame` 的第一行同步 `[5]`（在所有提前返回之前），删掉 draw 里的赋值，生成时的赋值保留。画面效果不变。

---

## 10. 12-10 下午追加（批量测试抓到的问题）

### 10.1 预测上限按错了帧（`match/main.lua`）
- **现象**：net 种子 1799381946，`rollback beyond window target=1048 cur=1060`，回滚 12 帧，超过快照窗口 10 帧。这次 `fail=0`（未确认帧的快照不会被回收），但违背了"领先 9 帧就停"的设计。
- **原因**：`network_step_capped` 按 `remote_max`（收到过的最远帧）判断。丢了 1048 帧的包、1049–1051 先到时，`remote_max` 已经跳到 1051，于是继续预测到 1060；1048 补到时就要回滚 12 帧。
- **改法**：改用 `net:confirmed_frame()`（连续确认到的帧）；`network_step_with_catchup` 的追帧循环加同样的上限。两端对称、不影响 hash，不升 BUILD。

### 10.2 5H 准星图集被淡入动画覆盖（崩溃）
- **现象**：wallbreak 种子 1799488247，约第 3568 帧 `draw_3d_image_sprite_batch: attempt to index local 'frame' (a nil value)`（RP 准星）。回滚校验一直是 0 处不一致，是游戏逻辑 bug。LOVE 停在错误画面，批量脚本里表现成"卡住 900s"。
- **原因**：hitstop 中进入 5H，`ease_in_init` 用 `init_without` 把淡入动画装进槽位 [1]（第 0 帧还没执行）；同一帧满足瞬间瞄准，切到 locking（槽位 [2]，图集 `locking`）。下一帧淡入动画才执行它的第 0 帧，把图集写回 `5H_reticle_unlocked`（只有 1 帧），然后 locking 写 `[8] = 1` → 越界。
- 先在动画里删掉这一处，之后按 10.3 推广到全部准星。

### 10.3 准星图集统一在 `_character_function.lua` 里切换（BUILD 20 → 21）
- **规则**：`shot_sys_reticle_sprite_sheet` 只在 `_character_function.lua` 里改；`_anim.lua` 的准星动画只推进 `[8]`（帧号）/ `[4]`（透明度）/ 音效 / VFX（文件里有注释说明）。
- `character_function_game_scene_TRM_shot_sys_reticle_set_sprite_sheet(obj, sheet)`：换图集的同时把 `[8]` 归零，换了图集帧号一定从 0 开始。
- `_anim.lua`：删掉 9 处图集赋值。
- `_character_function.lua`：7 个 init（ease_in / ease_out / shot / steady_lock / lock_to_off / lock_to_ready / steady_shot）先设图集再装动画；新增从状态机搬过来的切换函数：

| 函数 | 原来在哪 |
|---|---|
| `shot_sys_reticle_reset` | 准星回 off 的两段 + 碎墙中段重置 |
| `shot_sys_reticle_to_locking_or_unlocking(obj, sheet)` | 状态机 7 处 |
| `shot_sys_reticle_to_locked` | 2 处 |
| `shot_sys_reticle_to_unlocked` | 2 处 |
| `shot_sys_reticle_shot_to_ease_in` | 1 处 |
| `shot_sys_reticle_at_the_steady_shot_sprite_sheet_update` | 4SP_S 射击动画第 23 帧换回锁定图集（改成 `character_animator` 之后检查计数器 == 23，常量 `SHOT_SYS_RETICLE_AT_THE_STEADY_SHOT_RELOCK_FRAME`） |

- `left.lua` / `right.lua`：状态机改为调用上面的函数（两边对称）；碎墙中段重置改用 `reset`。只保留创建角色时的初始值直接赋值（第 281 行）。
- **画面差异**：`init_without` 加载和 hitstop 中的切换，新图集提前一帧出现（从第 0 帧开始）；其他时序不变。因为个别帧状态不同，`protocol.BUILD` 20 → 21。

### 10.4 握手 ACK 只回一次（`match/network/session.lua`）
- **现象**：net 种子 1801377651，L 一直没进对局（日志停在 `udp bind`），R 进了对局、推进到第 10 帧后被预测上限挡住，反复"1s 无包 / 对方恢复: 帧 10, 对方最远输入 0"，900s 超时。
- **原因**：被连接方收到 HELLO 就 ready 并回 ACK，但只对同一个 session 回**一次**（`acked_session` 判断）。这个 ACK 被 2% 丢包丢掉后，对方每 0.25 秒重发 HELLO 也不会再收到 ACK，永远停在握手。真实网络里玩家也可能碰到。
- **改法**：每收到一次 HELLO 都回 ACK（对方还在发 HELLO 就说明没收到）。包格式不变，不升 BUILD。

### 10.5 自动测试的辅助改动
- **崩溃诊断**（`dev/mode.lua`）：本地回滚测试和联机 fuzz 装自定义 `love.errorhandler`，崩溃后打印 `[diag]`（出错帧、两侧状态 / shot_sys / 准星状态 / 图集 / `[8]` / `f`·`f_4`·`f_8` / 两个槽位动画的 `prop_f` 和长度）和最近 40 帧的 `[diag-trace]`（只记原始推进），然后以退出码 3 退出。`match/main.lua` 在 fuzz 模式下每帧调用 `test_trace_push`。
- **握手超时**（`match/main.lua` 的 `network_handshake_timeout_check`）：只在 fuzz 模式，握手 20 秒未完成打印 `[net] handshake timeout ...`（状态 / 收发包数 / 丢包数）并以退出码 4 退出。
- **分析脚本**：回滚超窗带位置和距离；联机统计带 `reconnect=`；Lua 错误带 `[diag]` 内容和出错帧；新增"握手"类（握手超时 / 没有进入对局），不再算作"没跑完"。

### 10.6 批量测试记录
| 批次 | 结果 | 问题 |
|---|---|---|
| `20261210_100730`（各 10 次） | net 9/10 | 回滚超窗（10.1） |
| `20261210_103342`（各 20 次） | wallbreak 19/20 | 准星越界崩溃 + 卡住（10.2） |
| `20261210_114504`（各 20 次） | net 19/20 | 握手卡死（10.4）；准星重构后 local / wallbreak 全过，1799488247 通过 |
| 最新一批 | 全部通过 | — |

---

## 11. 12-16 追加（回退数据化时代的写法）

### 11.1 application_table 改回闭包（BUILD 22 → 23）
- 24 处 `UNILIB.match.simulation.commands.cmd_*` 换回 7fdca65 的内联闭包，删除 `__UNILIB/match/simulation/commands.lua`，`main_blocks.lua` 的四个 `update_*_application_table` 改回 `t[1]()`。
- 按 7fdca65 的设计：动画在闭包**执行时**才从对象上读（循环结束才知道要不要用、多个 application 时回归 nil）；去掉 `cmd_camera` 的空动画兜底（有问题就暴露）；碎墙闭包不调 positive_bonus（在碎墙结束时调）；贴墙写 `["sx"]`。
- OD 的两处恢复成不设 `enclose_position_offset`。约束见 2.3 第 4 条。

### 11.2 随机流合成一条（BUILD 23 → 24）
- 原来分判定流 `sim_rng` / 表现流 `fx_rng`，但从来没有地方把 `rng_mode` 设成 `"sim"`，所有 `math.random` 实际一直用 `fx_rng`（每帧开始按帧号重新播种）。
- 现在只有 `UNILIB._global.SIMULATION.rng`：`rng.start()`（network_init 建流，离线模式整局用这条）、`rng.reseed(frame)`（每个仿真帧开始，种子只由帧号决定，和原 `fx_rng_reseed(frame,0)` 同值）。回滚重算同一帧得到同样的序列；draw / HUD 在帧末消耗的随机数被下一帧 reseed 盖掉。
- 删除：`rng_mode`、`sim_rng`、`SEED_SIM/SEED_FX`、`rng.snapshot/restore`（快照里的 `world.rng`）、`network_wrap_fx_functions`（包装 `insert_VFX*` 和 VFX update）、`network_sync_vfx_spawn` 里切流、开局重置判定流、`update_game_scene_presentation_online/offline`（合成一个）。判定 hash 不再混入随机流。
- fuzz 的 L / R 基准种子改成 `input.lua` 里的 `FUZZ_SEED_L/R`（与原值相同，旧种子复现结果不变）。
- 行为不变（实际用的就是这条流），只有 hash 组成变了。

### 11.3 诊断展开挪进 dev
- `network_snapshot_world` 不再给 `world.objs` 挂懒展开元表；`state` 的 `graph_materialize` 移到 `dev/diagnostics.lua`（`materialize` + `world_obj(world,i)`），发行版完全不碰。

### 11.4 没有改的
- `key_is_behavior` / `key_is_container` / `NETWORK_CONTAINER_KEYS` 不是只给 hash 用的：`key_is_behavior` 是**图快照的边界**（`graph_key_is_opaque`，behavior key 不进图），`key_is_container` 是回滚校验 `graph_digest_roots` 展开容器元素用的。hash 沿用同一套规则，正好和"哪些东西会被回滚"一致，所以保留。
