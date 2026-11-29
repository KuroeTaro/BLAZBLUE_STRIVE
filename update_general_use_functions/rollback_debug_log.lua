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
