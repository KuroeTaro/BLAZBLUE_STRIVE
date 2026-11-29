local socket = require "socket"
-- 快照时按引用保留、不逐层深拷贝的字段:
-- character_animation是角色创建一次动作后就不再被原地修改的只读关键帧表(里面存的是闭包函数),
-- 真正会变化的帧号计数器("f"/"FCT"/"LCT"/"LCD")都存在角色自己身上,不在这张表里,
-- 所以这里引用保留是安全的,能省掉每帧重复深拷贝一大串关键帧闭包表的开销。
local ROLLBACK_SNAPSHOT_BY_REFERENCE_KEYS = {
    ["character_animation"] = true
}
-- GGPO 风格的输入预测与回滚(rollback netcode)
-- 收发用的是和 _UDP_network_example 一样的 LuaSocket UDP:
--   NETWORK_REMOTE_UDP:send(...) 发给对面
--   NETWORK_LOCAL_UDP:receive()  非阻塞收对面发来的包(收不到返回nil,不会卡住主循环)
--
-- 数据结构:
--   ROLLBACK_INPUT_STATE_TABLE[frame] = {
--       local_packed      = <本机这一帧按下的指令,打包成一个整数>,
--       remote_packed     = <对面这一帧"真实"的指令,收到包之后才会写入>,
--       remote_predicted  = <还没收到真实包之前,我们预测对面这一帧用的是什么>,
--       remote_confirmed  = true/false  -- 对面这一帧是否已经有"真实"数据
--   }
--   ROLLBACK_INPUT_TABLE = 实时提供给 input_sys.lua "network" 分支读取的指令表,
--       每帧由 rollback_apply_remote_input_for_frame 刷新一次
--   ROLLBACK_GAME_CACHE_TABLE[frame] = 在"模拟frame这一帧之前"给LP/RP/舞台打的快照,
--       回滚时用来恢复到frame开始前的状态,然后逐帧重新模拟到当前帧
--
-- 已知限制(留给后续迭代):
--   1. 回滚重新模拟期间只跳过了SCENE_TIMER自增和movie_cover的循环(cosmetic),
--      角色命中特效/音效(play_obj_audio、VFX插入等)目前没有接ROLLBACK_RESIMULATING开关,
--      misprediction触发回滚时理论上可能重复播放一次特效/音效,后续可以把这些调用
--      包一层 "if not ROLLBACK_RESIMULATING then ... end"。
--   2. 每帧深拷贝LP/RP/舞台三张表做快照,角色数据量大时有性能成本,
--      后续可以改成只拷贝真正需要回滚的字段,或改用增量式差异记录。

-- 建立UDP连接并重置所有回滚状态,每次进入online_match时调用一次
function init_rollback_netcode()
    local ip_config = NETWORK_IP_TABLE[NETWORK_MATCH_SIDE]
    -- 关掉上一次可能还开着的socket再建新的。
    -- 这是"address already in use"的真正来源:每次重新进入update_game_scene_online_match_synchronizing
    -- 都会调这个函数创建新的socket.udp()并bind,但旧的socket对象只是被Lua垃圾回收,
    -- 底层OS端口不会立刻释放——如果是在调试阶段反复按小键盘3重试(或者一局刚结束又开新一局),
    -- 上一个socket可能还占着同一个端口,新的setsockname就会在同一台机器上自己跟自己抢端口失败。
    if NETWORK_LOCAL_UDP then NETWORK_LOCAL_UDP:close() end
    if NETWORK_REMOTE_UDP then NETWORK_REMOTE_UDP:close() end
    NETWORK_LOCAL_UDP = socket.udp()
    NETWORK_REMOTE_UDP = socket.udp()
