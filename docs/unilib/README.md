# UNILIB 现状梳理：工作流、状态所有权与不变契约

> 状态：草稿，基于 2026-12-17 工作区的代码阅读。描述的是“现在是什么”，不是“应该是什么”。
> 函数级说明见 [functions.md](./functions.md)。

## 0. 先看结论

1. UNILIB 只有三个装配入口：`_global`、`dev`（仅 DEV_MODE）、`match`。外部游戏代码真正调用的 API 很少，耦合主要不是“接口太多”，而是**单向依赖被打破**：`match` 直接认识 game_scene 的全局对象和函数。
2. `match` 目前不是一个“组件”，它是**联机帧循环本身**：同时做会话管理、回滚判定、快照/还原、哈希校验、断线状态机、desync 诊断和回放录制。它 1011 行，是最大的单文件。
3. 只有联机/开发者用例路径走 `network_step`：帧号推进、输入采样、RNG 重播、快照、回滚都在这里。**离线路径直接调用 `update_game_scene_core()`，没有帧号、没有快照、没有回滚。** 这是两条不同的工作流。
4. 推进管线和回滚重算管线目前是两份实现（`network_step` 与 `network_resim_frames`），这是理解成本的主要来源之一。
5. 世界状态的所有权在当前是“全局变量 + 按表身份的全图快照”。快照边界不是靠模块结构定义的，而是由 `NETWORK.root_object_names`、`NETWORK.root_scalar_names` 和 `NETWORK_GRAPH_*` 配置表定义的。
6. DEV_MODE 的判断不仅存在于 dev 组件，还散落在 `_global`、`match/main`、`simulation/input` 以及 `main.lua` / `scenes`。grep 到 85 处（含注释、备份目录和工具脚本），真正的运行期判断集中在少数几个文件，详见第 6 节。
7. 当前已经存在开发期注入的先例：`dev/options.lua` 只读环境变量，`session.new` 通过 `opts.dev` 接收注入项，本文件不读环境变量。这是后续抽取边界可以沿用的模式。

## 1. 文件地图

`__UNILIB` 下 21 个 Lua 文件，约 4532 行（不含 `tools/_rbtest` 里的备份）。

| 文件 | 行数 | 职责 | 备注 |
| --- | ---: | --- | --- |
| `__UNILIB/main.lua` | 10 | 装配入口 | 依次 require `_global` → `dev`（条件）→ `match` |
| `__UNILIB/_global.lua` | 260 | 模式常量、全局状态表、联机/仿真/网络参数初始化 | `init_match` / `init_simulation` / `init_network`；`DEV_MODE` 在这里确定 |
| `__UNILIB/match/main.lua` | 1011 | 联机帧循环、回滚引擎、链路状态、快照根集、desync | 本文件是重构核心 |
| `__UNILIB/match/state/main.lua` | 522 | 图快照/还原、判定哈希、开发期全量摘要 | 内部读取 `UNILIB._global.MATCH.*` 配置 |
| `__UNILIB/match/network/main.lua` | 9 | 网络组件装配 | 只暴露 protocol/transport/session |
| `__UNILIB/match/network/session.lua` | 394 | 握手、输入冗余收发、迟到输入→回滚点、ACK/PING/HASH | 不引用仿真和全局表；开发注入从 `opts.dev` 传入；用 `love.timer` 取时间 |
| `__UNILIB/match/network/protocol.lua` | 145 | UDP 报文编解码 | `BUILD=24`，改动仿真语义必须 +1 |
| `__UNILIB/match/network/transport.lua` | 175 | Windows + LuaJIT FFI 的 UDP 套接字 | 最底层，只依赖 FFI |
| `__UNILIB/match/simulation/input.lua` | 291 | 输入缓冲、采样、fuzz/bot 输入、边沿状态推进 | **同时有游戏输入状态机和 DEV 分支** |
| `__UNILIB/match/simulation/events.lua` | 94 | 仿真→表现事件队列（音效只在确认帧播放） | 回滚时丢弃未确认事件 |
| `__UNILIB/match/simulation/rng.lua` | 86 | xorshift32 确定性随机，按帧播种 | 加载时替换 `math.random` |
| `__UNILIB/match/replay/main.lua` | 128 | 回放录制（每帧输入、定期写盘） | 联机只记确认帧；离线记当前输入 |
| `__UNILIB/dev/main.lua` | 21 | dev 组件装配 | 仅 DEV_MODE 加载 |
| `__UNILIB/dev/options.lua` | 33 | 诊断开关（读环境变量） | 唯一集中读取这些诊断环境变量的位置 |
| `__UNILIB/dev/mode.lua` | 243 | 启动模式选择、测试分发、测试错误处理 | 依赖 game_scene 的调试函数 |
| `__UNILIB/dev/match_hooks.lua` | 225 | 帧前/帧后/快照后钩子、回滚校验、fuzz 结束 | 由 `match/main.lua` 调用 |
| `__UNILIB/dev/diagnostics.lua` | 302 | 快照/状态转储、逐帧 hash、desync 明细 | 只返回 5 个钩子函数 |
| `__UNILIB/dev/test/rollbacktest.lua` | 152 | 单进程回滚校验 | 覆盖 `update_game_scene_core` 驱动 |
| `__UNILIB/dev/test/udptest.lua` | 253 | UDP/会话自检 | 两个 socket 回环 |
| `__UNILIB/dev/test/vfxtest.lua` | 168 | VFX 截图与性能测试 | 接管 update |

