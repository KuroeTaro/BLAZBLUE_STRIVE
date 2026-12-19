-- 线程加载
--   · 线程对象在第一次调用时一次建好:newThread 要读文件,放在任何线程开始读盘之前,
--     否则后面每个 newThread 都要排在前面线程的大文件读取后面(旧版进 game_scene 时那一帧卡 5 秒)
--   · 同时在跑的线程最多 THREAD_MAX_RUNNING 个,所有线程(贴图 / 音频 / shader 源码)都按下标顺序排队:
--     十几个线程同时读大文件时磁盘来回寻道,总吞吐反而更低,主线程偶尔读个小文件也会被排到很后面。
--     目标是不卡主线程,总加载时间长一些可以接受,所以不给音频 / 文本线程开快速通道
--   · REQUIRE_QUEUE 不为空时先做 require(每帧一项,见 advance_require_functions.lua),做完才开线程:
--     require 是主线程读盘,和线程一起读的话每一项都要排在线程的大文件后面
--   · ORDER_LOAD_TABLE 里是函数名字符串,执行时从 _G 取(prep 的时候模块还没 require)
--   · 主线程要用的文本(json / glsl)尽量不在主线程读盘,用 common_read_text 从 FILE_TEXT_CACHE 取:
--       json:贴图线程读贴图时顺手读同名 .json(threads/thread_common.lua),放在 ASSET_DATA[i]["__text"],
--             这里取到 ASSET_DATA[i] 时收进 FILE_TEXT_CACHE
--       glsl:各场景 shader 那一项也配一个只读文本的线程(例如 threads/game_scene/shader.lua),
--             同样放在 ASSET_DATA[i]["__text"];shader 的 order_load 要等这个线程读完才执行
--       (旧版用一个线程预读整个目录、读完之前所有 order_load 都等着,目录大时用了 17 秒,已去掉)
THREAD_MAX_RUNNING = 2
THREAD_OBJECT_TABLE = {}
FILE_TEXT_CACHE = {}
function run_table_order_load()
    -- require_queue:每帧一项,做完之前不开线程、不执行 order_load
    if #REQUIRE_QUEUE > 0 then
        require_queue_step()
        return
    end
    -- create_threads
    for i = 1,THREAD_AMOUNT do
        local path = THREAD_TABLE[i]
        if path == nil then
            break
        end
        if path ~= false and THREAD_OBJECT_TABLE[i] == nil then
            THREAD_OBJECT_TABLE[i] = love.thread.newThread(path)
        end
    end
    local running = 0
    -- pop_thread_data
    for i = 1,THREAD_AMOUNT do
        if THREAD_OBJECT_TABLE[i] ~= nil and THREAD_ONCE_TABLE[i] and ASSET_DATA[i] == nil then
            ASSET_DATA[i] = love.thread.getChannel("thread_data_"..i..""):pop()
            if ASSET_DATA[i] == nil then
                -- 线程里报错不会自己冒出来,只会永远不推数据(加载画面一直卡着):在主线程把错误抛出来
                -- (例如改了 DDS 没重新跑 tools/dds_compress.py,.dds.z 不存在)
                local thread_error = THREAD_OBJECT_TABLE[i]:getError()
                if thread_error ~= nil then
                    error(THREAD_TABLE[i] .. ": " .. thread_error)
                end
                running = running + 1
            else
                -- 线程顺手读的文本(json / glsl)
                local text_table = ASSET_DATA[i]["__text"]
                if text_table ~= nil then
                    for path,text in pairs(text_table) do
                        FILE_TEXT_CACHE[path] = text
                    end
                    ASSET_DATA[i]["__text"] = nil
                end
            end
        end
    end
    -- false = 没有线程(只在主线程加载,例如纯计算的数据):不等线程数据,直接当作已就绪
    for i = 1,THREAD_AMOUNT do
        if ASSET_DATA[i] == nil and THREAD_TABLE[i] == false then
            ASSET_DATA[i] = {}
            THREAD_ONCE_TABLE[i] = true
        end
    end
    -- start_threads(按下标顺序,最多 THREAD_MAX_RUNNING 个同时在跑)
    for i = 1,THREAD_AMOUNT do
        if running >= THREAD_MAX_RUNNING then
            break
        end
        if THREAD_OBJECT_TABLE[i] ~= nil and not THREAD_ONCE_TABLE[i] then
            THREAD_OBJECT_TABLE[i]:start()
            THREAD_ONCE_TABLE[i] = true
            running = running + 1
        end
    end
    -- 暖机队列:每帧做一项,做完才执行下一步 order_load(见 warm_up.lua)
    if #WARM_UP_QUEUE > 0 then
        warm_up_queue_step()
        return
    end
    -- load_asset_data_to_variables
    local i = 1
    while (i<=THREAD_AMOUNT)
    do
        if ASSET_DATA[i] ~= nil 
        and (not LOAD_ONCE_TABLE[i])
        then
            -- 这一步新建的纹理 / shader 登记进暖机队列,从下一帧开始暖机(不算在这一步的耗时里,见 warm_up.lua)
            local load_order = CURRENT_ORDER_TABLE[i]
            warm_up_record_begin(ORDER_LOAD_TABLE[i] .. "[" .. load_order .. "]")
            _G[ORDER_LOAD_TABLE[i]](load_order)
            warm_up_record_end()
            CURRENT_ORDER_TABLE[i] = CURRENT_ORDER_TABLE[i] + 1
            if CURRENT_ORDER_TABLE[i] > ORDER_SIZE_TABLE[i] then
                CURRENT_ORDER_TABLE[i] = 0
                LOAD_ONCE_TABLE[i] = true
                LOADING_FUNCTION_AMOUNT = LOADING_FUNCTION_AMOUNT - 1
            end
            -- 每帧只执行一个switch
            break
        end
        i = i + 1
    end
