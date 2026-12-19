function load_game_scene_prep()
    local char_id_to_name = {
        "PLT",
        "AZR",
        "SSN",
        "TRM",
        "RGN",
        "SRK",
        "KGR",
        "TGR"
    }
    local LP_name = char_id_to_name[CHAR_SELECT_LR["L"]]
    local RP_name = char_id_to_name[CHAR_SELECT_LR["R"]]
    local stage_name = "alpha"
    local thread_LP_name = LP_name .. "_left"
    local thread_RP_name = RP_name .. "_right"
    local thread_stage_name = stage_name
    load_game_scene_require(LP_name,RP_name,stage_name)
    LOAD_SYS_THREAD_TABLE = load_game_scene_thread_table(thread_LP_name,thread_RP_name,thread_stage_name)
    LOAD_SYS_THREAD_AMOUNT = 20 -- 线程数目(含没有线程的 false 项)
    LOAD_SYS_THREAD_ONCE_TABLE = {
        false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false
    } -- 如果有两个线程 = {false，false} 三个 = {false，false，false} 以此类推
    LOAD_SYS_ASSET_DATA = {} -- 保持为nil
    -- 函数名字符串:prep 的时候 left.lua / alpha.lua 这些还没 require,执行时再从 _G 取
    LOAD_SYS_ORDER_LOAD_FUNCTION_NAME_TABLE = {
        "order_load_game_scene_common",
        "order_load_game_scene_UI_global",
        "order_load_game_scene_UI_act",
        "order_load_game_scene_UI_HUD",
        "order_load_game_scene_UI_lets_dance",
        "order_load_game_scene_projectile",
        "order_load_game_scene_VFX_HUD",
        "order_load_game_scene_VFX_move",
        "order_load_game_scene_VFX_burst_overdrive_RC_UA",
        "order_load_game_scene_audio",
        "order_load_game_scene_shader",
        "order_load_game_scene_char_LP_audio",
        "order_load_game_scene_char_LP_frames",
        "order_load_game_scene_char_LP_shader",
        "order_load_game_scene_char_RP_audio",
        "order_load_game_scene_char_RP_frames",
        "order_load_game_scene_char_RP_shader",
        "order_load_game_scene_stage_audio",
        "order_load_game_scene_stage_frames",
        "order_load_game_scene_stage_shader"
    }
    LOAD_SYS_ORDER_LOAD_FUNCTION_PROCESS_TABLE = {1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1} -- 如果有两个线程 = {1，1} 三个 = {1，1，1} 以此类推
    LOAD_SYS_ORDER_LOAD_FUNCTION_SIZE_TABLE = {8,1,4,3,1,1,1,4,3,1,9,12,39,3,12,39,3,3,4,1} -- 每个load function的最大值
    LOAD_SYS_ORDER_LOAD_FUNCTION_FINISH_TABLE = {
        false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false,false
    } -- 如果有两个线程 = {false，false} 三个 = {false，false，false} 以此类推
    LOAD_SYS_ORDER_LOAD_FUNCTION_TABLE_SIZE = 20 -- 和线程数相同
    -- 训练模式
    if GAME_MODE == 0 then
        LOAD_SYS_NEXT_UPDATE_BLOCK = "update_game_scene_match_black_solid_pause"
        LOAD_SYS_NEXT_DRAW_BLOCK = "draw_game_scene_main"
        LOAD_SYS_NEXT_PRESET = "preset_game_scene_training"
    -- 本地多人模式
    elseif GAME_MODE == 1 then
        LOAD_SYS_NEXT_UPDATE_BLOCK = "update_game_scene_local_match_before_ease_in"
        LOAD_SYS_NEXT_DRAW_BLOCK = "draw_game_scene_main"
        LOAD_SYS_NEXT_PRESET = "preset_game_scene_match"
    -- 线上多人模式
    elseif GAME_MODE == 2 then
        LOAD_SYS_NEXT_UPDATE_BLOCK = "update_game_scene_online_match_synchronizing"
        LOAD_SYS_NEXT_DRAW_BLOCK = "draw_game_scene_main"
        LOAD_SYS_NEXT_PRESET = "preset_game_scene_match"
    end
