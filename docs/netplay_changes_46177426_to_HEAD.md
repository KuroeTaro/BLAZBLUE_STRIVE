# 从 `46177426` 到 HEAD：回滚联机改造总览

> 给人类看的版本。按"为什么改 → 怎么改 → 踩了什么坑 → 现在什么状态"来讲，
> 细节可以顺着每节的 commit 号去翻。

---

## 0. 一句话总结

把一个**闭包驱动、状态不可序列化**的格斗游戏仿真，改造成
**纯数据 + 可快照 + 可回滚 + 可联机（UDP）** 的架构。

改造前的核心矛盾：动画帧、VFX 行为全是闭包，捕获了一堆外部引用。
闭包没法深拷贝、没法比较、没法重放——而回滚联机恰恰要求
"任意一帧的世界状态都能存下来、恢复、重算，并且两台机器算出一样的结果"。

规模：**52 个 commit，195 个文件，+110323 / −19991 行**。

---

## 1. 改造分四个阶段

| 阶段 | 目标 | 关键 commit |
|---|---|---|
| 一、仿真数据化 | 把闭包变成可序列化的数据 | `65e7ce69` → `758e9c23` |
| 二、快照/回滚核心 | 能存、能恢复、能重算 | `9a81a668`、`230ef3b7` |
| 三、UDP 传输层 | 能联机 | `77dd8087`、`3087c92f`、`85836d6e` |
| 四、跨机器确定性 | 两台机器算得一样 | `5e8a6d39`、`da8350b7`、`0b7538fd` |

---

## 2. 阶段一：仿真数据化

### 2.1 动画帧：闭包 → op 列表

以前每一帧动画长这样：

```lua
res[0] = function()
    hit_side_obj_char["state"] = "6_walk"
    ...
end
```

现在变成：

```lua
res[0] = { {"set",{"idx",{"v",hit_side_obj_char},"state"},{"s","6_walk"}}, ... }
```

由 `scenes/game_scene/netplay/anim.lua` 里的解释器执行。
op 标签一共二十来个：

`n s b v g lv bx self mem idx call mcall un bin lg tbl fn nil set setm local setlv setbx setid if ret`

### 2.2 可读源 + 生成物

数据化不能手写 op，所以做了一条编译管线：

```
_source/**/*.lua      （人类可读，作者只改这里）
   │  tools/netplay/build_game_scene_ops.js
   ▼
scenes/game_scene/**/_anim.lua 等（自动生成，文件头有"请勿手改"）
```

- 可读源 6 个文件，约 1.16 MB
- 生成物约 1.28 MB
- `build_game_scene_ops.js --check` 可以检查生成物是否过期

配套的三个编译器：

| 工具 | 作用 |
|---|---|
| `compile_animations.js` | 动画帧函数 → op |
| `compile_behaviors.js` | VFX/投物的 update/draw 方法 → op |
| `patch_camera_ops.js` | 相机调用 → 命令队列 |

### 2.3 upvalue 盒（`__boxes`）

创建动画时的局部变量，如果会在帧函数里被修改，就放进共享盒子里：

```lua
local __boxes = { sprite_sheet = ... }
res[0] = { {"setbx", "sprite_sheet", ...} }
```

这样"创建时捕获、运行时可改"的语义才能保持。

### 2.4 box 字段显式复制

角色状态**不能**直接引用 `*_data_*` 全局表（否则快照会串），
所以所有 pushbox/hurtbox/anchor 赋值都显式写：

```lua
char["pushbox"] = common_game_scene_copy_box(pushbox_data["0_stand"][0])
```

一共 **411 处**，全部写在 `_source` 里，生成器不再偷偷插规则。

### 2.5 这一阶段踩的坑

| 现象 | 根因 |
|---|---|
| VFX 残留、拖尾不消失 | `mcall` 没被解释器派发，`sprite_batch:clear()` 没执行 |
| elseif 的 else 分支没走 | 嵌套 if 被包成了 `{op[4]}` |
| 编译出错的 op | JS 里写 Lua 的 `~=`、`[...]` 和 `{...}` 混用 |
| 状态串到下一个角色 | 快照共享了 `*_data_*` 全局表 |

