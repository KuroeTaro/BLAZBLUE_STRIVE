# BLAZBLUE_STRIVE 代码修改总结

- 起始提交 (SHA): `32a1f19ea8595c24d9573066abdc38a0127e38e3`
  - 提交时间: 2026-11-29 14:35:54
  - 提交信息: --
- 当前 HEAD (main 分支): `128aa7b0f0e9693b679cf9147c5a015ca092bc26`
  - 提交时间: 2026-11-30 04:01:08
- 期间提交数: 37 个
- 时间范围: 2026-11-29 16:35:29 ~ 2026-11-30 04:01:08
- 作者: KuroeTaro <kuroetaro@gmail.com>, Xudong Liu <112330682+KuroeTaro@users.noreply.github.com>

## 一、文件变更总览

新增 6 个文件, 删除 0 个文件, 修改 11 个文件。

| 文件 | 状态 | 行数变化 |
|---|---|---|
| `launch_side_L.bat` | 新增 | 895 bytes |
| `launch_side_R.bat` | 新增 | 846 bytes |
| `rollback_log/rollback_debug_L.txt` | 新增 | 56330042 bytes (日志文件,过大未展开)|
| `rollback_log/rollback_debug_R.txt` | 新增 | 56616864 bytes (日志文件,过大未展开)|
| `update_general_use_functions/rollback_debug_log.lua` | 新增 | 11306 bytes |
| `update_general_use_functions/rollback_netlog.lua` | 新增 | 5190 bytes |
| `main.lua` | 修改 | +14 / -1 |
| `scenes/_scene_config/_debug_config.lua` | 修改 | +4 / -0 |
| `scenes/_scene_config/_game_scenel_config.lua` | 修改 | +30 / -7 |
| `scenes/game_scene/_common/common_functions.lua` | 修改 | +43 / -1 |
| `scenes/game_scene/_common/draw_functions.lua` | 修改 | +33 / -0 |
| `scenes/game_scene/_common/main_blocks.lua` | 修改 | +137 / -15 |
| `update_general_use_functions/audio_volume.lua` | 修改 | +6 / -0 |
| `update_general_use_functions/debug.lua` | 修改 | +2 / -2 |
| `update_general_use_functions/game_duration.lua` | 修改 | +6 / -1 |
| `update_general_use_functions/input_sys.lua` | 修改 | +11 / -2 |
| `update_general_use_functions/rollback_netcode.lua` | 修改 | +266 / -9 |

## 二、按提交时间列出的提交记录 (旧→新)

- `59ee915fa0` [2026-11-29 16:35:29] (KuroeTaro) --
- `9cb027f04c` [2026-11-29 16:47:39] (KuroeTaro) --
- `7d8c758db0` [2026-11-29 17:03:34] (KuroeTaro) --
- `79d09ca4cf` [2026-11-29 17:15:42] (KuroeTaro) Update rollback_netcode.lua
- `ed23b4f25a` [2026-11-29 17:44:56] (KuroeTaro) 00
- `2b64c8d95b` [2026-11-29 17:51:11] (KuroeTaro) --
- `a3a3607da1` [2026-11-29 18:23:49] (KuroeTaro) Create rollback_debug_L.txt
- `bff6d2d712` [2026-11-29 18:24:56] (Xudong Liu) Create rollback_debug_R.txt
- `de8092826d` [2026-11-29 18:43:26] (KuroeTaro) Update main_blocks.lua
- `8887e55bd0` [2026-11-29 18:52:17] (Xudong Liu) Update rollback_debug_R.txt
- `72f15c887a` [2026-11-29 18:54:36] (KuroeTaro) Merge branch 'main' of https://github.com/KuroeTaro/BLAZBLUE_STRIVE
- `5ee085a9f0` [2026-11-29 18:55:57] (KuroeTaro) --
- `4944d765f4` [2026-11-29 20:58:45] (KuroeTaro) --
- `1c46b9bd19` [2026-11-29 21:03:40] (Xudong Liu) Update rollback_debug_R.txt
- `da684c19eb` [2026-11-29 21:04:10] (KuroeTaro) Update rollback_debug_L.txt
- `401d552361` [2026-11-29 21:08:17] (KuroeTaro) Merge branch 'main' of https://github.com/KuroeTaro/BLAZBLUE_STRIVE
- `f6edf9bdf3` [2026-11-29 21:29:48] (KuroeTaro) Update rollback_netcode.lua
- `9a1b542673` [2026-11-29 21:41:44] (Xudong Liu) Update rollback_debug_R.txt
- `64ac495f2e` [2026-11-29 22:08:21] (KuroeTaro) Update rollback_debug_L.txt
- `3c49d5052a` [2026-11-29 22:08:37] (Xudong Liu) Update rollback_debug_R.txt
- `4579b3d5c7` [2026-11-29 22:08:41] (KuroeTaro) Merge branch 'main' of https://github.com/KuroeTaro/BLAZBLUE_STRIVE
- `d42cb7ef10` [2026-11-29 22:09:24] (KuroeTaro) Merge branch 'main' of https://github.com/KuroeTaro/BLAZBLUE_STRIVE
- `b02a56b06d` [2026-11-29 23:15:04] (KuroeTaro) --
- `fda0af584b` [2026-11-29 23:39:05] (Xudong Liu) Update rollback_debug_R.txt
- `b517551983` [2026-11-29 23:41:04] (KuroeTaro) Update rollback_debug_L.txt
- `a5f17c3f01` [2026-11-29 23:56:55] (Xudong Liu) Update rollback_debug_R.txt
- `725208c14b` [2026-11-29 23:59:42] (KuroeTaro) Revert "Update rollback_debug_R.txt"
- `3b8d983b7e` [2026-11-30 00:05:21] (KuroeTaro) --
- `e5276a522d` [2026-11-30 00:08:14] (KuroeTaro) Update rollback_debug_L.txt
- `83d7094fb6` [2026-11-30 00:09:28] (Xudong Liu) Update rollback_debug_R.txt
- `f699474feb` [2026-11-30 03:27:46] (KuroeTaro) --
- `c4b069ee99` [2026-11-30 03:30:51] (Xudong Liu) Update rollback_debug_R.txt
- `0a3fd076a5` [2026-11-30 03:46:24] (Xudong Liu) Update rollback_debug_R.txt
- `8c5212064c` [2026-11-30 03:47:05] (KuroeTaro) --
- `112cd2f06d` [2026-11-30 03:47:10] (KuroeTaro) Merge branch 'main' of https://github.com/KuroeTaro/BLAZBLUE_STRIVE
- `6fa10fa31d` [2026-11-30 03:50:09] (Xudong Liu) Update rollback_debug_R.txt
- `128aa7b0f0` [2026-11-30 04:01:08] (KuroeTaro) --

## 三、新增文件内容

### launch_side_L.bat
```bat
@echo off
rem ============================================================
rem BLAZBLUE_STRIVE 联机测试启动脚本 —— L 侧
rem 用于 Tailscale 地址 100.64.35.24 这台机器(当前这台默认就是)。
rem 双击直接运行,会用 --side=L 参数启动 love2d。
rem _game_scenel_config.lua 里默认值本来就是 L,这个脚本主要是为了
rem 和 launch_side_R.bat 配套、保持两边启动方式一致,方便以后交换角色测试。
rem ============================================================
rem 如果双击后黑窗口一闪而过或提示"不是内部或外部命令",
rem 说明你的系统 PATH 里没有 love2d 的可执行文件,
rem 把下面这一行注释掉(行首加 rem),改用下面被注释的那一行,
rem 换成你本机实际安装的 love.exe 完整路径。
love "%~dp0" --side=L
rem "C:\Program Files\LOVE\love.exe" "%~dp0" --side=L
pause
```

### launch_side_R.bat
```bat
@echo off
rem ============================================================
rem BLAZBLUE_STRIVE 联机测试启动脚本 —— R 侧
rem 用于另一台机器(非 Tailscale 地址 100.64.35.24 的那台)。
rem 双击直接运行,会用 --side=R 参数启动 love2d,
rem main.lua 的 love.load 会据此把 NETWORK_MATCH_SIDE 覆盖成 "R",
rem 不需要手动改 scenes/_scene_config/_game_scenel_config.lua。
rem ============================================================
rem 如果双击后黑窗口一闪而过或提示"不是内部或外部命令",
rem 说明你的系统 PATH 里没有 love2d 的可执行文件,
rem 把下面这一行注释掉(行首加 rem),改用下面被注释的那一行,
rem 换成你本机实际安装的 love.exe 完整路径。
love "%~dp0" --side=R
rem "C:\Program Files\LOVE\love.exe" "%~dp0" --side=R
pause
```

### rollback_log/rollback_debug_L.txt

_(调试日志文件,体积过大,已跳过展示)_

### rollback_log/rollback_debug_R.txt

_(调试日志文件,体积过大,已跳过展示)_

