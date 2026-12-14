function load_game_scene_common_obj()
    load_game_scene_announcer_HUD_obj()
    load_game_scene_obj_char_LP()
    load_game_scene_obj_char_RP()
    load_game_scene_obj_stage()
end
function load_game_scene_common_anim()
    load_game_scene_announcer_HUD_anim()
    load_game_scene_anim_char_LP()
    load_game_scene_anim_char_RP()
    load_game_scene_anim_stage()
end
function load_game_scene_common_box_anchor_data()
    load_game_scene_box_anchor_data_LP()
    load_game_scene_box_anchor_data_RP()
end
function load_game_scene_common_texture()
    local width = love.graphics.getWidth()
    local height = love.graphics.getHeight()
    DRAW_MAIN_CHARACTER_CANVAS = warm_up_record_canvas(width,height)
    DRAW_CHARACTER_CANVAS = warm_up_record_canvas(width,height)
    DRAW_SHADOW_CANVAS = warm_up_record_canvas(width,height)
    DRAW_VFX_PARTICAL_3D_CANVAS = warm_up_record_canvas(width,height)
end
-- 联机状态 HUD 字体(只画英文): 返回字体文件数据, 由 load_function.lua 存进 font_game_scene_HUD_log
-- 字号按分辨率在绘制时生成(common_game_scene_get_HUD_log_font)
-- NotoSansSC-Medium.ttf 是从可变字体固定成 wght=500 的静态版本(LÖVE 读可变字体只会用默认的 Thin)
function load_game_scene_HUD_log_font()
    return love.filesystem.newFileData("asset/game_scene/common/font/NotoSansSC-Medium.ttf")
end
function load_game_scene_common_config()
    load_game_scene_config_char_LP()
    load_game_scene_config_char_RP()
end
function load_game_scene_common_audio()
    -- audio_global_variable
    audio_SFX_game_scene_common = {}
    -- ease_in_SFX
    audio_SFX_game_scene_common["annoucer_ease_in"] = {1}
    audio_SFX_game_scene_common["annoucer_ease_in"]["LCT"] = {0}
    audio_SFX_game_scene_common["annoucer_ease_in"]["LCD"] = {0}
    audio_SFX_game_scene_common["annoucer_ease_in"]["audio"] = love.audio.newSource(
        ASSET_DATA[10]["annoucer_ease_in"],"static"
    )
    update_SFX_VOLUME(audio_SFX_game_scene_common["annoucer_ease_in"])
    -- throw_tech_SFX
    audio_SFX_game_scene_common["common_risk_force_counter"] = {1}
    audio_SFX_game_scene_common["common_risk_force_counter"]["LCT"] = {0}
    audio_SFX_game_scene_common["common_risk_force_counter"]["LCD"] = {0}
    audio_SFX_game_scene_common["common_risk_force_counter"]["audio"] = love.audio.newSource(
        ASSET_DATA[10]["common_risk_force_counter"],"static"
    )
    update_SFX_VOLUME(audio_SFX_game_scene_common["common_risk_force_counter"])
    -- throw_tech_SFX
    audio_SFX_game_scene_common["common_throw_tech"] = {1}
    audio_SFX_game_scene_common["common_throw_tech"]["LCT"] = {0}
    audio_SFX_game_scene_common["common_throw_tech"]["LCD"] = {0}
    audio_SFX_game_scene_common["common_throw_tech"]["audio"] = love.audio.newSource(
        ASSET_DATA[10]["common_throw_tech"],"static"
    )
    update_SFX_VOLUME(audio_SFX_game_scene_common["common_throw_tech"])