## 2. 启动与装配顺序

```text
main.lua
  └─ require("__UNILIB.main")
       ├─ UNILIB._global = require("__UNILIB._global")
       │    ├─ G.DEV_MODE = os.getenv("DEV_MODE") == "1"
       │    ├─ 定义 GAME_MODE 常量、模式判定函数
       │    ├─ G.init_match()     拼出 MATCH.NETWORK_OPTIONS 等配置
       │    ├─ G.init_simulation()
       │    └─ G.init_network()
       ├─ if DEV_MODE then require("__UNILIB.dev.main")  -- 挂 UNILIB.dev
       └─ require("__UNILIB.match.main")                 -- 挂 UNILIB.match
```

游戏场景侧的接入点（外部调用不多）：

| 位置 | 调用 | 含义 |
| --- | --- | --- |
| `scenes/game_scene/_common/init.lua` | `UNILIB._global.init_simulation()` | 离线场景初始化仿真状态 |
| 同上 | `UNILIB.match.scene_preset()` | 联机/开发者用例：建立会话、重置网络状态、构建快照根集、启动回放 |
| `scenes/game_scene/_common/main_blocks.lua` | `UNILIB.match.new_update_block_network()` / `_poll()` | 场景拿到两个更新块闭包 |
| 同上 | `UNILIB.match.replay.update_game_scene_match_replay()` | 离线对战每帧录制 |
| 同上 / placeholder | `UNILIB.match.replay.finish()` | 场景结束收尾 |
| `__update_general_use_functions/audio_volume.lua` | `UNILIB.match.simulation.events.emit(...)` | 音频事件进入队列 |
| `main.lua`、`dev/mode.lua` | `UNILIB.dev.mode.*`、`UNILIB.match.simulation.input.dump_input_trace()` | 开发/测试入口 |

场景的帧分发在 `scenes/game_scene/_common/main_blocks.lua` 的 `update_game_scene_main()`：

- 本地训练 / 本地对战 / dev_case：`update_game_scene_core()` → `update_game_scene_presentation()`（dev_case 也走离线）。
- 联机对战 / 联机训练：`update_game_scene_network()` → `update_game_scene_presentation()`。
- 回放模式：`update_game_scene_core()` → `update_game_scene_presentation()`（注释标明阶段 9 才接回放输入）。

> 注意：离线路径不调用 `network_step`。因此 `SIMULATION.frame` 在离线对局里不推进，快照/哈希/回滚也不工作。

## 3. 工作流

### 3.1 生命周期

