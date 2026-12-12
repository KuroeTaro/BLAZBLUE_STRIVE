# game_scene 模式化 / 回滚联机 工作阶段总览

> 日期：2026-12-03
> 文件：`docs/game_scene_phases_2026-12-03.md`
>
> 本文替代旧的 `docs/netplay_changes_46177426_to_HEAD.md`（阶段 1~4 的旧命名版本，已删除）。
> 历史的逐 commit 列表与 diff 仍在 `docs/history/` 下，保留作为学习归档。

---

## 0. 一句话现状

game_scene 已经完成"仿真数据化 + 快照/回滚 + UDP 联机 + 断线重连 + 回放录制"，
模式由一个全局 `GAME_MODE` 决定，开发者代码由 `DEV_MODE` 统一收口。

**剩余**：回放**播放**（阶段 9）、文档/回归固化（阶段 10）。

---

## 1. 阶段表

| 阶段 | 内容 | 状态 | 主要提交 |
|---|---|---|---|
| 1 | 命名统一：`netplay` → `network`，`sim_core` → `simulation` | ✅ 完成 | `7546a165` |
| 2 | 模式枚举 + `modes/` 骨架 | ✅ 完成 | `6d750938` |
| 3 | `main_blocks` 函数改名 + 空钩子 | ✅ 完成 | `8860f92e` |
| 4 | 入口统一，`main`/`pause` 按模式分发 | ✅ 完成 | `6a569afb` |
| 5 | 诊断开关/代码收敛到 `dev/` | ✅ 完成 | `5db873db` … `5e10da5c` |
| 6 | debug 代码迁出通用目录 | ✅ 完成 | `5e10da5c` |
| 7 | 删除输入延迟 + 表现层诊断残留 | ✅ 完成 | `c1ed3616` |
| 8 | 掉线/重连：状态机、HUD、帧对齐、全量重同步、超时提示 | ✅ 完成（7s 重连 / 7s 断连提示；DEV 下超时进占位场景，正式版等 start_scene） | `0d12f100`、`b48153b7`、`38f8b47e` |
| 9 | 回放：录制 ✅ / 播放 ❌ | 🔴 播放未做 | 录制：`38f8b47e` |
| 10 | 文档 + 回归固化 | 🟡 部分 | — |

---

## 2. 模式系统

### 2.1 GAME_MODE（唯一模式变量）

| 值 | 含义 |
|---|---|
| -1 | 不在 game_scene |
| 0 | 本地训练（`DEV_MODE=1` 时自动获得原"开发者手动测试"的调试功能） |
| 1 | 本地对战 |
| 2 | 线上对战 |
| 3 | 线上训练 |
| 4 | 回放 |
| 5 | 开发者用例测试（自检 / VFX / UDP） |

常量定义在 `scenes/_scene_config/_scene_global_config.lua`：
`GAME_MODE_NOT_GAME_SCENE`、`GAME_MODE_LOCAL_TRAINING` … `GAME_MODE_DEV_CASE`。

判定函数：`game_mode_is_training/mi_match/is_online/is_dev`，
以及 `game_mode_dev_training_active()`（= `DEV_MODE and GAME_MODE == 0`）。

> 约定：代码里不要再手写 `GAME_MODE == 数字`，一律用常量或判定函数；
> 分发表没有对应项时**直接 error**，不静默兜底。

### 2.2 DEV_MODE

- 由环境变量 `DEV_MODE=1` 决定，在 `_scene_config` 里一次性读取
- 开发者模块只在 `DEV_MODE` 时 `require`：
  - `scenes/game_scene/dev/manual_test/debug.lua`（按键调试）
  - `scenes/game_scene/dev/mode.lua`（按模式分发开发者逻辑）
- `DEV_MODE=1` 时 stdout 立即刷新（`io.stdout:setvbuf("no")`），崩溃/被终止前的日志不丢
- 所有 `DEV_` 前缀函数只允许在 `DEV_MODE` 判定内被调用；函数内部不再重复判断

### 2.3 开发者目录

```
scenes/game_scene/dev/
├── case_test/      selftest.lua  vfxtest.lua  udptest.lua   （仅 GAME_MODE_DEV_CASE）
├── manual_test/    debug.lua                                 （仅 DEV_MODE + 本地训练）
├── mode.lua        模式启动选择 / 每帧开发者逻辑分发
├── options.lua     诊断开关（NETWORK_* 环境变量）
└── diagnostics.lua 快照/哈希/输入转储
```

---

## 3. 网络层

### 3.1 帧循环