-- setsockname/setpeername在LuaSocket里失败时是"静默返回nil,不会报错崩溃"(典型场景:
-- 两边都配成了同一侧,这台机器的网卡根本没有NETWORK_IP_TABLE里配的那个本机IP,bind自然失败),
-- 所以这里一定要检查返回值,把结果记到NETWORK_BIND_OK/NETWORK_BIND_ERROR,
-- 方便update_game_scene_online_match_synchronizing在屏幕上直接显示出来,不用去翻控制台。
    local bind_ok,bind_err = NETWORK_LOCAL_UDP:setsockname(ip_config["local_ip"],ip_config["local_port"])
    local peer_ok,peer_err = NETWORK_REMOTE_UDP:setpeername(ip_config["remote_ip"],ip_config["remote_port"])
    NETWORK_BIND_OK = (bind_ok ~= nil) and (peer_ok ~= nil)
    if NETWORK_BIND_OK then
        NETWORK_BIND_ERROR = nil
        print(string.format(
            "[rollback_netcode] side=%s local=%s:%d remote=%s:%d bind_ok",
            NETWORK_MATCH_SIDE,ip_config["local_ip"],ip_config["local_port"],
            ip_config["remote_ip"],ip_config["remote_port"]
        ))
    else
        NETWORK_BIND_ERROR = tostring(bind_err or peer_err or "unknown_error")
        print(string.format(
            "[rollback_netcode] side=%s local=%s:%d remote=%s:%d BIND_FAILED: %s"..
            " (本机网卡上没有local_ip这个地址时会这样失败——检查是不是两边都配成了同一侧NETWORK_MATCH_SIDE)",
            NETWORK_MATCH_SIDE,ip_config["local_ip"],ip_config["local_port"],
            ip_config["remote_ip"],ip_config["remote_port"],NETWORK_BIND_ERROR
        ))
    end
    NETWORK_LOCAL_UDP:settimeout(0)
    NETWORK_REMOTE_UDP:settimeout(0)
    ROLLBACK_INPUT_TABLE = {}
    for i = 1,20 do
        ROLLBACK_INPUT_TABLE[INPUT_SYS_COMMAND_TABLE[i]] = 0
    end
    ROLLBACK_INPUT_STATE_TABLE = {}
    ROLLBACK_GAME_CACHE_TABLE = {}
    ROLLBACK_CURRENT_FRAME = 0
    ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME = -1
    ROLLBACK_RESIMULATING = false
    NETWORK_MATCH_STARTED = false
    NETWORK_HANDSHAKE_RECEIVED = false
    -- 把边缘检测状态机(是否刚按下/正在按住/刚松开)清回干净的初始状态。
    -- 不重置的话,开局第一帧的边缘检测起点会是char_select等菜单阶段各自真实时钟下
    -- 玩家随便乱按留下的状态——两台机器在菜单上按的键不可能一样,这个"起点不一致"
    -- 会在正式对局第一帧就造成分歧,回滚算法"同输入必然同状态"的前提从源头被破坏。
    for i = 1,20 do
        INPUT_SYS_CURRENT_COMMAND_STATE["L"][INPUT_SYS_COMMAND_TABLE[i]] = "Released"
        INPUT_SYS_CURRENT_COMMAND_STATE["R"][INPUT_SYS_COMMAND_TABLE[i]] = "Released"
    end
end