### update_general_use_functions/rollback_debug_log.lua
```lua
-- 联机对局"双方状态是否同步"的调试记录/比对工具。
-- 这是独立于rollback_netcode.lua的一次性debug工具,平时不影响正常对局逻辑,
-- 整个文件删掉也不影响联机功能本身(所有调用点都做了存在性检查)。
--
-- 用法:
--   1. 两边各自开一局联机对战(小键盘3进GAME_MODE=2),打一会儿后直接关游戏窗口。
--   2. 游戏刚进入正式对局时,控制台会print出这局日志文件的完整路径,形如:
--      [rollback_debug] 本局状态日志:C:/Users/xxx/AppData/Roaming/LOVE/xxx/rollback_debug_L.txt
--      两边各自记一份(文件名按NETWORK_MATCH_SIDE区分,L侧/R侧不会互相覆盖)。
--   3. 把两份txt(或者直接告诉我这两个路径)拿过来,用rollback_debug_compare_two_logs
--      逐帧比较,会打印出第一处不一致的帧号和当时两边各自的状态字符串。
--
-- 原理:
--   每一帧(不管是正常推进还是回滚重新模拟)都会把这一帧结算后的char_LP/char_RP/舞台状态
--   序列化成一个确定性的字符串,先缓存在ROLLBACK_DEBUG_LOG_PENDING[frame]里——同一帧被
--   回滚重算几次就被覆盖几次,只保留最新(也就是最终)一次结果。只有确定"这一帧以后不会
--   再被回滚触碰到"(帧号早于 当前帧 - ROLLBACK_MAX_PREDICTION_FRAMES,这个阈值和
--   rollback_trim_history同一时刻在用的阈值完全一样)才会真正落盘,这样写进txt里的
--   永远是"最终结算版本",不会把回滚过程中的中间猜测结果也记进去。
--   序列化时函数/userdata/thread(动画闭包、love底层资源对象等)全部跳过不输出——
--   这些东西两边内存地址/引用必然不同,写进去只会造成误报的"不一致"。

local SERIALIZE_SKIP_KEYS = {
    ["character_animation"] = true,
    -- shot_sys_oroboros_aim_r:由math.atan2算出的瞄准角度。已核实它在全代码库里唯一的
    -- 读取点是draw_game_scene_char_LP/RP_logic_graphic_pos_sync(left.lua/right.lua里的
    -- draw_函数,纯粹定位武器贴图的绘制偏移),从未被任何会影响碰撞判定、投射物生成、
    -- 或者对方状态的逻辑读取过——不参与双方交互,只是摆件贴图的朝向。
    -- math.atan2属于IEEE754里"只要求足够接近真值、不要求位级一致"的超越函数,不同
    -- 机器/运行库在最后1-2个二进制位上出现差异是业界公认、无法通过改游戏逻辑避免的
    -- 已知现象(两份独立测试日志实测:只有这一个字段出现过小数点第7-8位的微小差异,
    -- 其余所有靠加减乘除的字段全程逐字节一致)。跳过序列化,避免这个已确认无害的
    -- ULP级噪声在未来的比对里被误报成"分歧"。
    ["shot_sys_oroboros_aim_r"] = true
}

local ROLLBACK_DEBUG_LOG_PENDING = {}
local ROLLBACK_DEBUG_LOG_FILE_PATH = nil

-- 确定性序列化:按key排序后输出"key=value"拼接,跳过函数/userdata/thread。
-- 两边机器只要模拟逻辑和输入一致,这个字符串就该完全一样——哪怕只有一个浮点数差一点点,
-- 字符串也会不同,这正是我们想抓住的"分歧点"。
function rollback_debug_serialize_value(value,seen)
    local value_type = type(value)
    if value_type == "function" or value_type == "userdata" or value_type == "thread" then
        return nil -- 调用者看到nil就跳过这个字段,不写进输出
    end
    if value_type ~= "table" then
        return tostring(value)
    end
    seen = seen or {}
    if seen[value] then
        return "<cycle>"
    end
    seen[value] = true
    local keys = {}
    for k,_ in pairs(value) do
        table.insert(keys,k)
    end
    table.sort(keys,function(a,b) return tostring(a) < tostring(b) end)
    local parts = {}
    for _,k in ipairs(keys) do
        if not SERIALIZE_SKIP_KEYS[k] then
            local serialized = rollback_debug_serialize_value(value[k],seen)
            if serialized ~= nil then
                table.insert(parts,tostring(k) .. "=" .. serialized)
            end
        end
    end
    return "{" .. table.concat(parts,",") .. "}"
end

-- 给frame这一帧打一份"结算完之后"的状态字符串(LP/RP/舞台)。
-- 用pcall包一层:万一某个字段递归太深或者有没预料到的类型导致报错,
-- 只会在这一帧的日志里留下一条错误提示,不会把整局游戏打挂。
function rollback_debug_snapshot_string(frame)
    local ok,result = pcall(function()
        return
            "LP:" .. rollback_debug_serialize_value(obj_char_game_scene_char_LP) ..
            "|RP:" .. rollback_debug_serialize_value(obj_char_game_scene_char_RP) ..
            "|STAGE:" .. rollback_debug_serialize_value(obj_stage_game_scene_main) ..
            -- 这是独立于char_LP/RP/obj_stage_game_scene_main之外的裸全局变量,曾经没有被
            -- rollback_snapshot_state/rollback_restore_state覆盖,导致过一次真实的、
            -- 不会自愈的位置分歧(详见rollback_netcode.lua里的修复记录注释)。显式记进日志,
            -- 方便以后比对时第一时间看到它是不是两边不一致的源头,不用再靠间接推理。
            "|ANCHOR:" .. tostring(obj_stage_game_scene_mid_collision_anchor) ..
            -- 同一类风险,主动排查后补上(详见rollback_netcode.lua里的注释):贴墙相关的
            -- 边缘判定状态,独立于char_LP/RP之外
            "|WALLSTICK:" .. rollback_debug_serialize_value(obj_stage_game_scene_wallstick)
    end)
    if ok then
        return result
    else
        return "<serialize_error:" .. tostring(result) .. ">"
    end
end

-- 每次frame这一帧被(重新)模拟完之后调用一次,覆盖式记录到"待落盘"缓存里。
-- 被rollback_step_and_resync的重算循环和update_game_scene_online_match_main的
-- 正常推进路径分别调用——同一帧重算几次就覆盖几次,只有最后一次结果会被落盘。
function rollback_debug_log_capture(frame)
    if not ROLLBACK_DEBUG_LOG_ENABLED then
        return
    end
    ROLLBACK_DEBUG_LOG_PENDING[frame] = rollback_debug_snapshot_string(frame)
end

-- 开一局新的日志(清空旧内容),在"开局握手刚完成、第一次进入正式对局"那一刻调用一次
function rollback_debug_log_open()
    if not ROLLBACK_DEBUG_LOG_ENABLED then
        return
    end
    local filename = "rollback_debug_" .. tostring(NETWORK_MATCH_SIDE or "unknown") .. ".txt"
    love.filesystem.write(filename,"") -- 新开一局清空旧日志
    ROLLBACK_DEBUG_LOG_FILE_PATH = filename
    ROLLBACK_DEBUG_LOG_PENDING = {}
    print("[rollback_debug] 本局状态日志:" .. love.filesystem.getSaveDirectory() .. "/" .. filename)
end

-- 把"帧号 <= horizon_frame、确定不会再被回滚触碰"的那些帧落盘,然后从待落盘缓存里删除。
-- horizon_frame建议传 (当前已完成的帧号 - ROLLBACK_MAX_PREDICTION_FRAMES),
-- 和rollback_trim_history用的是同一个阈值,正好是"这个范围之前的快照已经被清掉,
-- 不可能再回滚回去"的那个边界——所以落盘的内容保证是"最终版本",不会被之后的回滚推翻。
function rollback_debug_log_flush_up_to(horizon_frame)
    if not ROLLBACK_DEBUG_LOG_ENABLED or not ROLLBACK_DEBUG_LOG_FILE_PATH then
        return
    end
    local frames = {}
    for frame,_ in pairs(ROLLBACK_DEBUG_LOG_PENDING) do
        if frame <= horizon_frame then
            table.insert(frames,frame)
        end
    end
    if #frames == 0 then
        return
    end
    table.sort(frames)
    local lines = {}
    for _,frame in ipairs(frames) do
        table.insert(lines,tostring(frame) .. "\t" .. ROLLBACK_DEBUG_LOG_PENDING[frame])
        ROLLBACK_DEBUG_LOG_PENDING[frame] = nil
    end
    love.filesystem.append(ROLLBACK_DEBUG_LOG_FILE_PATH,table.concat(lines,"\n") .. "\n")
end

-- 对局结束/退出游戏时调用:把缓存里剩下的所有帧(不管有没有越过回滚阈值)一次性落盘,
-- 避免最后几帧因为还没越过horizon就一直留在内存里、从没写进文件(关掉游戏窗口的那一刻
-- 这些内存数据会直接丢失)。已经接到了main.lua既有的love.quit流程里。
function rollback_debug_log_flush_all()
    rollback_debug_log_flush_up_to(math.huge)
end

-- ===== 比对工具 =====
-- 把两份log文件(双方各自side各自落盘的)按帧号对齐,找出第一个状态字符串不一致的帧。
-- 用法(拿到两份txt之后):
--   rollback_debug_compare_two_logs("C:/.../rollback_debug_L.txt","C:/.../rollback_debug_R.txt")
-- 返回true表示两边逐帧完全一致(至少两边都记录到的那些帧);
-- 返回false表示在打印出的那一帧开始出现分歧(或者文件打不开)。
-- 这个函数只用了纯Lua标准库(io/string/table),不依赖任何love.*接口,
-- 既可以在游玩中直接调用(比如临时在debug.lua里绑一个按键),也可以单独用
-- 一个lua/luajit解释器跑这个文件来做比对(见文件末尾的命令行入口)。
function rollback_debug_compare_two_logs(path_a,path_b)
    local function load_log(path)
        local file = io.open(path,"r")
        if not file then
            print("[rollback_debug_compare] 打不开文件:" .. tostring(path))
            return nil
        end
        local table_by_frame = {}
        for line in file:lines() do
            local frame_str,state_str = line:match("^(-?%d+)\t(.*)$")
            if frame_str then
                table_by_frame[tonumber(frame_str)] = state_str
            end
        end
        file:close()
        return table_by_frame
    end
    local log_a = load_log(path_a)
    local log_b = load_log(path_b)
    if not log_a or not log_b then
        return false
    end
    local max_frame = 0
    for frame,_ in pairs(log_a) do max_frame = math.max(max_frame,frame) end
    for frame,_ in pairs(log_b) do max_frame = math.max(max_frame,frame) end
    local first_mismatch = nil
    local checked_count = 0
    for frame = 0,max_frame do
        local state_a = log_a[frame]
        local state_b = log_b[frame]
        if state_a ~= nil and state_b ~= nil then
            checked_count = checked_count + 1
            if state_a ~= state_b then
                first_mismatch = frame
                break
            end
        end
    end
    if first_mismatch then
        print(string.format("[rollback_debug_compare] 第一处不一致的帧号: %d",first_mismatch))
        print("  A(" .. path_a .. "): " .. tostring(log_a[first_mismatch]))
        print("  B(" .. path_b .. "): " .. tostring(log_b[first_mismatch]))
        return false
    else
        print(string.format("[rollback_debug_compare] 共比对了%d帧,完全一致,没有发现不同步",checked_count))
        return true
    end
end

-- 命令行入口:love全局表存在时说明这是被游戏require进来的,跳过;
-- 不存在(说明是用普通lua/luajit解释器直接跑这个文件)且带了两个文件路径参数时,
-- 直接执行比对——这样可以不用启动整个love2d项目,单独用
-- "lua rollback_debug_log.lua 路径A 路径B" 这样的命令跑比对。
if not love and arg and arg[1] and arg[2] then
    rollback_debug_compare_two_logs(arg[1],arg[2])
end
```

