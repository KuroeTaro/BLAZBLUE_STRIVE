# game_scene 全局变量数据化审计清单

> 目的：为联网对战模式 + 回滚同步(rollback netcode)做准备。
> 范围：`scenes/game_scene/_common`、`scenes/game_scene/characters/TRM`、`scenes/game_scene/stage`
> 排除：`characters/TRM/design_document/removed_modules_20261029`(已下线代码)
> 扫描方式：对 16 个活跃 .lua 文件(约 2.6MB)做全局赋值静态扫描 + 人工抽查上下文
> 生成日期：2026-11-30

---

## 0. 结论先行

当前架构几乎全部核心战斗状态都挂在**裸全局变量**上(无命名空间隔离、无统一容器、可被任意函数直接改写)。要做回滚同步，核心工作是：

1. 把下面"核心模拟状态"全部收编进一个可以整体深拷贝(deep copy)/整体恢复的结构(例如 `match_state` 表，或每帧快照表)。
2. 把"资源对象"(Canvas/Shader/Image/Source/RandomGenerator)从数据表里物理分离出去 —— 这些东西不能被序列化，也不该被快照/回滚。
3. 修掉"全局变量互相引用"的几个具体耦合点(见第 2 节)，否则深拷贝后身份会断裂。
4. 排查 `math.random`/`os.time`/`love.timer.getTime` 等非确定性来源是否只用于纯表现（目前抽查结果：是），并在联机模式下换成同步的 RNG 或直接禁用。
5. `left.lua`/`right.lua` 镶镜复制(各约518KB，行号逐行对应)是架构性风险的放大器：任何修复都要关注两侧是否同步修改。

---

## 1. 核心模拟状态 —— 需要纯数据化、收编进统一快照容器

| 分类 | 变量 | 来源文件 | 说明 |
|---|---|---|---|
| 帧计时器 | `SCENE_TIMER`、`ROUND_TIMER[1..4]` | `_common/main_blocks.lua`、`_common/common_functions.lua` | 驱动状态机切换的计数器，必须逐帧快照/回滚 |
| 主循环状态指针 | `current_update_block` | `_common/main_blocks.lua` | **存的是函数引用**，不是字符串；而 `NEXT_UPDATE_BLOCK`/`NEXT_DRAW_BLOCK`/`NEXT_PRESET` 却用字符串。两种写法并存，建议统一成状态名字符串+查表，方便联机校验/日志对比 |
| 角色本体 | `obj_char_game_scene_char_LP`、`obj_char_game_scene_char_RP` | `characters/TRM/left.lua`、`right.lua` | 最大的两个表，x/y/state/速度/动画/输入缓存全在里面(383/405 条赋值) |
| 判定盒数据 | `obj_hurtboxs_data_game_scene_char_{LP,RP}`、`obj_pushboxs_data_game_scene_char_{LP,RP}`、`obj_anchor_data_game_scene_char_{LP,RP}` | `characters/TRM/left.lua`、`right.lua` | 纯数据表，但目前是独立全局，没有和角色本体绑在同一张"快照表"里 |
| 输入系统 | `INPUT_SYS_CURRENT_COMMAND_STATE` | `_common/main_blocks.lua` | 两侧按键状态，联机同步的关键数据，必须是纯数据 |
| 场景/摄像机 | `obj_stage_game_scene_main`、`obj_stage_game_scene_camera`、`obj_stage_game_scene_wallstick`、`obj_stage_game_scene_wallbreak_after_debris/dynamic/glow/smoke`、`obj_stage_game_scene_mid_collision_anchor` | `stage/alpha.lua` | 墙壁破坏、摄像机位置等战斗相关数据 |
| 投射物 | `obj_projectile`、`image_sprite_sheet_table_char_game_scene_{LP,RP}` 中引用到的运行期数据 | `_common/_projectile.lua`、`characters/TRM/_projectile.lua` | — |
| HUD/UI 逻辑值(非纯表现) | `obj_HUD_game_scene_*`、`obj_annoucer_game_scene_*`、`obj_UI_game_scene_*`、训练模式 `DEV_DEBUG_TRAINNING_SPAWN_*` | `_common/init.lua`、`_common/common_functions.lua`、`stage/alpha.lua` | 部分只影响表现，但也有会被回读的状态(如 `CHARACTER_VISUAL_FRONT` 决定前后遮挡，由打击结果驱动) |
| 存档/顺序表 | `CURRENT_ORDER_TABLE`、`ORDER_LOAD_TABLE`、`ORDER_SIZE_TABLE`、`LOAD_ONCE_TABLE`、`THREAD_TABLE`/`THREAD_ONCE_TABLE` | `_common/load_function.lua` | 看似只在加载期用，但如果联机需要"重新加载/重连"，这些也要能被完整复位 |

