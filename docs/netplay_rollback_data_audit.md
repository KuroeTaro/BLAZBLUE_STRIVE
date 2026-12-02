# game_scene 回滚 / 联机改造说明

> 范围：`scenes/game_scene/**`（其他场景没动）
> 状态：仿真核心 + 回滚会话 + **动画纯数据化**已完成，自检 16/16。
> 网络传输层仍未接入（按要求：所有东西理论上能回滚之前不写网络代码）。

---

## 0. 一句话

战斗仿真收敛到唯一入口 `update_game_scene_sim_core`，墙破变成仿真相位；
`scenes/game_scene/netplay/` 负责按帧输入、内存快照、回滚重算、帧哈希、音效/特效事件；
**动画帧事件已经从闭包编译成纯数据 op 列表**，由 `netplay/anim.lua` 解释执行。

---

## 1. 验证

```powershell
$env:NETPLAY_SELFTEST='1'
H:\_love\_11.5\lovec.exe H:\_love\BLAZBLUE_STRIVE
```

自动跳过片头/选人，进 TRM 训练场景跑 16 项自检后退出（0 = 全过）：

| 检查 | 说明 |
|---|---|
| settle | 40 帧稳定后取基准 |
| wallbreak triggered | 注入墙破，状态进入 `wallbreak` |
| restore fidelity @mid / @base | 恢复后世界 hash 与当时一致 |
| resim mid-wallbreak | 墙破中途重算逐帧一致 |
| wallbreak undone / not resimulated | 回滚到墙破前能整体撤销 |
| replay determinism / vfx-sfx count | 重算 20 帧逐帧一致 |
| no duplicate audio | 已播音效不会重播 |
| combat produced vfx | 近身 5P 命中产生 VFX |
| combat restore / rollback | 命中后回滚 10 帧重算一致 |
| vfx count after rollback | VFX 不因回滚堆积 |
| moves smoke 120f | 12 种按键组合轮换 120 帧不报错 |
| moves rollback resim | 招式段回滚 60 帧重算逐帧一致 |

---

## 2. 架构

```
update_game_scene_training_main()      -- 训练/本地
update_game_scene_online_match_main()  -- 联机(共用同一个 core)
        │
        ├─ netplay_is_sim_active() == false -> update_game_scene_sim_core()
        └─ true -> netplay_advance() -> netplay_input_apply -> sim_core
```

- **`update_game_scene_sim_core()`**：唯一仿真入口（训练/本地/联机共用，删掉了 online 的整段复制）。
- **墙破是相位**：`stage.state == "wallbreak"` 时 `sim_core` 内部转 `update_game_scene_sim_wallbreak_core()`，
  不再切换 `current_update_block`，因此"预测出墙破 → 回滚发现没有"可以整体撤销。
- **`scenes/game_scene/netplay/`**：

| 文件 | 职责 |
|---|---|
| `rng.lua` | xorshift32（整数状态），替换 `math.random`；判定流/表现流分离 |
| `state.lua` | 纯数据判定、快照/原地恢复、顺序无关的帧哈希、只读配置保护 |
| `input.lua` | 每帧 20 条指令压 20 bit，回滚重放输入边沿状态机 |
| `events.lua` | 仿真→表现事件；音效只在确认帧播一次 |
| `anim.lua` | **动画帧事件解释器**（op 列表执行 + 内联函数 thunk） |
| `session.lua` | 世界快照/恢复/重算/回滚、根集扫描、VFX 帧戳 |
| `selftest.lua` | 16 项自检 |

---

## 3. 动画纯数据化（第二阶段）

**结果**：4 个动画文件里 **155 个 `load_game_scene_anim_*` 创建函数、1465 个帧事件**，
全部从 `res[frame] = function() ... end` 编译成 `res[frame] = {op, ...}`；没有残留闭包帧。

### 3.1 op 格式（`netplay/anim.lua`）

```
{"set",base,key,value}      -- base[key] = value
{"setm",{lhs,..},{rhs,..}}  -- 多返回值赋值
{"local",name[,value]}      -- 帧内 local
{"setlv",name,value}        -- 给帧内 local 赋值
{"setid",name,value}        -- 给全局赋值(极少)
{"if",cond,thenOps[,elseOps]}
{"call",fn,{args}}          -- 调用表达式本身就是 op

表达式:
{"n",num} {"s",str} {"b",bool} {"nil"}
{"v",value}   -- 创建动画时就地捕获(参数/creator local/循环变量)
{"g",name}    -- 运行时 _G[name]
{"lv",name}   -- 帧内 local
{"mem",base,key} {"idx",base,key}
{"un",op,e} {"bin",op,a,b} {"lg",op,a,b}
{"tbl",{{"pos",e}|{"kv",k,v},..}}
{"fn",ops}    -- 内联函数参数, 求值时生成 thunk
```