```text
进程启动
  → _global 初始化（DEV_MODE 固定，GAME_MODE 初始 -1）
  → DEV_MODE 且测试环境变量命中：dev.mode.boot_select 选定 GAME_MODE / 联机开关
  → 进入 game_scene
      → preset_game_scene()
          ├─ 校验 NETWORK_OPTIONS.enabled 与 game_mode_is_online() 一致
          ├─ init_simulation()
          ├─ 创建双方角色动画（动画冻结包装在后面的 scene_preset 才安装；behavior key 本身不进图快照）
          └─ 若联机或 dev_case：UNILIB.match.scene_preset()
               ├─ network_init()：重置状态、重置事件、RNG 起流、构建根集、标记框架表不透明
               ├─ dev boot_tests()
               ├─ NETWORK.online = NETWORK_OPTIONS.enabled
               └─ 若 online：创建 socket/session、握手、开始回放会话
  → 对局帧循环
      ├─ 握手未完成：network_step 内部直接 return；黑屏阶段靠 _poll 只收包
      ├─ 握手完成且 0.5s 起跑延迟到：进入推进
      ├─ 正常：connected → step/catch-up
      ├─ 1s 无包：reconnecting，仿真冻结，只收包
      ├─ 恢复：connected，不回滚重同步，靠后续回滚补齐
      ├─ 7s 无恢复：timeout；desync 则双方停止并写报告
      └─ 退出：replay.finish()（开发期超时会进 placeholder_scene）
```

### 3.2 联机单帧（`network_step` 内部）

```text
网络包 pump（set_frame → session.update → apply_to 远端输入）
  → 若 session 未 started 则 return
  → take_rollback()：有迟到且与已用预测不同的输入，返回最早帧 f
      → rollback_to(f-1)：恢复 snapshot[f-1] 并从 f 重算到当前帧
  → 帧号 +1
  → 未冻结且该帧没有已存输入：采样本地输入 → send_input（冗余最近 8 帧）
  → rng.reseed(frame)
  → input.apply(frame)：解码双方输入、推进 INPUT_SYS 状态机
  → 记录 used_bits[frame]（本帧实际参与仿真的输入，后续回放/desync 依赖）
  → events.begin(frame) / capture_events = true
  → [dev] before_core(frame)
  → update_game_scene_core()                      ← 游戏规则在这里
  → capture_events = false / network_sync_vfx_spawn()
  → [dev] after_core(frame)
  → [dev] before_snapshot(frame)
  → snapshot[frame] = snapshot_world() / hash[frame] = hash_snapshot()
  → 每 60 帧：snap_hash/hash_detail/[dev]root_hash
  → [dev] after_snapshot(frame)（回滚校验也在这里触发）
  → 联机：确认帧 confirmed = session:confirmed_frame() → events.confirm/drop_until
       → 每 60 帧发送稳定帧 hash；比对 pending_hash；600 帧后复核 desync
     非联网：confirmed = frame，事件逐帧确认
  → 回放：只记录 confirmed_frame 以内的 used_bits
  → snapshot_gc()
```

补充：`network_step_capped` 会在“领先连续确认帧超过 PREDICT_MAX=9”时只 pump 不推进；`network_step_with_catchup` 在对方输入领先时一帧最多补跑 8 步。

### 3.3 回滚重算（`network_rollback_to` → `network_resim_frames`）

```text
恢复 snapshot[target]（事件丢弃 target 之后的，世界状态原地还原，帧号设回 target）
  → 从 target+1 重算到原来的当前帧：
       set frame → rng.reseed → input.apply → 刷新 used_bits
       → events.begin/capture → [dev] before_core → update_game_scene_core
       → sync_vfx_spawn → snapshot + hash → 每 60 帧 snap_hash/hash_detail
  → 统计 resim 帧数 → 丢弃 confirmed 之前的 event
```

与正向管线的差异（重构时要么抽出共同骨架，要么显式保留）：

- 重算不 pump 网络，不采样输入，不发送输入，不做确认/hash 发送/desync 比对，不做 GC，不记录 after_core / after_snapshot 钩子，不更新 root_hash。
- 重算时 `SIMULATION.resimulating = true`，输入 trace、wallbreak 计数等开发逻辑会据此跳过。
- 重算不重新采样本地输入：`network_step` 发现该帧已存输入时会跳过采样。这是确定性的关键。

### 3.4 离线单帧

```text
love.update → current_update_block = update_game_scene_main_offline
  → update_game_scene_core()
  → update_game_scene_presentation()
  → UNILIB.match.replay.update_game_scene_match_replay()（仅 match 模式）
```

不推进 `SIMULATION.frame`，不建快照，不做回滚，不确认事件队列。离线对局的输入/记录靠 replay 自己的帧计数器。

### 3.5 快照里的“世界”包括什么

`network_build_roots()` 定义的快照根（顺序固定，两端一致）：

