-- 加载系统
    --   · require 队列(分帧 require):LOAD_SYS_REQUIRE_QUEUE 不为空时,加载画面每帧只处理一项,队列空了才开线程
    --   · 线程加载:线程对象第一次用到时一次建好;同时在跑的线程最多 LOAD_SYS_THREAD_MAX_RUNNING 个,按下标顺序排队
    --   · order_load:LOAD_SYS_ORDER_LOAD_FUNCTION_NAME_TABLE 里是函数名字符串,执行时从 _G 取(prep 的时候模块还没 require)
    --   · 主线程要用的文本(json / glsl)用 common_read_text 从 LOAD_SYS_FILE_TEXT_CACHE 取:
    --       json:贴图线程读贴图时顺手读同名 .json(threads/thread_common.lua),放在 LOAD_SYS_ASSET_DATA[i]["__text"],
    --             这里取到 LOAD_SYS_ASSET_DATA[i] 时收进 LOAD_SYS_FILE_TEXT_CACHE
    --       glsl:各场景 shader 那一项配一个只读文本的线程(例如 threads/game_scene/shader.lua),
    --             同样放在 LOAD_SYS_ASSET_DATA[i]["__text"];shader 的 order_load 要等这个线程读完才执行
    --   · 资源暖机:order_load 建好的纹理 / shader 登记进 LOAD_SYS_WARM_UP_QUEUE,每帧做一项,队列空了才执行下一步 order_load
    --   · 所有加载状态统一由 init_load_sys_table() 初始化
local load_sys_warm_up_step_name = ""
local load_sys_warm_up_texture_list = {}
local load_sys_warm_up_shader_list = nil
local load_sys_warm_up_target_canvas = nil   -- 暖机画到这张 8x8 canvas 上
local load_sys_warm_up_source_canvas = nil   -- "texture" / "sprite_batch" 画的贴图
local load_sys_warm_up_sprite_batch = nil
local load_sys_warm_up_mesh = nil
-- 统一初始化加载系统的全部全局状态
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
function init_load_sys_mesh()
    -- 暖机用的 8x8 canvas / sprite_batch / mesh 只建一次
    load_sys_warm_up_target_canvas = love.graphics.newCanvas(8,8)
    load_sys_warm_up_source_canvas = love.graphics.newCanvas(8,8)
    load_sys_warm_up_sprite_batch = love.graphics.newSpriteBatch(load_sys_warm_up_source_canvas,1)
    load_sys_warm_up_mesh = common_particle_mesh_new(1)
    load_sys_warm_up_sprite_batch:add(0,0)
end
-- ---------------- 启动时的 C 函数暖机 ----------------
    -- C 函数:代码页第一次执行时才从磁盘读进内存(冷文件缓存下要读盘) -> load_sys_init_warm_up
    -- 纹理 / shader:上传 / 编译 / 链接被驱动拖到第一次绘制 -> 加载流程里的暖机队列
    -- 平时很少走到的 C 函数,第一次调用时它所在的代码页(在 lua51.dll / C 运行库 / love.dll 里)
    -- 才从磁盘读进内存。文件缓存是冷的(清过 standby list / working set、或刚开机)时,
    -- 这一次读盘会卡在对局里。实测:全项目只有 TRM 射击系统的 aim_r_calculation 以前调 math.atan2,
    -- 5H / 4SP_S_H 第一次用时卡 20ms 左右,文件缓存是热的就不卡。
    -- 现在三角函数已改用 _update_general_use_functions/math.lua 的查表实现,这里暖机这几个函数
    -- 以及它们内部用到的 math.floor / math.sqrt;启动时把项目里用到的数学函数都先调一次,让读盘发生在这里
    -- (love.math 没有三角函数 / sqrt,而且它在 love.dll 里同样是用到才读盘,换过去解决不了)
    -- main.lua 的 love.load 开头调用;以后发现别的 C 函数第一次用时卡,加在这里