### update_general_use_functions/rollback_netlog.lua
```lua
-- 联机对局网络诊断日志(轻量级,跟rollback_debug_log.lua的"全局状态快照"分开)。
-- rollback_debug_log.lua记录的是"每一帧结算完的角色/舞台状态",用来比对两边模拟结果
-- 是否逐字节一致;这个文件记录的是"网络层/同步层到底发生了什么":每个真实tick是不是
-- 在原地卡住等同步、什么时候收到对面的确认包、什么时候触发了回滚纠正、纠正跨度多大。
-- 专门用来排查类似"角色位置被冻结了四十多帧,突然跳到正确位置"这种现象——
-- 从角色状态快照本身看不出"为什么"会冻结这么久,但从网络诊断日志能直接看出:
-- 冻结期间到底是"正确地在原地卡住等同步"(sync=true,这是设计内的正常行为,只是
-- 呈现上会有瞬移感),还是"一直在预测、一直预测错、但回滚纠正迟迟没有触发"(真bug)。
--
-- 用法:和rollback_debug_log.lua一样,开局握手完成那一刻自动开一份新日志,
-- 控制台会打印出文件路径。由NETWORK_DIAGNOSTIC_LOG_ENABLED开关控制,排查完可以关掉。

local NETLOG_BUFFER = {}
local NETLOG_FILE_PATH = nil
local NETLOG_FLUSH_INTERVAL = 30 -- 攒够这么多行才真正写一次文件,不是每行都unction love.filesystem.append,减少IO次数
local NETLOG_PENDING_COUNT = 0

-- 开一份新的网络诊断日志(清空旧内容),握手完成、第一次进入正式对局时调用一次
function rollback_netlog_open()
    if not NETWORK_DIAGNOSTIC_LOG_ENABLED then
        return
    end
    local filename = "rollback_netlog_" .. tostring(NETWORK_MATCH_SIDE or "unknown") .. ".txt"
    love.filesystem.write(filename,"")
    NETLOG_FILE_PATH = filename
    NETLOG_BUFFER = {}
    NETLOG_PENDING_COUNT = 0
    print("[rollback_netlog] 本局网络诊断日志:" .. love.filesystem.getSaveDirectory() .. "/" .. filename)
end

-- 把缓冲区里的行真正写进文件,清空缓冲区
function rollback_netlog_flush()
    if not NETWORK_DIAGNOSTIC_LOG_ENABLED or not NETLOG_FILE_PATH then
        return
    end
    if #NETLOG_BUFFER == 0 then
        return
    end
    love.filesystem.append(NETLOG_FILE_PATH,table.concat(NETLOG_BUFFER,"\n") .. "\n")
    NETLOG_BUFFER = {}
end

-- 对局结束/退出游戏时调用:把缓冲区里剩下的行也落盘,避免最后几行因为没攒够
-- flush阈值而丢在内存里(关游戏窗口的瞬间这些数据会直接丢失)
function rollback_netlog_flush_all()
    rollback_netlog_flush()
end

local function rollback_netlog_record(line)
    if not NETWORK_DIAGNOSTIC_LOG_ENABLED then
        return
    end
    table.insert(NETLOG_BUFFER,line)
    NETLOG_PENDING_COUNT = NETLOG_PENDING_COUNT + 1
    if NETLOG_PENDING_COUNT >= NETLOG_FLUSH_INTERVAL then
        NETLOG_PENDING_COUNT = 0
        rollback_netlog_flush()
    end
end

-- 每个真实tick记一行:这一帧是不是在原地卡住等同步(is_sync),当前预测差距(gap)
-- 和预测窗口上限,当前实际生效的input delay帧数,测得的网络延迟滑动平均。
-- is_sync=true的那几行如果连续出现很多次,就说明"冻结"是设计内的正常卡住等同步行为,
-- 只是因为ROLLBACK_MAX_PREDICTION_FRAMES=7这么小,卡住状态理应很快结束——如果这里
-- 看到is_sync=true持续了几十行,说明"卡住判断"本身有问题,值得继续往下查。
function rollback_netlog_tick(frame,is_sync)
    if not NETWORK_DIAGNOSTIC_LOG_ENABLED then
        return
    end
    local gap = ROLLBACK_CURRENT_FRAME - ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME
    local latency_display = "nil"
    if NETWORK_MEASURED_LATENCY_EMA ~= nil then
        latency_display = string.format("%.2f",NETWORK_MEASURED_LATENCY_EMA)
    end
    rollback_netlog_record(string.format(
        "TICK\tframe=%d\tgap=%d\tsync=%s\tdelay=%d\tlatency=%s",
        frame,gap,tostring(is_sync),NETWORK_INPUT_DELAY_FRAMES,latency_display
    ))
end

-- 每收到一个"比之前更新"的对面确认帧,记一行(帧号+打包后的指令值)。
-- 如果这里显示确认包其实一直在稳定到达(没有长时间断流),但角色位置还是冻结了很久,
-- 就说明问题不在"收不到确认",而在"收到确认之后没有正确触发/完成回滚纠正"。
function rollback_netlog_confirm(frame,packed)
    if not NETWORK_DIAGNOSTIC_LOG_ENABLED then
        return
    end
    rollback_netlog_record(string.format("CONFIRM\tframe=%d\tpacked=%s",frame,tostring(packed)))
end

-- 每次rollback_step_and_resync真正找到了不一致、触发了一次回滚纠正时记一行
-- (起始帧、结束帧、跨度)。如果这里看到一次性的大跨度回滚(比如跨度40+帧),
-- 正好对应之前日志里"冻结很久、突然一次性跳到正确位置"的现象——这就直接证实了
-- "冻结期间预测一直是错的,但迟迟没有被纠正,直到一次性的大回滚才修正"这个假设。
function rollback_netlog_resync(start_frame,end_frame)
    if not NETWORK_DIAGNOSTIC_LOG_ENABLED then
        return
    end
    rollback_netlog_record(string.format(
        "RESYNC\tstart=%d\tend=%d\tspan=%d",start_frame,end_frame,end_frame - start_frame + 1
    ))
end
```

## 四、修改文件的详细 Diff

### main.lua  (+14 / -1)
```diff
--- a/main.lua
+++ b/main.lua
@@ -93,11 +93,24 @@
 		if love.timer then love.timer.sleep(DEBUG_LAST_SLEEP) end
 	end
 end
-function love.load()
+function love.load(parsed_args,raw_args)
 	-- 启动时的暖机(见 update_general_use_functions/warm_up.lua)
 	init_warm_up()
 	-- 所有可调配置都在 scenes/_scene_config 下,启动时一次性全部加载
 	require_all_in_folder("scenes/_scene_config")
+	-- 联机测试用:命令行传 --side=L 或 --side=R 覆盖 _game_scenel_config.lua 里的默认值,
+	-- 不用改代码就能让两台机器分别跑L/R两侧(例如 love . --side=R)。
+	if raw_args then
+		for i = 1,#raw_args do
+			if raw_args[i] == "--side=L" then
+				NETWORK_MATCH_SIDE = "L"
+				NETWORK_OTHER_SIDE = "R"
+			elseif raw_args[i] == "--side=R" then
+				NETWORK_MATCH_SIDE = "R"
+				NETWORK_OTHER_SIDE = "L"
+			end
+		end
+	end
 	init_input()
 	-- read save data
 	read_volume_config()
```

### scenes/_scene_config/_debug_config.lua  (+4 / -0)
```diff
--- a/scenes/_scene_config/_debug_config.lua
+++ b/scenes/_scene_config/_debug_config.lua
@@ -40,3 +40,7 @@
 DEBUG_CACHE_VALUES = {}
 -- \u5c0f\u952e\u76d8 1/2/3 \u5207\u6362 GAME_MODE(\u8bad\u7ec3/\u672c\u5730/\u8054\u673a)\u7684\u8c03\u8bd5\u5f00\u5173
 DEBUG_GAME_MODE_STATE = "Released"
+-- 联机对局双方状态同步调试记录(见 rollback_debug_log.lua)。
+-- true时每帧都会把LP/RP/舞台状态序列化落盘,方便事后拿两边的txt比对找分歧帧;
+-- 排查完同步问题后可以直接改成false,省掉每帧序列化的开销,不用删代码。
+ROLLBACK_DEBUG_LOG_ENABLED = true
```

### scenes/_scene_config/_game_scenel_config.lua  (+30 / -7)
```diff
--- a/scenes/_scene_config/_game_scenel_config.lua
+++ b/scenes/_scene_config/_game_scenel_config.lua
@@ -13,20 +13,42 @@
 -- network
 NETWORK_MATCH_SIDE = "L"
 NETWORK_OTHER_SIDE = "R"
+-- IP/端口和 _UDP_network_example 的 port_L / port_R 完全一致(同一对已经验证过能双向通信的
+-- Tailscale地址):当前这台机器是哪一侧,看NETWORK_MATCH_SIDE——
+-- 跑在100.64.35.24这台机器上的进程应该设NETWORK_MATCH_SIDE="L",
+-- 跑在100.107.251.49这台机器上的进程应该设NETWORK_MATCH_SIDE="R"。
+-- main.lua的love.load也支持用命令行参数 --side=L / --side=R 覆盖,不需要改代码重新切换。
+NETWORK_IP_TABLE = {}
+NETWORK_IP_TABLE["L"] = {local_ip = "100.64.35.24",local_port = 28961,remote_ip = "100.107.251.49",remote_port = 28960}
+NETWORK_IP_TABLE["R"] = {local_ip = "100.107.251.49",local_port = 28960,remote_ip = "100.64.35.24",remote_port = 28961}
+NETWORK_INITED = false -- 本局UDP是否已经建立
+NETWORK_MATCH_STARTED = false -- 是否已经完成过一次开局握手同步
+-- rollback_netcode(GGPO风格输入预测/回滚,详见 rollback_netcode.lua)
 ROLLBACK_INPUT_TABLE = {}
 ROLLBACK_INPUT_STATE_TABLE = {}
 ROLLBACK_GAME_CACHE_TABLE = {}
--- rollback_netcode(GGPO风格输入预测/回滚,详见 rollback_netcode.lua)
-NETWORK_LOCAL_IP = "127.0.0.1"
-NETWORK_LOCAL_PORT = 28960
-NETWORK_REMOTE_IP = "127.0.0.1"
-NETWORK_REMOTE_PORT = 28961
-ROLLBACK_MAX_PREDICTION_FRAMES = 8 -- 预测超过这么多帧还没等到对面确认输入就暂停同步
+-- 预测超过这么多帧还没等到对面确认输入就原地卡住等同步,也是rollback_step_and_resync
+-- 一次最多要连续重算多少帧(回滚burst越长,draw()只画burst结束那一刻的问题越明显——
+-- 角色奔跑中卡住、追上后瞬间跳到新位置、中间的刹车转身过渡动作全被夹在burst里一次性
+-- 模拟完但从没被画出来)。之前为了扛住Tailscale中继的高延迟调到过16帧,但burst越长,
+-- 这种"看起来跳过了中间动作"的现象就越明显。现在调回7,用NETWORK_INPUT_DELAY_FRAMES
+-- (见下面)主动吸收预测窗口扛不住的那部分延迟,而不是一路把预测窗口撑大。
+ROLLBACK_MAX_PREDICTION_FRAMES = 7
 ROLLBACK_CURRENT_FRAME = 0 -- 本机已经模拟到的帧号,进入online_match时清零
 ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME = -1 -- 已确认(非预测)的对方最新帧号
 ROLLBACK_RESIMULATING = false -- 回滚重新模拟期间为true,方便特效/音效代码跳过重复触发
-NETWORK_ROLLBACK_INITED = false -- 本局UDP是否已经建立
-NETWORK_ROLLBACK_MATCH_STARTED = false -- 是否已经完成过一次开局握手同步
+-- GGPO风格的input delay(详见rollback_netcode.lua里的rollback_sample_raw_local_input/
+-- rollback_update_input_delay_target):故意让本机操作生效延后这么多帧,用这点固定、
+-- 可预期的延迟去换"更少触发大跨度回滚"的概率——网络抖动经常能被这段缓冲区提前吸收掉,
+-- 不用等真正模拟到那一帧才发现预测错了、再回滚一大段。
+-- 分配原则:ROLLBACK_MAX_PREDICTION_FRAMES这部分预测窗口是"免费"的(代价只是偶尔的小
+-- 范围回滚,基本看不出来),只有测得的真实延迟超过这个预算时,才用输入延迟去补上超出
+-- 的部分,优先把"免费"的那部分让给预测窗口扛,尽量减少玩家能直接感觉到的操作延迟。
+NETWORK_INPUT_DELAY_FRAMES = 0 -- 当前实际生效的延迟帧数,由rollback_update_input_delay_target动态调整
+NETWORK_INPUT_DELAY_FRAMES_MAX = 6 -- 延迟帧数的硬上限,超过这个说明网络确实太差,交给"卡住等同步"兜底,不再无止境加大手感延迟
+NETWORK_MEASURED_LATENCY_EMA = nil -- 延迟的指数滑动平均(单位:帧),nil表示还没有任何样本
+NETWORK_INPUT_DELAY_QUEUE = {} -- input delay的提前登记队列,key是"生效目标帧号",value是打包后的指令
+NETWORK_INPUT_DELAY_RECOMPUTE_COUNTER = 0 -- 节流计数器:隔几个真实tick才重新评估一次delay,避免手感本身忽快忽慢
 -- draw & HUD
 ROUND_COUNTER = 1
 ROUND_FT = 2
```