### 3.2 执行

- `update_general_use_functions/animator.lua`：`character_animator` / `stage_animator` 判类型，
  函数（旧）直接调，表（新）走 `netplay_anim_run`。
- `netplay_anim_locals_begin/end` 给每个帧事件一个帧内 local 作用域。
- 捕获语义：参数和 creator 内 local 在**创建动画时按值内联**（`{"v", name}`），
  所以 op 里没有任何隐藏 upvalue；循环变量同样在每次建表时取值。

### 3.3 编译器

`tools/netplay/compile_animations.js`（依赖 vendored 的 luaparse）：

```bash
node tools/netplay/compile_animations.js --write <file.lua>
```

以后要新增/修改动画，可以先用原来的闭包 DSL 写，再跑一次编译器；也可以直接手写 op。
（当前 4 个文件已经是编译后的形态。）

### 3.4 快照/恢复的身份问题（这阶段踩到的坑）

动画表会被多处引用（例如 `shot_sys_oroboros_animation_table` 和状态机指针），
所以恢复纯表时**必须原地写**，不能换成副本，否则两个引用会指向不同的动画表 → 回滚后帧号差 1。

但原地写又不能写进**全局只读配置表**（`hurtbox_table` 直接引用 `obj_hurtboxs_data_*`）——
之前就是这样把全局数据改坏，导致回滚后伤害盒不同。

现在的做法：
- 启动时把 `_G` 里所有 `*_data_*` 表递归标记为 `NETPLAY_READONLY`；
- 恢复纯表时：目标不是只读表 → `netplay_restore_pure_in_place`（保身份）；
  目标是只读表（或当前值本身就是配置别名）→ 换成 `deepcopy`（不碰全局配置）。
- 动画表本身现在是纯数据（`{"fn"}` 的 thunk 不写回 op 表），所以可以整体快照/回滚。

---

## 3.5 应用队列与行为外置

### 应用队列 → 命令

`*_active_application_table`（下一帧执行的延迟动作）不再装闭包，全部改成命令记录，
共 17 处 push：

| kind | 参数 | 执行体 |
|---|---|---|
| `camera` | `x,y[,enclosing,offset]`（已算好的 point_linear 动画） | 初始化相机抖动/包围 |
| `wallstick_camera` | `multiplier` | 生成并初始化墙贴抖动 |
| `wallstick_visual` | `sprite_sheet,pause` | 墙贴特效进入 ease_in |
| `wallstick_enter` | `side,collision_side` | 贴墙状态/动画/对手 hitstop |
| `wallbreak` | `hit_side,hurt_side,wallbreak_side` | 墙破伤害/正反馈/墙破动画 |

队列本身现在是纯数据，会跟着快照一起存/恢复（不再按"闭包数组"特殊处理）。
执行入口：`netplay/commands.lua` 的 `netplay_command_execute`。

### 行为外置（第一批：update / interact）

VFX 与投物的**仿真侧方法**已经从闭包编译成 op 数据：

- VFX：76 个 `update`（`_common/_VFX.lua` 58 + `TRM/_VFX.lua` 18）
- 投物：23 个（`update` / `update_sub_frame` / `enemy_interact_function` 等）

生成形态：`obj["update"] = netplay_behavior_fn(ops, obj_VFX)`；
`netplay_behavior_fn` 是绑定 self 的 op 执行器（op 里用 `{"self"}` 指对象）。
VFX/投物的 `draw` / `draw_sync` 仍是闭包——它们只影响画面，属于下一批（需要视觉验证）。

审计（自检末尾打印）：当前存活世界里还剩
`func_refs≈29`（draw/draw_sync + 角色具名回调）、`object_refs≈8`（角色/舞台互相引用）、
`anim_refs≈26`（动画槽位）、`userdata=0`。

---

## 3.6 人类可读的源与生成物

op 数据是给机器吃的，人手不该直接改它。仓库里保留一份**正常 Lua 闭包写法**的源：