function load_sys_init_warm_up()
    local warm_up_value = 0
    warm_up_value = warm_up_value + math_sin(0.5) + math_cos(0.5) + math_atan(0.5) + math_atan2(1,1)
    warm_up_value = warm_up_value + math.sqrt(2) + math.floor(1.5) + math.ceil(1.5) + math.abs(-1)
    warm_up_value = warm_up_value + math.min(1,2) + math.max(1,2)
    -- ^ 运算符走 C 运行库的 pow(例如 aim_process 里的 velocity^2)
    warm_up_value = warm_up_value + 2^0.5
    -- 用一个临时的生成器走一遍同一段代码
    warm_up_value = warm_up_value + love.math.newRandomGenerator(1):random()
    -- 带小数的数字转字符串 / 字符串转数字也走 C 运行库
    warm_up_value = warm_up_value + tonumber(string.format("%.3f",warm_up_value))
    return warm_up_value
end
-- ---------------- require 队列(分帧 require) ----------------
    -- 场景的 prep 不直接 require,只把要 require 的东西排进队列;
    -- 加载画面里 load_sys_run_table_order_load 每帧只做一项,队列空了才开线程、执行 order_load
    -- (这块移动硬盘上每打开一个文件固定 20ms 以上,game_scene 一次 require 14 个文件曾经卡了 561ms)
    -- 每一项:
    --   {"folder",目录}:列出目录(和 require_load_all_in_folder 一样按 getDirectoryItems 的顺序),子项插到队列最前面
    --   {"path",路径}:   getInfo 看是文件还是目录;.lua 文件就 require,目录就展开
    --   {"module",模块名}:直接 require
    -- prep 里的 LOAD_SYS_ORDER_LOAD_FUNCTION_NAME_TABLE / LOAD_SYS_NEXT_* 因此都写函数名字符串,用到的时候再从 _G 取