end
function init_order_load_table()
    THREAD_TABLE = {}
    THREAD_AMOUNT = 0
    THREAD_MAX_RUNNING = 2
    THREAD_ONCE_TABLE = {}
    THREAD_OBJECT_TABLE = {}
    ASSET_DATA = {}
    ORDER_LOAD_TABLE = {}
    CURRENT_ORDER_TABLE = {}
    ORDER_SIZE_TABLE = {}
	LOAD_ONCE_TABLE = {}
    LOADING_FUNCTION_AMOUNT = 0
    FILE_TEXT_CACHE = {}
    WARM_UP_QUEUE = {}
	NEXT_UPDATE_BLOCK = nil
	NEXT_DRAW_BLOCK = nil
    NEXT_PRESET = nil
end
function init_load_sys_table()
    LOAD_SYS_THREAD_TABLE = {}
    LOAD_SYS_THREAD_AMOUNT = 0
    LOAD_SYS_THREAD_MAX_RUNNING = 2
    LOAD_SYS_THREAD_ONCE_TABLE = {}
    LOAD_SYS_THREAD_OBJECT_TABLE = {}
    LOAD_SYS_ASSET_DATA = {}
    LOAD_SYS_ORDER_LOAD_FUNCTION_NAME_TABLE = {}
    LOAD_SYS_ORDER_LOAD_FUNCTION_PROCESS_TABLE = {}
    LOAD_SYS_ORDER_LOAD_FUNCTION_SIZE_TABLE = {}
	LOAD_SYS_ORDER_LOAD_FUNCTION_FINISH_TABLE = {}
    LOAD_SYS_ORDER_LOAD_FUNCTION_TABLE_SIZE = 0
    LOAD_SYS_FILE_TEXT_CACHE = {}
    LOAD_SYS_WARM_UP_QUEUE = {}
    LOAD_SYS_REQUIRE_QUEUE = {}
	LOAD_SYS_NEXT_UPDATE_BLOCK = nil
	LOAD_SYS_NEXT_DRAW_BLOCK = nil
    LOAD_SYS_NEXT_PRESET = nil
end