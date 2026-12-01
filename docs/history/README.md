# 历史变更记录（46177426 → HEAD）

这个目录是给"想读源码学习"准备的，不是给运行时用的。

## 文件说明

| 文件 | 内容 | 建议 |
|---|---|---|
| `changelog_46177426_to_HEAD.md` | 53 个 commit 的完整列表 + 每个 commit 改了哪些文件、增删行数 | **先看这个**，建立时间线 |
| `diff_netplay.patch` | `scenes/game_scene/netplay/` 的全部改动（~100KB） | 核心，建议按文件读 |
| `diff_core.patch` | `main.lua`、`input_sys.lua`、`animator.lua`、`_scene_config` 的改动（~6KB） | 很小，先读 |
| `diff_scene_runtime.patch` | `main_blocks.lua`、`left.lua`、`right.lua`（~16KB） | 看主循环怎么接进去 |
| `diff_tools.patch` | `tools/netplay/` 编译器与工具（~138KB） | 数据化管线 |
| `diff_source.patch` | `_source/` 可读源（~1.2MB） | 太大，建议直接读 `_source` 目录 |

> 说明：`_source/` 是**新增文件**，diff 等于全文，所以直接打开源文件读更舒服。
> 生成物（`_common/_anim.lua` 等）是编译产物，不建议读。

## 推荐的阅读顺序

### 第一遍：理解"为什么"

1. `docs/netplay_changes_46177426_to_HEAD.md`（总览，30 分钟）
2. `diff_core.patch`（6KB，看主循环和输入状态机的改动）

### 第二遍：理解"怎么回滚"

按 `scenes/game_scene/netplay/` 里的文件顺序读：

| 顺序 | 文件 | 关键点 |
|---|---|---|
| 1 | `protocol.lua` | 报文格式、BUILD 校验 |
| 2 | `transport.lua` | FFI 调 `ws2_32`、一次读空队列 |
| 3 | `input.lua` | 20bit 输入、状态机、轨迹环形缓冲 |
| 4 | `state.lua` | 快照/原地恢复/hash（**最核心**） |
| 5 | `net_session.lua` | 握手、ACK、重传、hold 预测 |
| 6 | `session.lua` | 帧推进、回滚、根对象表、GC 窗口 |
| 7 | `commands.lua` | 相机/碎墙命令队列 |
| 8 | `anim.lua` | op 解释器 |

### 第三遍：理解"数据化"

1. `tools/netplay/compile_animations.js` —— 动画闭包怎么变成 op
2. `tools/netplay/compile_behaviors.js` —— VFX/投物方法怎么变成 op
3. `scenes/game_scene/netplay/anim.lua` —— 解释器怎么执行 op
4. `tools/netplay/build_game_scene_ops.js` —— 可读源 → 生成物的总调度
5. 对照读一个具体动画：`_source/characters/TRM/_anim.lua` 里的 `6_walk`

### 第四遍：调试与验证

1. `selftest.lua` —— 19 项回滚自检（最好的行为文档）
2. `vfxtest.lua` —— 互相命中 / 特效
3. `udptest.lua` —— 回环 UDP 测试

## 两个需要注意的 commit

- `b0b34170`：信息是 `--`，改了 121 个文件（+74444），是早期一次性提交的生成物/工具，读 diff 意义不大，跳过。
- `65e7ce69`：第一个数据化 commit，−16157 行是因为把大量闭包体删掉换成了 op 数据。

## 想直接看补丁

```bash
# 全部（约 9MB）
git diff 46177426..HEAD > all.patch

# 只看核心目录
git diff 46177426..HEAD -- scenes/game_scene/netplay > netplay.patch

# 看某个 commit
git show 0b7538fd
```