- 仿真固定 60Hz；`network_step()` 是唯一推进入口
- `update_game_scene_network()`：收包/输入 → 回滚检查 → 推进一步 → 追帧（最多 8 步）
- 线上模式主循环：`update_game_scene_main_online()` = `update_game_scene_network()` + `update_game_scene_presentation()`

### 3.2 快照 / 回滚 / 哈希

- 每个根对象（约 18 个）逐帧快照，恢复时保留对象身份
- 纯数据表原地恢复；容器表（VFX/飞行道具/事件队列）单独处理
- 逐帧 hash + 每 60 帧校验；不一致时回滚重算
- 视觉专用字段通过显式 ignore 列表排除（不参与 hash）

### 3.3 断线 / 重连

状态机（`update_game_scene_network` 内）：

```
connected --(1s 无包)--> reconnecting --(再 7s)--> timeout --(提示 2s)--> placeholder_scene
     ^                        |
     +--------- 收到包 ---------+
```

- 时间参数（`__UNILIB/_global.lua`）：
  `NETWORK_LINK_RECONNECT_AFTER = 1.0`、`NETWORK_LINK_TIMEOUT_AFTER = 7.0`、
  `NETWORK_LINK_TIMEOUT_HOLD = 2.0`
- `reconnecting`：冻结仿真，只收包（`network_poll_only`），联机状态 HUD 显示"正在重连"（黄色）
- 恢复：**不做状态对齐**。冻结期间两边最多只领先对方 `PREDICT_MAX`（9）帧，这几帧的快照都还在；
  收包时靠冗余发送 / 重传补齐缺的输入，下一帧恢复推进，`network_step` 照常回滚修正（和平时网络抖动的处理一样）
- 预测上限：正常推进走 `network_step_capped`，领先连续确认帧超过 `PREDICT_MAX` 就停住不推进，
  但这一帧照常收发包（2026-12-12 修正：以前直接 return 不收包，两边互等 1s 后被误判成断线）
- 已删除：增量对齐（`RESYNC_REQ/RESYNC_INPUT/RESYNC_ACK`）和全量重同步（`RESYNC_RESET`），
  报文类型 9..14 空出不再使用；详见 `rollback_session_2026-12-10.md` 第 4 节
- `timeout`：联机状态 HUD 显示"已断连"（红色；desync 时显示"同步错误"），提示停留 2s 后：
  - `DEV_MODE`：`update_game_scene_main_online` 调 `DEV_enter_placeholder_scene()` 进占位场景
  - 正式版：停在"已断连"提示（等新的 start_scene 接正式流程；占位场景正常玩家不进）

### 3.4 NETWORK 不变量

- `NETWORK` 只在 `network_init()` 里创建（每个场景 preset 必走一次）
- `network_enable()` 不再创建会话，只设置 enabled/online 与帧状态
- 进入 game_scene 之后的仿真/表现路径不再判空 `NETWORK`
- 仍在判空的地方：全局 `update_input()`、自检的 `should_takeover`（preset 前会调用）、
  `update_game_scene_network_poll()` 的 `NETWORK.net`（离线时 net 为 nil）

### 3.5 占位场景（update_block 沙盒）

`scenes/placeholder_scene/` 不是联机组件，而是**开发期占位场景**：用来单独开发
"可以挂在 `current_update_block` 上的独立流程"（回合结束动画、对局结算动画、其它过场）。
正常玩家不会进入，场景里所有逻辑仅在 `DEV_MODE` 生效。

一个 block = `scenes/placeholder_scene/blocks/<名字>.lua` 返回的 table：

```lua
return {
    name = "round_end",
    preset = function() end,   -- 进入 block 时调用
    update = function() end,   -- 每帧
    draw   = function() end,   -- 每帧绘制
}
```

开发流程：

1. 拷 `blocks/empty.lua` 改成 `blocks/<名字>.lua`，实现 `preset/update/draw`
2. 把名字加进 `block.lua` 的 `BLOCKS` 表
3. 占位场景里：
   - `kp+` / `kp*`：下一个 / 上一个 block
   - `kp0..kp5`：以对应 `GAME_MODE` 进 game_scene
   - `kp-`：退出
4. block 做完后，把文件移成正式场景/game_scene 的 `update_block`，占位实现删掉

现有示例：`empty`、`round_end`、`match_result`。

---

## 4. 回放

### 4.1 已完成：录制

- 联机开始即录制每帧双方 `used_bits`（含预测值）
- 每 120 帧落盘一次；场景 unload 时补一次
- 文件：`<存档目录>/replay/YYYYmmdd_HHMMSS.txt`

