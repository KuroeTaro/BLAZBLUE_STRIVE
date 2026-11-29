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