- 对象：`obj_char_game_scene_char_LP/RP`、所有 `obj_stage_game_scene_*`、`ROUND_TIMER`、`WIN_MARK`、`MATCH_POINT`、`INPUT_SYS_CURRENT_COMMAND`、`INPUT_SYS_CURRENT_COMMAND_STATE`。
- 标量：`SCENE_TIMER`、`obj_stage_game_scene_mid_collision_anchor`（按数值保存）。
- 引用标量：所有 `anim_stage_*` / `anim_state_*` / `anim_char_*` 全局动画指针（只还原“指向哪张表”）。
- 双方角色 `config_*["RNG_name_table"]` 登记的 RNG 状态（userdata 用 getState/setState，table 用 `s`）。
- 角色身上所有 VFX/投物容器按普通可达表处理；投物另有单独的判定 hash。
- HUD / 播报 / UI（`obj_HUD_game_scene_`、`obj_annoucer_game_scene_`、`obj_UI_game_scene_` 前缀）**不在**根集里，不进快照也不进 hash。

不在快照里的东西：冻结的动画表、被 `mark_opaque` 标记的框架表（`_G`/`UNILIB`/`UNILIB._global`/`MATCH`/`SIMULATION`/`NETWORK`/`package.loaded`）、带元表的表、行为 key（`*_function` / `*_animation` / `*_SFX` / audio / texture 等）、由 `NETWORK_GRAPH_OPAQUE_KEYS` 登记的 key。

## 4. 状态所有权

| 状态 | 位置 | 主要写入者 | 主要读取者 | 回滚/快照 |
| --- | --- | --- | --- | --- |
| 全局模式 | `UNILIB._global.GAME_MODE`、`DEV_MODE`、`DEV_TEST` | 启动/测试启动 | 所有层 | 否（运行期只读） |
| 联机参数 | `_global.MATCH.NETWORK_OPTIONS` | `init_match` 与环境变量 | `match/main`、`input`、`session`、测试 | 否 |
| 边界配置 | `_global.MATCH.NETWORK_*`（根/忽略/容器/校验表） | `init_match` | `state`、`match/main`、`dev` | 否 |
| 帧与输入 | `_global.SIMULATION.frame/input/used/...` | `network_step`、`input` | 游戏核心、回放、诊断 | 世界状态以根集为准；输入缓冲不进图快照 |
| 网络/回滚状态 | `_global.NETWORK.*` | `match/main` | 游戏 HUD、dev、`state`（只读配置） | 否（框架状态） |
| 会话状态 | `session` 实例 `NETWORK.net` | session 方法、`match/main` | `match/main`、input、HUD | 否 |
| 快照 | `NETWORK.snapshot[frame]` | `network_snapshot_world` | rollback/desync/诊断 | 快照本身不被回滚 |
| 事件队列 | `events.lua` 模块局部 | `events.*` | 确认时播放 | 不在快照内，按帧丢弃/确认 |
| 动画/表现对象 | `_G` 中的角色/舞台/VFX 表 | 游戏核心与绘制 | 所有层 | 按图快照还原；动画表冻结 |
| 开发开关 | `UNILIB.dev.options` 等 | 环境变量（加载时一次） | dev 模块、match/input | 否 |

隐含约定：`_global.init_match()` 在模块加载时执行一次；`init_simulation()`/`init_network()` 还会在场景 preset 时重置。**注意 `NETWORK.max_snapshot` 由 `init_network()` 从 `snap_window` 重置**。

## 5. 不能破坏的契约（现状行为）