---

## 2. 发现的"全局变量互相引用"实例(耦合点，优先修)

### 2.1 场景全局状态表里存了角色表的裸引用
`stage/alpha.lua:485-486, 614-615`
```lua
obj_stage_game_scene_main["wallbreak_hit_side_obj_char"] = hit_side_obj_char
obj_stage_game_scene_main["wallbreak_hurt_side_obj_char"] = hurt_side_obj_char
```
场景的全局状态表里直接存了一份指向 `obj_char_game_scene_char_LP`/`_RP` 的**表引用**。回滚用 deep-copy 快照时，这种裸引用会被复制成"断开身份的副本"，恢复后场景拿到的不再是同一张角色表。
**建议**：改成存 `"L"/"R"` 这种标记，用时再查表，而不是存表引用本身。

### 2.2 全局变量的"身份"随更新顺序改变
`stage/alpha.lua:107`（初始化为场景自己的空表）
```lua
anim_stage_point_linear_game_scene_camera_enclosing = {}
```
但在 `characters/TRM/left.lua:5685-5687`、`right.lua:5685-5687`、`_common/_anim.lua:5426-5428` 里：
```lua
anim_stage_point_linear_game_scene_camera_enclosing = self_side_obj_char["camera_enclosing_anim"]
anim_stage_point_linear_game_scene_camera_shake_x = self_side_obj_char["camera_x_shake_anim"]
anim_stage_point_linear_game_scene_camera_shake_y = self_side_obj_char["camera_y_shake_anim"]
```
这三个全局变量会被**整体重新赋值**成某一侧角色的字段，也就是它们的"身份"取决于哪一侧角色最后跑过这段代码——典型的"更新顺序决定结果"的隐式耦合。联机两端如果判定顺序有一帧不同就可能产生分歧（desync）。
**建议**：摄像机动画应该由场景自己持有、角色只提供数据参数(不是整表引用)，或者明确规定这三个变量只允许由唯一的"更新摄像机"函数写入。

### 2.3 不可序列化的 RNG 对象混在数据表里
`characters/TRM/left.lua:874-875`、`right.lua:874-875`
```lua
config_game_scene_LP["6SP_P_arua_RNG"] = love.math.newRandomGenerator(os.time())
config_game_scene_LP["5UA_100_heat_follow_arua_RNG"] = love.math.newRandomGenerator(os.time() + 1)
```
用墙钟时间现场建的随机数发生器对象，混在 `config_game_scene_LP/RP` 这张"config"数据表里。代码注释里写了"只给视觉特效用，不动全局的 love.math.random"，这点做得对，但 RNG 对象本身是不可序列化的 userdata，不该跟别的纯数据字段放在同一张表里。
**建议**：整体挪到"运行期资源"命名空间，和会被快照的字段彻底分开；如果联机需要视觉同步，种子应该由双端一致的输入(如帧号)生成，而不是 `os.time()`。

### 2.4 疑似死代码 / 命名残留
`stage/alpha.lua:637`
```lua
obj_stage_game_scene_mid_collision_anchor = (obj_char_L["x"] + obj_char_R["x"])/2
```
这里用的是 `obj_char_L`/`obj_char_R`，但全仓库找不到这两个名字的声明/赋值，其它地方都叫 `_LP`/`_RP`。
**建议**：单独确认是不是历史重命名残留的死代码或潜在 bug(可能这行从未真正执行/取值一直是 nil 报错或被 pcall 吞掉)。

---

## 3. 不可直接序列化的"资源对象" —— 回滚快照必须排除在外

