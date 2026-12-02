# game_scene 模式化重构方案

> 状态：已确认方向，按阶段实施。
> 目标：把 game_scene 从"一堆按模式命名的函数 + 散落的测试代码"
> 变成"一个模式变量 + 模式目录 + 统一钩子"。

---

## 0. 已确认的决策

| # | 决策 |
|---|---|
| 1 | 复用全局 `GAME_MODE` 的语义，在 game_scene 内重命名为 `GAME_SCENE_MODE`（字符串枚举），其它场景继续用 `GAME_MODE` |
| 2 | 目录 `scenes/game_scene/netplay/` → `scenes/game_scene/network/`，`tools/netplay/` → `tools/network/` |
| 3 | `update_game_scene_round_annoucer_ease_in` 对应现在的 `update_game_scene_training_annoucer_ease_in`（之前写反） |
| 4 | `match` = 匹配对局；`animation_ease_in/out` = 以动画为开始/结束，**先留空** |
| 5 | 断连占位场景：`scenes/placeholder_return_scene/` |
| 6 | 重连时**双方都暂停**（对称联机无法判断谁掉线） |
| 7 | 回放数据**直接落盘成文件** |

---

## 1. 模式枚举

```lua
GAME_SCENE_MODE = {
    LOCAL_TRAINING  = "local_training",
    LOCAL_MATCH     = "local_match",
    ONLINE_TRAINING = "online_training",
    ONLINE_MATCH    = "online_match",
    REPLAY          = "replay",
    DEV_MANUAL      = "dev_manual",
    DEV_CASE        = "dev_case",
}
```

映射关系（启动时由 `main.lua` 决定）：

| 来源 | 模式 |
|---|---|
| `GAME_MODE == 0` | `LOCAL_TRAINING` |
| `GAME_MODE == 1` | `LOCAL_MATCH` |
| `GAME_MODE == 2` | `ONLINE_MATCH` |
| `NETPLAY_LOCAL_TEST=1` | `LOCAL_TRAINING`（跳过片头） |
| `NETPLAY_ONLINE_TEST=1` | `ONLINE_TRAINING` 或 `ONLINE_MATCH`（看是否有 peer） |
| `NETPLAY_SELFTEST=1` / `VFX_TEST` / `UDP_TEST` | `DEV_CASE` |
| 回放入口 | `REPLAY` |

`GAME_MODE` 只保留给其它场景使用；game_scene 内部一律读 `GAME_SCENE_MODE`。

---

## 2. 模式接口（每个模式目录实现）

```lua
return {
    enter = function(scene) end,
    exit  = function(scene) end,
    before_ease_in = function() end,   -- 黑屏暂停
    ease_in  = function() end,
    ease_out = function() end,
    main     = function() end,         -- 主循环
    wallbreak= function() end,
    draw     = function() end,         -- 模式专属绘制(重连窗口/回放条)
    features = { network = true, replay = false, dev_overlay = false },
}
```

`game_scene_mode_hook(name)` 查当前模式实现，缺省回退到 default。

---

## 3. main_blocks 函数改名对照

| 现状 | 新名字 | 说明 |
|---|---|---|
| `update_game_scene_training_main` | `update_game_scene_main` | 主循环 |
| `update_game_scene_training_before_ease_in` | `update_game_scene_match_black_solid_pause` | 整场开始的黑屏暂停 |
| `update_game_scene_training_black_solid_ease_in` | `update_game_scene_round_black_solid_ease_in` | 回合黑屏淡入 |
| `update_game_scene_training_annoucer_ease_in` | `update_game_scene_round_annoucer_ease_in` | 回合播报淡入 |
| （无） | `update_game_scene_round_black_solid_ease_out` | 先空 |
| （无） | `update_game_scene_round_annoucer_ease_out` | 先空 |
| （无） | `update_game_scene_match_animation_ease_in` | 先空 |
| （无） | `update_game_scene_match_animation_ease_out` | 先空 |
| `update_game_scene_online_match_before_ease_in` 等 | 收进 online 模式实现 | 不再用模式名做前缀 |
| `update_game_scene_sim_core` | `update_game_scene_simulation` | 仿真入口 |

---

## 4. 测试/诊断代码归属

共 32 个 `NETPLAY_*` 开关，分三类：

### 4.1 用例测试（进 `modes/dev_case/`）

| 开关 | 现在位置 |
|---|---|
| `NETPLAY_SELFTEST` | main.lua 启动 + session.lua |
| `NETPLAY_VFX_TEST` | main.lua + vfxtest.lua |
| `NETPLAY_UDP_TEST` | main.lua + udptest.lua |
| `NETPLAY_FPTEST` | main.lua |
| `NETPLAY_MEM_TEST` / `NETPLAY_VFX_FRAMES` / `NETPLAY_PROFILE` | vfxtest.lua |

### 4.2 手动诊断（进 `scenes/game_scene/dev/`，仅 DEV_MANUAL）

| 开关 | 现在位置 |
|---|---|
| `NETPLAY_ROOTDUMP` / `NETPLAY_SNAP_AUTODUMP` / `NETPLAY_UDP_STATEDUMP` / `NETPLAY_UDP_SNAPDUMP` / `NETPLAY_UDP_ROOTFRAME` | session.lua |
| `NETPLAY_THROWLOG` | `_source/characters/TRM/_anim.lua`（会进生成物） |
| `NETPLAY_ANIMDBG` / `NETPLAY_STDBG` / `NETPLAY_UDP_INPUTLOG` | session.lua |
| `NETPLAY_ASSERT_ROOTS` / `NETPLAY_ASSERT_SHARED` | session.lua |

### 4.3 网络运行参数（收敛到 `GAME_SCENE_OPTIONS.network`）

| 开关 |
|---|
| `NETPLAY_UDP_SIDE/BIND/PEER/LOG/SESSION/DELAY/LATENCY_MS/BOT/HASHCHECK` |
| `NETPLAY_SNAP_WINDOW` / `NETPLAY_NO_CATCHUP` |

> `NETPLAY_INPUT_DELAY` 按计划删除。

---

## 5. 阶段划分

| 阶段 | 内容 | 验收 |
|---|---|---|
| 0 | 本文档 + 盘点表 | 文档提交 |
| 1 | 纯改名：`netplay`→`network`、目录、`update_game_scene_simulation` | 自检 19/19、VFX、UDP、双实例 |
| 2 | `GAME_SCENE_MODE` + `modes/` 骨架（壳） | 各模式可进（空实现） |
| 3 | main_blocks 改名 + 空函数 | 本地训练正常开局 |
| 4 | `current_update_block` 改走模式钩子 | 七种模式启动验证 |
| 5 | 测试/诊断代码搬家 + env 收敛 | 各模式回归 |
| 6 | debug.lua 训练函数搬家 | 训练调试可用 |
| 7 | 删输入延迟、清表现诊断 | 自检 + 联机 |
| 8 | 重连/超时 + 占位场景 | 杀进程/拔网演练 |
| 9 | 回放模式（落盘/读取） | 录一局能重放 |
| 10 | 文档收尾 + 全量回归 | 清单全绿 |

---

## 6. 风险与对策

| 风险 | 对策 |
|---|---|
| 改名漏掉生成物里的 `netplay_*`（275 处） | 改生成器 → 重新生成 → `--check` |
| `GAME_MODE` 其它场景仍在用 | game_scene 只读 `GAME_SCENE_MODE`；`GAME_MODE` 保留 |
| 测试代码搬家时漏钩子导致功能偷偷失效 | 每个阶段跑自检 + 双实例 |
| 重连窗口需要美术 | 先用纯色 + 文字占位 |