### scenes/game_scene/_common/common_functions.lua  (+43 / -1)
```diff
--- a/scenes/game_scene/_common/common_functions.lua
+++ b/scenes/game_scene/_common/common_functions.lua
@@ -2171,4 +2171,46 @@
         obj_char_game_scene_char_RP["contrast"] = 1
     end
     preset_game_scene_training()
-end
+end
+-- online_match(以及之后local_match接上时也能直接用)的"新一局比赛开始"初始化。
+-- 这个函数要解决的问题:之前的联机流程里,角色/舞台的初始状态完全来自
+-- char_select->load_scene->game_scene这条异步的场景切换(每台机器各走各的真实时钟,
+-- 耗时不保证一致),直到握手完成那一刻都没有一次"双方都执行同一段确定性代码、
+-- 把状态拉回到完全相同的起点"的步骤——全靠"加载时写的是同一批硬编码默认值"这个隐性假设
+-- 撑着,一旦以后加了对局中/局间的其他逻辑(连不上重连、下一局不重新走场景切换等),
+-- 这个隐性假设随时可能被破坏,回滚算法的"同输入同状态"前提也就没了保证。
+-- 所以显式写一个"和训练模式debug重置"对应的match版本,在开局握手完成(双方都确认同步)
+-- 那一刻被双方各自调用一次,不依赖任何本机实时输入或本机独有状态,保证两边跑完
+-- 这个函数后内存里的角色/舞台状态逐字节一致。
+-- 和训练模式版本的关键区别:不读取DEBUG_TRAINNING_SPAWN_*(那些是靠L侧键盘实时输入
+-- 决定出生点,两台机器的按键状态不可能保证一致,绝对不能用在这里),直接用对称的
+-- 标准开局站位(和load_game_scene_obj_char_LP/RP里硬编码的默认值一致:LP x=-320朝右,
+-- RP x=320朝左)。
+function common_game_scene_init_chars_match()
+    load_game_scene_common_obj()
+    load_game_scene_common_anim()
+    if CHAR_SELECT_LR["L"] == CHAR_SELECT_LR["R"] then
+        obj_char_game_scene_char_RP["brightness"] = -0.5
+        obj_char_game_scene_char_RP["brightness_const"] = -0.5
+        obj_char_game_scene_char_RP["brightness_overdrive_const"] = -0.3
+        obj_char_game_scene_char_RP["contrast"] = 1
+    end
+    ROUND_COUNTER = 1
+    WIN_MARK["L"] = 0
+    WIN_MARK["R"] = 0
+    MATCH_POINT["L"] = 0
+    MATCH_POINT["R"] = 0
+    common_game_scene_HUD_timer_reset()
+    -- 输入边缘检测状态机(是否刚按下/正在按住/刚松开)必须在这里(真正握手完成、双方
+    -- 确认同步的那一刻)清零,不能只在init_rollback_netcode()里清——那是握手开始前的
+    -- 更早时间点,握手等待期间(NETWORK_MATCH_STARTED还是false)input_sys.lua里的
+    -- update_input()仍然会按真实时间继续驱动这个状态机(两边玩家各自在等待画面上
+    -- 随便乱按真实键盘),等走到这里时早就被覆盖成两边不一致的值了。这里才是双方
+    -- 逻辑上真正对齐的同一个时刻,必须在这里兜底清零一次,保证第一个正式对局帧的
+    -- 边缘检测起点在两台机器上逐字节一致。
+    for i = 1,20 do
+        INPUT_SYS_CURRENT_COMMAND_STATE["L"][INPUT_SYS_COMMAND_TABLE[i]] = "Released"
+        INPUT_SYS_CURRENT_COMMAND_STATE["R"][INPUT_SYS_COMMAND_TABLE[i]] = "Released"
+    end
+    preset_game_scene_match()
+end
```

### scenes/game_scene/_common/draw_functions.lua  (+33 / -0)
```diff
--- a/scenes/game_scene/_common/draw_functions.lua
+++ b/scenes/game_scene/_common/draw_functions.lua
@@ -227,6 +227,39 @@
     local text_height = font:getHeight()
     love.graphics.setColor(1,1,1,opacity)
     love.graphics.print(text,w/2 - text_width/2,h/2 - text_height/2)
+    -- 调试信息:当前是哪一侧、绑定的本机/对面IP端口、bind是否成功。
+    -- 两边都配成了同一侧(都是L或都是R)时,其中一边的setsockname会静默bind失败,
+    -- 永远卡在同步中——这行字就是用来一眼看出这种情况,不用去翻控制台。
+    if NETWORK_IP_TABLE and NETWORK_MATCH_SIDE then
+        local ip_config = NETWORK_IP_TABLE[NETWORK_MATCH_SIDE]
+        local debug_text = string.format(
+            "side=%s  local=%s:%s  remote=%s:%s",
+            tostring(NETWORK_MATCH_SIDE),
+            tostring(ip_config and ip_config["local_ip"]),tostring(ip_config and ip_config["local_port"]),
+            tostring(ip_config and ip_config["remote_ip"]),tostring(ip_config and ip_config["remote_port"])
+        )
+        debug_text = debug_text .. string.format(
+            "  handshake=%s  match_started=%s",tostring(NETWORK_HANDSHAKE_RECEIVED),tostring(NETWORK_MATCH_STARTED)
+        )
+        debug_text = debug_text .. string.format(
+            "  gap=%s/%s",tostring(ROLLBACK_CURRENT_FRAME - ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME),tostring(ROLLBACK_MAX_PREDICTION_FRAMES)
+        )
+        -- input delay诊断:delay=当前实际生效的延迟帧数,latency=测得的网络延迟
+        -- 滑动平均(帧数,未显示表示还没有样本)
+        local latency_display = "none"
+        if NETWORK_MEASURED_LATENCY_EMA ~= nil then
+            latency_display = string.format("%.1f",NETWORK_MEASURED_LATENCY_EMA)
+        end
+        debug_text = debug_text .. string.format(
+            "  delay=%s  latency=%s",tostring(NETWORK_INPUT_DELAY_FRAMES),latency_display
+        )
+        if NETWORK_BIND_OK == false then
+            debug_text = debug_text .. "  [BIND FAILED] " .. tostring(NETWORK_BIND_ERROR)
+            love.graphics.setColor(1,0.3,0.3,opacity)
+        end
+        local debug_text_width = font:getWidth(debug_text)
+        love.graphics.print(debug_text,w/2 - debug_text_width/2,h/2 - text_height/2 + text_height + 4)
+    end
     love.graphics.setColor(1,1,1,1)
 end
 -- x_y_z_opacity_sx_sy_r_f
```