```
# BBSTRIVE replay v1
# mode=3 build=16 side=L chars=4,4 stage=alpha
1 16 0
2 16 0
...
```

### 4.2 未完成：播放

`update_game_scene_main_replay()` 目前只是跑实时仿真（吃当前输入），
还没有：读文件、冻结本地输入、逐帧喂 `L/R`、结束处理。

---

## 5. 环境变量（全部 NETWORK_ 前缀）

| 变量 | 作用 |
|---|---|
| `DEV_MODE=1` | 开发者模式（加载 dev 模块、开日志计时、stdout 不缓冲） |
| `NETWORK_SELFTEST=1` | 回滚自检（GAME_MODE=5） |
| `NETWORK_VFX_TEST=1` | VFX 自检（GAME_MODE=5） |
| `NETWORK_UDP_TEST=1` | UDP 传输/会话自检，跑完退出 |
| `NETWORK_LOCAL_TEST=1` | 直接进本地训练（离线） |
| `NETWORK_ONLINE_TEST=1` | 联机测试启动（GAME_MODE=3，跳过片头/选人） |
| `NETWORK_UDP_SIDE/BIND/PEER` | 联机身份与地址（`L`/`R`） |
| `NETWORK_UDP_LOG/BOT/LATENCY_MS/HASHCHECK/SNAP_WINDOW` | 联机调试 |
| `NETWORK_UDP_DROP_AFTER/DROP_MS` | 注入收包丢失，测试断线重连 |
| `NETWORK_FRAMEHASH/SNAPDUMP_*/PAIRHASH/CHARDUMP/...` | 逐帧/快照诊断 |

---

## 6. 测试入口

```
DEV_MODE=1 NETWORK_SELFTEST=1        回滚自检（19 项）
DEV_MODE=1 NETWORK_UDP_TEST=1        UDP 传输/会话自检（5 项）
DEV_MODE=1 NETWORK_LOCAL_TEST=1      直接进本地训练
DEV_MODE=1 NETWORK_ONLINE_TEST=1 + NETWORK_UDP_*   双实例联机
```

回归基线：自检 19/19，UDP 自检 5/5，正常联机逐帧 hash 0 差异。

---

## 7. 未完成清单

### 阶段 8 剩余（依赖新 start_scene）
- [ ] 正式版断线超时后回 start_scene（新的 start_scene 做好之前停在"已断连"提示）

### 阶段 9 回放播放
- [ ] 回放文件选择/加载（`replay/*.txt`）
- [ ] 冻结本地输入，逐帧喂入 `bitsL/bitsR`
- [ ] 回放结束/退出处理

### 阶段 10 文档与回归
- [ ] 回归脚本固化（自检/UDP/联机 hash 对比）
- [ ] 文档与代码保持同步（本文为最新入口）

---

## 8. 关键文件

| 文件 | 作用 |
|---|---|
| `main.lua` | 入口；模式变量、DEV 模块加载、love.load/update/draw |
| `__UNILIB/main.lua` | UNILIB 总入口：挂 `_global`，DEV_MODE 下加载 `dev/`，再挂 `match` |
| `__UNILIB/_global.lua` | GAME_MODE/DEV_MODE、模式常量与判定、联机参数（`NETWORK_OPTIONS`、`NETWORK_LINK_*`） |
| `__UNILIB/dev/` | 开发者功能：测试环境变量 → GAME_MODE（`mode.lua`）、诊断、自动测试（`test/`） |
| `scenes/game_scene/_common/main_blocks.lua` | 状态钩子、仿真/表现、模式分发表、联机状态 HUD |
| `__UNILIB/match/main.lua` | 帧循环、快照/回滚、哈希、断线重连状态机、desync 处理 |
| `__UNILIB/match/network/session.lua` | 握手、输入缓冲、回滚点、PING/RTT、desync 通知回调 |
| `__UNILIB/match/network/protocol.lua` | 报文编解码（RESYNC_* 已删除，9..14 号空出） |
| `__UNILIB/match/network/transport.lua` | UDP 传输层（LuaJIT FFI） |
| `__UNILIB/match/state/main.lua` | 根对象图快照/恢复、判定 hash |
| `__UNILIB/match/simulation/` | 确定性仿真：输入（`input.lua`）、事件、随机流、指令 |
| `__UNILIB/match/replay/main.lua` | 回放录制 |
| `scenes/placeholder_scene/` | 开发期占位场景：`blocks/` 下是 round_end / match_result 等 update_block 的沙盒 |