end
function load_game_scene_common_shader(i)
    local switch = {
        -- 场景光晕:全屏 rectangle 画进 canvas
        [1] = function() shader_game_scene_fractal_noise = warm_up_record_shader(
            "shaders/game_fractal_noise.glsl","alpha","rectangle"
        ) end,
        -- 场景光晕:把 canvas 画进 canvas
        [2] = function() shader_game_scene_radial_blur = warm_up_record_shader(
            "shaders/radial_blur.glsl","alpha","texture"
        ) end,
        -- 角色阴影:把 DRAW_CHARACTER_CANVAS 画进 DRAW_SHADOW_CANVAS
        [3] = function() shader_game_scene_shadow_radial_blur = warm_up_record_shader(
            "shaders/shadow_radial_blur.glsl","alpha","texture"
        ) end,
        -- 角色 / 飞行道具:画 sprite_batch
        [4] = function() shader_game_scene_brightness_contrast = warm_up_record_shader(
            "shaders/brightness_contrast.glsl","alpha","sprite_batch"
        ) end,
        -- counter 粒子:全屏 rectangle 画进 DRAW_VFX_PARTICAL_3D_CANVAS
        [5] = function() shader_game_scene_counter_partical_3d = warm_up_record_shader(
            "shaders/counter_partical_3d.glsl","alpha","rectangle"
        ) end,
        -- overdrive 冲击波:全屏 rectangle,add
        [6] = function() shader_game_scene_overdrive_badge_partical_3d = warm_up_record_shader(
            "shaders/overdrive_badge_partical_3d.glsl","add","rectangle"
        ) end,
        -- overdrive 粒子:画粒子 Mesh(顶点着色器),add
        [7] = function() shader_game_scene_overdrive_badge_particle = warm_up_record_shader(
            "shaders/overdrive_badge_particle.glsl","add","mesh"
        ) end,
        -- burst shockwave 飞行道具(程序化冲击波,不需要贴图):全屏 rectangle,add
        [8] = function() shader_game_scene_burst_shockwave_projectile_3d = warm_up_record_shader(
            "shaders/burst_shockwave_projectile_3d.glsl","add","rectangle"
        ) end,
        -- FD 屏障(FD_bubble 球罩 + block_FD 命中环,同一个 shader):全屏 rectangle,add
        [9] = function() shader_game_scene_fd_block_3d = warm_up_record_shader(
            "shaders/fd_block_3d.glsl","add","rectangle"
        ) end
    }
    local this_function = switch[i]
    if this_function then this_function() end