| 变量 | 内容 | 来源文件 |
|---|---|---|
| `DRAW_MAIN_CHARACTER_CANVAS`、`DRAW_CHARACTER_CANVAS`、`DRAW_SHADOW_CANVAS`、`DRAW_VFX_PARTICAL_3D_CANVAS`、`DRAW_STAGE_ALPHA_COMP_CANVAS`、`DRAW_STAGE_ALPHA_ONLY_CANVAS`、`DRAW_STAGE_GLOW_CANVAS`、`DRAW_STAGE_RADIAL_BLUR_CANVAS` | `love.graphics.Canvas` 对象 | `_common/init.lua`、`stage/alpha.lua` |
| `shader_game_scene_fractal_noise`、`_radial_blur`、`_shadow_radial_blur`、`_brightness_contrast`、`_counter_partical_3d`、`_overdrive_badge_partical_3d`、`_overdrive_badge_particle`、`_burst_shockwave_projectile_3d`、`_fd_block_3d` | `love.graphics.Shader` 对象 | `_common/init.lua` |
| `texture_table_game_scene_{LP,RP}`、`image_sprite_sheet_table_char_game_scene_{LP,RP}`、`ASSET_DATA` | `love.graphics.Image`/`ImageData` | `characters/TRM/left.lua`、`right.lua`、`_common/init.lua` |
| `audio_SFX_game_scene_common`、`audio_BGM_game_scene_stage`、`audio_SFX_game_scene_move_SFX_{LP,RP}`、`audio_SFX_game_scene_stage*`、`audio_environment_game_scene_stage` | 里面混了 `love.audio.Source`(不可序列化) **和** `LCT`/`LCD`(音量渐变计数器，是要回滚的数据) | `_common/init.lua` |
| `config_game_scene_{LP,RP}` 里的 `*_RNG` 字段 | 见 2.3 | `characters/TRM/left.lua`、`right.lua` |

**建议**：`audio_SFX_*` 这类表要拆成两张 —— "资源表"(`Source` 本体，加载一次不变) + "状态表"(`LCT`/`LCD` 等计数器，参与快照/回滚)。

---

## 4. 非确定性来源(影响回滚重演的一致性)

- `math.random(...)` 大量散布在 `_common/_VFX.lua`、`characters/TRM/_anim.lua`、`_common/common_functions.lua`、`characters/TRM/_projectile.lua`、`characters/TRM/_character_function.lua`。目前抽查结果都是纯视觉抖动(hurtstop wiggle、粒子角度/扩散)，未写回 `obj_char`/`obj_projectile` 参与判定 —— 风险较低，但建议逐处确认，尤其是 `_character_function.lua:117-132` 这几处 `offset_multiplier` 相关的随机偏移，要确认它只影响视觉锚点，不影响判定盒/速度。
- `love.timer.getTime()`：`stage/alpha.lua:886` 直接喂给 `shader_game_scene_fractal_noise`(墙钟时间)。纯表现用没问题，但如果以后有任何逻辑读这个 shader 状态做判断，就会在回滚重演时对不上。
- `os.time()`：用来播种 `config_game_scene_{LP,RP}` 里的角色专属 RNG(见 2.3)。联机模式下建议改成同步的种子来源(帧号/房间种子)。

---

## 5. 架构性风险(放大上述所有问题)

- **`left.lua`/`right.lua` 几乎是同一份代码的镶镜拷贝**(各约 518KB，行号完全对应：两边都在第 8 行、第 864/872/874/875 行、第 5685-5687 行做几乎相同的事)。任何全局耦合修复都要改两遍；联机/回滚要求两侧模拟完全对称，这种镶镜式重复代码是最容易让两份逻辑悄悄"长歪"、产生不可预测分歧的根源。长期看应考虑把 LP/RP 的差异参数化(side="L"/"R")合并成一份代码。
- `_common/init.lua` 的 `unload_game_scene_all()` 靠扫描 `_G`、按变量名里有没有 `"game_scene"`/`"CANVAS"` 字符串做清场。这从反面印证了"全局变量即架构"的现状：清理逻辑本身也靠字符串匹配，一旦新全局变量没按命名规则取名，就会清不干净，联机对局之间状态串场的风险很大。

---

## 6. 建议的下一步顺序

1. 先解决 2.1 / 2.2 的引用耦合(改成按标记查表，不存裸引用) —— 这是深拷贝快照能正确工作的前提。
2. 设计统一的 `match_state` 容器，把第 1 节列的核心模拟状态全部迁入，明确"哪些字段参与快照"。
3. 把第 3 节的资源对象从数据表中物理分离(拆成 resource 表 + state 表)。
4. 排查第 4 节的非确定性来源，联机模式下统一成同步 RNG 种子。
5. 视时间情况评估 `left.lua`/`right.lua` 的去重复化(风险较大，可放在网络同步跑通之后再做)。
