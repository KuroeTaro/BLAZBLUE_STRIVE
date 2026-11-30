# game_scene 回滚 / 联机改造说明

> 范围：`scenes/game_scene/**`（其他场景没动）
> 状态：第一阶段已完成并通过自检（14/14）。网络传输层、观战/回放仍未接入。

---

## 0. 一句话

把战斗仿真从"场景块 + 全局变量 + 闭包"改成了一个**单一入口、可重入、可回滚**的 `update_game_scene_sim_core`，
外加一层 `scenes/game_scene/netplay/`：按帧输入、内存快照、回滚重算、帧哈希、事件队列（音效/特效）。

---

## 1. 验证方式

```powershell
$env:NETPLAY_SELFTEST='1'
H:\_love\_11.5\lovec.exe H:\_love\BLAZBLUE_STRIVE
```

会自动跳过片头/选人，直接进 TRM 训练场景，跑完自检后退出（0 = 全过）。

当前结果：

| 检查 | 说明 |
|---|---|
| settle | 40 帧稳定后取基准帧 |
| wallbreak triggered | 第 5 帧注入墙破，状态进入 `wallbreak` |
| restore fidelity @mid | 从墙破中间恢复，世界 hash 与当时一致 |
| resim mid-wallbreak | 从墙破中间重算到结尾，逐帧 hash 一致 |
| restore fidelity @base | 回到墙破之前，世界 hash 与基准一致 |
| wallbreak undone | 墙破状态被完全撤销（state == main） |
| wallbreak not resimulated | 不带触发重算时不会自己进入墙破 |
| replay determinism | 带触发重算 20 帧逐帧一致 |
| replay vfx/sfx count | 每帧 VFX 数量、音效事件数一致 |
| no duplicate audio | 回滚重算后已播音效不会再播 |
| combat produced vfx | 近身 5P 命中产生 VFX |
| combat restore fidelity | 命中/受击中途恢复，hash 一致 |
| combat rollback resim | 命中后回滚 10 帧重算，逐帧一致 |
| vfx count after rollback | VFX 数量不因回滚堆积 |

---

## 2. 架构

```
update_game_scene_training_main()      -- 训练/本地
update_game_scene_online_match_main()  -- 联机(和上面共用同一个 core)
        │
        ├─ netplay_is_sim_active() == false -> update_game_scene_sim_core()
        └─ true -> netplay_advance() -> netplay_input_apply -> sim_core
```

- **`update_game_scene_sim_core()`**：唯一仿真入口。改成函数后，训练/本地/联机三份复制只剩一份。
  墙破不再是独立的 `update_block`，而是 `obj_stage_game_scene_main["state"] == "wallbreak"` 的**相位**。
- **墙破在仿真内**：`update_game_scene_sim_wallbreak_core()` 推进舞台/镜头/角色动画；结束时调
  `load_game_scene_stage_apply_wallbreak_end_init` 回到 main。因为相位本身就是快照的一部分，
  "预测出墙破 → 回滚发现没有" 可以整体撤销，不存在换块后回滚不回来的问题。
- **`scenes/game_scene/netplay/`**：

| 文件 | 职责 |
|---|---|
| `rng.lua` | xorshift32（整数状态），替换 `math.random`；判定流/表现流分离 |
| `state.lua` | 纯数据判定 + 快照/原地恢复 + 顺序无关的帧哈希 |
| `input.lua` | 每帧 20 条指令压成 20 bit；回滚重放输入边沿状态机 |
| `events.lua` | 仿真 → 表现事件：音效只在"确认帧"播一次；`sfx_stop` 也排队 |
| `session.lua` | 世界快照/恢复、重算、回滚、根集扫描、VFX 帧戳 |
| `selftest.lua` | 上面的 14 项自检 |

---

## 3. 状态边界（回滚正确性的核心）

### 3.1 进快照（纯数据）

`number / string / boolean`，以及"纯表"（递归只有数字/字符串/布尔、无函数、无 userdata、无元表、深度 ≤ 6、单层 ≤ 512 键）。

根集在 `netplay_build_roots()` 里自动扫描：
- 所有 `obj_*game_scene*` 全局（排除 `_data_` 配置表）
- `ROUND_TIMER` / `WIN_MARK` / `MATCH_POINT` / `INPUT_SYS_CURRENT_COMMAND(_STATE)`
- `SCENE_TIMER`
- `NETPLAY.sim_rng` + 两侧的 `6SP_P_arua_RNG` / `5UA_100_heat_follow_arua_RNG` 状态
- 投物（3 张表 × 2 侧）：`{ref = 对象, snap = 字段快照}`
- VFX（8 张表 × 2 侧）：同上，连 `life` 一起恢复

### 3.2 按引用（行为/资源，不进 hash）