```
_source/ 下的相对路径 == 运行时路径（去掉 _source 这一层）:

scenes/game_scene/_source/_common/_anim.lua               -> scenes/game_scene/_common/_anim.lua
scenes/game_scene/_source/_common/_projectile.lua         -> scenes/game_scene/_common/_projectile.lua
scenes/game_scene/_source/_common/_VFX.lua                -> scenes/game_scene/_common/_VFX.lua
scenes/game_scene/_source/characters/TRM/_anim.lua        -> scenes/game_scene/characters/TRM/_anim.lua
scenes/game_scene/_source/characters/TRM/_projectile.lua  -> scenes/game_scene/characters/TRM/_projectile.lua
scenes/game_scene/_source/characters/TRM/_VFX.lua         -> scenes/game_scene/characters/TRM/_VFX.lua
```

构建脚本会**自动遍历** `_source/**/*.lua`，所以以后加新角色只要放
`_source/characters/<角色>/_anim.lua` / `_projectile.lua`，不用改脚本。

- `_source/**` 里的文件**不会被加载**（loader 只递归 `_common` 和 `netplay` 两个目录），
  就是给人看的、给人改的，写法和改造前一模一样：
  ```lua
  res[3] = function()
      obj_char["velocity"] = {0,0}
      common_game_scene_play_SE(hit_side_obj_char["5P_SE"])
  end
  ```
- 改完跑一条命令重新生成：
  ```bash
  node tools/netplay/build_game_scene_ops.js          # 生成
  node tools/netplay/build_game_scene_ops.js --check  # 检查是否过期(过期 exit 1)
  ```
- 生成物开头有 `[[自动生成, 请勿手改]]` + 源路径 + 源指纹，改错文件一眼能看出来。
- 流水线：`compile_animations` → `compile_behaviors` → `patch_camera_calls` → `patch_camera_ops`，
  和手工改造时的顺序一致；同一份源重复构建输出字节一致（`--check` 为 ok）。

---

## 4. 状态边界

### 进快照

数字/字符串/布尔 + 纯表（递归无函数/userdata/元表，深度 ≤ 6，单层 ≤ 512 键）。
根集自动扫描：`obj_*game_scene*`（排除 `_data_`）、`ROUND_TIMER`/`WIN_MARK`/`MATCH_POINT`、
输入两张表、`SCENE_TIMER`、RNG、投物（引用+字段）、VFX（引用+字段）。

### 按引用

`*_function`、`*_SFX`、`audio`、`sprite_batch`、应用队列（闭包数组）。

### 不进 hash

角色 `[1][2][3][4][7][8]`（画坐标/透明度/旋转/绘制帧）；
只哈希 `[5]`（朝向）、`[6]`（y 缩放）和所有命名纯字段。
对象引用（非纯表）整对跳过。

---

## 5. 事件 / 音效 / VFX

- VFX 帧内生成（位置正确），带 `__frame`；回滚删预测对象，VFX 表连 `life` 一起快照。
- 音效在 `NETPLAY.capture_events` 时只登记，到确认帧才播；`events_confirmed` 不回退。
- 表现随机走独立 `fx_rng`（按帧重播种），不消耗判定流。

---

## 6. 性能

- 一次 `netplay_advance`（快照+哈希）约 1.5–3 ms（48 个根对象）。
- 动画从闭包换成 op 后，每帧事件多几次表查表；整体仍在同一量级。
- 优化方向：隔帧/增量快照、根集裁剪、把静态子表排除。

---

## 7. 还没做

1. **传输层**（按要求暂缓）：UDP/ENet、帧延迟、确认、握手+角色校验。
2. **回滚触发**：现在只在自检里手动 restore/resim；联机要"远端输入到达 → 找最早分歧帧"。
3. **VFX/投物的 draw / draw_sync 闭包**：表现层最后一块，需要肉眼验证（改坏了自检看不出来）。
4. **可序列化快照**：目前快照是内存态（行为/资源按引用）。要做回放/观战/中途加入，
   需要把具名回调（`hit_function` 等）编码成名字、把 VFX 排除或事件化。
5. **desync 检测**：`netplay_hash_world()` 可用，但没接定期交换/报错。
6. **退出/重开**：game_scene 仍无回选人/标题路径。

---

## 8. 入口速查

