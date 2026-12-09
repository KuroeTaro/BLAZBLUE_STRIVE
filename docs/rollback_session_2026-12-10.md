# 回滚同步重构记录（2026-12-10）

> 基线提交：`before source switch`（切回人类可读源之前手动提交的那一次）。
> 本文件之后的所有改动都还**没有提交**，读完确认没问题后记得 commit。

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
- **不透明表**：`_G`、`UNILIB`、`UNILIB._global` 及其 MATCH/SIMULATION/NETWORK、`UNI_LIB`、`package.loaded`（`STATE.mark_opaque`）。
- 有元表的表。
- behavior key：`audio` / `sprite_batch` / `state_machine` / `texture` / `*_SFX` / `*_animation` / `*_function`。
- `NETWORK_GRAPH_OPAQUE_KEYS` 里登记的 key（目前为空）。

### 2.3 必须遵守的约束

1. **冻结后的动画表不能再改。**
2. **闭包（动画帧 / VFX / 投物 update）里不要给外层 `local` 重新赋值**：upvalue 不在任何表里，不会被回滚。需要可变状态就放在对象（表）上。
   目前 TRM 的 `6K/6S/fS` 里 `hit_side_velocity_cache` 只在 `res[0]` 钳位、后续帧只读，回滚结果一样，不用改。
3. **会被回滚的可变状态必须能从根对象走到**，或者登记成根标量。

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
- ⚠️ **投物仍然不在判定 hash 里**：`NETWORK_CONTAINER_KEYS`（投物 + VFX 容器）在 `hash_obj` 里被排除。旧代码里那段"把投物加进 hash"的循环实际上 `#list` 恒为 0，从来没生效，这次直接删掉了。要让投物进 hash 需要单独做，而且会改变 hash 值（两端要同时升级）。

---

## 3. 改动清单（按文件）

### 3.1 `__UNILIB/match/state/main.lua`
- 新增：`freeze` / `is_frozen` / `mark_opaque` / `graph_capture` / `graph_restore` / `graph_materialize` / `graph_count` / `graph_profile`，以及校验用的 `graph_digest_roots` / `graph_digest_diff`。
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
- **`protocol.BUILD` 17 → 18**，两台机器都要用新代码。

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
connected --1s 无包--> reconnecting(pending_freeze, HUD ease_in 期间仍推进但受预测上限)
          --ease_in 播完--> 冻结, 只收包
          --重新收到包--> connected + pending_resume(HUD ease_out 播完再恢复推进)
          --7s 仍未恢复--> timeout