- `character_animation` / `*_animation`：动画表本身是"代码"，只存引用
- `*_function` / `*_SFX` / `audio` / `sprite_batch`
- 应用队列（`*_active_application_table`）：数组里是闭包，按"引用数组"浅拷贝
- 投物/VFX 容器：不逐字段扫描，由 session 单独处理

### 3.3 明确排除

- `pushbox/hurtbox/anchor/VFX_spawn_anchor` 的 `_data_` 配置表（只读）
- SpriteBatch / Canvas / Shader / Source / `love.math.RandomGenerator`
- 渲染帧相关：角色 `[1][2][3][4][7][8]` 不进 hash（只有 `[5]` 朝向、`[6]` y 缩放参与碰撞）

### 3.4 两条必须遵守的规则

1. **恢复纯表时要给新表**。`hurtbox_table` 这类字段是直接引用全局 config 表的；
   原地写会把全局数据改坏（自检就是踩到这个坑才过的）。
2. **hash 必须与遍历顺序无关**。深拷贝出来的表内部 hash 顺序会变，
   所以每对 key/value 单独算再累加。对象引用（非纯表）整对跳过。

---

## 4. 事件层：VFX / 音效

- **VFX**：仿真帧内当场生成（位置正确），对象带 `__frame`；回滚时按
  `__frame > target` 删除预测出来的对象，再重算时会按同样的帧重新生成。
  VFX 表也进快照（`life` 等字段），所以回滚不会让特效提前过期。
- **音效**：`play_obj_audio` / `stop_obj_audio` 在 `NETPLAY.capture_events` 时只登记事件，
  到本端**确认帧** `netplay_events_confirm(frame)` 才真正播。
  已确认帧不会因为回滚重播（`events_confirmed` 不回退）。
- 表现层随机（VFX 的角度/偏移）走单独的 `fx_rng`，由帧号重新播种，
  **不消耗判定流**，所以 VFX 数量差异不会让判定随机数错位。

---

## 5. 确定性

- `math.random` 被替换为 `netplay_random`（xorshift32，状态进快照）。
- `love.math.newRandomGenerator(os.time())` 已从角色配置里移除，改为纯整数状态。
- 输入只从 `NETPLAY.input[side][frame]` 读；回滚时重放 `state_machine_input`。
- 仿真内不再切换 `current_update_block`，不再写全局输入状态（旧代码会在 wallbreak 时重置输入表，
  现在所有输入状态都在快照里）。
- 未做定点化：只保证 Windows + 官方 LÖVE 11.5（LuaJIT/x64）同构型一致。

---

## 6. 性能（实测）

- 一次 `netplay_advance`（含快照 + 哈希）：约 1.5–2.5 ms（TRM 单角色 + 48 个根对象 + 少量 VFX）。
- 自检里 58 帧重算 + 快照总共 ~150 ms。

对 60Hz 的 8 帧回滚来说偏重，下一步优化方向：
- 快照改为"脏字段增量"或按 2–4 帧间隔 + 输入重放（标准做法）
- 静态子表（`_data_`、动画表）完全不参与拷贝
- 根集按需裁剪（HUD/announcer 可以只在确认帧推进）

---

## 7. 还没做（下一阶段）

1. **传输层**：`netplay_transport_*` 还没接。需要定：UDP（LuaSocket/ENet）、帧延迟、确认/丢包、
   握手 + 双方角色/舞台校验。当前 `session` 的接口已经按"远端输入按帧写入 → 确认帧推进"设计。
2. **回滚触发**：现在只有自检里手动 `netplay_restore_frame / netplay_resim_frames`。
   联机时需要：远端输入到达时比较预测值，不一致就回滚到最早分歧帧。
3. **动画数据化（路线 B 的下一层）**：动画表仍是闭包，靠"按引用 + 原地恢复"工作。
   要支持观战/中途加入/回放文件，需要把 `res[frame]` 改成纯数据帧事件 + 统一执行器。
4. **应用队列命令化**：`*_active_application_table` 里还是闭包，序列化不了。
5. **desync 检测**：`netplay_hash_world()` 已经可用，但还没接"定期交换 hash → 报错/重同步"。
6. **退出/重开**：game_scene 仍然没有回选人/标题的路径。

---

## 8. 代码入口速查

| 位置 | 作用 |
|---|---|
| `scenes/game_scene/_common/main_blocks.lua` | `update_game_scene_sim_core` / `update_game_scene_sim_wallbreak_core` / 训练与联机入口 |
| `scenes/game_scene/netplay/session.lua` | `netplay_advance` / `netplay_restore_frame` / `netplay_resim_frames` / `netplay_rollback_to` |
| `scenes/game_scene/netplay/selftest.lua` | 自检 |
| `scenes/_scene_config/_game_scenel_config.lua` | `NETPLAY_ONLINE_ENABLED`（传输层就绪后再打开） |
| `update_general_use_functions/audio_volume.lua` | 音效事件化入口 |