1. **确定性输入**：重算时输入只能从 `SIMULATION.input[side][frame]` 取；没有已存值时用“之前最近一个已存输入”，不能用当前按键或全局 hold。回滚重算期间禁止采样。
2. **重算管线等价**：同一帧无论正向还是重算，输入→RNG→事件→核心→快照/hash 的顺序必须一致。改 `network_step` 时必须同步检查 `network_resim_frames`。
3. **RNG**：仿真随机流每帧按帧号重新播种（`reseed(frame)`），不依赖上一帧状态，因此不回滚也不进 hash。绘制/表现在帧末消耗随机数，会被下一帧 reseed 覆盖。开机流（`BOOT_RNG`）用于 network_init 之前的初始化，必须确定。
4. **输入状态机**：`INPUT_SYS_CURRENT_COMMAND/_STATE` 是仿真世界的一部分（在根集里），在 `input.apply` 中逐帧推进；回滚重算时会重放。
5. **事件**：VFX 属于仿真状态（快照还原时预测生成的自动消失）；音频只在确认帧播放一次；回滚丢弃未确认帧事件；`events_confirmed` 不回退。
6. **确认帧**：`confirmed = session:confirmed_frame()` 是“连续收到的远端输入最远帧”；预测上限 `PREDICT_MAX=9`；快照窗口 `max_snapshot=10`（可按 `snap_window` 调）。任何让回滚目标超出窗口的改动都会破坏回滚。重连时不做全量状态对齐，直接依赖这个窗口。
7. **Hash 只看逻辑状态**：跳过容器 key、行为 key、数字键、忽略名单；纯数据表按内容算、对象引用不计；数值按 1/4096 舍入；与 pairs 顺序无关。`hash_snapshot` 由各根 hash、标量、投物 hash 组成，side RNG 不进 hash。每 60 帧的 `snap_hash` 在创建后、快照 GC 时再算一次最终值，用于 desync 比较。
8. **协议**：改动任何影响仿真的字段/时序都要提升 `protocol.BUILD`（当前 24），握手时校验；hash 在报文里是 32 位。
9. **回放**：只记录双方确认过的每帧实际输入（`used_bits`）；离线走 replay 自己的帧计数器；训练/回放/开发者模式不录。
10. **快照边界**：由根集 + 图可达性决定；冻结动画表、opaque 表、带元表的表不进入。闭包里不要捕获并重新赋值外层 local——upvalue 不在表里，不会被回滚；绘制期间不要改仿真字段。
11. **联机状态机**：1s 无包进入 reconnecting 并冻结仿真；恢复后不回滚重同步；7s 仍无恢复进入 timeout；desync 停止对局并写报告。不要想当然地把“恢复”实现成状态对比全量同步。
12. **发行版行为**：DEV_MODE 关闭时不能加载 dev 模块，也不能因为开发钩子改变正常模拟路径。当前所有开发调用点都应只在 `DEV_MODE` 分支内。

## 6. DEV_MODE 与跨组件依赖盘点

### 6.1 运行期 DEV_MODE 判断的位置（`__UNILIB` 内）

| 文件 | 行（判断） | 用途 |
| --- | --- | --- |
| `_global.lua` | 4, 6, 109 | 读取环境变量、关闭 stdout 缓冲、把开发环境变量读进 `NETWORK_OPTIONS` |
| `main.lua` | 6 | 条件加载 `UNILIB.dev` |
| `match/main.lua` | 141 | 根集断言（需 dev.options） |
| 同上 | 286 | 把 `dev.options` 的输入日志设置写入会话参数 |
| 同上 | 377 | 重算时调用 `before_core` |
| 同上 | 453 | `scene_preset` 中调用测试 boot |
| 同上 | 482 | GC 时调用 `gc_per60` |
| 同上 | 489 | GC 时调用 `gc` |
| 同上 | 581 | 握手等待时调用 `handshake_wait` |
| 同上 | 646 | 正向推进 `before_core` |
| 同上 | 653 | 正向推进 `after_core` |
| 同上 | 656 | 正向推进 `before_snapshot` |
| 同上 | 665 | 每 60 帧记录 `root_hash` |
| 同上 | 670 | 正向推进 `after_snapshot` |
| 同上 | 884 | desync 报告追加开发明细 |
| 同上 | 991 | 末尾绑定 `UNILIB.dev.diagnostics/match_hooks` |
| `simulation/input.lua` | 129 | 输入日志、输入轨迹、输入 dump |

dev 子模块自身不判断 DEV_MODE（靠加载入口保证），这点是正确的方向。

全仓 `grep DEV_MODE` 共 85 处（含注释、工具脚本与备份目录）。其中：`__UNILIB` 内 40 处，`main.lua` 10 处，`scenes/game_scene/_common` 6 处，`scenes/placeholder_scene` 4 处，`__update_general_use_functions` 20 处，`tools`（含备份）5 处。典型“组件外乱放”的例子：