end
function load_game_scene_require(LP_name,RP_name,stage_name)
    load_sys_require_queue_push_folder("scenes/game_scene/_common")
    load_sys_require_queue_push_module("scenes.game_scene.characters." .. LP_name .. ".left")
    load_sys_require_queue_push_module("scenes.game_scene.characters." .. RP_name .. ".right")
    load_sys_require_queue_push_module("scenes.game_scene.characters." .. LP_name .. "._character_function")
    load_sys_require_queue_push_module("scenes.game_scene.characters." .. RP_name .. "._character_function")
    load_sys_require_queue_push_module("scenes.game_scene.characters." .. LP_name .. "._anim")
    load_sys_require_queue_push_module("scenes.game_scene.characters." .. RP_name .. "._anim")
    load_sys_require_queue_push_module("scenes.game_scene.characters." .. LP_name .. "._projectile")
    load_sys_require_queue_push_module("scenes.game_scene.characters." .. RP_name .. "._projectile")
    load_sys_require_queue_push_module("scenes.game_scene.characters." .. LP_name .. "._VFX")
    load_sys_require_queue_push_module("scenes.game_scene.characters." .. RP_name .. "._VFX")
    load_sys_require_queue_push_module("scenes.game_scene.stage." .. stage_name)
end
function load_game_scene_thread_table(LP_name,RP_name,stage_name)
    -- false = 没有线程(只在主线程加载,例如纯计算的数据),load_sys_run_table_order_load 会直接当作数据已就绪
    local res_table = {}
    table.insert(res_table,false) -- common
    table.insert(res_table,"threads/game_scene/UI_global.lua")
    table.insert(res_table,"threads/game_scene/UI_act.lua")
    table.insert(res_table,"threads/game_scene/UI_HUD.lua")
    table.insert(res_table,"threads/game_scene/UI_lets_dance.lua")
    table.insert(res_table,"threads/game_scene/projectile.lua")
    table.insert(res_table,"threads/game_scene/VFX_HUD.lua")
    table.insert(res_table,"threads/game_scene/VFX_move.lua")
    table.insert(res_table,"threads/game_scene/VFX_burst_overdrive_RC_UA.lua")
    table.insert(res_table,"threads/game_scene/audio.lua")
    table.insert(res_table,"threads/game_scene/shader.lua") -- shader 源码
    table.insert(res_table,"threads/game_scene/characters/" .. LP_name .. "_audio.lua")
    table.insert(res_table,"threads/game_scene/characters/" .. LP_name .. "_texture.lua")
    table.insert(res_table,"threads/game_scene/characters/" .. LP_name .. "_shader.lua") -- LP shader 源码
    table.insert(res_table,"threads/game_scene/characters/" .. RP_name .. "_audio.lua")
    table.insert(res_table,"threads/game_scene/characters/" .. RP_name .. "_texture.lua")
    table.insert(res_table,"threads/game_scene/characters/" .. RP_name .. "_shader.lua") -- RP shader 源码
    table.insert(res_table,"threads/game_scene/stage/" .. stage_name .. "_audio.lua")
    table.insert(res_table,"threads/game_scene/stage/" .. stage_name .. ".lua")
    table.insert(res_table,false) -- stage shader
    return res_table
end
function order_load_game_scene_common(load_order)
    local switch =
    {
        [1] = function()
            load_game_scene_common_obj()
        end,
        [2] = function()
            load_game_scene_common_anim()
        end,
        [3] = function()
            load_game_scene_common_box_anchor_data()
        end,
        [4] = function()
            load_game_scene_common_config()
        end,
        [5] = function()
            load_game_scene_common_texture()
        end,
        [6] = function()
            load_game_scene_texture_LP()
        end,
        [7] = function()
            load_game_scene_texture_RP()
        end,
        [8] = function()
            load_game_scene_texture_stage()
        end
    }
    local this_function = switch[load_order]
    if this_function then this_function() end
end
function order_load_game_scene_UI_global(load_order)
    local switch =
    {
        [1] = function()
            image_sprite_sheet_UI_game_scene_movie_cover =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/movie_cover.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[2]["movie_cover_sprite_batch"])
            )
        end
    }
    local this_function = switch[load_order]
    if this_function then this_function() end