---

## 3. 阶段二：快照 / 回滚核心

### 3.1 快照存什么

18 个根对象：

- 角色 2 个（LP/RP）
- 舞台 12 个（相机、地面、main、tile_map、碎墙三件套…）
- 标量 3 个（`ROUND_TIMER`、`WIN_MARK`、`MATCH_POINT`）
- 输入 2 个（`INPUT_SYS_CURRENT_COMMAND` / `_STATE`）

HUD、播报、UI 被移出仿真，不再参与快照和 hash。

### 3.2 恢复要保身份

角色身上很多字段互相引用（动画表、VFX 表都被多处引用）。
所以纯表是**原地恢复**，不是替换引用：

```lua
netplay_restore_pure_in_place(dst, snap)
```

函数字段按引用存/取（招式会往角色身上挂命中特效函数，必须能恢复）。

### 3.3 hash 只算判定相关

顶层数字键 `[1..8]` 里只有 `[5]`（朝向）和 `[6]`（y 缩放）进 hash，
其余是绘制坐标。hash 是顺序无关的加法混合。

### 3.4 自检

`NETPLAY_SELFTEST=1` 共 **19 项**：

- 回滚前后状态一致
- 碎墙/贴墙命令回滚
- `input_sys_state` 快照往返
- overdrive 亮度 VFX
- …

---

## 4. 阶段三：UDP 传输层

### 4.1 为什么自己写

不依赖 LuaSocket，用 LuaJIT FFI 直接调 `ws2_32`：

- 无外部运行时依赖（符合"官方 LÖVE 11.5 直接能跑"）
- `select` 非阻塞；**一次 update 把队列读空**（最多 128 包）

### 4.2 协议

```
"NP" | ver(1) | type(1) | seq(u32) | payload
```

| 类型 | 用途 |
|---|---|
| HELLO / HELLO_ACK | 握手、交换 session/角色 |
| INPUT | 帧号 + 20bit 输入 + 冗余最近 8 帧 |
| ACK | 我已连续收到你到第几帧 |
| HASH | 状态 hash 校验 |
| PING / PONG | RTT |
| BYE | 退出 |

### 4.3 联机手感相关的三件事

1. **冗余**：每个包带最近 8 帧输入，丢一两个包也能补齐
2. **ACK + 重传**：对方 ack 落后时补发最近几帧
3. **追帧**：自己落后超过 2 帧时，一次 update 最多多跑 8 帧

### 4.4 预测策略：hold-last（GGPO 风格）

这是最后修掉的一个大 bug：

- 以前缺帧时 `input_hold` 是 0 → 等于"所有键松开"
- 结果对面看到你在跑，但你的角色动画一直被重置到第 0 帧
- 现在缺帧沿用"最后一次确认的输入"

改完回滚次数从 ~1200 降到 ~25~300。

---

## 5. 阶段四：跨机器确定性

| 问题 | 原因 | 修法 |
|---|---|---|
| 非 L 侧按住方向会抖成按下/松开 | 游戏把 `NETWORK_MATCH_SIDE` 写死成 `"L"` | 联机启动时按实际边设置 |
| 本地出不了招，对面却正常 | `update_input` 先用本地键盘跑了状态机 | 联机时状态机只由 netplay 按帧驱动 |
| 每 60 帧 desync +1 | 输入包只发 1 份，丢一个就永久分叉 | 冗余 8 份 + ACK 重传 |
| 投技后状态残留 | 快照没存函数字段 | 函数也进快照 |
| 帧数只有 60 出头 | 数据化后堆 20MB > 10MB 上限，每帧全量 GC | 上限调到 48MB |
| 角色特效跨机器不同 | `os.time()` 播种 | 固定种子 |

---

## 6. 调试工具链（环境变量速查）