-- 联机对局中,按"每一个被模拟的帧"驱动输入边缘检测状态机(是否刚按下/正在按住/刚松开),
-- 取代input_sys.lua里update_input()按"每一个真实帧"驱动的做法。
-- 这是修"异世界/指令丢失"问题的关键一环:之前边缘检测只在update_input()里算一次
-- (每个真实帧一次),但rollback重算时一个真实帧里可能要连续重新模拟好几个历史帧,
-- 这些历史帧会全部共用同一份"刚按下"判断,而不是各自历史上真实发生的按键序列。
-- 现在改成每次"确定性模拟一帧"之前,都用这一帧专属的、已经落盘的输入数据
-- (本机的local_packed、对面的ROLLBACK_INPUT_TABLE)重新跑一次边缘检测,
-- 不管这一帧是第一次正常推进,还是回滚之后第N次重新模拟,结果都完全只取决于
-- frame自己的数据和它之前的历史状态(由rollback_snapshot_state/rollback_restore_state
-- 一起保存/还原),不会受"这是本机第几次真实的love.update()调用"影响。
function rollback_input_sys_drive_frame(frame)
    local entry = ROLLBACK_INPUT_STATE_TABLE[frame]
    local local_packed = (entry and entry["local_packed"]) or 0
    rollback_unpack_command_table(local_packed,INPUT_SYS_CURRENT_COMMAND[NETWORK_MATCH_SIDE])
    for i = 1,20 do
        local command_name = INPUT_SYS_COMMAND_TABLE[i]
        INPUT_SYS_CURRENT_COMMAND[NETWORK_OTHER_SIDE][command_name] = ROLLBACK_INPUT_TABLE[command_name] or 0
    end
    state_machine_input(INPUT_SYS_CURRENT_COMMAND_STATE["L"],INPUT_SYS_CURRENT_COMMAND["L"])
    state_machine_input(INPUT_SYS_CURRENT_COMMAND_STATE["R"],INPUT_SYS_CURRENT_COMMAND["R"])
end

-- 把一侧20个指令的0/1状态打包成一个整数,方便一次性比较/收发
function rollback_pack_command_table(command_table)
    local packed = 0
    for i = 1,20 do
        if command_table[INPUT_SYS_COMMAND_TABLE[i]] == 1 then
            packed = packed + 2^(i - 1)
        end
    end
    return packed
end

-- 反向操作:把打包的整数还原成指令表(写进out_command_table)
function rollback_unpack_command_table(packed,out_command_table)
    packed = packed or 0
    for i = 1,20 do
        local bit_value = 2^(i - 1)
        if (packed % (bit_value*2)) >= bit_value then
            out_command_table[INPUT_SYS_COMMAND_TABLE[i]] = 1
        else
            out_command_table[INPUT_SYS_COMMAND_TABLE[i]] = 0
        end
    end
end

-- 记录本帧本机(NETWORK_MATCH_SIDE)的指令,返回打包值方便发送
function rollback_record_local_input(frame)
    local packed = rollback_pack_command_table(INPUT_SYS_CURRENT_COMMAND[NETWORK_MATCH_SIDE])
    ROLLBACK_INPUT_STATE_TABLE[frame] = ROLLBACK_INPUT_STATE_TABLE[frame] or {}
    ROLLBACK_INPUT_STATE_TABLE[frame]["local_packed"] = packed
    return packed
end

-- 发送本帧(外加最近几帧)本机输入给对面,多发几帧是为了抵消偶发的UDP丢包
-- 修复记录:之前这里固定只带3帧冗余(当前帧+过去2帧),但"追不上就卡住等同步"的判断
-- 阈值ROLLBACK_MAX_PREDICTION_FRAMES是16帧——两个数字不匹配:如果某一帧连续丢了3个包
-- (现实网络完全可能,尤其经Tailscale中继转发时),这一帧的数据就永久丢失、永远不会再被
-- 重传,而"是否卡住"的判断只看"目前确认到的最新帧号是否追上",不检查中间有没有"洞",
-- 只要后面某一帧凑巧被确认上,判断逻辑就认为"追上了",完全不会发现中间那几帧从未被
-- 真正确认过——于是预测错误的值会一直沿用,直到某次迟来的重传恰好命中、触发一次大跨度
-- 回滚才被纠正(实测复现过连续71帧的真实位置错位,远超3帧能兜底的范围)。
-- 现在把重传窗口扩大到和ROLLBACK_MAX_PREDICTION_FRAMES完全对齐:只要这16帧内随便哪个
-- UDP包能过,这一帧的数据就不会被彻底丢失。这些数据本来就一直留在ROLLBACK_INPUT_STATE_TABLE
-- 里(rollback_trim_history清理的边界正好也是这同一个阈值),不是新增的内存开销,只是
-- 把它们都塞进同一个UDP包发出去——16帧的指令数据体量很小,远没有逼近UDP包的实际大小限制。
function rollback_send_local_input(frame,packed)
    local resend_count = ROLLBACK_MAX_PREDICTION_FRAMES
    local message = tostring(frame) .. "-" .. tostring(packed)
    for i = 1,resend_count - 1 do
        local past_frame = frame - i
        local past_entry = ROLLBACK_INPUT_STATE_TABLE[past_frame]
        if past_entry and past_entry["local_packed"] then
            message = message .. "," .. tostring(past_frame) .. "-" .. tostring(past_entry["local_packed"])
        end
    end
    NETWORK_REMOTE_UDP:send(message)