end
function order_load_game_scene_audio(load_order)
    local switch =
    {
        [1] = function()
            load_game_scene_common_audio()
        end
    }
    local this_function = switch[load_order]
    if this_function then this_function() end
end
function order_load_game_scene_UI_act(load_order)
    local switch =
    {
        [1] = function()
            image_sprite_sheet_announcer_game_scene_act_common =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/act_common.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[3]["act_common_sprite_batch"])
            )
            image_sprite_sheet_table_announcer_game_scene_act_number = {}
        end,
        [2] = function()
            image_sprite_sheet_table_announcer_game_scene_act_number[1] =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/act_1.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[3]["act_1_sprite_batch"])
            )
        end,
        [3] = function()
            image_sprite_sheet_table_announcer_game_scene_act_number[2] =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/act_2.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[3]["act_2_sprite_batch"])
            )
        end,
        [4] = function()
            image_sprite_sheet_table_announcer_game_scene_act_number[3] =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/act_3.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[3]["act_3_sprite_batch"])
            )
        end
    }
    local this_function = switch[load_order]
    if this_function then this_function() end
end
function order_load_game_scene_UI_HUD(load_order)
    local switch =
    {
        [1] = function()
            image_HUD_game_scene_background_gauge =
            load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[4]["HUD_background_gauge"])
        end,
        [2] = function()
            image_sprite_sheet_HUD_game_scene_common =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/HUD/HUD_common.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[4]["HUD_common_sprite_batch"])
            )
        end,
        [3] = function()
            image_sprite_sheet_announcer_game_scene_HUD_ease_in =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/HUD/HUD_ease_in.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[4]["HUD_ease_in_sprite_batch"])
            )
        end
    }
    local this_function = switch[load_order]
    if this_function then this_function() end
end
function order_load_game_scene_UI_lets_dance(load_order)
    local switch =
    {
        [1] = function()
            image_sprite_sheet_announcer_game_scene_lets_dance =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/lets_dance.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[5]["lets_dance_sprite_batch"])
            )
        end
    }
    local this_function = switch[load_order]
    if this_function then this_function() end
end
function order_load_game_scene_projectile(load_order)
    local switch =
    {
        [1] = function()
            -- RC
            image_sprite_sheet_projectile_game_scene_RC_shockwave =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/RC_shockwave.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[6]["RC_shockwave_sprite_batch"])
            )
        end
    }
    local this_function = switch[load_order]
    if this_function then this_function() end