function load_sys_require_queue_push_folder(folder)
    LOAD_SYS_REQUIRE_QUEUE[#LOAD_SYS_REQUIRE_QUEUE + 1] = {"folder",folder}
end
function load_sys_require_queue_push_module(name)
    LOAD_SYS_REQUIRE_QUEUE[#LOAD_SYS_REQUIRE_QUEUE + 1] = {"module",name}
end
local function load_sys_require_queue_expand_folder(folder)
    local item_table = love.filesystem.getDirectoryItems(folder)
    for i = #item_table,1,-1 do
        table.insert(LOAD_SYS_REQUIRE_QUEUE,1,{"path",folder .. "/" .. item_table[i]})
    end
end
-- 做 require 队列里的第一项
function load_sys_require_queue_step()
    local item = table.remove(LOAD_SYS_REQUIRE_QUEUE,1)
    local kind = item[1]
    local value = item[2]
    if kind == "folder" then
        load_sys_require_queue_expand_folder(value)
    elseif kind == "path" then
        local info = love.filesystem.getInfo(value)
        if info.type == "directory" then
            load_sys_require_queue_expand_folder(value)
        elseif info.type == "file" and value:sub(-4) == ".lua" then
            require((value:gsub("%.lua$",""):gsub("/",".")))
        end
    else
        require(value)
    end
end
-- ---------------- 资源暖机 ----------------
    -- 只调 newImage / newShader 时,很多驱动会把真正的上传 / 编译 / 链接拖到第一次绘制,
    -- 不暖机的话第一次在游戏里用到才卡。统一的做法:
    --   1. order_load 的一步里只「建」资源,建的时候登记进暖机队列 LOAD_SYS_WARM_UP_QUEUE
    --        纹理:用 load_sys_warm_up_record_image / load_sys_warm_up_record_canvas 建,参数和 love.graphics.newImage / newCanvas 一样
    --              (不去替换 love.graphics 自带的函数,order_load 里直接调这两个)
    --        shader:用 load_sys_warm_up_record_shader(path,blend_mode,drawable_kind,prepare,define_table)
    --              读源码 + 建 + 登记游戏里的画法
    --   2. 之后每帧做队列里的一项,队列空了才执行下一步 order_load(建和暖机错开一帧,一帧只做一件重活)
    --        纹理:这一步建的全部纹理合成一项,每张缩成 8x8 往 8x8 canvas 上画一次(整张都被采样到)
    --        shader:每个 shader 一项,按登记的画法先画进 8x8 canvas,再对屏幕用 alpha 0 画一次
    --              (驱动可能按绘制目标格式、混合模式、顶点格式再编译一次,所以按游戏里的画法画;
    --               在 update 里跑,love.draw 开头会 clear,画面上看不到)
    --   load_sys_warm_up_record_shader 的参数:
    --     path:shader 文件路径,源码用 common_read_text 取(线程读好的直接拿,见 load_sys.lua)
    --     blend_mode:游戏里画这个 shader 用的混合模式
    --     drawable_kind:游戏里画的图元
    --       "rectangle"   全屏程序化(love.graphics.rectangle)
    --       "texture"     画贴图 / canvas
    --       "sprite_batch" 画 SpriteBatch
    --       "mesh"        画粒子 mesh(顶点着色器,common_particle_mesh_new)
    --     prepare:可选,画之前调一次 prepare(shader),例如送真实的数据贴图;
    --              普通 uniform 的数值不影响编译(没 send 的 extern 是 0,Image 是 LOVE 的默认贴图),一般不用传
    --     define_table:可选,编译期开关,例如 {"PER_PARTICLE"};每一项插一行 #define,
    --                  插在开头的 #pragma language 那一行后面(LÖVE 要求它在最前面),没有 pragma 就插在最前面
local function load_sys_warm_up_record_texture(texture)
    load_sys_warm_up_texture_list[#load_sys_warm_up_texture_list + 1] = texture
end
local function load_sys_warm_up_draw(drawable_kind)
    if drawable_kind == "rectangle" then
        love.graphics.rectangle("fill",0,0,8,8)
    elseif drawable_kind == "texture" then
        love.graphics.draw(load_sys_warm_up_source_canvas,0,0)
    elseif drawable_kind == "sprite_batch" then
        love.graphics.draw(load_sys_warm_up_sprite_batch)
    elseif drawable_kind == "mesh" then
        love.graphics.draw(load_sys_warm_up_mesh)
    end
end
function load_sys_warm_up_record_begin(step_name)
    -- order_load 的一步开始:之后用 load_sys_warm_up_record_* 建的东西都登记到这一步
    load_sys_warm_up_step_name = step_name
    load_sys_warm_up_texture_list = {}
    load_sys_warm_up_shader_list = {}
end
function load_sys_warm_up_record_end()
    -- order_load 的一步结束:这一步登记的东西排进暖机队列(纹理一项,shader 各一项)
    if #load_sys_warm_up_texture_list > 0 then
        LOAD_SYS_WARM_UP_QUEUE[#LOAD_SYS_WARM_UP_QUEUE + 1] = {"texture",load_sys_warm_up_step_name,load_sys_warm_up_texture_list}
    end
    for k = 1,#load_sys_warm_up_shader_list do
        LOAD_SYS_WARM_UP_QUEUE[#LOAD_SYS_WARM_UP_QUEUE + 1] = load_sys_warm_up_shader_list[k]
    end
    load_sys_warm_up_texture_list = nil
    load_sys_warm_up_shader_list = nil
end
function load_sys_warm_up_record_image(...)
    -- 建 Image 并登记进这一步的暖机(只在 order_load 里调用,参数和 love.graphics.newImage 一样)
    local texture = love.graphics.newImage(...)
    load_sys_warm_up_record_texture(texture)
    return texture
end
function load_sys_warm_up_record_canvas(...)
    -- 建 Canvas 并登记进这一步的暖机(只在 order_load 里调用,参数和 love.graphics.newCanvas 一样)
    local texture = love.graphics.newCanvas(...)
    load_sys_warm_up_record_texture(texture)
    return texture
end
function load_sys_warm_up_record_shader(path,blend_mode,drawable_kind,prepare,define_table)
    -- 读源码 + 建 shader + 登记暖机时的画法(只在 order_load 里调用,参数见文件开头)
    -- load_sys_warm_up_step_name / load_sys_warm_up_shader_list 是这个文件的 local,在 load_sys_warm_up_record_begin / end 之间才有效
    local source = common_read_text(path)
    if define_table ~= nil and #define_table > 0 then
        local define_text = "#define " .. table.concat(define_table,"\n#define ") .. "\n"
        local pragma_line = string.match(source,"^#pragma language[^\n]*\n")
        if pragma_line ~= nil then
            source = pragma_line .. define_text .. string.sub(source,#pragma_line + 1)
        else
            source = define_text .. source
        end
    end
    local shader = love.graphics.newShader(source)
    load_sys_warm_up_shader_list[#load_sys_warm_up_shader_list + 1] = {
        "shader",load_sys_warm_up_step_name,shader,blend_mode,drawable_kind,prepare
    }
    return shader
end
function load_sys_warm_up_queue_step()
    -- 做暖机队列里的第一项
    local item = table.remove(LOAD_SYS_WARM_UP_QUEUE,1)
    love.graphics.push("all")
    if item[1] == "texture" then
        local texture_list = item[3]
        love.graphics.setCanvas(load_sys_warm_up_target_canvas)
        love.graphics.setShader()
        love.graphics.setBlendMode("replace")
        love.graphics.setColor(1,1,1,1)
        for k = 1,#texture_list do
            local texture = texture_list[k]
            local width,height = texture:getDimensions()
            love.graphics.draw(texture,0,0,0,8/width,8/height)
        end
        love.graphics.pop()
        return
    end
    local shader = item[3]
    local drawable_kind = item[5]
    local prepare = item[6]
    if prepare ~= nil then
        prepare(shader)
    end
    love.graphics.setShader(shader)
    love.graphics.setBlendMode(item[4])
    -- 8x8 canvas
    love.graphics.setCanvas(load_sys_warm_up_target_canvas)
    love.graphics.setColor(1,1,1,1)
    load_sys_warm_up_draw(drawable_kind)
    -- 屏幕(和游戏里同一个绘制目标)
    love.graphics.setCanvas()
    love.graphics.setColor(1,1,1,0)
    load_sys_warm_up_draw(drawable_kind)
    love.graphics.pop()
end
-- ---------------- 线程加载 / order_load ----------------
    --   · 线程对象第一次用到时一次建好:newThread 要读文件,放在任何线程开始读盘之前,
    --     否则后面每个 newThread 都要排在前面线程的大文件读取后面(旧版进 game_scene 时那一帧卡 5 秒)
    --   · 同时在跑的线程最多 LOAD_SYS_THREAD_MAX_RUNNING 个,所有线程(贴图 / 音频 / shader 源码)都按下标顺序排队:
    --     十几个线程同时读大文件时磁盘来回寻道,总吞吐反而更低,主线程偶尔读个小文件也会被排到很后面。
    --     目标是不卡主线程,总加载时间长一些可以接受,所以不给音频 / 文本线程开快速通道
    --   · LOAD_SYS_REQUIRE_QUEUE 不为空时先做 require(每帧一项),做完才开线程:
    --     require 是主线程读盘,和线程一起读的话每一项都要排在线程的大文件后面
function load_sys_run_table_order_load()
    -- require_queue:每帧一项,做完之前不开线程、不执行 order_load
    if #LOAD_SYS_REQUIRE_QUEUE > 0 then
        load_sys_require_queue_step()
        return
    end
    -- create_threads
    for i = 1,LOAD_SYS_THREAD_AMOUNT do
        local path = LOAD_SYS_THREAD_TABLE[i]
        if path == nil then
            break
        end
        if path ~= false and LOAD_SYS_THREAD_OBJECT_TABLE[i] == nil then
            LOAD_SYS_THREAD_OBJECT_TABLE[i] = love.thread.newThread(path)
        end
    end
    local running = 0
    -- pop_thread_data
    for i = 1,LOAD_SYS_THREAD_AMOUNT do
        if LOAD_SYS_THREAD_OBJECT_TABLE[i] ~= nil and LOAD_SYS_THREAD_ONCE_TABLE[i] and LOAD_SYS_ASSET_DATA[i] == nil then
            LOAD_SYS_ASSET_DATA[i] = love.thread.getChannel("thread_data_"..i..""):pop()
            if LOAD_SYS_ASSET_DATA[i] == nil then
                -- 线程里报错不会自己冒出来,只会永远不推数据(加载画面一直卡着):在主线程把错误抛出来
                -- (例如改了 DDS 没重新跑 tools/dds_compress.py,.dds.z 不存在)
                local thread_error = LOAD_SYS_THREAD_OBJECT_TABLE[i]:getError()
                if thread_error ~= nil then
                    error(LOAD_SYS_THREAD_TABLE[i] .. ": " .. thread_error)
                end
                running = running + 1
            else
                -- 线程顺手读的文本(json / glsl)
                local text_table = LOAD_SYS_ASSET_DATA[i]["__text"]
                if text_table ~= nil then
                    for path,text in pairs(text_table) do
                        LOAD_SYS_FILE_TEXT_CACHE[path] = text
                    end
                    LOAD_SYS_ASSET_DATA[i]["__text"] = nil
                end
            end
        end
    end
    -- false = 没有线程(只在主线程加载,例如纯计算的数据):不等线程数据,直接当作已就绪
    for i = 1,LOAD_SYS_THREAD_AMOUNT do
        if LOAD_SYS_ASSET_DATA[i] == nil and LOAD_SYS_THREAD_TABLE[i] == false then
            LOAD_SYS_ASSET_DATA[i] = {}
            LOAD_SYS_THREAD_ONCE_TABLE[i] = true
        end
    end
    -- start_threads(按下标顺序,最多 LOAD_SYS_THREAD_MAX_RUNNING 个同时在跑)
    for i = 1,LOAD_SYS_THREAD_AMOUNT do
        if running >= LOAD_SYS_THREAD_MAX_RUNNING then
            break
        end
        if LOAD_SYS_THREAD_OBJECT_TABLE[i] ~= nil and not LOAD_SYS_THREAD_ONCE_TABLE[i] then
            LOAD_SYS_THREAD_OBJECT_TABLE[i]:start()
            LOAD_SYS_THREAD_ONCE_TABLE[i] = true
            running = running + 1
        end
    end
    -- 暖机队列:每帧做一项,做完才执行下一步 order_load
    if #LOAD_SYS_WARM_UP_QUEUE > 0 then
        load_sys_warm_up_queue_step()
        return
    end
    -- load_asset_data_to_variables
    local i = 1
    while (i<=LOAD_SYS_THREAD_AMOUNT)
    do
        if LOAD_SYS_ASSET_DATA[i] ~= nil
        and (not LOAD_SYS_ORDER_LOAD_FUNCTION_FINISH_TABLE[i])
        then
            -- 这一步新建的纹理 / shader 登记进暖机队列,从下一帧开始暖机(不算在这一步的耗时里)
            local load_order = LOAD_SYS_ORDER_LOAD_FUNCTION_PROCESS_TABLE[i]
            load_sys_warm_up_record_begin(LOAD_SYS_ORDER_LOAD_FUNCTION_NAME_TABLE[i] .. "[" .. load_order .. "]")
            _G[LOAD_SYS_ORDER_LOAD_FUNCTION_NAME_TABLE[i]](load_order)
            load_sys_warm_up_record_end()
            LOAD_SYS_ORDER_LOAD_FUNCTION_PROCESS_TABLE[i] = LOAD_SYS_ORDER_LOAD_FUNCTION_PROCESS_TABLE[i] + 1
            if LOAD_SYS_ORDER_LOAD_FUNCTION_PROCESS_TABLE[i] > LOAD_SYS_ORDER_LOAD_FUNCTION_SIZE_TABLE[i] then
                LOAD_SYS_ORDER_LOAD_FUNCTION_PROCESS_TABLE[i] = 0
                LOAD_SYS_ORDER_LOAD_FUNCTION_FINISH_TABLE[i] = true
                LOAD_SYS_ORDER_LOAD_FUNCTION_TABLE_SIZE = LOAD_SYS_ORDER_LOAD_FUNCTION_TABLE_SIZE - 1
            end
            -- 每帧只执行一个switch
            break
        end
        i = i + 1
    end
end