end

-- 握手包:同步阶段也用同样的格式发,frame用-1表示"这不是正式对局帧,只是在等你"
function rollback_send_handshake()
    NETWORK_REMOTE_UDP:send("-1-0")
end

-- 收对面发来的所有包,解析出每一帧对面"真实"的输入,写进ROLLBACK_INPUT_STATE_TABLE
-- 注意:握手包frame=-1本身不是正式对局帧,不写进ROLLBACK_INPUT_STATE_TABLE/不更新
-- ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME,但只要收到了任何一个包(握手包也算),就说明
-- UDP链路已经通了,用NETWORK_HANDSHAKE_RECEIVED单独记录这件事——这是开局阶段用来判断
-- "可以结束同步、开始正式对局"的信号,不依赖"已经有正式帧被确认"这个会死锁的条件。
function rollback_receive_remote_inputs()
    local data = NETWORK_LOCAL_UDP:receive()
    while data ~= nil do
        for frame_str,packed_str in data:gmatch("(-?%d+)-(%d+)") do
            local frame = tonumber(frame_str)
            local packed = tonumber(packed_str)
            if frame ~= nil then
                NETWORK_HANDSHAKE_RECEIVED = true
            end
            if frame ~= nil and frame >= 0 then
                ROLLBACK_INPUT_STATE_TABLE[frame] = ROLLBACK_INPUT_STATE_TABLE[frame] or {}
                ROLLBACK_INPUT_STATE_TABLE[frame]["remote_packed"] = packed
                ROLLBACK_INPUT_STATE_TABLE[frame]["remote_confirmed"] = true
                if frame > ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME then
                    ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME = frame
                end
            end
        end
        data = NETWORK_LOCAL_UDP:receive()
    end
end

-- GGPO经典预测:这一帧如果已经收到对面真实输入就用真实的,
-- 否则假设"对面还在继续刚才的动作",沿用最近一次已知(真实或预测)的输入
function rollback_predicted_remote_packed(frame)
    local entry = ROLLBACK_INPUT_STATE_TABLE[frame]
    if entry and entry["remote_confirmed"] then
        return entry["remote_packed"]
    end
    if entry and entry["remote_predicted"] then
        return entry["remote_predicted"]
    end
    local look_back_frame = frame - 1
    while look_back_frame >= 0 do
        local look_back_entry = ROLLBACK_INPUT_STATE_TABLE[look_back_frame]
        if look_back_entry then
            if look_back_entry["remote_confirmed"] then
                return look_back_entry["remote_packed"]
            elseif look_back_entry["remote_predicted"] then
                return look_back_entry["remote_predicted"]
            end
        end
        look_back_frame = look_back_frame - 1
    end
    return 0 -- 刚开局,完全没有任何对面数据:当作什么都没按
end

-- 把frame这一帧"该用的对面输入"(真实或预测)写进ROLLBACK_INPUT_TABLE,
-- input_sys.lua里"network"控制器分支读到的就是这一帧的值
function rollback_apply_remote_input_for_frame(frame)
    local packed = rollback_predicted_remote_packed(frame)
    local entry = ROLLBACK_INPUT_STATE_TABLE[frame]
    if entry and not entry["remote_confirmed"] then
        entry["remote_predicted"] = packed
    end
    rollback_unpack_command_table(packed,ROLLBACK_INPUT_TABLE)