### scenes/game_scene/_common/main_blocks.lua  (+137 / -15)
```diff
--- a/scenes/game_scene/_common/main_blocks.lua
+++ b/scenes/game_scene/_common/main_blocks.lua
@@ -526,22 +526,92 @@
 -- 由 update_game_scene_online_match_main 驱动。
 
 -- 过场阶段用:收发+预测这一帧的对面输入,不打快照(过场没有命中判定,不需要回滚)
+-- 联机对局"卡住等同步"的屏幕提示:淡入/保持,给intro阶段和main()共用,
+-- 避免好几个update_block各自重复一遍HUD状态机代码。
+function rollback_online_match_stall_hud_show()
+    local obj_sync_hud = obj_HUD_game_scene_rollback_data_synchronizing
+    if obj_sync_hud["state"] ~= "stalling" then
+        init_point_linear_anim_with(
+            obj_sync_hud,anim_UI_point_linear_game_scene_rollback_sync_ease_in_opacity_0_1
+        )
+        obj_sync_hud["state"] = "stalling"
+    else
+        point_linear_animator(
+            obj_sync_hud,anim_UI_point_linear_game_scene_rollback_sync_ease_in_opacity_0_1
+        )
+    end
+end
+-- 卡住结束后让提示ease_out,给intro阶段和main()共用
+function rollback_online_match_stall_hud_hide_if_needed()
+    local obj_sync_hud = obj_HUD_game_scene_rollback_data_synchronizing
+    if obj_sync_hud["state"] == "stalling" then
+        init_point_linear_anim_with(
+            obj_sync_hud,anim_UI_point_linear_game_scene_rollback_sync_ease_out_opacity_1_0
+        )
+        obj_sync_hud["state"] = "ease_out"
+    elseif obj_sync_hud["state"] == "ease_out" then
+        point_linear_animator(
+            obj_sync_hud,anim_UI_point_linear_game_scene_rollback_sync_ease_out_opacity_1_0
+        )
+        if get_point_linear_anim_end_state(
+            obj_sync_hud,anim_UI_point_linear_game_scene_rollback_sync_ease_out_opacity_1_0
+        ) then
+            obj_sync_hud["state"] = "default"
+        end
+    end
+end
+-- 过场阶段用:收发+预测这一帧的对面输入,不打快照(过场没有命中判定,不需要回滚)。
+-- 返回true表示这一帧正常推进(调用方应该照常跑剩下的过场逻辑,并让SCENE_TIMER+1);
+-- 返回false表示预测窗口追不上,这一帧原地卡住(调用方应该直接return,
+-- 跳过SCENE_TIMER自增和所有过场视觉/角色更新)。
+--
+-- 这是修复"双方异世界"问题的关键一环:之前这个函数完全没有节流,两边各自按自己的
+-- 真实时钟推进intro阶段的帧号,只要其中一边实际的love.update()调用节奏比另一边快
+-- (哪怕只快一点点,比如掉帧、vsync差异、系统调度抖动累积),intro结束、进入正式
+-- 对局(main)时两边的ROLLBACK_CURRENT_FRAME就已经不对齐了——这个偏移量会一直带
+-- 到对局里,导致"标着同一个帧号的两份记录"其实对应着双方完全不同的真实模拟时刻,
+-- 也就是"双方异世界"(实测日志里frame=10时两边角色的动画计数器f已经差了25,
+-- 正是这个偏移造成的)。现在intro阶段也套用和main()完全一样的节流规则
+-- (rollback_is_synchronizing()),确保从握手完成那一刻起,两边的帧号就严格锁在
+-- 同一个预测窗口内,不会在intro期间偷偷跑出偏移。
 function rollback_online_match_advance_intro_frame()
     rollback_receive_remote_inputs()
+    -- input delay相关:这两个必须每个真实tick都调用一次(不管下面是卡住还是正常推进),
+    -- 一个负责动态调整延迟帧数,一个负责把"现在"的按键提前登记到延迟目标帧上,
+    -- 详见rollback_netcode.lua里的注释
+    rollback_update_input_delay_target()
+    rollback_sample_raw_local_input()
     local frame = ROLLBACK_CURRENT_FRAME
+    if rollback_is_synchronizing() then
+        -- 卡住期间每个真实帧都重新记录一次,内部会从input delay队列读取,
+        -- 不会丢失卡住期间瞬间按下又松开的操作
+        local local_packed = rollback_record_local_input(frame)
+        rollback_send_local_input(frame,local_packed)
+        rollback_apply_remote_input_for_frame(frame)
+        rollback_online_match_stall_hud_show()
+        return false
+    end
+    rollback_online_match_stall_hud_hide_if_needed()
     local local_packed = rollback_record_local_input(frame)
     rollback_send_local_input(frame,local_packed)
     rollback_apply_remote_input_for_frame(frame)
+    -- 过场阶段从来不会被回滚重算(没有snapshot/restore),所以这里不用担心历史状态
+    -- 还原的问题,只是单纯顺着每一帧各自的数据往前跑一次边缘检测——但仍然需要显式调用,
+    -- 否则会继续吃之前input_sys.lua里"按真实帧算、比这一帧的网络数据晚了一拍"那个bug
+    -- (过场阶段同样读取INPUT_SYS_CURRENT_COMMAND_STATE,比如annoucer_ease_in里
+    -- 保存输入缓存的那几步)
+    rollback_input_sys_drive_frame(frame)
     ROLLBACK_CURRENT_FRAME = frame + 1
+    return true
 end
 
 -- 用于检测如果当前输入同步/回滚追不上(或者还没完成开局握手)时暂停游戏的update_block:
 -- ease_in HUD_rollback_data_synchronizing在屏幕中央,同步结束后ease_out,再继续游戏
 function update_game_scene_online_match_synchronizing()
     state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
-    if not NETWORK_ROLLBACK_INITED then
+    if not NETWORK_INITED then
         init_rollback_netcode()
-        NETWORK_ROLLBACK_INITED = true
+        NETWORK_INITED = true
     end
     -- 握手/失步重连阶段:只收发,不跑游戏模拟
     rollback_receive_remote_inputs()
@@ -557,7 +627,9 @@
             obj["state"] = "holding"
         end
     elseif obj["state"] == "holding" then
-        if not rollback_is_synchronizing() then
+        -- 开局第一次用NETWORK_HANDSHAKE_RECEIVED判断链路是否已通,中途失步重连后(已经
+        -- NETWORK_MATCH_STARTED)才改用真实帧号的rollback_is_synchronizing(),避免死锁
+        if rollback_sync_ready() then
             init_point_linear_anim_with(
                 obj,anim_UI_point_linear_game_scene_rollback_sync_ease_out_opacity_1_0
             )
@@ -571,12 +643,19 @@
             obj,anim_UI_point_linear_game_scene_rollback_sync_ease_out_opacity_1_0
         ) then
             obj["state"] = "default"
-            if NETWORK_ROLLBACK_MATCH_STARTED then
+            if NETWORK_MATCH_STARTED then
                 -- 对局中途失步,追上后回到战斗
                 current_update_block = update_game_scene_online_match_main
             else
                 -- 开局握手完成,第一次进入正式对局流程
-                NETWORK_ROLLBACK_MATCH_STARTED = true
+                -- 关卡/角色初始化:双方各自在这个逻辑上完全相同的时刻调用同一个确定性函数,
+                -- 把状态拉回到完全一致的标准开局起点(不依赖char_select->load_scene这段
+                -- 各走各的真实时钟的异步过程留下的状态),详见common_game_scene_init_chars_match
+                common_game_scene_init_chars_match()
+                if rollback_debug_log_open then
+                    rollback_debug_log_open()
+                end
+                NETWORK_MATCH_STARTED = true
                 SCENE_TIMER = 0
                 ROLLBACK_CURRENT_FRAME = 0
                 current_update_block = update_game_scene_online_match_before_ease_in
@@ -591,7 +670,9 @@
     end
 end
 function update_game_scene_online_match_before_ease_in()
-    rollback_online_match_advance_intro_frame()
+    if not rollback_online_match_advance_intro_frame() then
+        return
+    end
     SCENE_TIMER = SCENE_TIMER + 1
     state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
     -- 状态出口
@@ -611,7 +692,9 @@
     end
 end
 function update_game_scene_online_match_black_solid_ease_in()
-    rollback_online_match_advance_intro_frame()
+    if not rollback_online_match_advance_intro_frame() then
+        return
+    end
     SCENE_TIMER = SCENE_TIMER + 1
     state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
     update_game_scene_char()
@@ -631,7 +714,9 @@
     end
 end
 function update_game_scene_online_match_annoucer_ease_in()
-    rollback_online_match_advance_intro_frame()
+    if not rollback_online_match_advance_intro_frame() then
+        return
+    end
     SCENE_TIMER = SCENE_TIMER + 1
     state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
     update_game_scene_char()
@@ -721,30 +806,58 @@
         obj_HUD_game_scene_timer["state"] = "off"
     end
 end
+-- online_match对局中(NETWORK_MATCH_STARTED已经为true)的主循环。
+-- 重要修正:预测窗口追不上对面时,这里"原地卡住"不推进模拟,但继续用真实帧号收发网络数据
+-- (不切换current_update_block、不发送无意义的占位包)。
+-- 之前的实现是切到update_game_scene_online_match_synchronizing整场景、改发"-1-0"这种假包,
+-- 这会导致"卡住的一方冻结了自己的帧号计数器,但对面毫不知情继续推进",
+-- 恢复后两边对"第N帧"的理解永久错位——你的输入被套用到对面完全不同的时间点,
+-- 模拟结果从此天差地别(双方异世界)。现在改成不切场景、不换协议,只是单纯不推进
+-- rollback_online_match_main_core(),这才是GGPO"stall"该有的行为:帧号语义全程不变,
+-- 对面能看到"你还在,只是慢了",追上后自然恢复,不会有永久错位。
 function update_game_scene_online_match_main()
     rollback_receive_remote_inputs()
+    -- input delay相关:这两个必须每个真实tick都调用一次(不管下面是卡住还是正常推进),
+    -- 一个负责动态调整延迟帧数,一个负责把"现在"的按键提前登记到延迟目标帧上,
+    -- 详见rollback_netcode.lua里的注释
+    rollback_update_input_delay_target()
+    rollback_sample_raw_local_input()
     local frame = ROLLBACK_CURRENT_FRAME
+    if rollback_is_synchronizing() then
+        -- 卡住期间每个真实帧都重新调用一次rollback_record_local_input,
+        -- 它内部会从input delay队列读取,不会丢失卡住期间瞬间按下又松开的操作
+        -- (见rollback_netcode.lua里的详细注释)
+        local local_packed = rollback_record_local_input(frame)
+        rollback_send_local_input(frame,local_packed)
+        rollback_apply_remote_input_for_frame(frame)
+        rollback_online_match_stall_hud_show()
+        return
+    end
+    rollback_online_match_stall_hud_hide_if_needed()
     rollback_snapshot_state(frame)
     local local_packed = rollback_record_local_input(frame)
     rollback_send_local_input(frame,local_packed)
     rollback_apply_remote_input_for_frame(frame)
-    rollback_online_match_main_core()
+    rollback_online_match_main_core(frame)
+    -- 调试记录(见rollback_debug_log.lua):这一帧刚结算完的状态先记一份(后面如果
+    -- 触发回滚,下面的rollback_step_and_resync重算时会覆盖掉这个记录)
+    if rollback_debug_log_capture then rollback_debug_log_capture(frame) end
     -- 检查刚刚收到的对面"真实"输入里有没有和之前预测不一致的帧,
     -- 有的话就回滚到那一帧重新模拟到现在
     rollback_step_and_resync(frame,rollback_online_match_main_core)
     rollback_trim_history(frame - ROLLBACK_MAX_PREDICTION_FRAMES)
+    -- 把越过回滚阈值、确定不会再被改动的帧落盘(和上面trim用的是同一个阈值)
+    if rollback_debug_log_flush_up_to then
+        rollback_debug_log_flush_up_to(frame - ROLLBACK_MAX_PREDICTION_FRAMES)
+    end
     ROLLBACK_CURRENT_FRAME = frame + 1
-    if rollback_is_synchronizing() then
-        obj_HUD_game_scene_rollback_data_synchronizing["state"] = "default"
-        current_update_block = update_game_scene_online_match_synchronizing
-    end
 end
 -- online_match的确定性模拟核心,正常推进和回滚重新模拟都调用这一个函数。
 -- 和training_main几乎一致,只是去掉了"训练模式假人"相关的DEBUG_TRAINNING_*覆盖逻辑
 -- (在线对战双方都是真实玩家输入,不应该被这些调试开关影响),
 -- 并且把SCENE_TIMER/场景遮罩循环这类纯表现、与命中判定无关的状态在重新模拟时跳过,
 -- 避免回滚时被多算。
-function rollback_online_match_main_core()
+function rollback_online_match_main_core(frame)
     -- 获得输入 更新角色 状态 速度 和 碰撞盒
     -- 更新VFX
     -- loop * COLLIDE_TICK
@@ -767,6 +880,11 @@
         state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
         SCENE_TIMER = SCENE_TIMER + 1
     end
+    -- 按"这一帧"专属的数据跑一次边缘检测(是否刚按下/正在按住/刚松开),不管这是第一次
+    -- 正常推进还是回滚之后第N次重新模拟这一帧,结果都只取决于frame自己的数据和
+    -- rollback_snapshot_state/rollback_restore_state保存/还原的历史状态,详见
+    -- rollback_netcode.lua里rollback_input_sys_drive_frame的注释
+    rollback_input_sys_drive_frame(frame)
     local char_LP = obj_char_game_scene_char_LP
     local char_RP = obj_char_game_scene_char_RP
     -- 获得输入 更新角色 状态 速度 和 碰撞盒
@@ -1023,7 +1141,11 @@
     end
 end
 function update_game_scene_online_match_wallbreak()
-    rollback_online_match_advance_intro_frame()
+    -- 虽然函数名带"intro",但这个场景没有命中判定/快照,复用同一套"收发+预测,
+    -- 不推进就stall"逻辑是对的——道理和intro阶段完全一样,同样需要节流防止帧号错位。
+    if not rollback_online_match_advance_intro_frame() then
+        return
+    end
     local obj_stage_main = obj_stage_game_scene_main
     -- movie_cover_loop
     state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
```