- `scenes/game_scene/_common/main_blocks.lua` L336：超时后自动离开场景，被包在 DEV_MODE 里；正式版断线流程因此停在提示界面，没有通用退场机制。
- `main.lua` 中 10 处：调试暂停、测试接管、调试绘制、慢帧打印、dev 启动选择。部分属于框架能力，部分属于开发工具。
- `__update_general_use_functions/order_load.lua` 的 require/慢调用/慢绘制探针全在通用工具目录里，却依赖 `UNILIB._global.DEV_MODE`。

### 6.2 match 认识 game_scene 的地方（真正的耦合）

| 依赖对象 | 位置 | 说明 |
| --- | --- | --- |
| `obj_char_game_scene_char_LP/RP` | `match/main.lua` 的 `network_side_char`、根集构建、恢复、hash、`network_sync_vfx_spawn`；`input.lua`（经输入采样调用）；dev 钩子 | 硬编码名字，无法在 UNILIB 内替换 |
| `config_game_scene_LP/RP` | `match/main.lua:507-527`、`network_restore_side_rng` | 读 `RNG_name_table` 和 RNG 对象 |
| `update_game_scene_core()` | `match/main.lua:649, 380`（正向/重算）、`rollbacktest.lua` 包装 | UNILIB 直接调用游戏规则推进 |
| `INPUT_SYS_CURRENT_COMMAND*`、`INPUT_SYS_COMMAND_TABLE`、`INPUT_SYS_CURRENT_CONTROLLER`、`get_input_sys_current_command`、`state_machine_input` | `simulation/input.lua` | 输入模块直接操作游戏的输入状态机 |
| 角色身上的 `*_table`（VFX/投物）名、`draw_sync`、`shot_sys_reticle*` 等字段 | `match/main.lua`、`dev/diagnostics.lua`、`dev/test/*` | 表现对象也被 match 读/调 |
| `anim_*` 全局动画表与 `init_character_anim_*` | `match/main.lua` `network_build_roots` / `network_wrap_anim_freeze`；`state` | 快照边界与冻结逻辑依赖命名约定 |
| `ROUND_TIMER`、`WIN_MARK`、`MATCH_POINT`、`SCENE_TIMER` 等全局标量 | `match/main.lua` | 以硬编码名单进快照 |
| `INPUT_SYS_CURRENT_COMMAND` 等通过名字登记为根 | `match/main.lua` | 同上 |

反过来，`state` 又把边界配置放在全局：`hash_obj` / `key_is_container` / `graph_key_is_opaque` / `graph_digest_roots` 等直接读 `UNILIB._global.MATCH.NETWORK_*`。也就是说 `state` **并不是纯数据结构**，它依赖全局配置。这是后续“组件解耦”时最先需要划清的接口。

### 6.3 开发入口与外部 API

- 运行期真正暴露给游戏代码的入口：`UNILIB.match.scene_preset`、`step`（测试用）、`rollback_to`（dev 用）、`new_update_block_network`、`new_update_block_network_poll`、`replay.finish`、`replay.update_game_scene_match_replay`、`simulation.input.*`、`simulation.events.emit`、`state.hash_obj` 等。
- `UNILIB.match.count_vfx`、`hash_snapshot`、`side_char`、`network`、`simulation`、`state`、`replay` 等更多是为 dev/诊断暴露的。
- dev 测试模块通过约定的接口（`boot` / `should_takeover` / `update` / `owns_exit` / `owns_input`）接入，`mode.lua` 负责分发，`main.lua` 负责调用。
- 环境变量读取位置：`_global.init_match`（网络参数）、`dev/options.lua`（诊断开关）、`dev/mode.lua`（测试选择、角色/关卡）、`simulation/input.lua` 通过 `dev.options`、`dev/test/rollbacktest.lua`、`dev/test/vfxtest.lua`、`dev/test/udptest.lua` 各自还直接读了一些。此处是为后续集中配置的清单起点。

### 6.4 关键环境变量（先列主要项，后续可自动生成完整表）