end
function load_game_scene_announcer_HUD_obj()
    -- black_solid
    obj_UI_game_scene_black_solid = {0,0,nil,0,1,1,0,0}
    obj_UI_game_scene_black_solid["FCT"] = {0,0,0,0,0,0,0,0}
    obj_UI_game_scene_black_solid["LCT"] = {0,0,0,0,0,0,0,0}
    obj_UI_game_scene_black_solid["LCD"] = {0,0,0,0,0,0,0,0}
    obj_UI_game_scene_black_solid["state"] = "default"
    obj_UI_game_scene_black_solid["rgb"] = {7/255,19/255,31/255}
    -- move_cover
    obj_UI_game_scene_movie_cover = {0,0,nil,0.8,1,1,0,0}
    obj_UI_game_scene_movie_cover["FCT"] = {0,0,0,0,0,0,0,0}
    obj_UI_game_scene_movie_cover["LCT"] = {0,0,0,0,0,0,0,0}
    obj_UI_game_scene_movie_cover["LCD"] = {0,0,0,0,0,0,0,0}
    obj_UI_game_scene_movie_cover["state"] = "default"
    -- act_common
    obj_annoucer_game_scene_act_common = {0,200,nil,0,1,1,0,0}
    obj_annoucer_game_scene_act_common["FCT"] = {0,0,0,0,0,0,0,0}
    obj_annoucer_game_scene_act_common["LCT"] = {0,0,0,0,0,0,0,0}
    obj_annoucer_game_scene_act_common["LCD"] = {0,0,0,0,0,0,0,0}
    obj_annoucer_game_scene_act_common["state"] = "default"
    -- act_num
    obj_annoucer_game_scene_act_num = {675,400,nil,0,1,1,0,0}
    obj_annoucer_game_scene_act_num["FCT"] = {0,0,0,0,0,0,0,0}
    obj_annoucer_game_scene_act_num["LCT"] = {0,0,0,0,0,0,0,0}
    obj_annoucer_game_scene_act_num["LCD"] = {0,0,0,0,0,0,0,0}
    obj_annoucer_game_scene_act_num["state"] = "default"
    -- lets_dance
    obj_annoucer_game_scene_lets_dance = {0,0,nil,0,1,1,0,0}
    obj_annoucer_game_scene_lets_dance["FCT"] = {0,0,0,0,0,0,0,0}
    obj_annoucer_game_scene_lets_dance["LCT"] = {0,0,0,0,0,0,0,0}
    obj_annoucer_game_scene_lets_dance["LCD"] = {0,0,0,0,0,0,0,0}
    obj_annoucer_game_scene_lets_dance["state"] = "default"
    -- HUD_ease_in
    obj_HUD_game_scene_ease_in = {0,0,nil,0,1,1,0,0}
    obj_HUD_game_scene_ease_in["FCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_ease_in["LCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_ease_in["LCD"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_ease_in["state"] = "default"
    -- HUD_log
    obj_HUD_game_scene_log = {800,840,nil,0,1,1,0,0}
    obj_HUD_game_scene_log["font_size"] = 17
    obj_HUD_game_scene_log["gap"] = 36           -- 栏与栏之间的间距
    obj_HUD_game_scene_log["label_gap"] = 6      -- "ROLLBACK"/"PING" 和数值之间的间距
    obj_HUD_game_scene_log["outline"] = 0.75     -- 描边粗细(1600x900 下约 1px)
    obj_HUD_game_scene_log["labels"] = {         -- 文案; *_sample 是排版用的"最宽值", 用来预留每一栏的宽度
        connected = "CONNECTED",
        reconnecting = "RECONNECTING",
        timeout = "DISCONNECTED",
        desync = "DESYNC",
        rollback = "ROLLBACK",
        rollback_value = "%dF",
        rollback_sample = "99F",
        ping = "PING",
        ping_value = "%dms",
        ping_none = "--",
        ping_sample = "999ms"
    }
    obj_HUD_game_scene_log["status_keys"] = {
        "connected","reconnecting","timeout","desync"
    }
    obj_HUD_game_scene_log["status_color"] = {
        connected = {0.45,1.00,0.55},
        reconnecting = {1.00,0.85,0.30},
        timeout = {1.00,0.40,0.40},
        desync = {1.00,0.40,0.40}
    }
    -- HUD_timer
    obj_HUD_game_scene_timer = {780,85,nil,0,1,1,0,0}
    obj_HUD_game_scene_timer["FCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_timer["LCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_timer["LCD"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_timer["state"] = "off"
    -- points
    obj_HUD_game_scene_win_marks_LP = {750,115,nil,0,1,1,0,0}
    obj_HUD_game_scene_win_marks_RP = {850,115,nil,0,-1,1,0,0}
    -- win_marks
    obj_HUD_game_scene_win_marks_LP["side"] = "L"
    obj_HUD_game_scene_win_marks_RP["side"] = "R"
    obj_HUD_game_scene_win_marks_LP["state"] = "off"
    obj_HUD_game_scene_win_marks_RP["state"] = "off"
    obj_HUD_game_scene_win_marks_LP["target"] = 0
    obj_HUD_game_scene_win_marks_RP["target"] = 0
    obj_HUD_game_scene_match_point_LP = {717,85,nil,0,1,1,0,0}
    obj_HUD_game_scene_match_point_LP["FCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_match_point_LP["LCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_match_point_LP["LCD"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_match_point_LP["side"] = "L"
    obj_HUD_game_scene_match_point_LP["state"] = "stop"
    obj_HUD_game_scene_match_point_RP = {883,85,nil,0,-1,1,0,0}
    obj_HUD_game_scene_match_point_RP["FCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_match_point_RP["LCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_match_point_RP["LCD"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_match_point_RP["side"] = "R"
    obj_HUD_game_scene_match_point_RP["state"] = "stop"
    -- gauges
    obj_HUD_game_scene_health_bar_LP = {685,65,nil,0,-1,1,0,0}
    obj_HUD_game_scene_health_bar_RP = {915,65,nil,0,1,1,0,0}
    obj_HUD_game_scene_health_bar_LP_fade = {685,65,nil,0,-1,1,0,0}
    obj_HUD_game_scene_health_bar_RP_fade = {915,65,nil,0,1,1,0,0}
    obj_HUD_game_scene_ability_bar_LP = {670,102,nil,0,-1,1,0,0}
    obj_HUD_game_scene_ability_bar_RP = {930,102,nil,0,1,1,0,0}
    obj_HUD_game_scene_heat_bar_LP = {678,124,nil,0,-1,1,0,0}
    obj_HUD_game_scene_heat_bar_RP = {922,124,nil,0,1,1,0,0}
    obj_HUD_game_scene_overdrive_pie_LP = {131,75,nil,0,1,1,0,0}
    obj_HUD_game_scene_overdrive_pie_RP = {1469,75,nil,0,-1,1,0,0}
    obj_HUD_game_scene_risk_LP = {255,127,nil,0,1,1,0,0}
    obj_HUD_game_scene_risk_RP = {1345,127,nil,0,-1,1,0,0}
    -- positive_bonus_text
    obj_HUD_game_scene_positive_bonus_text_LP = {9,135,nil,0,1,1,0,0}
    obj_HUD_game_scene_positive_bonus_text_LP["FCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_positive_bonus_text_LP["LCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_positive_bonus_text_LP["LCD"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_positive_bonus_text_LP["state"] = "off"
    obj_HUD_game_scene_positive_bonus_text_RP = {1431,135,nil,0,1,1,0,0}
    obj_HUD_game_scene_positive_bonus_text_RP["FCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_positive_bonus_text_RP["LCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_positive_bonus_text_RP["LCD"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_positive_bonus_text_RP["state"] = "off"
    -- overdrive_text
    obj_HUD_game_scene_overdrive_text_LP = {205,102,nil,1,1,1,0,0}
    obj_HUD_game_scene_overdrive_text_LP["FCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_overdrive_text_LP["LCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_overdrive_text_LP["LCD"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_overdrive_text_LP["state"] = "ready"
    obj_HUD_game_scene_overdrive_text_RP = {1250,102,nil,1,1,1,0,0}
    obj_HUD_game_scene_overdrive_text_RP["FCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_overdrive_text_RP["LCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_overdrive_text_RP["LCD"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_overdrive_text_RP["state"] = "ready"
    -- overdrive_timer
    obj_HUD_game_scene_overdrive_timer_LP = {217,149,nil,0,1,1,0,0}
    obj_HUD_game_scene_overdrive_timer_LP["FCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_overdrive_timer_LP["LCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_overdrive_timer_LP["LCD"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_overdrive_timer_LP["state"] = "default"
    obj_HUD_game_scene_overdrive_timer_RP = {1265,149,nil,0,1,1,0,0}
    obj_HUD_game_scene_overdrive_timer_RP["FCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_overdrive_timer_RP["LCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_overdrive_timer_RP["LCD"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_overdrive_timer_RP["state"] = "default"
    -- background_gauge
    obj_HUD_game_scene_background_gauge = {0,0,nil,0,1,1,0,0}
    obj_HUD_game_scene_background_gauge["FCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_background_gauge["LCT"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_background_gauge["LCD"] = {0,0,0,0,0,0,0,0}
    obj_HUD_game_scene_background_gauge["state"] = "default"
end
function load_game_scene_announcer_HUD_anim()
    -- solid_ease_in
    anim_UI_point_linear_game_scene_common_ease_in_opacity_0_1 = {}
    anim_UI_point_linear_game_scene_common_ease_in_opacity_0_1[0] = {0,5}
    anim_UI_point_linear_game_scene_common_ease_in_opacity_0_1[5] = {1,5}
    anim_UI_point_linear_game_scene_common_ease_in_opacity_0_1["prop"] = 4
    anim_UI_point_linear_game_scene_common_ease_in_opacity_0_1["length"] = 5
    anim_UI_point_linear_game_scene_common_ease_in_opacity_0_1["loop"] = false
    anim_UI_point_linear_game_scene_common_ease_in_opacity_0_1["fix_type"] = true
    -- solid_ease_out
    anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0 = {}
    anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0[0] = {1,5}
    anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0[5] = {0,5}
    anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0["prop"] = 4
    anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0["length"] = 5
    anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0["loop"] = false
    anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0["fix_type"] = true
    -- timer_ease_in
    anim_UI_point_linear_game_scene_timer_ease_in_opacity_0_1 = {}
    anim_UI_point_linear_game_scene_timer_ease_in_opacity_0_1[0] = {0,10}
    anim_UI_point_linear_game_scene_timer_ease_in_opacity_0_1[10] = {1,10}
    anim_UI_point_linear_game_scene_timer_ease_in_opacity_0_1["prop"] = 4
    anim_UI_point_linear_game_scene_timer_ease_in_opacity_0_1["length"] = 10
    anim_UI_point_linear_game_scene_timer_ease_in_opacity_0_1["loop"] = false
    anim_UI_point_linear_game_scene_timer_ease_in_opacity_0_1["fix_type"] = true
    -- timer_ease_out
    anim_UI_point_linear_game_scene_timer_ease_out_opacity_1_0 = {}
    anim_UI_point_linear_game_scene_timer_ease_out_opacity_1_0[0] = {1,10}
    anim_UI_point_linear_game_scene_timer_ease_out_opacity_1_0[10] = {0,10}
    anim_UI_point_linear_game_scene_timer_ease_out_opacity_1_0["prop"] = 4
    anim_UI_point_linear_game_scene_timer_ease_out_opacity_1_0["length"] = 10
    anim_UI_point_linear_game_scene_timer_ease_out_opacity_1_0["loop"] = false
    anim_UI_point_linear_game_scene_timer_ease_out_opacity_1_0["fix_type"] = true
    -- overdrive_brighness_ease_in
    anim_char_point_linear_game_scene_overdrive_brightness_ease_in = {}
    anim_char_point_linear_game_scene_overdrive_brightness_ease_in[0] = {0,32}
    anim_char_point_linear_game_scene_overdrive_brightness_ease_in[32] = {0.2,32}
    anim_char_point_linear_game_scene_overdrive_brightness_ease_in["prop"] = "brightness"
    anim_char_point_linear_game_scene_overdrive_brightness_ease_in["length"] = 32
    anim_char_point_linear_game_scene_overdrive_brightness_ease_in["loop"] = false
    anim_char_point_linear_game_scene_overdrive_brightness_ease_in["fix_type"] = false
    -- overdrive_brighness_ease_out
    anim_char_point_linear_game_scene_overdrive_brightness_ease_out = {}
    anim_char_point_linear_game_scene_overdrive_brightness_ease_out[0] = {0.2,10}
    anim_char_point_linear_game_scene_overdrive_brightness_ease_out[10] = {0,10}
    anim_char_point_linear_game_scene_overdrive_brightness_ease_out["prop"] = "brightness"
    anim_char_point_linear_game_scene_overdrive_brightness_ease_out["length"] = 10
    anim_char_point_linear_game_scene_overdrive_brightness_ease_out["loop"] = false
    anim_char_point_linear_game_scene_overdrive_brightness_ease_out["fix_type"] = false
end
-- game_scene 唯一的 preset: 模式由 UNILIB._global.GAME_MODE 决定
-- 0 local_training 1 local_match 2 online_match 3 online_training
-- 4 replay 5 dev_case (开发者手动测试 = 本地训练 + UNILIB._global.DEV_MODE)
function preset_game_scene()
    -- 联机总开关必须和 GAME_MODE 一致: 联机模式一定有会话(NETWORK.net), 本地模式一定没有
    if UNILIB._global.MATCH.NETWORK_OPTIONS.enabled ~= UNILIB._global.game_mode_is_online() then
        error(string.format("preset_game_scene: NETWORK_OPTIONS.enabled=%s 和 GAME_MODE=%s 不一致",
            tostring(UNILIB._global.MATCH.NETWORK_OPTIONS.enabled), tostring(UNILIB._global.GAME_MODE)))
    end
    if UNILIB._global.game_mode_is_online() or UNILIB._global.game_mode_is_dev() then
        preset_game_scene_online()
    else
        preset_game_scene_offline()
    end
end
function preset_game_scene_offline()
    UNILIB._global.init_simulation()
    if UNILIB._global.DEV_MODE then
        print("[scene] UNILIB._global.GAME_MODE=" .. tostring(UNILIB._global.GAME_MODE))
    end
    local char_LP = obj_char_game_scene_char_LP
    local char_RP = obj_char_game_scene_char_RP
    obj_UI_game_scene_black_solid[4] = 1
    char_LP["character_animation"] = char_LP["init_animation_load_function"](char_LP)
    char_RP["character_animation"] = char_RP["init_animation_load_function"](char_RP)
    init_character_anim_with(
        char_LP,char_LP["character_animation"]
    )
    init_character_anim_with(
        char_RP,char_RP["character_animation"]
    )
end
function preset_game_scene_online()
    UNILIB._global.init_simulation()
    if UNILIB._global.DEV_MODE then
        print("[scene] UNILIB._global.GAME_MODE=" .. tostring(UNILIB._global.GAME_MODE))
    end
    local char_LP = obj_char_game_scene_char_LP
    local char_RP = obj_char_game_scene_char_RP
    obj_UI_game_scene_black_solid[4] = 1
    char_LP["character_animation"] = char_LP["init_animation_load_function"](char_LP)
    char_RP["character_animation"] = char_RP["init_animation_load_function"](char_RP)
    init_character_anim_with(
        char_LP,char_LP["character_animation"]
    )
    init_character_anim_with(
        char_RP,char_RP["character_animation"]
    )
    -- 线上/开发者用例: 建立或重建网络会话
    UNILIB.match.scene_preset()
end