| 变量 | 作用 |
|---|---|
| `NETPLAY_ONLINE_TEST=1` | 跳过片头/选人，直接联机训练 |
| `NETPLAY_LOCAL_TEST=1` | 同上但强制离线（本地测试用） |
| `NETPLAY_SELFTEST=1` | 19 项回滚自检 |
| `NETPLAY_VFX_TEST=1` | VFX 回归（含互相命中） |
| `NETPLAY_UDP_TEST=1` | UDP 回环测试 |
| `NETPLAY_UDP_SIDE/BIND/PEER` | 联机三件套 |
| `NETPLAY_SNAP_WINDOW` | 快照窗口（默认 10） |
| `NETPLAY_UDP_HASHCHECK=1` | 打印 DESYNC |
| `NETPLAY_ROOTDUMP=1` | 每 60 帧写根对象 hash |
| `NETPLAY_THROWLOG=1` | 投技方向/特效日志 |
| `NETPLAY_ANIMDBG=1` | 动画帧卡 0 诊断（阈值 20 帧） |
| `NETPLAY_PROFILE=1` | 帧耗时/分配采样 |
| `NETPLAY_INPUT_DELAY` | 输入延迟（实现但默认 0） |
| **小键盘 0** | 退出并写 `input_trace_<side>.txt` |

---

## 7. 现在是什么状态

| 指标 | 数值 |
|---|---|
| 仿真推进 | ~0.86 ms/帧 |
| 绘制 | ~1 ms/帧 |
| GC | ~1 ms/帧（上限 48MB） |
| Lua 堆 | 13.5 MB（快照窗口 10） |
| 联机 desync | 0（双机 Tailscale 实测） |
| 回滚次数 | 25~300 / 3000 帧 |
| 回滚距离 | 1~9 帧 |

---

## 8. 已知限制 / 后续可做

1. **输入延迟**：实现过，但和回滚帧号换算会引入不一致，默认关闭。
2. **state 传输**：试过把状态机 4 态打包传（2bit/指令），本地测试会分叉，已回退。
3. **表现 hash**：`[8]/LCT/LCD` 不在判定 hash 里，动画不同步检查器看不见；建议单独做一个只打日志的"表现 hash"。
4. **回放**：输入历史已经永久保留（`NETPLAY.input[side][frame]`），差一个"从第 0 帧重放"的入口。
5. **内存**：op 表常驻 ~13MB，如果以后要压回去，需要把 op 树做成"共享 + 捕获表"。
6. **重连/超时**：目前对方掉线会一直预测，没有超时处理。

---

## 9. 代码地图

```
scenes/game_scene/
  _source/                 人类可读源（只改这里）
    _common/{_anim,_projectile,_VFX}.lua
    characters/TRM/{_anim,_projectile,_VFX}.lua
  netplay/
    anim.lua               op 解释器
    state.lua              快照/恢复/hash
    session.lua            帧推进、回滚、根对象表
    net_session.lua        握手、输入收发、ACK、重传
    transport.lua          FFI UDP
    protocol.lua           报文编解码
    input.lua              输入位/状态机
    commands.lua           相机/碎墙命令队列
    selftest.lua / vfxtest.lua / udptest.lua
tools/netplay/             编译器、检查工具、vendor/luaparse
```

---

## 10. 怎么跑

```powershell
# 自检
$env:NETPLAY_SELFTEST='1'; ./love .

# 本地离线训练
Remove-Item Env:NETPLAY_UDP_PEER,Env:NETPLAY_ONLINE_TEST -ErrorAction SilentlyContinue
$env:NETPLAY_LOCAL_TEST='1'; ./love .

# 联机（两边）
$env:NETPLAY_ONLINE_TEST='1'; $env:NETPLAY_UDP_LOG='1'
$env:NETPLAY_UDP_SIDE='L'                       # 另一台改成 R
$env:NETPLAY_UDP_BIND='100.64.35.24:28961'
$env:NETPLAY_UDP_PEER='100.107.251.49:28960'
./love .
```