```

- 新增 `network_step_capped()`：领先对方最远输入超过 `PREDICT_MAX = 9` 帧就停住等包。正常推进和 pending_freeze 期间都用它，保证任何迟到输入要回滚到的帧都在快照窗口里。
- 恢复时**不做状态对齐**：冗余发送 / 重传补齐缺的输入，恢复推进后 `network_step` 照常回滚修正，和平时网络抖动的处理完全一样。
- 删除：增量对齐（`resync_send_req` / `on_req` / `on_input` / `on_ack` / `pump_serve` / `network_hash_u32` / `"resyncing"` 状态）、全量重同步（`requesting_full` / `serving_full` / `replaying_full` 三个状态、`resync_send_reset_req` / `on_reset_req` / `on_reset`、`network_link_is_resyncing`、`RESYNC_FULL_BATCH`、`initial_snapshot`、`network_step` 里的 replaying 特判）。
- 现在**没有**"真的 desync 了怎么办"的兜底：hashcheck 只会打印 `DESYNC`。以后如果需要，建议做成"检测到真 desync 时由 L 侧作为权威方"的单向重同步，避免两边互相卡死。

---

## 5. 动画 / VFX / 投物切回人类可读源

- 旧 `diff` 确认：`_source` 编译出来的结果和实际运行的生成物之间，去掉函数名差异（`simulation_game_scene_*` vs `UNI_LIB.match.simulation.*`）和文件头注释之后，差异为 0。
- 6 个 `_source` 文件已原地替换掉生成物（加载路径不变），`scenes/game_scene/_source/` 目录已删除。
- 搬过来时去掉了顶部"人类可读源"说明，并把 7 处 `table.insert(...["camera_active_application_table"], function() ... end)` 改成 `UNI_LIB.match.simulation.commands.cmd_camera(source, with_enclose)`，和原来编译后的行为一致。`TRM/_anim.lua` 里有 1 处找不到 source 的保持原样（`cmd_execute` 本来就支持直接执行函数）。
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
| `run_local.bat` | 单进程本地回滚校验，双方 fuzz 输入，3600 帧 | `local.log` | `FRAMES` `DEPTH`(默认 3) `SEED` |
| `run_wallbreak.bat` | 同上，每 N 帧强制碎一次墙（左右轮流） | `wallbreak.log` | `FRAMES` `DEPTH`(默认 6) `SEED` `WB_EVERY`(默认 300) |
| `run_net.bat` | 本机 L/R 两个进程走 UDP，40ms 延迟，第 12 秒两边同时断 3 秒 | `net_L.log` `net_R.log` | `FRAMES` `SEED` `LATENCY` `DROP_AFTER` `DROP_MS` `LOSS` |

每个脚本结束后写 `done.txt`（本地脚本里是退出码：0 通过 / 1 有不一致 / 2 运行时错误）。每次运行会覆盖同名日志。

相关环境变量：`DEV_MODE=1`、`NETWORK_ROLLBACK_TEST=1`、`NETWORK_VERIFY_ROLLBACK`、`NETWORK_UDP_FUZZ_FRAMES`、`NETWORK_UDP_FUZZ_SEED`、`NETWORK_WALLBREAK_EVERY`、`NETWORK_VFX_SIM_SYNC`、`NETWORK_UDP_DROP_AFTER`、`NETWORK_UDP_DROP_MS`。

### 7.3 最终测试结果

| 测试 | 结果 |
|---|---|
| 本地回滚 seed=0，3600 帧，深度 3 | 0 处不一致，exit=0 |
| 本地回滚 seed=2，3600 帧，深度 3 | 0 处不一致，exit=0 |
| 本地回滚 + 碎墙 12 次（左右各 6），深度 6，seed=2 | 0 处不一致，exit=0 |
| 联机断线 3 秒后恢复 | L 帧 687 / R 帧 694 恢复，之后约 16000 帧 `desync=0` `fail=0`，最大回滚距离 9/10 |

两侧 5H 准星（ease_in / locking / locked / unlocking / shot / ease_out）、oroboros 各状态、OD、击倒起身、防御都覆盖到了。

---

## 8. 还没做 / 需要注意的

- [ ] **fuzz 到帧数自动退出**的修复还没跑过（`run_net.bat` 上次是手动关的）。
- [ ] 投物不在判定 hash 里（见 2.5）。
- [ ] 没有真 desync 的兜底（见第 4 节）。
- [ ] HUD / 播报 / UI（`obj_HUD_` / `obj_UI_` / `obj_annoucer_`）不参与回滚：预测错的那几帧触发的播报不会被撤回。
- [ ] 没有用的 local 函数（你说先不动）：`main_blocks.lua` 里 8 个 `update_game_scene_*_ease_in/out_offline/online`，`input.lua` 里的 `input_fuzz_bits`。
- [ ] 做好了但没接上的 16 个功能（保留）：`_common/_anim.lua` 11 个受击 / 防御动画，`_common/_VFX.lua` 4 个 VFX，`collision.lua` 的 `collision_projectile_clash_test`。
- [ ] tools 和根目录杂项没清理（你说先不动）。另外这些已经没用了，可以删：`tools/simulation/build_game_scene_ops.js` / `compile_animations.js` / `compile_behaviors.js` / `patch_camera_*.js`，以及 `tools/_rbtest/` 里的 `_luatool.py`（我做批量编辑用的）、`gen.diff`、`run_rb.bat`（旧的 legacy/graph 对照脚本，现在只剩一种模式）和 `legacy_*.log` / `graph_*.log` / `progress.txt`。
- [ ] `tools/simulation/syntax_check.js` 目前只检查 `main.lua`、`scenes`、`__update_general_use_functions`，不包括 `__UNILIB`。
- [ ] 如果以后加新角色，确认它也遵守 2.3 的约束；跑一遍 `run_local.bat` 和 `run_wallbreak.bat` 就能发现大部分问题。
