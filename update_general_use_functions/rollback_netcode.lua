local socket = require "socket"
-- 快照时按引用保留、不逐层深拷贝的字段:
-- character_animation是角色创建一次动作后就不再被原地修改的只读关键帧表(里面存的是闭包函数),
-- 真正会变化的帧号计数器("f"/"FCT"/"LCT"/"LCD")都存在角色自己身上,不在这张表里,
-- 所以这里引用保留是安全的,能省掉每帧重复深拷贝一大串关键帧闭包表的开销。
-- 修复记录(anchor_pos/hurtbox_table/pushbox静默数据腐蚀):这三个字段大多数时候被赋值
-- 为字面量(比如{292,420}),但部分代码路径(_anim.lua/_projectile.lua/common_functions.lua)
-- 是按sprite_sheet名字去全局静态查表(obj_anchor_data_game_scene_char_LP/RP等,角色加载时
-- 一次性建好、从不被原地按下标修改)里取出一项,直接把角色字段指向查表结果——这一刻角色的
-- 这个字段和全局模板共享的是同一个table对象。如果这时递归恢复把dst[k]当成"普通嵌套表"
-- 原地覆写内容(而不是整表替换/引用保留),写的其实是全局模板本身:不会报错(字段都存在,
-- 只是数值被改了),但会把全局查找表永久污染成回滚那一刻的错误值,此后整局比赛只要再查到
-- 同一个sprite_sheet名字,读出来的都是被污染的数值,且没有任何自愈机制——这正是"anchor_pos
-- 没有搭配上"这类静默错位(而不是崩溃)的根因。已确认这三个字段在全部代码路径里都是整体
-- 重新赋值、从未被就地改下标,所以不需要深拷贝保护内容不被别处修改,按引用保留既安全又省
-- 开销。
-- 修复记录(character_animation的整个"兄弟字段族"漏保护):character_animation从一开始就
-- 被识别为"命中时整表赋值、之后被持续读取执行"的风险字段按引用保留,但代码里还有一整批
-- 同类字段当时被漏掉——它们由攻击方在命中那一刻整表赋值到被打角色身上(不是逐字段改,是
-- 换一整张全新的load_game_scene_anim_char_*返回的动画定义表),但要等被打角色真正进入
-- 对应子状态(可能是几十甚至上百帧以后)才会被读取执行,这段"赋值到消费"之间的长窗口,
-- 一旦跨越了一次回滚恢复点,默认的递归合并就会拿"当前实际绑定的某个变体动画表"去对齐
-- "快照里可能是另一个变体的表结构"(不同变体关键帧数量、位置都不同),和VFX/oroboros同一
-- 类"跨类型字段污染"。实测复现:self_knockdown_recovery_animation在两边分别变成了
-- hard_recovery_down和soft_recovery_ground两种不同内容,角色着地那一刻两边播放了不同的
-- 缓冲动画、速度也不一样(前一帧的位置/速度本身完全同步,只有这个字段内容不对等)。
-- 已逐一确认下列字段全部属于同一种"命中时整表赋值、读取发生在更晚的帧"用法,按引用保留。
local ROLLBACK_SNAPSHOT_BY_REFERENCE_KEYS = {
    ["character_animation"] = true,
    ["anchor_pos"] = true,
    ["hurtbox_table"] = true,
    ["pushbox"] = true,
    ["stand_hurt_animation"] = true,
    ["crouch_hurt_animation"] = true,
    ["air_hurt_animation"] = true,
    ["OTG_hurt_animation"] = true,
    ["stand_block_animation"] = true,
    ["crouch_block_animation"] = true,
    ["air_block_animation"] = true,
    ["self_knockdown_animation"] = true,
    ["self_knockdown_recovery_animation"] = true,
    ["self_wallbounce_hurt_animation"] = true,
    ["self_groundbounce_hurt_animation"] = true,
    ["throw_hurt_PRC_animation"] = true,
    ["throw_hurt_success_animation"] = true,
    ["throw_success_animation"] = true,
    ["wallstick_hurt_animation"] = true,
    ["shot_sys_animation"] = true,
    ["hurtstop_wiggle_x_animation"] = true,
    ["hurtstop_wiggle_y_animation"] = true,
    -- VFX/projectile closure containers: each obj_VFX["c"] / obj_projectile["c"] holds
    -- update/draw/draw_sync/enemy_interact_function etc closures that capture the data table
    -- (obj_VFX / obj_projectile) itself as an upvalue. Preserving the reference means
    -- the closures continue operating on the actual live data table - not a snapshot copy.
    ["c"] = true
}
-- 修复记录(wallbreak_hit_side_obj_char/wallbreak_hurt_side_obj_char——"VFX残留"+卡顿加重
-- 的根因,是这次递归修复本身新引入的回归):stage/alpha.lua里这两个字段不是普通嵌套数据,
-- 是直接把char_LP或char_RP本体(同一个table对象,不是拷贝)赋值进去的活体别名
-- (obj_stage_game_scene_main["wallbreak_hit_side_obj_char"] = hit_side_obj_char,这个
-- hit_side_obj_char一路溯源就是obj_char_game_scene_char_LP/RP本身),破墙期间一直有效,
-- 直到状态切回"main"才置nil。旧的整表替换对它是安全的(只是换一个新table指针,不动旧
-- 对象);但递归合并这次会在恢复stage时,把snapshot里独立深拷贝出来的旧内容直接原地写
-- 回dst[k]——而dst[k]此刻由于还没被重置,仍然是活的char_LP/RP本体,这一写相当于在
-- char_LP/RP刚刚被正确恢复之后,又用一份不同时间点的、脱钩的旧快照覆盖了一遍,表现为
-- VFX表等被错误内容污染(残留)、以及由此引发更多次预测失配/卡住(卡顿加重)。
-- 修复:快照/恢复都不把这两个字段当通用嵌套表处理,而是按"指向哪一侧角色"存一个标记,
-- 恢复时重新链接到(已经被正确恢复过的)活的char_LP/RP引用,而不是复制或原地覆写内容。
local ROLLBACK_SNAPSHOT_CHAR_ALIAS_KEYS = {
    ["wallbreak_hit_side_obj_char"] = true,
    ["wallbreak_hurt_side_obj_char"] = true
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
    -- 这是"address already in use"的真正来源:每次重新进入握手阶段(update_game_scene_online_match_handshake)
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
-- 方便update_game_scene_online_match_handshake在屏幕上直接显示出来,不用去翻控制台。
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
    NETWORK_MATCH_STARTED = false
    NETWORK_HANDSHAKE_RECEIVED = false
    ROLLBACK_CATCHING_UP = false
    -- 回滚相关的储存器
    ROLLBACK_INPUT_TABLE = {}
    for i = 1,20 do
        ROLLBACK_INPUT_TABLE[INPUT_SYS_COMMAND_TABLE[i]] = 0
    end
    ROLLBACK_INPUT_STATE_TABLE = {}
    ROLLBACK_GAME_CACHE_TABLE = {}
    ROLLBACK_CURRENT_FRAME = 0
    ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME = -1
    ROLLBACK_RESIMULATING = false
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

-- 用位运算风格的逐位OR,把两个打包值合并(任一方这一位是1,结果就是1)。
-- 不依赖love2d的bit库,用和rollback_unpack_command_table一样的取模技巧逐位实现,
-- 保证在任何Lua/LuaJIT环境下都能跑。rollback_record_local_input靠这个函数,
-- 把同一帧在卡住等同步期间被多次采样到的按键合并成一份,不会丢失卡住期间按下又
-- 松开的操作。
function rollback_pack_command_table_merge_or(packed_a,packed_b)
    packed_a = packed_a or 0
    packed_b = packed_b or 0
    local merged = 0
    for i = 1,20 do
        local bit_value = 2^(i - 1)
        local a_bit = (packed_a % (bit_value*2)) >= bit_value
        local b_bit = (packed_b % (bit_value*2)) >= bit_value
        if a_bit or b_bit then
            merged = merged + bit_value
        end
    end
    return merged
end

-- 修复记录:input delay机制已经移除。原因是它在delay本身发生变化(调大/调小)的
-- 那一瞬间会制造一个新的输入正确性风险——同一个目标帧被两个真实tick(各自用着切换
-- 前后不同的delay值)重复写入,OR合并下不会丢指令但会把本该分开的两次操作混到一起;
-- 反过来delay变大时会有一帧被跳过、落回默认值"什么都没按"。这个风险虽然概率低(每30个
-- 真实tick才可能触发一次delay调整),但权衡下来没必要为了"少几次小跨度回滚"去冒这个险,
-- 干脆去掉,单纯靠扩大重传窗口(见下面rollback_send_local_input)+更保守的恢复判定
-- (见rollback_is_synchronizing的迟滞逻辑)来扛网络抖动。

-- 记录本帧本机(NETWORK_MATCH_SIDE)的指令,返回打包值方便发送。
-- 用OR合并而不是直接覆盖:frame在"卡住等同步"期间可能被反复调用好几次(真实时间被拉长),
-- 如果直接覆盖,玩家在卡住期间按一下又松开的操作(发生在两次调用之间)就会被下一次调用
-- 读到的"已经松开"的瞬时状态覆盖掉,整个按键动作凭空消失。改成OR合并后,只要卡住期间
-- 的任意一个真实帧检测到按下,这一位就会被永久保留,不会被之后读到的"已经松开"状态
-- 抹掉。非卡住(每帧都是全新frame,没有旧记录)时,这个合并相当于直接等于本次采样,
-- 行为和最初的实现完全一致。
function rollback_record_local_input(frame)
    local existing_entry = ROLLBACK_INPUT_STATE_TABLE[frame]
    local previous_packed = existing_entry and existing_entry["local_packed"]
    local current_packed = rollback_pack_command_table(INPUT_SYS_CURRENT_COMMAND[NETWORK_MATCH_SIDE])
    local packed = rollback_pack_command_table_merge_or(previous_packed,current_packed)
    ROLLBACK_INPUT_STATE_TABLE[frame] = ROLLBACK_INPUT_STATE_TABLE[frame] or {}
    ROLLBACK_INPUT_STATE_TABLE[frame]["local_packed"] = packed
    return packed
end

-- 发送本帧(外加最近几帧)本机输入给对面,多发几帧是为了抵消偶发的UDP丢包。
-- 修复记录:之前这里固定只带3帧冗余(当前帧+过去2帧),但"追不上就卡住等同步"的判断
-- 阈值ROLLBACK_MAX_PREDICTION_FRAMES当时是16帧——两个数字不匹配:如果某一帧连续丢了
-- 3个包(现实网络完全可能,尤其经Tailscale中继转发时),这一帧的数据就永久丢失、永远
-- 不会再被重传,而"是否卡住"的判断只看"目前确认到的最新帧号是否追上",不检查中间有没有
-- "洞",只要后面某一帧凑巧被确认上,判断逻辑就认为"追上了",完全不会发现中间那几帧从未
-- 被真正确认过——于是预测错误的值会一直沿用,直到某次迟来的重传恰好命中、触发一次大
-- 跨度回滚才被纠正(实测复现过连续71帧的真实位置错位,远超3帧能兜底的范围)。
-- 现在把重传窗口扩大到和ROLLBACK_MAX_PREDICTION_FRAMES完全对齐(不管这个常量调成多少,
-- 这里永远自动跟上):只要这个窗口内随便哪个UDP包能过,这一帧的数据就不会被彻底丢失。
-- 这些数据本来就一直留在ROLLBACK_INPUT_STATE_TABLE里(rollback_trim_history清理的边界
-- 正好也是这同一个阈值),不是新增的内存开销,只是把它们都塞进同一个UDP包发出去——
-- 这么小的窗口(目前是7帧)的指令数据体量很小,远没有逼近UDP包的实际大小限制。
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
                -- 网络层诊断(见rollback_netlog.lua):记录每个"比之前更新"的确认帧——
                -- 如果这里显示确认包其实一直在稳定到达,但角色位置/状态还是持续分叉,
                -- 就说明问题不在"收不到确认",而在"收到确认之后没有正确触发/完成回滚纠正"
                if frame > ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME and rollback_netlog_confirm then
                    rollback_netlog_confirm(frame,packed)
                end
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
    -- 修复记录(找到"同一个错判帧被反复重新回滚"的根因):这里原来只有"还没confirm"
    -- 才更新remote_predicted,一旦某一帧被confirm,这个字段就永久冻结在confirm之前
    -- 猜错的旧值上。但rollback_step_and_resync的扫描逻辑正是拿remote_predicted和
    -- remote_packed比对来判断"要不要回滚"——remote_predicted永远不被更新,就意味着
    -- 这个"不一致"的判定条件永远成立,只要这一帧还留在~7帧的历史窗口里没被裁剪掉,
    -- 每一个真实tick都会把它重新当成"刚发现的新错判",重新触发一整轮从这一帧开始的
    -- 完整回滚重算——不是纠正一次就结束,是同一个错判被反复重新发现、反复重算最多
    -- 约ROLLBACK_MAX_PREDICTION_FRAMES次(实测RESYNC记录显示同一个起点被连续多个
    -- 真实tick反复使用,直到超出trim窗口才被迫换成下一个还留在窗口里的错判帧)。
    -- 这期间任何带副作用、按"只执行一次"设计的代码(比如VFX生成关键帧的
    -- table.insert)都会被多算几遍,表现为VFX对象数量两端分叉、残留不消失。
    -- 已核实remote_predicted在代码库里再无其它用途依赖它保持"冻结的原始错误值"
    -- (HUD绘制、netlog诊断都不读这个字段),所以confirm之后也同步更新它是安全的——
    -- 不再区分"是否已confirm",只要entry存在就把remote_predicted同步成这次实际套用
    -- 的值,这样一帧一旦被纠正过,下次扫描就不会再把它误判成全新错判。
    if entry then
        entry["remote_predicted"] = packed
    end
    rollback_unpack_command_table(packed,ROLLBACK_INPUT_TABLE)
end

-- 对局中如果预测窗口超过上限(太久没等到对面真实输入),就要暂停等同步;
-- 开局阶段(还一帧都没收到过)也算在"需要同步"里,这样握手和中途失步能共用一套判断。
--
-- 迟滞(hysteresis):进入卡住和退出卡住用不一样的判定条件,不是同一个阈值。
-- 之前的版本只要差距一降到ROLLBACK_MAX_PREDICTION_FRAMES以内就立刻恢复推进,这在
-- 网络抖动持续、差距在阈值附近来回跳动时,会反复"卡一下、推一帧、又卡住",体验更差。
-- 现在改成:一旦差距第一次超过阈值触发卡住(ROLLBACK_CATCHING_UP=true),就不再用
-- 原来那个阈值判断能不能恢复,而是必须等到gap<=0(对面已确认的帧号追上甚至反超本机
-- 当前帧,等价于"原本排队等待确认的那些帧的指令已经全部到齐,一个不差")才解除卡住、
-- 恢复正常推进。两个方向都不对称:进入卡住快(超一点就卡),退出卡住慢(必须彻底追平),
-- 宁可多等一会儿也不要卡顿变成一种若隐若现的抽搐感。
function rollback_is_synchronizing()
    if ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME < 0 then
        return true
    end
    local gap = ROLLBACK_CURRENT_FRAME - ROLLBACK_LAST_CONFIRMED_REMOTE_FRAME
    if ROLLBACK_CATCHING_UP then
        if gap <= 0 then
            ROLLBACK_CATCHING_UP = false
            return false
        end
        return true
    else
        if gap > ROLLBACK_MAX_PREDICTION_FRAMES then
            ROLLBACK_CATCHING_UP = true
            return true
        end
        return false
    end
end

-- update_game_scene_online_match_handshake/update_game_scene_online_match用来判断"能不能结束同步、继续游戏"的统一入口:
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
        elseif ROLLBACK_SNAPSHOT_CHAR_ALIAS_KEYS[k] then
            -- v此刻是char_LP或char_RP本体(活体别名),不深拷贝其内容(那样会脱钩成独立
            -- 快照),只记录"指向哪一侧",真正的内容由char_LP/RP各自的快照负责
            if v == obj_char_game_scene_char_LP then
                copy[k] = "__ROLLBACK_CHAR_ALIAS_LP__"
            elseif v == obj_char_game_scene_char_RP then
                copy[k] = "__ROLLBACK_CHAR_ALIAS_RP__"
            end
        else
            copy[rollback_deep_copy_state(k,seen)] = rollback_deep_copy_state(v,seen)
        end
    end
    return copy
end

-- 把src的内容原地覆盖进dst(保持dst这个table的身份不变,
-- 这样别处拿着obj_char_game_scene_char_LP这类引用的代码不用重新获取引用)
-- 修复记录(另一类"异世界"根因——不是漏快照,快照范围本身是对的,是恢复时的身份保护
-- 没有递归到嵌套子table):原来遇到嵌套子table(比如char_LP["shot_sys_oroboros_front"])
-- 是整表替换(dst[k] = rollback_deep_copy_state(v)),只保证了dst这个最外层表的身份
-- 不变,没保证嵌套子table的身份。角色身上有一类写法:进入某个状态时把一个嵌套子table
-- 对象(不是顶层char表)传给动画生成函数,生成函数内部的关键帧闭包把这个子table对象
-- 本身捞出来存成固定变量,之后反复对这个固定引用赋值——TRM的shot_sys_oroboros_front/
-- mid/back三个子表就是这种用法(这次用f_8计数器异常增长发现的具体实例:闭包里
-- res[90]=function() obj["f_8"]=0 end,这个obj在创建那一刻就被固定死了)。
-- 一旦对局中途发生任意一次回滚恢复(哪怕跟这个子表毫无关系的常规纠错),整表替换会把
-- char_LP["shot_sys_oroboros_front"]换成一个全新的table对象——闭包手里攥着的还是
-- 回滚前的旧对象,从此变成没人再读的"孤儿表":写旧表的操作(比如清零f_8)全部打空,
-- 真正活着被读的新表不会被这些闭包操作触达,表现为"整数计数器一直往上爬、不受正常
-- 关键帧清零逻辑约束,直到外部整体替换才被动归零"的现象。
--
-- 修复方式:不区分"顶层表"和"嵌套子表"分别特殊处理,让这个函数默认递归——只要
-- dst[k]和src[k]两边都是table,就不整表替换,递归调用自身原地覆写内容,复用dst[k]
-- 现有的table对象身份;只有dst[k]原本不是table(不存在/类型不对)时才新建。这样
-- 无论闭包捞走的是顶层表还是任意深度的嵌套子表,它手里的引用在整次回滚恢复过程中
-- 永远不会变成孤儿——不需要为具体字段单独维护一张"身份保留清单",新增的嵌套结构
-- 自动继承这个保护。
-- 修复记录(VFX/飞行道具类动态数组——11个字段):这些字段的用法和oroboros子表性质相反。
-- 它们是"下标位置会随table.insert/table.remove整体插入删除"的动态数组,每个数组元素
-- (VFX对象/projectile对象)的update/draw闭包在创建那一刻就把自己(这个table本身)
-- 捞出来存成固定变量反复用。同一个下标此刻活着的对象,和快照记录那一刻那个下标的对象,
-- 可能是完全不同的类型(比如UA特效用"f"计数器、cS_move特效用"animation"表)——递归合并
-- 会拿"这个下标现在的对象"去对齐"快照里这个下标、可能是另一种类型的字段形状",第一步
-- "清掉dst有而src没有的key"会把活对象正在用的字段直接删掉(反之也会塞进不需要的字段),
-- 实测复现为直接读到nil崩溃(update_general_use_functions/animator.lua:38)。
-- 这11个字段必须维持旧的"整表替换"行为:只读取原始对象生成新拷贝,从不原地改写原始对象
-- 的字段,所以原始对象的闭包始终能读到自己创建时就有的字段,不会被跨类型污染。
-- 修复记录(VFX/projectile闭包与数据分离,WHOLESALE_REPLACE不再需要):
-- 原来的11个VFX/projectile动态数组需要"整表替换"是因为闭包和数据混在同一个table里——
-- 回滚恢复时整表替换虽然不会污染原始table内容,但闭包(upvalue)捕获的始终是原始table对象,
-- 管理层(life判定、insert/remove)却在操作深拷贝出来的新对象,两者脱钩导致VFX残留。
-- 现在已经把所有闭包字段(update/draw/draw_sync/enemy_interact_function等)分离到
-- obj_VFX["c"] / obj_projectile["c"]子表里:
--   - "c"字段通过ROLLBACK_SNAPSHOT_BY_REFERENCE_KEYS按引用保留(快照/恢复不动它)
--   - 数据字段留在obj_VFX/obj_projectile顶层,通过默认的递归原地覆写保持身份
--   - 这样闭包的upvalue(obj_VFX本体)在恢复后和管理层看到的始终是同一个对象
-- WHOLESALE_REPLACE这张表现在为空,保留变量避免修改代码里的if判断逻辑
local ROLLBACK_SNAPSHOT_WHOLESALE_REPLACE_KEYS = {}
function rollback_restore_table_in_place(dst,src)
    -- 先清掉dst里src已经没有的key(src里有的key会在下面被覆盖,不用先清后写两次)
    for k,_ in pairs(dst) do
        if src[k] == nil then
            dst[k] = nil
        end
    end
    for k,v in pairs(src) do
        if ROLLBACK_SNAPSHOT_BY_REFERENCE_KEYS[k] then
            dst[k] = v
        elseif v == "__ROLLBACK_CHAR_ALIAS_LP__" then
            -- 重新链接到活的char_LP引用(此刻已经被上面两行char_LP/RP的restore正确恢复过了),
            -- 不是复制内容、也不是原地覆写进这个活对象——避免重复污染刚恢复好的角色状态
            dst[k] = obj_char_game_scene_char_LP
        elseif v == "__ROLLBACK_CHAR_ALIAS_RP__" then
            dst[k] = obj_char_game_scene_char_RP
        elseif ROLLBACK_SNAPSHOT_WHOLESALE_REPLACE_KEYS[k] then
            dst[k] = rollback_deep_copy_state(v) -- 动态数组:整表替换,不原地覆写原始对象
        elseif type(v) == "table" then
            if type(dst[k]) == "table" then
                rollback_restore_table_in_place(dst[k],v) -- 复用dst[k]的对象身份,递归覆写
            else
                dst[k] = rollback_deep_copy_state(v) -- dst[k]本来不存在/类型不对,才新建
            end
        else
            dst[k] = v
        end
    end
end

-- 给frame这一帧"开始模拟之前"的状态打快照(LP/RP/舞台)
-- 修复记录(找到真实"异世界"根因的一个具体实例):obj_stage_game_scene_mid_collision_anchor
-- 是独立于char_LP/RP/obj_stage_game_scene_main之外的一个裸全局变量(alpha.lua里单独
-- 声明,每帧在update_game_scene_stage_camera_pos_sub里用双方当前x坐标重新算一次:
-- (LP.x + RP.x)/2),但collision_pushbox_state_relocate_in_character_x每帧都会读它——
-- 双方分开太远(超过1840)时用它把两人同时拽回合理间距。
-- 这个变量之前完全没有被快照/恢复覆盖:一旦触发回滚,char_LP/RP正确地被倒回了,但这个
-- 锚点被原地留在"回滚发生那一刻"的未来值上。重算第一帧时,碰撞代码读到的是这个
-- "穿越"过来的错误锚点,算出的钳制结果就和原始模拟不一样——这个误差从此混进正式
-- 状态,不属于快照范围,后续也没有机制能把它纠正回来,表现为一段无法自愈的真实位置
-- 分歧(实测复现:两边f/direction_input/velocity/physics_lock全部一致,唯独x不同,
-- 且稳定在同一个值——正是这个"自洽钳制公式"的数学特征)。
-- 修复记录(和mid_collision_anchor同一类风险,主动排查后补上):
-- obj_stage_game_scene_wallstick也是独立于char_LP/RP/obj_stage_game_scene_main之外的
-- 裸全局变量(alpha.lua里单独声明),但它携带的不是纯视觉状态——
-- update_game_scene_test_and_apply_wallstick_sub(main_blocks.lua)每个模拟tick都会
-- 读写它:对比本帧collision_side和上一帧的collision_side_cache来判定"刚撞墙"的边缘,
-- 决定要不要让角色进入贴墙锁定(obj_wallstick["state"]从off/ease_in/pause/ease_out
-- 切换,pause_countdown倒数),这个state反过来会影响角色的wallhurt_wallstick_on_side、
-- physics_lock等字段。和mid_collision_anchor一样是"每帧参与确定性运算、但不在快照
-- 范围内"的字段,回滚后若不一起还原,贴墙相关的边缘判定会用错误的"上一帧状态"
-- 做对比,可能导致贴墙触发时机错位,是和异世界同一类、但尚未被实测复现的风险,
-- 这次主动堵上,不等它先出现在日志里才修。
-- 修复记录(第三例同一类风险,这次是实测发现的,不是主动排查):
-- obj_stage_game_scene_camera也是独立于char_LP/RP/obj_stage_game_scene_main之外的裸全局
-- 变量,同样没有被快照覆盖过。它本身的3d_pos_x/y/z只是纯视觉机位,不直接参与碰撞判定,
-- 但camera["state"](main/active/wallbreak等)决定了update_game_scene_stage_camera_pos_sub()
-- 要不要在这一帧运行——而这个函数正是重新计算mid_collision_anchor的地方。实测在一局
-- 测试里复现到:LP.x/RP.x两边完全一致的同一帧,mid_collision_anchor却一边正常刷新、
-- 一边停留在上一帧的旧值,根源就是camera["state"]两边不一致,导致"要不要刷新锚点"
-- 这件事本身就两边不同步。这次虽然没有触发到真正的碰撞修正(两人没有同时拉开超过
-- 1840),没有造成实际的位置错位,但原理和mid_collision_anchor、wallstick是同一类,
-- 一起补上,不留这个缺口。
function rollback_snapshot_state(frame)
    ROLLBACK_GAME_CACHE_TABLE[frame] = {
        char_LP = rollback_deep_copy_state(obj_char_game_scene_char_LP),
        char_RP = rollback_deep_copy_state(obj_char_game_scene_char_RP),
        stage = rollback_deep_copy_state(obj_stage_game_scene_main),
        mid_collision_anchor = obj_stage_game_scene_mid_collision_anchor,
        wallstick = rollback_deep_copy_state(obj_stage_game_scene_wallstick),
        camera = rollback_deep_copy_state(obj_stage_game_scene_camera),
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
    obj_stage_game_scene_mid_collision_anchor = snapshot.mid_collision_anchor
    rollback_restore_table_in_place(obj_stage_game_scene_wallstick,snapshot.wallstick)
    rollback_restore_table_in_place(obj_stage_game_scene_camera,snapshot.camera)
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
-- simulate_frame_function:接收这一帧的帧号作为参数的函数,跑"一帧"确定性模拟。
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
    -- 网络层诊断(见rollback_netlog.lua):记录这次回滚纠正的起止帧和跨度——如果两边
    -- 已经连续分叉很久、这里却一次resync记录都没有,就说明不是"纠正迟迟没触发"
    -- (netcode层问题),而是从分叉发生那一刻起,回滚机制本身就从未判定出
    -- remote_predicted和remote_packed不一致(游戏逻辑/预测本身的问题)
    if rollback_netlog_resync then rollback_netlog_resync(earliest_mismatch_frame,frame) end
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