### update_general_use_functions/audio_volume.lua  (+6 / -0)
```diff
--- a/update_general_use_functions/audio_volume.lua
+++ b/update_general_use_functions/audio_volume.lua
@@ -32,7 +32,13 @@
 function update_SFX_VOLUME(obj)
     obj["audio"]:setVolume(obj[1]*SFX_VOLUME/10)
 end
+-- 回滚重新模拟期间会把同一帧的命中/状态逻辑再跑一次,但这不是"真的又发生了一次",
+-- 玩家只应该听到一次声音;真正第一次(非重算)跑到这一帧时ROLLBACK_RESIMULATING是false,
+-- 声音已经在那次播放过了,重新模拟时直接跳过即可。
 function play_obj_audio(obj)
+    if ROLLBACK_RESIMULATING then
+        return
+    end
     love.audio.stop(obj["audio"])
     love.audio.play(obj["audio"])
 end
```

### update_general_use_functions/debug.lua  (+2 / -2)
```diff
--- a/update_general_use_functions/debug.lua
+++ b/update_general_use_functions/debug.lua
@@ -22,8 +22,8 @@
                 GAME_MODE = 2
                 SCENE_TIMER = 0
                 ROLLBACK_CURRENT_FRAME = 0
-                NETWORK_ROLLBACK_INITED = false
-                NETWORK_ROLLBACK_MATCH_STARTED = false
+                NETWORK_INITED = false
+                NETWORK_MATCH_STARTED = false
                 obj_HUD_game_scene_rollback_data_synchronizing["state"] = "default"
                 current_update_block = update_game_scene_online_match_synchronizing
             end
```

### update_general_use_functions/game_duration.lua  (+6 / -1)
```diff
--- a/update_general_use_functions/game_duration.lua
+++ b/update_general_use_functions/game_duration.lua
@@ -60,6 +60,11 @@
 function modify_quit_game_reocrd()
     function love.quit()
         write_game_duration_record()
+        -- 联机同步调试日志(见rollback_debug_log.lua):把还没越过回滚阈值、一直留在
+        -- 内存里的最后几帧也落盘,不然关窗口的瞬间这些数据会直接丢失
+        if rollback_debug_log_flush_all then
+            rollback_debug_log_flush_all()
+        end
         return false
     end
-end
+end
```

### update_general_use_functions/input_sys.lua  (+11 / -2)
```diff
--- a/update_general_use_functions/input_sys.lua
+++ b/update_general_use_functions/input_sys.lua
@@ -68,8 +68,17 @@
     get_input_sys_current_command(INPUT_SYS_CURRENT_COMMAND["L"],INPUT_SYS_CURRENT_CONTROLLER["L"])
     get_input_sys_current_command(INPUT_SYS_CURRENT_COMMAND["R"],INPUT_SYS_CURRENT_CONTROLLER["R"])
     --输入状态机
-    state_machine_input(INPUT_SYS_CURRENT_COMMAND_STATE["L"],INPUT_SYS_CURRENT_COMMAND["L"])
-    state_machine_input(INPUT_SYS_CURRENT_COMMAND_STATE["R"],INPUT_SYS_CURRENT_COMMAND["R"])
+    -- 联机对局进行中(NETWORK_MATCH_STARTED)时不在这里跑边缘检测:这里是"每个真实帧跑一次",
+    -- 但一次回滚可能要在同一个真实帧里连续重新模拟好几个历史帧,如果边缘检测(是否刚按下)
+    -- 只在这里算一次,那些历史帧会全部共用同一份"是否刚按下"的判断,而不是各自历史上
+    -- 真实发生的按键序列——这正是GGPO rollback要求"同输入=同状态"但这里被破坏的地方。
+    -- 联机对局中改为由rollback_input_sys_drive_frame(frame)按"每个被模拟的帧"驱动
+    -- (在rollback_netcode.lua里,随update_game_scene_online_match_main和
+    -- rollback_online_match_advance_intro_frame调用),这里就不要重复/抢先算一遍。
+    if GAME_MODE ~= 2 or not NETWORK_MATCH_STARTED then
+        state_machine_input(INPUT_SYS_CURRENT_COMMAND_STATE["L"],INPUT_SYS_CURRENT_COMMAND["L"])
+        state_machine_input(INPUT_SYS_CURRENT_COMMAND_STATE["R"],INPUT_SYS_CURRENT_COMMAND["R"])
+    end
 end
 --将手柄按键的值转化为指令表内的数值
 function get_joystick_buttom_command(js,button_name)
```