end

-- 对局中如果预测窗口超过上限(太久没等到对面真实输入),就要暂停等同步;
-- 开局阶段(还一帧都没收到过)也算在"需要同步"里,这样握手和中途失步能共用一套判断
function rollback_is_synchronizing()
    if ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME < 0 then
        return true
    end
    return (ROLLBACK_CURRENT_FRAME - ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME) > ROLLBACK_MAX_PREDICTION_FRAMES
end

-- update_game_scene_online_match_synchronizing用来判断"能不能结束同步、继续游戏"的统一入口:
-- 开局第一次握手时,还没有任何正式对局帧,只能靠NETWORK_HANDSHAKE_RECEIVED(收到过对面任意一个包)
-- 来确认链路通了;一旦正式打过一次对局(NETWORK_MATCH_STARTED == true),中途失步重连就有
-- 真实帧号可以用,改用rollback_is_synchronizing()判断预测窗口是否追上了。
function rollback_sync_ready()
    if NETWORK_MATCH_STARTED then
        return not rollback_is_synchronizing()
    end
    return NETWORK_HANDSHAKE_RECEIVED
end

-- 通用深拷贝,用于给LP/RP/舞台打快照。
-- 函数/userdata(行为闭包、love的Image/Source/Joystick等)按引用保留,不深拷贝,
-- 因为它们是"行为"或底层资源,不是需要回滚的模拟状态。
function rollback_deep_copy_state(value,seen)
    local value_type = type(value)
    if value_type ~= "table" then
        return value
    end
    seen = seen or {}
    if seen[value] then
        return seen[value]
    end
    local copy = {}
    seen[value] = copy
    for k,v in pairs(value) do
        if ROLLBACK_SNAPSHOT_BY_REFERENCE_KEYS[k] then
            copy[k] = v -- 只读模板,按引用保留,不递归深拷贝
        else
            copy[rollback_deep_copy_state(k,seen)] = rollback_deep_copy_state(v,seen)
        end
    end
    return copy
end

-- 把src的内容原地覆盖进dst(保持dst这个table的身份不变,
-- 这样别处拿着obj_char_game_scene_char_LP这类引用的代码不用重新获取引用)
function rollback_restore_table_in_place(dst,src)
    for k,_ in pairs(dst) do
        dst[k] = nil
    end
    for k,v in pairs(src) do
        if ROLLBACK_SNAPSHOT_BY_REFERENCE_KEYS[k] then
            dst[k] = v
        elseif type(v) == "table" then
            dst[k] = rollback_deep_copy_state(v)
        else
            dst[k] = v
        end
    end
end

-- 给frame这一帧"开始模拟之前"的状态打快照(LP/RP/舞台)
function rollback_snapshot_state(frame)
    ROLLBACK_GAME_CACHE_TABLE[frame] = {
        char_LP = rollback_deep_copy_state(obj_char_game_scene_char_LP),
        char_RP = rollback_deep_copy_state(obj_char_game_scene_char_RP),
        stage = rollback_deep_copy_state(obj_stage_game_scene_main),
        -- 输入边缘检测状态机(是否刚按下/正在按住/刚松开)也必须跟着快照/还原:
        -- 它不是挂在char_LP/RP表下面的字段,是独立的全局表,而且判定"刚按下"需要
        -- 对比"这一帧"和"上一帧"的指令,如果回滚后不把它还原到frame开始前的状态
        -- 就直接用rollback_input_sys_drive_frame重新跑,边缘检测的"上一帧基准"
        -- 会是错的(变成"回滚发生那一刻的状态"),必然得出错误的按下/松开判定。
        input_state_L = rollback_deep_copy_state(INPUT_SYS_CURRENT_COMMAND_STATE["L"]),
        input_state_R = rollback_deep_copy_state(INPUT_SYS_CURRENT_COMMAND_STATE["R"])
    }