- 总开关：`DEV_MODE`。
- 启动模式：`NETWORK_VFX_TEST`、`NETWORK_ROLLBACK_TEST`、`NETWORK_UDP_TEST`、`NETWORK_ONLINE_TEST`、`NETWORK_OFFLINE_TEST`。
- 联机/回滚：`NETWORK_UDP_SIDE/BIND/PEER/SESSION/LOG/LATENCY_MS/BOT/HASHCHECK/FUZZ/FUZZ_SEED/FUZZ_FRAMES/NO_CATCHUP/VERIFY_ROLLBACK/VFX_SIM_SYNC/DESYNC_INJECT`、`NETWORK_SNAP_WINDOW`、`NETWORK_UDP_LOSS/DUP/JITTER_MS/REORDER/DROP_AFTER/DROP_MS`。
- 诊断：`NETWORK_ROOTDUMP`、`NETWORK_UDP_SNAPDUMP`、`NETWORK_SNAPDUMP_FROM/TO`、`NETWORK_SNAPDUMP_RANGES`、`NETWORK_UDP_STATEDUMP`、`NETWORK_SNAP_AUTODUMP`、`NETWORK_UDP_INPUTLOG`、`NETWORK_INPUTLOG_FROM/TO`、`NETWORK_INPUTDUMP`、`NETWORK_FRAMEHASH`、`NETWORK_PAIRHASH`、`NETWORK_CHARDUMP`、`NETWORK_ASSERT_ROOTS`。
- 测试补充：`NETWORK_TEST_LP/RP`、`NETWORK_TEST_STAGE`、`NETWORK_WALLBREAK_EVERY`、`NETWORK_REFILL_EVERY`、`NETWORK_MEM_TEST`、`NETWORK_VFX_FRAMES`、`NETWORK_PROFILE`。

## 7. 验证手段（重构前先学会用）

- 本地回滚验证：`DEV_MODE=1 NETWORK_ROLLBACK_TEST=1`，可选 `NETWORK_VERIFY_ROLLBACK=3`、`NETWORK_UDP_FUZZ_FRAMES=3000`、`NETWORK_UDP_FUZZ_SEED=...`、`NETWORK_WALLBREAK_EVERY`、`NETWORK_REFILL_EVERY`。
- UDP/会话自检：`NETWORK_UDP_TEST=1`（同进程双 socket；注意默认端口 28960 到 28971）。
- 联机批量测试：`tools/_rbtest` 下的 `run_batch.ps1`、`run_online.ps1` 等，以及 `runs/` 历史报告。
- 回滚一致性钩子：`dev/match_hooks.verify_rollback` 对全量图做摘要比较；`NETWORK_VERIFY_ROLLBACK` 开启。
- 参考：`tools/_rbtest` 里有 `_refactor_backup6`，说明历史上已经做过至少一轮拆分尝试；重构前值得看它当时改了什么、为什么没继续。

## 8. 需要一起决定的边界问题

1. **UNILIB 的范围**：`match` 是否成为“与游戏场景无关的回滚运行时”？游戏侧需要一个 World 适配层（提供根集、step、side RNG、projectile/VFX 概念）吗？这是把 `match/main.lua` 拆开的前提。
2. **一套帧循环还是两套**：离线对局未来要不要也走帧号/快照/事件队列？若暂时不，边界上要明确“离线 = 无回滚运行时”，不要为了统一而引入行为变化。
3. **state 的输入**：`state` 现在读全局 `MATCH.NETWORK_HASH_IGNORE`、`NETWORK_CONTAINER_KEYS`、`NETWORK_GRAPH_OPAQUE_KEYS` 等。是改成显式参数/配置对象，还是保留全局表但换一个拥有者？
4. **开发注入契约**：需要哪些生命周期钩子（scene_preset、before_core、after_core、before_snapshot、after_snapshot、gc、desync_report、link 状态变化）？统一成 observer 还是继续用模块级函数表？`UNILIB.dev` 是否仍只在 DEV_MODE 加载？
5. **网络层边界**：`session` 目前只做握手/收发/迟到输入→回滚点，`match/main` 做链路状态机。是否把“连接状态/超时/desync 决定”也从 `new_update_block_network` 里抽成独立控制器？
6. **诊断和测试依赖游戏对象**：`dev/match_hooks`、`dev/diagnostics`、`dev/test/*` 直接引用角色全局名和字段。开发工具是否也通过同一个 World 适配层访问，还是允许 dev 层继续依赖游戏？这影响依赖规则怎么定。

## 9. 下一步

- 由维护者逐节确认本文件，尤其是第 5 节“契约”和第 8 节“边界问题”。
- 对照 [functions.md](./functions.md) 过一遍函数清单，把已废弃/误记的条目划掉。
- 确认后再写目标设计文档，不在现状没确认前改代码。