| 位置 | 作用 |
|---|---|
| `scenes/game_scene/_common/main_blocks.lua` | `sim_core` / `sim_wallbreak_core` / 训练与联机入口 |
| `scenes/game_scene/netplay/session.lua` | `advance` / `restore_frame` / `resim_frames` / `rollback_to` |
| `scenes/game_scene/netplay/anim.lua` | 动画 op 解释器 |
| `tools/netplay/compile_animations.js` | 闭包动画 → op 数据 |
| `scenes/game_scene/netplay/selftest.lua` | 自检 |
| `update_general_use_functions/animator.lua` | 函数/数据双分发 |## 9. UDP 传输层(已可跑通)

不依赖 LuaSocket: 用 LuaJIT FFI 直接调 `ws2_32`(Windows)。文件:

| 文件 | 作用 |
|---|---|
| `netplay/transport.lua` | socket 实例: open/bind、非阻塞收包(select 检查可读)、sendto、close |
| `netplay/protocol.lua` | 报文头 `"NP" + ver + type + seq`; HELLO / HELLO_ACK / INPUT / PING / PONG / HASH / BYE |
| `netplay/net_session.lua` | 握手、每帧输入冗余(最近 `input_delay+1` 帧)、远端输入缓冲、迟到输入 → 回滚帧、确认帧、hash 校验 |
| `netplay/udptest.lua` | 回环自检: 握手/冗余/坏包/ping + 会话级"迟到输入触发回滚" |

### 环境变量(测试/联机用)

```
NETPLAY_ONLINE_TEST=1        # 跳过片头选人, 直接进训练场景跑联机
NETPLAY_UDP_SIDE=L|R
NETPLAY_UDP_BIND=0.0.0.0:28961
NETPLAY_UDP_PEER=100.107.251.49:28960
NETPLAY_UDP_LATENCY_MS=30    # 人为延迟(测试用)
NETPLAY_UDP_BOT=1            # 本地输入用确定性 bot(测试用)
NETPLAY_UDP_LOG=1            # 每 60 确认帧打印 hash
```

### 已经验证

- `NETPLAY_UDP_TEST=1` → 5/5(握手、32 个丢包 100% 冗余恢复、ping/pong、坏包不崩)
  + 会话测试(迟到 5 帧 → `rollback_frame=10`, 双向输入 60/60)
- 本机双实例(`127.0.0.1:28961/28960`), bot 对战 + 30ms 延迟:
  1800 帧、600+ 次回滚、`fail=0`、**双方 hash 每 60 帧完全一致(0 desync)**

### 还没做

1. 预测策略目前是"缺输入 = 0", 应改成沿用上一帧输入或输入延迟缓冲
2. 联机场景(选人/同步画面)还没有接握手 UI, 现在靠环境变量直接进训练场景
3. 音频确认/事件回滚只到"确认帧才播", 没做音画同步的输入延迟
4. 没有 NAT 穿透/房间列表, 直连 IP
5. 没有断线重连/超时退出
## 10. 状态边界(2026-12 改版)

### box 字段在赋值端复制

`hurtbox_table` / `pushbox` / `anchor_pos` / `hitbox_table` 在动画里赋值时会经过
`netplay_copy_box`(编译器对可读源自动加), 所以角色字段永远不引用 `*_data_*` 全局表。
运行期恢复**一律原地写**, 不再有 `NETPLAY_READONLY` 逐表检查。

开发期断言:
```
NETPLAY_ASSERT_SHARED=1   # 启动时扫描角色/舞台字段, 发现引用 _data_ 表就报错
```

### 快照对象登记表

`netplay_build_roots()` 按类别 + 固定顺序生成 `NETPLAY.root_obj_names` / `NETPLAY.root_object_ids`:

```
角色 2 (LP/RP)
舞台 obj_stage_game_scene_* (12: camera/wallstick/wallbreak/ground/...)
全局 ROUND_TIMER / WIN_MARK / MATCH_POINT
输入 INPUT_SYS_CURRENT_COMMAND(_STATE)
=> 18 个根
```

`NETPLAY_ASSERT_ROOTS=1` 会和"扫 _G"的集合对比, 漏登记/多登记都会打印。

### HUD / 播报 / UI 移出仿真

`update_game_scene_HUD()` 不再在 `sim_core` 里调用, 改由
`update_game_scene_presentation()` 在每帧推进之后调用(回滚重算不会碰它)。
这些对象不进快照、不进 hash(纯输出, 角色代码不读它们)。

---