end

-- 把frame这一帧"开始模拟之前"的状态恢复回去
function rollback_restore_state(frame)
    local snapshot = ROLLBACK_GAME_CACHE_TABLE[frame]
    if not snapshot then
        return false
    end
    rollback_restore_table_in_place(obj_char_game_scene_char_LP,snapshot.char_LP)
    rollback_restore_table_in_place(obj_char_game_scene_char_RP,snapshot.char_RP)
    rollback_restore_table_in_place(obj_stage_game_scene_main,snapshot.stage)
    rollback_restore_table_in_place(INPUT_SYS_CURRENT_COMMAND_STATE["L"],snapshot.input_state_L)
    rollback_restore_table_in_place(INPUT_SYS_CURRENT_COMMAND_STATE["R"],snapshot.input_state_R)
    return true
end

-- 清理太旧、已经不可能再回滚到的历史记录,避免表越打越大
function rollback_trim_history(before_frame)
    for frame,_ in pairs(ROLLBACK_INPUT_STATE_TABLE) do
        if frame < before_frame then
            ROLLBACK_INPUT_STATE_TABLE[frame] = nil
        end
    end
    for frame,_ in pairs(ROLLBACK_GAME_CACHE_TABLE) do
        if frame < before_frame then
            ROLLBACK_GAME_CACHE_TABLE[frame] = nil
        end
    end
end

-- 核心回滚:在[0,frame]范围内找"预测值和对面真实值不一致"的最早一帧;
-- 找到就恢复到那一帧开始前的状态,再用simulate_frame_function逐帧
-- 重新模拟回到frame(重新模拟期间ROLLBACK_RESIMULATING=true)。
-- simulate_frame_function:不带参数的函数,跑"一帧"确定性模拟。
function rollback_step_and_resync(frame,simulate_frame_function)
    local earliest_mismatch_frame = nil
    for check_frame = frame,0,-1 do
        local entry = ROLLBACK_INPUT_STATE_TABLE[check_frame]
        if not entry or not ROLLBACK_GAME_CACHE_TABLE[check_frame] then
            break -- 再往前没有快照了,没法回滚得更远
        end
        if entry["remote_confirmed"] and entry["remote_predicted"]
        and entry["remote_predicted"] ~= entry["remote_packed"] then
            earliest_mismatch_frame = check_frame
        end
    end
    if not earliest_mismatch_frame then
        return false
    end
    ROLLBACK_RESIMULATING = true
    ROLLBACK_LAST_ROLLBACK_FRAME = earliest_mismatch_frame
    rollback_restore_state(earliest_mismatch_frame)
    for resim_frame = earliest_mismatch_frame,frame do
        rollback_apply_remote_input_for_frame(resim_frame)
        -- 刷新这一帧的快照:后续如果还要再回滚,用的是修正后的轨迹
        rollback_snapshot_state(resim_frame)
        -- simulate_frame_function现在需要知道自己正在模拟的是哪一帧,这样它内部才能
        -- 调用rollback_input_sys_drive_frame(resim_frame)跑出这一帧专属的边缘检测,
        -- 而不是复用"回滚发生那个真实帧"时算出来的、对历史帧并不适用的边缘检测结果
        simulate_frame_function(resim_frame)
        -- 调试记录(见rollback_debug_log.lua):这一帧被重算了,覆盖式更新待落盘的状态字符串,
        -- 保证最终写进txt的是回滚修正之后的版本。做存在性检查,这样删掉那个debug文件
        -- 也不会导致这里报错。
        if rollback_debug_log_capture then rollback_debug_log_capture(resim_frame) end
    end
    ROLLBACK_RESIMULATING = false
    return true
end