### update_general_use_functions/rollback_netcode.lua  (+266 / -9)
```diff
--- a/update_general_use_functions/rollback_netcode.lua
+++ b/update_general_use_functions/rollback_netcode.lua
@@ -1,4 +1,11 @@
 local socket = require "socket"
+-- 快照时按引用保留、不逐层深拷贝的字段:
+-- character_animation是角色创建一次动作后就不再被原地修改的只读关键帧表(里面存的是闭包函数),
+-- 真正会变化的帧号计数器("f"/"FCT"/"LCT"/"LCD")都存在角色自己身上,不在这张表里,
+-- 所以这里引用保留是安全的,能省掉每帧重复深拷贝一大串关键帧闭包表的开销。
+local ROLLBACK_SNAPSHOT_BY_REFERENCE_KEYS = {
+    ["character_animation"] = true
+}
 -- GGPO 风格的输入预测与回滚(rollback netcode)
 -- 收发用的是和 _UDP_network_example 一样的 LuaSocket UDP:
 --   NETWORK_REMOTE_UDP:send(...) 发给对面
@@ -26,10 +33,39 @@
 
 -- 建立UDP连接并重置所有回滚状态,每次进入online_match时调用一次
 function init_rollback_netcode()
+    local ip_config = NETWORK_IP_TABLE[NETWORK_MATCH_SIDE]
+    -- 关掉上一次可能还开着的socket再建新的。
+    -- 这是"address already in use"的真正来源:每次重新进入update_game_scene_online_match_synchronizing
+    -- 都会调这个函数创建新的socket.udp()并bind,但旧的socket对象只是被Lua垃圾回收,
+    -- 底层OS端口不会立刻释放——如果是在调试阶段反复按小键盘3重试(或者一局刚结束又开新一局),
+    -- 上一个socket可能还占着同一个端口,新的setsockname就会在同一台机器上自己跟自己抢端口失败。
+    if NETWORK_LOCAL_UDP then NETWORK_LOCAL_UDP:close() end
+    if NETWORK_REMOTE_UDP then NETWORK_REMOTE_UDP:close() end
     NETWORK_LOCAL_UDP = socket.udp()
     NETWORK_REMOTE_UDP = socket.udp()
-    NETWORK_LOCAL_UDP:setsockname(NETWORK_LOCAL_IP,NETWORK_LOCAL_PORT)
-    NETWORK_REMOTE_UDP:setpeername(NETWORK_REMOTE_IP,NETWORK_REMOTE_PORT)
+-- setsockname/setpeername在LuaSocket里失败时是"静默返回nil,不会报错崩溃"(典型场景:
+-- 两边都配成了同一侧,这台机器的网卡根本没有NETWORK_IP_TABLE里配的那个本机IP,bind自然失败),
+-- 所以这里一定要检查返回值,把结果记到NETWORK_BIND_OK/NETWORK_BIND_ERROR,
+-- 方便update_game_scene_online_match_synchronizing在屏幕上直接显示出来,不用去翻控制台。
+    local bind_ok,bind_err = NETWORK_LOCAL_UDP:setsockname(ip_config["local_ip"],ip_config["local_port"])
+    local peer_ok,peer_err = NETWORK_REMOTE_UDP:setpeername(ip_config["remote_ip"],ip_config["remote_port"])
+    NETWORK_BIND_OK = (bind_ok ~= nil) and (peer_ok ~= nil)
+    if NETWORK_BIND_OK then
+        NETWORK_BIND_ERROR = nil
+        print(string.format(
+            "[rollback_netcode] side=%s local=%s:%d remote=%s:%d bind_ok",
+            NETWORK_MATCH_SIDE,ip_config["local_ip"],ip_config["local_port"],
+            ip_config["remote_ip"],ip_config["remote_port"]
+        ))
+    else
+        NETWORK_BIND_ERROR = tostring(bind_err or peer_err or "unknown_error")
+        print(string.format(
+            "[rollback_netcode] side=%s local=%s:%d remote=%s:%d BIND_FAILED: %s"..
+            " (本机网卡上没有local_ip这个地址时会这样失败——检查是不是两边都配成了同一侧NETWORK_MATCH_SIDE)",
+            NETWORK_MATCH_SIDE,ip_config["local_ip"],ip_config["local_port"],
+            ip_config["remote_ip"],ip_config["remote_port"],NETWORK_BIND_ERROR
+        ))
+    end
     NETWORK_LOCAL_UDP:settimeout(0)
     NETWORK_REMOTE_UDP:settimeout(0)
     ROLLBACK_INPUT_TABLE = {}
@@ -41,7 +77,43 @@
     ROLLBACK_CURRENT_FRAME = 0
     ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME = -1
     ROLLBACK_RESIMULATING = false
-    NETWORK_ROLLBACK_MATCH_STARTED = false
+    NETWORK_MATCH_STARTED = false
+    NETWORK_HANDSHAKE_RECEIVED = false
+    -- 把边缘检测状态机(是否刚按下/正在按住/刚松开)清回干净的初始状态。
+    -- 不重置的话,开局第一帧的边缘检测起点会是char_select等菜单阶段各自真实时钟下
+    -- 玩家随便乱按留下的状态——两台机器在菜单上按的键不可能一样,这个"起点不一致"
+    -- 会在正式对局第一帧就造成分歧,回滚算法"同输入必然同状态"的前提从源头被破坏。
+    for i = 1,20 do
+        INPUT_SYS_CURRENT_COMMAND_STATE["L"][INPUT_SYS_COMMAND_TABLE[i]] = "Released"
+        INPUT_SYS_CURRENT_COMMAND_STATE["R"][INPUT_SYS_COMMAND_TABLE[i]] = "Released"
+    end
+    -- input delay相关状态一起重置,每次新开一局(或者失步重新握手)都从干净状态开始
+    NETWORK_INPUT_DELAY_QUEUE = {}
+    NETWORK_INPUT_DELAY_FRAMES = 0
+    NETWORK_MEASURED_LATENCY_EMA = nil
+    NETWORK_INPUT_DELAY_RECOMPUTE_COUNTER = 0
+end
+
+-- 联机对局中,按"每一个被模拟的帧"驱动输入边缘检测状态机(是否刚按下/正在按住/刚松开),
+-- 取代input_sys.lua里update_input()按"每一个真实帧"驱动的做法。
+-- 这是修"异世界/指令丢失"问题的关键一环:之前边缘检测只在update_input()里算一次
+-- (每个真实帧一次),但rollback重算时一个真实帧里可能要连续重新模拟好几个历史帧,
+-- 这些历史帧会全部共用同一份"刚按下"判断,而不是各自历史上真实发生的按键序列。
+-- 现在改成每次"确定性模拟一帧"之前,都用这一帧专属的、已经落盘的输入数据
+-- (本机的local_packed、对面的ROLLBACK_INPUT_TABLE)重新跑一次边缘检测,
+-- 不管这一帧是第一次正常推进,还是回滚之后第N次重新模拟,结果都完全只取决于
+-- frame自己的数据和它之前的历史状态(由rollback_snapshot_state/rollback_restore_state
+-- 一起保存/还原),不会受"这是本机第几次真实的love.update()调用"影响。
+function rollback_input_sys_drive_frame(frame)
+    local entry = ROLLBACK_INPUT_STATE_TABLE[frame]
+    local local_packed = (entry and entry["local_packed"]) or 0
+    rollback_unpack_command_table(local_packed,INPUT_SYS_CURRENT_COMMAND[NETWORK_MATCH_SIDE])
+    for i = 1,20 do
+        local command_name = INPUT_SYS_COMMAND_TABLE[i]
+        INPUT_SYS_CURRENT_COMMAND[NETWORK_OTHER_SIDE][command_name] = ROLLBACK_INPUT_TABLE[command_name] or 0
+    end
+    state_machine_input(INPUT_SYS_CURRENT_COMMAND_STATE["L"],INPUT_SYS_CURRENT_COMMAND["L"])
+    state_machine_input(INPUT_SYS_CURRENT_COMMAND_STATE["R"],INPUT_SYS_CURRENT_COMMAND["R"])
 end
 
 -- 把一侧20个指令的0/1状态打包成一个整数,方便一次性比较/收发
@@ -68,17 +140,112 @@
     end
 end
 
--- 记录本帧本机(NETWORK_MATCH_SIDE)的指令,返回打包值方便发送
+-- 用位运算风格的逐位OR,把两个打包值合并(任一方这一位是1,结果就是1)。
+-- 不依赖love2d的bit库,用和rollback_unpack_command_table一样的取模技巧逐位实现,
+-- 保证在任何Lua/LuaJIT环境下都能跑。input delay的队列(NETWORK_INPUT_DELAY_QUEUE)
+-- 就是靠这个函数,把同一个目标帧在卡住等同步期间被多次采样到的按键合并成一份,
+-- 不会丢失卡住期间按下又松开的操作。
+function rollback_pack_command_table_merge_or(packed_a,packed_b)
+    packed_a = packed_a or 0
+    packed_b = packed_b or 0
+    local merged = 0
+    for i = 1,20 do
+        local bit_value = 2^(i - 1)
+        local a_bit = (packed_a % (bit_value*2)) >= bit_value
+        local b_bit = (packed_b % (bit_value*2)) >= bit_value
+        if a_bit or b_bit then
+            merged = merged + bit_value
+        end
+    end
+    return merged
+end
+
+-- GGPO风格的input delay:把"现在"读到的本机按键,提前登记到delay帧之后的目标帧上。
+-- 故意让本机操作生效延后NETWORK_INPUT_DELAY_FRAMES帧,用这点固定、可预期的延迟去换
+-- "更少触发大跨度回滚"的概率——网络抖动经常落在这段缓冲区里被提前吸收掉,不用等真正
+-- 模拟到那一帧才发现预测错了,再触发一次长跨度的回滚重算。
+-- 必须每个真实tick都调用一次(不管这一tick是正常推进还是卡住等同步),写入目标是
+-- "ROLLBACK_CURRENT_FRAME + NETWORK_INPUT_DELAY_FRAMES"这个尚未轮到的未来帧号;
+-- 卡住期间ROLLBACK_CURRENT_FRAME不变,目标帧号也就不变,多次调用会在同一个目标帧上
+-- OR合并(复用rollback_pack_command_table_merge_or),不会丢失卡住期间按下又松开的操作
+-- (这和之前专门为"卡住期间丢指令"问题修的逻辑是同一个原理)。
+function rollback_sample_raw_local_input()
+    local target_frame = ROLLBACK_CURRENT_FRAME + NETWORK_INPUT_DELAY_FRAMES
+    local current_packed = rollback_pack_command_table(INPUT_SYS_CURRENT_COMMAND[NETWORK_MATCH_SIDE])
+    local previous_packed = NETWORK_INPUT_DELAY_QUEUE[target_frame]
+    NETWORK_INPUT_DELAY_QUEUE[target_frame] = rollback_pack_command_table_merge_or(previous_packed,current_packed)
+end
+
+-- 延迟测量(指数滑动平均):每次收到一个"比之前更新"的已确认对方帧号时,
+-- 用"本机当前帧号 - 这帧的帧号"作为一次延迟采样——这个差值本质上就是"这份数据在网络上
+-- 跑了多久,换算成帧数"。用滑动平均而不是瞬时值,避免单次网络抖动把delay改来改去
+-- (频繁变化的延迟本身就是另一种违和感,比稳定的延迟更难受)。
+function rollback_update_latency_estimate(confirmed_frame)
+    local sample = ROLLBACK_CURRENT_FRAME - confirmed_frame
+    if sample < 0 then
+        return
+    end
+    if NETWORK_MEASURED_LATENCY_EMA == nil then
+        NETWORK_MEASURED_LATENCY_EMA = sample
+    else
+        local alpha = 0.1
+        NETWORK_MEASURED_LATENCY_EMA = NETWORK_MEASURED_LATENCY_EMA*(1 - alpha) + sample*alpha
+    end
+end
+
+-- 每隔一段真实时间(不是每个真实tick)重新评估一次应该用多少帧输入延迟来补偿测得的
+-- 网络延迟。分配原则见_game_scenel_config.lua里的注释:预测窗口能"免费"吸收的部分优先
+-- 让它扛,只有测得延迟超出预测窗口预算时才加显式延迟补上超出的部分;且每次最多调整
+-- 1帧,把delay值本身的变化也摊得足够平滑,不会让玩家感觉到"延迟忽然跳了一下"。
+function rollback_update_input_delay_target()
+    NETWORK_INPUT_DELAY_RECOMPUTE_COUNTER = NETWORK_INPUT_DELAY_RECOMPUTE_COUNTER + 1
+    if NETWORK_INPUT_DELAY_RECOMPUTE_COUNTER < 30 then
+        return
+    end
+    NETWORK_INPUT_DELAY_RECOMPUTE_COUNTER = 0
+    if NETWORK_MEASURED_LATENCY_EMA == nil then
+        return
+    end
+    local desired = math.ceil(NETWORK_MEASURED_LATENCY_EMA) - ROLLBACK_MAX_PREDICTION_FRAMES
+    if desired < 0 then
+        desired = 0
+    elseif desired > NETWORK_INPUT_DELAY_FRAMES_MAX then
+        desired = NETWORK_INPUT_DELAY_FRAMES_MAX
+    end
+    if desired > NETWORK_INPUT_DELAY_FRAMES then
+        NETWORK_INPUT_DELAY_FRAMES = NETWORK_INPUT_DELAY_FRAMES + 1
+    elseif desired < NETWORK_INPUT_DELAY_FRAMES then
+        NETWORK_INPUT_DELAY_FRAMES = NETWORK_INPUT_DELAY_FRAMES - 1
+    end
+end
+
+-- 记录本帧本机(NETWORK_MATCH_SIDE)的指令,返回打包值方便发送。
+-- 现在不再直接读"现在"的键盘状态——那份工作已经被rollback_sample_raw_local_input
+-- 提前做过(在delay帧之前),这里只是把早就登记好的、属于这个frame的延迟值取出来用。
+-- 如果查不到(比如开局最早的NETWORK_INPUT_DELAY_FRAMES帧,delay队列里确实还没有
+-- 任何数据指向它们),就默认是"什么都没按"——这正是input delay netcode标准的开局
+-- 行为:最早这几帧确实还轮不到任何操作生效,玩家感觉不到(游戏刚开始本来就没人按键)。
 function rollback_record_local_input(frame)
-    local packed = rollback_pack_command_table(INPUT_SYS_CURRENT_COMMAND[NETWORK_MATCH_SIDE])
+    local packed = NETWORK_INPUT_DELAY_QUEUE[frame] or 0
     ROLLBACK_INPUT_STATE_TABLE[frame] = ROLLBACK_INPUT_STATE_TABLE[frame] or {}
     ROLLBACK_INPUT_STATE_TABLE[frame]["local_packed"] = packed
     return packed
 end
 
 -- 发送本帧(外加最近几帧)本机输入给对面,多发几帧是为了抵消偶发的UDP丢包
+-- 修复记录:之前这里固定只带3帧冗余(当前帧+过去2帧),但"追不上就卡住等同步"的判断
+-- 阈值ROLLBACK_MAX_PREDICTION_FRAMES是16帧——两个数字不匹配:如果某一帧连续丢了3个包
+-- (现实网络完全可能,尤其经Tailscale中继转发时),这一帧的数据就永久丢失、永远不会再被
+-- 重传,而"是否卡住"的判断只看"目前确认到的最新帧号是否追上",不检查中间有没有"洞",
+-- 只要后面某一帧凑巧被确认上,判断逻辑就认为"追上了",完全不会发现中间那几帧从未被
+-- 真正确认过——于是预测错误的值会一直沿用,直到某次迟来的重传恰好命中、触发一次大跨度
+-- 回滚才被纠正(实测复现过连续71帧的真实位置错位,远超3帧能兜底的范围)。
+-- 现在把重传窗口扩大到和ROLLBACK_MAX_PREDICTION_FRAMES完全对齐:只要这16帧内随便哪个
+-- UDP包能过,这一帧的数据就不会被彻底丢失。这些数据本来就一直留在ROLLBACK_INPUT_STATE_TABLE
+-- 里(rollback_trim_history清理的边界正好也是这同一个阈值),不是新增的内存开销,只是
+-- 把它们都塞进同一个UDP包发出去——16帧的指令数据体量很小,远没有逼近UDP包的实际大小限制。
 function rollback_send_local_input(frame,packed)
-    local resend_count = 3
+    local resend_count = ROLLBACK_MAX_PREDICTION_FRAMES
     local message = tostring(frame) .. "-" .. tostring(packed)
     for i = 1,resend_count - 1 do
         local past_frame = frame - i
@@ -96,18 +263,28 @@
 end
 
 -- 收对面发来的所有包,解析出每一帧对面"真实"的输入,写进ROLLBACK_INPUT_STATE_TABLE
+-- 注意:握手包frame=-1本身不是正式对局帧,不写进ROLLBACK_INPUT_STATE_TABLE/不更新
+-- ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME,但只要收到了任何一个包(握手包也算),就说明
+-- UDP链路已经通了,用NETWORK_HANDSHAKE_RECEIVED单独记录这件事——这是开局阶段用来判断
+-- "可以结束同步、开始正式对局"的信号,不依赖"已经有正式帧被确认"这个会死锁的条件。
 function rollback_receive_remote_inputs()
     local data = NETWORK_LOCAL_UDP:receive()
     while data ~= nil do
         for frame_str,packed_str in data:gmatch("(-?%d+)-(%d+)") do
             local frame = tonumber(frame_str)
             local packed = tonumber(packed_str)
+            if frame ~= nil then
+                NETWORK_HANDSHAKE_RECEIVED = true
+            end
             if frame ~= nil and frame >= 0 then
                 ROLLBACK_INPUT_STATE_TABLE[frame] = ROLLBACK_INPUT_STATE_TABLE[frame] or {}
                 ROLLBACK_INPUT_STATE_TABLE[frame]["remote_packed"] = packed
                 ROLLBACK_INPUT_STATE_TABLE[frame]["remote_confirmed"] = true
                 if frame > ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME then
                     ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME = frame
+                    -- 每收到一个"更新"的已确认帧号,就用它采一次延迟样本,供
+                    -- rollback_update_input_delay_target用来动态调整input delay
+                    rollback_update_latency_estimate(frame)
                 end
             end
         end
@@ -160,6 +337,17 @@
     return (ROLLBACK_CURRENT_FRAME - ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME) > ROLLBACK_MAX_PREDICTION_FRAMES
 end
 
+-- update_game_scene_online_match_synchronizing用来判断"能不能结束同步、继续游戏"的统一入口:
+-- 开局第一次握手时,还没有任何正式对局帧,只能靠NETWORK_HANDSHAKE_RECEIVED(收到过对面任意一个包)
+-- 来确认链路通了;一旦正式打过一次对局(NETWORK_MATCH_STARTED == true),中途失步重连就有
+-- 真实帧号可以用,改用rollback_is_synchronizing()判断预测窗口是否追上了。
+function rollback_sync_ready()
+    if NETWORK_MATCH_STARTED then
+        return not rollback_is_synchronizing()
+    end
+    return NETWORK_HANDSHAKE_RECEIVED
+end
+
 -- 通用深拷贝,用于给LP/RP/舞台打快照。
 -- 函数/userdata(行为闭包、love的Image/Source/Joystick等)按引用保留,不深拷贝,
 -- 因为它们是"行为"或底层资源,不是需要回滚的模拟状态。
@@ -175,7 +363,11 @@
     local copy = {}
     seen[value] = copy
     for k,v in pairs(value) do
-        copy[rollback_deep_copy_state(k,seen)] = rollback_deep_copy_state(v,seen)
+        if ROLLBACK_SNAPSHOT_BY_REFERENCE_KEYS[k] then
+            copy[k] = v -- 只读模板,按引用保留,不递归深拷贝
+        else
+            copy[rollback_deep_copy_state(k,seen)] = rollback_deep_copy_state(v,seen)
+        end
     end
     return copy
 end
@@ -187,7 +379,9 @@
         dst[k] = nil
     end
     for k,v in pairs(src) do
-        if type(v) == "table" then
+        if ROLLBACK_SNAPSHOT_BY_REFERENCE_KEYS[k] then
+            dst[k] = v
+        elseif type(v) == "table" then
             dst[k] = rollback_deep_copy_state(v)
         else
             dst[k] = v
@@ -196,11 +390,53 @@
 end
 
 -- 给frame这一帧"开始模拟之前"的状态打快照(LP/RP/舞台)
+-- 修复记录(找到真实"异世界"根因的一个具体实例):obj_stage_game_scene_mid_collision_anchor
+-- 是独立于char_LP/RP/obj_stage_game_scene_main之外的一个裸全局变量(alpha.lua里单独
+-- 声明,每帧在update_game_scene_stage_camera_pos_sub里用双方当前x坐标重新算一次:
+-- (LP.x + RP.x)/2),但collision_pushbox_state_relocate_in_character_x每帧都会读它——
+-- 双方分开太远(超过1840)时用它把两人同时拽回合理间距。
+-- 这个变量之前完全没有被快照/恢复覆盖:一旦触发回滚,char_LP/RP正确地被倒回了,但这个
+-- 锚点被原地留在"回滚发生那一刻"的未来值上。重算第一帧时,碰撞代码读到的是这个
+-- "穿越"过来的错误锚点,算出的钳制结果就和原始模拟不一样——这个误差从此混进正式
+-- 状态,不属于快照范围,后续也没有机制能把它纠正回来,表现为一段无法自愈的真实位置
+-- 分歧(实测复现:两边f/direction_input/velocity/physics_lock全部一致,唯独x不同,
+-- 且稳定在同一个值——正是这个"自洽钳制公式"的数学特征)。
+-- 修复记录(和mid_collision_anchor同一类风险,主动排查后补上):
+-- obj_stage_game_scene_wallstick也是独立于char_LP/RP/obj_stage_game_scene_main之外的
+-- 裸全局变量(alpha.lua里单独声明),但它携带的不是纯视觉状态——
+-- update_game_scene_test_and_apply_wallstick_sub(main_blocks.lua)每个模拟tick都会
+-- 读写它:对比本帧collision_side和上一帧的collision_side_cache来判定"刚撞墙"的边缘,
+-- 决定要不要让角色进入贴墙锁定(obj_wallstick["state"]从off/ease_in/pause/ease_out
+-- 切换,pause_countdown倒数),这个state反过来会影响角色的wallhurt_wallstick_on_side、
+-- physics_lock等字段。和mid_collision_anchor一样是"每帧参与确定性运算、但不在快照
+-- 范围内"的字段,回滚后若不一起还原,贴墙相关的边缘判定会用错误的"上一帧状态"
+-- 做对比,可能导致贴墙触发时机错位,是和异世界同一类、但尚未被实测复现的风险,
+-- 这次主动堵上,不等它先出现在日志里才修。
+-- 修复记录(第三例同一类风险,这次是实测发现的,不是主动排查):
+-- obj_stage_game_scene_camera也是独立于char_LP/RP/obj_stage_game_scene_main之外的裸全局
+-- 变量,同样没有被快照覆盖过。它本身的3d_pos_x/y/z只是纯视觉机位,不直接参与碰撞判定,
+-- 但camera["state"](main/active/wallbreak等)决定了update_game_scene_stage_camera_pos_sub()
+-- 要不要在这一帧运行——而这个函数正是重新计算mid_collision_anchor的地方。实测在一局
+-- 测试里复现到:LP.x/RP.x两边完全一致的同一帧,mid_collision_anchor却一边正常刷新、
+-- 一边停留在上一帧的旧值,根源就是camera["state"]两边不一致,导致"要不要刷新锚点"
+-- 这件事本身就两边不同步。这次虽然没有触发到真正的碰撞修正(两人没有同时拉开超过
+-- 1840),没有造成实际的位置错位,但原理和mid_collision_anchor、wallstick是同一类,
+-- 一起补上,不留这个缺口。
 function rollback_snapshot_state(frame)
     ROLLBACK_GAME_CACHE_TABLE[frame] = {
         char_LP = rollback_deep_copy_state(obj_char_game_scene_char_LP),
         char_RP = rollback_deep_copy_state(obj_char_game_scene_char_RP),
-        stage = rollback_deep_copy_state(obj_stage_game_scene_main)
+        stage = rollback_deep_copy_state(obj_stage_game_scene_main),
+        mid_collision_anchor = obj_stage_game_scene_mid_collision_anchor,
+        wallstick = rollback_deep_copy_state(obj_stage_game_scene_wallstick),
+        camera = rollback_deep_copy_state(obj_stage_game_scene_camera),
+        -- 输入边缘检测状态机(是否刚按下/正在按住/刚松开)也必须跟着快照/还原:
+        -- 它不是挂在char_LP/RP表下面的字段,是独立的全局表,而且判定"刚按下"需要
+        -- 对比"这一帧"和"上一帧"的指令,如果回滚后不把它还原到frame开始前的状态
+        -- 就直接用rollback_input_sys_drive_frame重新跑,边缘检测的"上一帧基准"
+        -- 会是错的(变成"回滚发生那一刻的状态"),必然得出错误的按下/松开判定。
+        input_state_L = rollback_deep_copy_state(INPUT_SYS_CURRENT_COMMAND_STATE["L"]),
+        input_state_R = rollback_deep_copy_state(INPUT_SYS_CURRENT_COMMAND_STATE["R"])
     }
 end
 
@@ -213,6 +449,11 @@
     rollback_restore_table_in_place(obj_char_game_scene_char_LP,snapshot.char_LP)
     rollback_restore_table_in_place(obj_char_game_scene_char_RP,snapshot.char_RP)
     rollback_restore_table_in_place(obj_stage_game_scene_main,snapshot.stage)
+    obj_stage_game_scene_mid_collision_anchor = snapshot.mid_collision_anchor
+    rollback_restore_table_in_place(obj_stage_game_scene_wallstick,snapshot.wallstick)
+    rollback_restore_table_in_place(obj_stage_game_scene_camera,snapshot.camera)
+    rollback_restore_table_in_place(INPUT_SYS_CURRENT_COMMAND_STATE["L"],snapshot.input_state_L)
+    rollback_restore_table_in_place(INPUT_SYS_CURRENT_COMMAND_STATE["R"],snapshot.input_state_R)
     return true
 end
 
@@ -228,12 +469,19 @@
             ROLLBACK_GAME_CACHE_TABLE[frame] = nil
         end
     end
+    -- input delay队列里,早于before_frame的条目同样已经被消费完、不会再被
+    -- rollback_record_local_input读取到,一起清掉避免表越打越大
+    for frame,_ in pairs(NETWORK_INPUT_DELAY_QUEUE) do
+        if frame < before_frame then
+            NETWORK_INPUT_DELAY_QUEUE[frame] = nil
+        end
+    end
 end
 
 -- 核心回滚:在[0,frame]范围内找"预测值和对面真实值不一致"的最早一帧;
 -- 找到就恢复到那一帧开始前的状态,再用simulate_frame_function逐帧
 -- 重新模拟回到frame(重新模拟期间ROLLBACK_RESIMULATING=true)。
--- simulate_frame_function:不带参数的函数,跑"一帧"确定性模拟。
+-- simulate_frame_function:接收这一帧的帧号作为参数的函数,跑"一帧"确定性模拟。
 function rollback_step_and_resync(frame,simulate_frame_function)
     local earliest_mismatch_frame = nil
     for check_frame = frame,0,-1 do
@@ -256,7 +504,14 @@
         rollback_apply_remote_input_for_frame(resim_frame)
         -- 刷新这一帧的快照:后续如果还要再回滚,用的是修正后的轨迹
         rollback_snapshot_state(resim_frame)
-        simulate_frame_function()
+        -- simulate_frame_function现在需要知道自己正在模拟的是哪一帧,这样它内部才能
+        -- 调用rollback_input_sys_drive_frame(resim_frame)跑出这一帧专属的边缘检测,
+        -- 而不是复用"回滚发生那个真实帧"时算出来的、对历史帧并不适用的边缘检测结果
+        simulate_frame_function(resim_frame)
+        -- 调试记录(见rollback_debug_log.lua):这一帧被重算了,覆盖式更新待落盘的状态字符串,
+        -- 保证最终写进txt的是回滚修正之后的版本。做存在性检查,这样删掉那个debug文件
+        -- 也不会导致这里报错。
+        if rollback_debug_log_capture then rollback_debug_log_capture(resim_frame) end
     end
     ROLLBACK_RESIMULATING = false
     return true
```