end
function order_load_game_scene_VFX_burst_overdrive_RC_UA(load_order)
    local switch =
    {
        [1] = function()
            -- burst
            image_sprite_sheet_VFX_game_scene_burst_back =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/burst_VFX/burst_back.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[9]["burst_back_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_burst_front =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/burst_VFX/burst_front.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[9]["burst_front_sprite_batch"])
            )
            -- overdrive
            image_sprite_sheet_VFX_game_scene_overdrive_airflow =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/overdrive_airflow.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[9]["overdrive_airflow_sprite_batch"])
            )
            -- overdrive_badge_partical_mesh
            image_mesh_VFX_game_scene_overdrive_badge_partical =
            common_particle_mesh_new(GAME_SCENE_OVERDRIVE_BADGE_PARTICAL_CONFIG.particle_count)
        end,
        [2] = function()
            -- RC
            image_sprite_sheet_VFX_game_scene_RC_blast =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/RC_blast.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[9]["RC_blast_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_RC_partical =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/RC_partical.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[9]["RC_partical_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_RC_red_badge =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/RC_red_badge.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[9]["RC_red_badge_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_RC_blue_badge =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/RC_blue_badge.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[9]["RC_blue_badge_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_RC_purple_badge =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/RC_purple_badge.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[9]["RC_purple_badge_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_RC_yellow_badge =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/RC_yellow_badge.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[9]["RC_yellow_badge_sprite_batch"])
            )
        end,
        [3] = function()
            -- UA
            image_sprite_sheet_VFX_game_scene_UA_back =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/UA_back.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[9]["UA_back_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_UA_front =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/UA_front.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[9]["UA_front_sprite_batch"])
            )
        end
    }
    local this_function = switch[load_order]
    if this_function then this_function() end
end
function order_load_game_scene_VFX_move(load_order)
    local switch =
    {
        [1] = function()
            -- hit_normal_part1
            image_sprite_sheet_VFX_game_scene_air_blow =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/hit_VFX/air_blow.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["air_blow_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_blast_ver0 =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/hit_VFX/blast_ver0.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["blast_ver0_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_blast_ver0_counter =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/hit_VFX/blast_ver0_counter.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["blast_ver0_counter_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_blast_ver1 =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/hit_VFX/blast_ver1.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["blast_ver1_sprite_batch"])
            )
        end,
        [2] = function()
            -- hit_normal_part2
            image_sprite_sheet_VFX_game_scene_block_FD =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/hit_VFX/block_FD.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["block_FD_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_block_ver0 =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/hit_VFX/block_ver0.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["block_ver0_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_block_ver1 =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/hit_VFX/block_ver1.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["block_ver1_sprite_batch"])
            )
            image_VFX_game_scene_counter_glow = load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["counter_glow"])
            image_VFX_game_scene_FD_bubble = load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["FD_bubble"])
        end,
        [3] = function()
            -- hit_normal_part3
            -- partical_ver1_counter 已由 shaders/counter_partical_3d.glsl 程序化生成,
            -- 不再加载 30 帧 1800x1100 的 partical_ver1_counter.dds
            image_sprite_sheet_VFX_game_scene_slash_ver0 =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/hit_VFX/slash_ver0.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["slash_ver0_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_slash_ver0_counter =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/hit_VFX/slash_ver0_counter.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["slash_ver0_counter_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_slash_ver1 =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/hit_VFX/slash_ver1.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["slash_ver1_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_throw_tech =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/hit_VFX/throw_tech.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["throw_tech_sprite_batch"])
            )
        end,
        [4] = function()
            -- hit_special
            image_sprite_sheet_VFX_game_scene_special_lighting_0 =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/hit_VFX/_special/lighting_0.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["special_lighting_0_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_special_lighting_1 =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/hit_VFX/_special/lighting_1.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["special_lighting_1_sprite_batch"])
            )
            image_sprite_sheet_VFX_game_scene_special_radial =
            common_sprite_sheet_load(
                "asset/game_scene/common/texture/VFX/hit_VFX/_special/radial.json",
                load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[8]["special_radial_sprite_batch"])
            )
        end
    }
    local this_function = switch[load_order]
    if this_function then this_function() end
end
function order_load_game_scene_VFX_HUD(load_order)
    local switch =
    {
        [1] = function()
            -- HUD_VFX
            image_VFX_game_scene_HUD_punish = load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[7]["HUD_punish"])
                -- counter
            image_VFX_game_scene_HUD_counter_ver0_2 = load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[7]["HUD_counter_ver0_2"])
            image_VFX_game_scene_HUD_counter_ver3 = load_sys_warm_up_record_image(LOAD_SYS_ASSET_DATA[7]["HUD_counter_ver3"])
        end
    }
    local this_function = switch[load_order]
    if this_function then this_function() end
end
-- 公共 shader:每一步建一个,暖机由加载流程排到下一帧
-- load_game_scene_common_shader(i) 见 init.lua
function order_load_game_scene_shader(load_order)
    local switch =
    {
        [1] = function()
            load_game_scene_common_shader(1)
        end,
        [2] = function()
            load_game_scene_common_shader(2)
        end,
        [3] = function()
            load_game_scene_common_shader(3)
        end,
        [4] = function()
            load_game_scene_common_shader(4)
        end,
        [5] = function()
            load_game_scene_common_shader(5)
        end,
        [6] = function()
            load_game_scene_common_shader(6)
        end,
        [7] = function()
            load_game_scene_common_shader(7)
        end,
        [8] = function()
            load_game_scene_common_shader(8)
        end,
        [9] = function()
            load_game_scene_common_shader(9)
        end
    }
    local this_function = switch[load_order]
    if this_function then this_function() end
end