function common_game_scene_HUD_timer_reset()
    GAME_SCENE_ROUND_TIMER[1] = 9
    GAME_SCENE_ROUND_TIMER[2] = 9
    GAME_SCENE_ROUND_TIMER[3] = 5
    GAME_SCENE_ROUND_TIMER[4] = 9
    if GAME_MODE == 0 then
        obj_HUD_game_scene_timer["state"] = "off"
    else
        obj_HUD_game_scene_timer["state"] = "on"
    end
end
function common_game_scene_HUD_toggle_dynamic(toggle_value)
    obj_HUD_game_scene_timer[4] = toggle_value
    obj_HUD_game_scene_win_marks_LP[4] = toggle_value
    obj_HUD_game_scene_win_marks_RP[4] = toggle_value
    obj_HUD_game_scene_match_point_LP[4] = toggle_value*GAME_SCENE_MATCH_POINT["L"]
    obj_HUD_game_scene_match_point_RP[4] = toggle_value*GAME_SCENE_MATCH_POINT["R"]
    obj_HUD_game_scene_health_bar_LP[4] = toggle_value
    obj_HUD_game_scene_health_bar_RP[4] = toggle_value
    obj_HUD_game_scene_health_bar_LP_fade[4] = toggle_value*0.5
    obj_HUD_game_scene_health_bar_RP_fade[4] = toggle_value*0.5
    obj_HUD_game_scene_heat_bar_LP[4] = toggle_value
    obj_HUD_game_scene_heat_bar_RP[4] = toggle_value
    obj_HUD_game_scene_ability_bar_LP[4] = toggle_value
    obj_HUD_game_scene_ability_bar_RP[4] = toggle_value
    obj_HUD_game_scene_overdrive_pie_LP[4] = toggle_value
    obj_HUD_game_scene_overdrive_pie_RP[4] = toggle_value
    obj_HUD_game_scene_overdrive_text_LP[4] = toggle_value
    obj_HUD_game_scene_overdrive_text_RP[4] = toggle_value
    obj_HUD_game_scene_risk_LP[4] = toggle_value
    obj_HUD_game_scene_risk_RP[4] = toggle_value
    obj_HUD_game_scene_background_gauge[4] = toggle_value
end
function common_game_scene_HUD_toggle_ease_in(toggle_value)
    obj_annoucer_game_scene_act_common[4] = toggle_value
    obj_annoucer_game_scene_act_num[4] = toggle_value
    obj_HUD_game_scene_ease_in[4] = toggle_value
    obj_annoucer_game_scene_lets_dance[4] = toggle_value
end
-- wallbreak/wallstick
function common_game_scene_test_wallbreak(hurt_side_obj_char,wallhurt_wallstick_on_side_cache)
    local collision_side = 0
    if hurt_side_obj_char["collision_move_available"][1] == 0 then
        collision_side = -1
    elseif hurt_side_obj_char["collision_move_available"][2] == 0 then
        collision_side = 1
    end
    if collision_side == 0 then
        return 0
    end
    if (wallhurt_wallstick_on_side_cache ~= 0 and hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"])
    or (hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"])
    then
        return collision_side
    end
    return 0
end
function common_game_scene_apply_positive_bonus(obj_char)
    obj_char["positive_bonus"] = true
    obj_char["positive_bonus_countdown"] = 300
    obj_char["positive_bonus_heat_gain_buff"] = 1.5
    obj_char["positive_bonus_hit_damage_buff"] = 1.1
    obj_char["positive_bonus_hurt_damage_buff"] = 0.9
    obj_char["ability_penalty"] = 1
    obj_char["ability_penalty_countdown"] = 0
    obj_char["heat_penalty"] = 1
    obj_char["heat_penalty_countdown"] = 0
end
function common_game_scene_apply_wallbreak_damage(obj_char)
    local damage = 0.06*
        obj_char["health_gauge"][2]*
        obj_char["damage_correction"]*
        obj_char["positive_bonus_hurt_damage_buff"]
    damage = math.max(obj_char["health_gauge"][2]*0.03,damage)
    obj_char["health_gauge"][1] = math.max(obj_char["health_gauge"][1] - damage,0)
end
function common_game_scene_apply_wallbreak(hit_side_obj_char,hurt_side_obj_char,wallbreak_side)
    -- apply_extra_wallbreak_health_damage_and_knockout_special
    hurt_side_obj_char["wallhurt_wallstick_on_side"] = wallbreak_side
    table.insert(
        obj_stage_game_scene_main["wallbreak_active_application_table"],
        function()
            -- wallbreak_damage
            common_game_scene_apply_wallbreak_damage(hurt_side_obj_char)
            -- wallbreak
            load_game_scene_stage_apply_wallbreak_start_init(
                hit_side_obj_char,hurt_side_obj_char
            )
        end
    )
end
-- side_get
function common_game_scene_get_pushbox(side)
    local side_table = {
        ["L"] = obj_pushboxs_data_game_scene_char_LP,
        ["R"] = obj_pushboxs_data_game_scene_char_RP
    }
    return side_table[side]
end
function common_game_scene_get_hurtbox(side)
    local side_table = {
        ["L"] = obj_hurtboxs_data_game_scene_char_LP,
        ["R"] = obj_hurtboxs_data_game_scene_char_RP
    }
    return side_table[side]
end
function common_game_scene_get_anchor(side)
    local side_table = {
        ["L"] = obj_anchor_data_game_scene_char_LP,
        ["R"] = obj_anchor_data_game_scene_char_RP
    }
    return side_table[side]
end
function common_game_scene_get_VFX_spawn_anchor(side)
    local side_table = {
        ["L"] = obj_VFX_spawn_anchor_data_game_scene_char_LP,
        ["R"] = obj_VFX_spawn_anchor_data_game_scene_char_RP
    }
    return side_table[side]
end
-- overdrive_badge:单张 static 贴图(缩放/透明度由 _VFX.lua 的时间轴重建)
function common_game_scene_get_overdrive_badge_image_table(side)
    local side_table = {
        ["L"] = image_VFX_game_scene_LP_overdrive_badge_static,
        ["R"] = image_VFX_game_scene_RP_overdrive_badge_static
    }
    return side_table[side]
end
function common_game_scene_get_projectile_sprite_sheet_table(side)
    local side_table = {
        ["L"] = image_sprite_sheet_table_projectile_game_scene_LP,
        ["R"] = image_sprite_sheet_table_projectile_game_scene_RP
    }
    return side_table[side]
end
function common_game_scene_get_VFX_sprite_sheet_table(side)
    local side_table = {
        ["L"] = image_sprite_sheet_table_VFX_game_scene_LP,
        ["R"] = image_sprite_sheet_table_VFX_game_scene_RP
    }
    return side_table[side]
end
-- 角色程序化 VFX 用的贴图(load_game_scene_texture_LP / RP 里建)
function common_game_scene_get_texture_table(side)
    local side_table = {
        ["L"] = texture_table_game_scene_LP,
        ["R"] = texture_table_game_scene_RP
    }
    return side_table[side]
end
function common_game_scene_get_shader(side)
    local side_table = {
        ["L"] = shader_game_scene_LP,
        ["R"] = shader_game_scene_RP
    }
    return side_table[side]
end
function common_game_scene_get_config(side)
    local side_table = {
        ["L"] = config_game_scene_LP,
        ["R"] = config_game_scene_RP
    }
    return side_table[side]
end
function common_game_scene_get_SFX_stage_interactive(side)
    local side_table = {
        ["L"] = audio_SFX_game_scene_stage_interactive_SFX_LP,
        ["R"] = audio_SFX_game_scene_stage_interactive_SFX_RP
    }
    return side_table[side]
end
function common_game_scene_get_SFX_move(side)
    local side_table = {
        ["L"] = audio_SFX_game_scene_move_SFX_LP,
        ["R"] = audio_SFX_game_scene_move_SFX_RP
    }
    return side_table[side]
end
function common_game_scene_get_input_state(side)
    local side_table = {
        ["L"] = INPUT_SYS_CURRENT_COMMAND_STATE["L"],
        ["R"] = INPUT_SYS_CURRENT_COMMAND_STATE["R"]
    }
    return side_table[side]
end
function common_game_scene_get_input_sys_cache_state_machine(side)
    local side_table = {
        ["L"] = state_machine_char_game_scene_char_LP_input_sys_cache,
        ["R"] = state_machine_char_game_scene_char_RP_input_sys_cache
    }
    return side_table[side]
end
function common_game_scene_get_input_sys_cache_init(side)
    local side_table = {
        ["L"] = init_input_sys_cache_LP,
        ["R"] = init_input_sys_cache_RP
    }
    return side_table[side]
end
function common_game_scene_get_input_sys_cache_negative_edge_state_machine(side)
    local side_table = {
        ["L"] = state_machine_char_game_scene_char_LP_input_sys_cache_negative_edge,
        ["R"] = state_machine_char_game_scene_char_RP_input_sys_cache_negative_edge
    }
    return side_table[side]
end
function common_game_scene_get_input_sys_cache_negative_edge_init(side)
    local side_table = {
        ["L"] = init_input_sys_cache_negative_edge_LP,
        ["R"] = init_input_sys_cache_negative_edge_RP
    }
    return side_table[side]
end
-- FD_animation
function common_game_scene_init_FD_block_animation(hit_obj,hurt_obj)
    local source_block_anim = hurt_obj["character_animation"]
    local final_block_anim = hurt_obj["character_animation"]
    if source_block_anim["block_type"] == "normal" then
        final_block_anim = 
        load_game_scene_anim_char_common_0_ground_FD_block(
            hurt_obj,source_block_anim
        )
    end
    hurt_obj["character_animation"] = final_block_anim
end
-- input_sys
function common_game_scene_init_input_sys_state_for_wallbreak(obj_char)
    if not obj_char then
        return
    end
    local side = obj_char["player_side"]
    local input_state = INPUT_SYS_CURRENT_COMMAND_STATE[side]
    local init_cache = common_game_scene_get_input_sys_cache_init(side)
    local init_negative_edge = common_game_scene_get_input_sys_cache_negative_edge_init(side)
    for i = 1,20 do
        input_state[INPUT_SYS_COMMAND_TABLE[i]] = "Released"
    end
    obj_char["direction_input"] = 5
    obj_char["direction_input_cache"] = 5
    obj_char["input_sys_state"] = "none"
    obj_char["input_sys_state_negative_edge"] = "none"
    init_cache(obj_char)
    init_negative_edge(obj_char)
end
function common_game_scene_update_input_sys_direction(self_side_obj_char,opponent_side_obj_char)
    local self_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[self_side_obj_char["player_side"]]
    local right = (test_input_sys_press_or_hold(self_side_input["right"]) and 1 or 0)
    local left = (test_input_sys_press_or_hold(self_side_input["left"]) and 1 or 0)
    local up = (test_input_sys_press_or_hold(self_side_input["up"]) and 1 or 0)
    local down = (test_input_sys_press_or_hold(self_side_input["down"]) and 1 or 0)
    if test_input_sys_press_or_hold(self_side_input["correction_up"]) then
        up = 1 down = 0
    elseif test_input_sys_press_or_hold(self_side_input["correction_down"]) then
        down = 1 up = 0
    end
    -- 根据 self 与 opponent 的左右位置关系决定是否翻转左右输入
    -- self 在 opponent 右侧(面向左)时翻转
    if self_side_obj_char["sx"] == -1 then
        left,right = right,left
    end
    self_side_obj_char["direction_input"] = 5 + 3*up - 3*down + right*1 - left*1
end
-- character_direction
function common_game_scene_get_character_facing_currect(self_side_obj_char,opponent_side_obj_char)
    if self_side_obj_char["sx"] == -1 and self_side_obj_char["x"] < opponent_side_obj_char["x"] then
        return false
    end
    if self_side_obj_char["sx"] == 1 and self_side_obj_char["x"] > opponent_side_obj_char["x"] then
        return false
    end
    return true
end
function common_game_scene_get_character_hurt_direction(
    self_side_obj,opponent_side_obj,hurt_horizontal_velocity
)
    local dx = opponent_side_obj["x"] - self_side_obj["x"]
    if dx == 0 then return self_side_obj["sx"]*hurt_horizontal_velocity end
    return hurt_horizontal_velocity*(dx)/math.abs(dx)
end
function common_game_scene_check_block_direction(obj_char)
    return
    (
        obj_char["direction_input"] == 1 or
        obj_char["direction_input"] == 4 or
        obj_char["direction_input"] == 7
    )
end
function common_game_scene_check_forward_direction(obj_char)
    return
    (
        obj_char["direction_input"] == 9 or
        obj_char["direction_input"] == 6 or
        obj_char["direction_input"] == 3
    )
end
function common_game_scene_check_jump_direction(obj_char)
    return
    (
        obj_char["direction_input"] == 7 or
        obj_char["direction_input"] == 8 or
        obj_char["direction_input"] == 9
    )
end
function common_game_scene_check_stand_direction(obj_char)
    return
    (
        obj_char["direction_input"] == 4 or
        obj_char["direction_input"] == 5 or
        obj_char["direction_input"] == 6
    )
end
function common_game_scene_check_crouch_direction(obj_char)
    return
    (
        obj_char["direction_input"] == 1 or
        obj_char["direction_input"] == 2 or
        obj_char["direction_input"] == 3
    )
end
function common_game_scene_test_block(hit_obj,hurt_side_obj_char)
    -- block_test
    local block_bool = false
    local block_direction = hurt_side_obj_char["direction_input"]
    local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side_obj_char["player_side"]]
    local hurt_side_FD_block =
        test_input_sys_press_or_hold(hurt_side_input["correction_left"])
        or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
    -- low_mid_high_all
    -- air_non_air
    -- FD
        -- air_low_ok
        -- air_mid_ok
        -- air_high_ok
        -- air_all_ok
        -- non_air low block_direction == 1 ok
        -- non_air mid block_direction == 4||7 ok
        -- non_air_high_ok
        -- non_air_all_ok
    -- not_FD
        -- air_low_ok
        -- air_mid_ok
        -- air_all_ok
        -- non_air low block_direction == 1 ok
        -- non_air mid block_direction == 4||7 ok
        -- non_air_high_ok
        -- non_air_all_ok
    if hurt_side_obj_char["hurt_state"] == "idle" and common_game_scene_check_block_direction(hurt_side_obj_char) then
        if hurt_side_FD_block then
            if hurt_side_obj_char["height"] == "air" then
                block_bool = true
            elseif hit_obj["hit_guard_type"] == "high" or hit_obj["hit_guard_type"] == "all" then
                block_bool = true
            end
        else
            if hurt_side_obj_char["height"] == "air" and hit_obj["hit_guard_type"] ~= "high" then
                block_bool = true
            elseif hit_obj["hit_guard_type"] == "all" then
                block_bool = true
            end
        end
        if block_direction == 1 and hit_obj["hit_guard_type"] == "low" then
            block_bool = true
        elseif (block_direction == 4 or block_direction == 7) and hit_obj["hit_guard_type"] == "mid" then
            block_bool = true
        elseif hurt_side_obj_char["height"] ~= "air" and hit_obj["hit_guard_type"] == "high" then
            block_bool = true
        end
    end
    -- cross_up_protection_for_ass_long_active_projectile
    if hurt_side_obj_char["hurt_state"] == "idle"
    and (hurt_side_obj_char["state"] == "block" or hurt_side_obj_char["state"] == "blockstop") then
        if hurt_side_obj_char["height"] == "air" then
            block_bool = true
        elseif common_game_scene_check_crouch_direction(hurt_side_obj_char) and hit_obj["hit_guard_type"] == "low" then
            block_bool = true
        elseif ( not common_game_scene_check_crouch_direction(hurt_side_obj_char)) 
        and hit_obj["hit_guard_type"] == "mid" then
            block_bool = true
        elseif hit_obj["hit_guard_type"] == "all" then
            block_bool = true
        end
    end
    return block_bool
end
function common_game_scene_test_FD_block(hit_side_input,hit_side_obj_char,hurt_side_obj_char)
    local FD_input = 
        test_input_sys_press_or_hold(hit_side_input["correction_left"]) 
        or test_input_sys_press_or_hold(hit_side_input["correction_right"])
    if common_game_scene_check_block_direction(hit_side_obj_char) and FD_input then
        return true
    end
    return false
end
-- hit/hurt_function
-- strike
function common_game_scene_strike_hit_function(hit_side_obj_char,hurt_side_obj_char)
    -- 只需要设置hitstop
    local hit_VFX_insert_function_argument = hit_side_obj_char["hit_VFX_insert_function_argument"]
    -- state
    hit_side_obj_char["state_cache"] = hit_side_obj_char["state"]
    hit_side_obj_char["state"] = "hitstop"
    hit_side_obj_char["hit_cancel"] = true
    hit_side_obj_char["physics_lock"] = true
    -- enemy_friend_interaction
    hit_side_obj_char["strike_active"] = false
    -- frame_data
    hit_side_obj_char["last_hitstop_frame"] = 0
    -- block_test
    local block_bool = common_game_scene_test_block(hit_side_obj_char,hurt_side_obj_char)
    -- risk_gauge
    if hurt_side_obj_char["risk_gauge"][1] >= hurt_side_obj_char["risk_gauge"][2] and (not block_bool) then
        -- hit_side
        hit_side_obj_char["strike_counter_ver_function"] = common_game_scene_counter_ver3
        hit_side_obj_char["hit_counter_SFX"] = audio_SFX_game_scene_common["common_risk_force_counter"]
        -- hurt_side
        hurt_side_obj_char["hurt_state"] = "counter"
    end
    -- counter
    if hurt_side_obj_char["hurt_state"] == "counter" then -- idle_unblock_punish_counter_GP_parry
        hit_side_obj_char["hit_damage"] = hit_side_obj_char["hit_damage"]*1.1
        hit_side_obj_char["hit_counter_VFX_insert_function"](hit_side_obj_char,hurt_side_obj_char)
        play_audio_obj(hit_side_obj_char["hit_counter_SFX"])
        stop_audio_obj(hit_side_obj_char["hit_whiff_SFX"])
    elseif not block_bool then
        hit_side_obj_char["hit_VFX_insert_function"](hit_side_obj_char,hurt_side_obj_char)
        play_audio_obj(hit_side_obj_char["hit_SFX"])
        stop_audio_obj(hit_side_obj_char["hit_whiff_SFX"])
    elseif block_bool then
        hit_side_obj_char["hit_block_VFX_insert_function"](hit_side_obj_char,hurt_side_obj_char)
        play_audio_obj(hit_side_obj_char["hit_block_SFX"])
        stop_audio_obj(hit_side_obj_char["hit_whiff_SFX"])
    end
    -- debug
    hit_side_obj_char["active_frame"] = hit_side_obj_char["active_frame"] + 1
end
function common_game_scene_strike_hurt_function(hit_side_obj_char,hurt_side_obj_char)
    -- idle_unblock_punish_counter_GP_parry
    -- stand_crouch_air_OTG_wallstick
    local obj_stage_main = obj_stage_game_scene_main
    local obj_camera = obj_stage_game_scene_camera
    local wallhurt_wallstick_on_side_cache = hurt_side_obj_char["wallhurt_wallstick_on_side"]
    -- change_draw_front
    GAME_SCENE_CHARACTER_VISUAL_FRONT = hit_side_obj_char["player_side"]
    -- change_character_face
    if not common_game_scene_get_character_facing_currect(hurt_side_obj_char,hit_side_obj_char) then
        hurt_side_obj_char["sx"] = -hurt_side_obj_char["sx"]
    end
    -- state
    hurt_side_obj_char["physics_lock"] = true
    -- block_test
    local block_bool = common_game_scene_test_block(hit_side_obj_char,hurt_side_obj_char)
    if hurt_side_obj_char["height"] ~= "air" and block_bool then
        if common_game_scene_check_crouch_direction(hurt_side_obj_char) then
            hurt_side_obj_char["height"] = "crouch"
        else
            hurt_side_obj_char["height"] = "stand"
        end
    end
    -- risk_gauge
    if hurt_side_obj_char["risk_gauge"][1] >= hurt_side_obj_char["risk_gauge"][2] and (not block_bool) then
        hurt_side_obj_char["hurt_state"] = "counter"
    end
    -- idle_block
    if block_bool then
        common_game_scene_strike_hurt_function_common_block(
            hit_side_obj_char,hurt_side_obj_char,obj_stage_main,obj_camera
        )
    -- GP
    elseif hurt_side_obj_char["hurt_state"] == "GP" then -- idle_unblock_punish_counter_GP_parry
        -- insert_GP
        common_game_scene_strike_hurt_function_common_armor(
            hit_side_obj_char,hurt_side_obj_char,obj_stage_main,obj_camera
        )
    -- parry
    elseif hurt_side_obj_char["hurt_state"] == "parry" then -- idle_unblock_punish_counter_GP_parry
        -- parry_function
        hurt_side_obj_char["parry_function"](hit_side_obj_char,hurt_side_obj_char)
    -- idle_and_unblock
    else
        if hurt_side_obj_char["hurt_state"] == "punish" then
            insert_VFX_HUD_game_scene_punish(hit_side_obj_char)
        end
        common_game_scene_strike_hurt_function_common_hurt(
            hit_side_obj_char,hurt_side_obj_char,obj_stage_main,obj_camera
        )
    end
    -- wallbreak_test_and_apply
    local wallbreak_side = common_game_scene_test_wallbreak(
        hurt_side_obj_char,wallhurt_wallstick_on_side_cache
    )
    if wallbreak_side ~= 0 then
        common_game_scene_apply_wallbreak(
            hit_side_obj_char,hurt_side_obj_char,wallbreak_side
        )
    end
end
function common_game_scene_strike_hurt_function_common_block(
    hit_side_obj_char,hurt_side_obj_char,obj_stage_main,obj_camera
)
    local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side_obj_char["player_side"]]
    local hurt_side_FD_block =
        test_input_sys_press_or_hold(hurt_side_input["correction_left"])
        or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
    -- state
    hurt_side_obj_char["state_cache"] = "block"
    hurt_side_obj_char["state"] = "blockstop"
    -- hit_hurt_blockstop_countdown
    hurt_side_obj_char["hit_hurt_blockstop_countdown"] = hit_side_obj_char["hit_hurt_blockstop_countdown"]
    hurt_side_obj_char["last_hitstop_frame"] = 0
    -- camera_shake_enclose
    table.insert(
        obj_stage_main["camera_active_application_table"],
        function()
            anim_stage_point_linear_game_scene_camera_shake_x = hit_side_obj_char["camera_x_shake_anim"]
            anim_stage_point_linear_game_scene_camera_shake_y = hit_side_obj_char["camera_y_shake_anim"]
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_x
            )
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_y
            )
            obj_camera["state"] = "active"
        end
    )
    -- character_shake
    hurt_side_obj_char["hurtstop_wiggle_x_animation"] =
    common_game_scene_create_hurtstop_wiggle_animation(
        hurt_side_obj_char["hit_hurt_blockstop_countdown"] - 1,"hurtstop_wiggle_x",15
    )
    hurt_side_obj_char["hurtstop_wiggle_y_animation"] =
    common_game_scene_create_hurtstop_wiggle_animation(
        hurt_side_obj_char["hit_hurt_blockstop_countdown"] - 1,"hurtstop_wiggle_y",7
    )
    init_point_linear_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["hurtstop_wiggle_x_animation"]
    )
    init_point_linear_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["hurtstop_wiggle_y_animation"]
    )
    hurt_side_obj_char["hurtstop_wiggle_current_x"] = (hurt_side_obj_char["hurtstop_wiggle_x"]*(math_random_get() - 0.5)*2)
    hurt_side_obj_char["hurtstop_wiggle_current_y"] = (hurt_side_obj_char["hurtstop_wiggle_y"]*(math_random_get() - 0.5)*2)
    -- block_animation
    if common_game_scene_check_crouch_direction(hurt_side_obj_char) and hurt_side_obj_char["height"] == "stand" then
        hurt_side_obj_char["height"] = "crouch"
    elseif common_game_scene_check_stand_direction(hurt_side_obj_char) and hurt_side_obj_char["height"] == "crouch" then
        hurt_side_obj_char["height"] = "stand"
    end
    -- FD_block
    if hurt_side_FD_block then
        if hurt_side_obj_char["height"] == "stand" then
            hurt_side_obj_char["FD_block_state_cache"] = true
            hurt_side_obj_char["FD_block_height_cache"] = hurt_side_obj_char["height"]
            hurt_side_obj_char["character_animation"] = hit_side_obj_char["stand_block_animation"]
            common_game_scene_init_FD_block_animation(hit_side_obj_char,hurt_side_obj_char)
        elseif hurt_side_obj_char["height"] == "crouch" then
            hurt_side_obj_char["FD_block_state_cache"] = true
            hurt_side_obj_char["FD_block_height_cache"] = hurt_side_obj_char["height"]
            hurt_side_obj_char["character_animation"] = hit_side_obj_char["crouch_block_animation"]
            common_game_scene_init_FD_block_animation(hit_side_obj_char,hurt_side_obj_char)
        elseif hurt_side_obj_char["height"] == "air" then
            hurt_side_obj_char["FD_block_state_cache"] = false
            hurt_side_obj_char["FD_block_height_cache"] = "none"
            hurt_side_obj_char["character_animation"] = hit_side_obj_char["air_block_animation"]
        end
    else
        hurt_side_obj_char["FD_block_state_cache"] = false
        hurt_side_obj_char["FD_block_height_cache"] = "none"
        if hurt_side_obj_char["height"] == "stand" then
            hurt_side_obj_char["character_animation"] = hit_side_obj_char["stand_block_animation"]
        elseif hurt_side_obj_char["height"] == "crouch" then
            hurt_side_obj_char["character_animation"] = hit_side_obj_char["crouch_block_animation"]
        elseif hurt_side_obj_char["height"] == "air" then
            hurt_side_obj_char["character_animation"] = hit_side_obj_char["air_block_animation"]
        end
    end
    init_character_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["character_animation"]
    )
    -- block_VFX
    if hurt_side_FD_block then
        insert_VFX_game_scene_char_FD_block(hurt_side_obj_char)
    else
        hit_side_obj_char["hurt_block_VFX_insert_function"](hurt_side_obj_char)
    end
end
function common_game_scene_strike_hurt_function_common_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_stage_main,obj_camera
)
    -- state
    hurt_side_obj_char["state_cache"] = "hurt"
    hurt_side_obj_char["state"] = "hurtstop"
    hurt_side_obj_char["collision_move_available_cache"] = {1,1}
    -- hit_hurt_blockstop_countdown
    hurt_side_obj_char["hit_hurt_blockstop_countdown"] = hit_side_obj_char["hit_hurt_blockstop_countdown"]
    hurt_side_obj_char["last_hitstop_frame"] = 0
    -- strike_counter_ver_function
    if hurt_side_obj_char["hurt_state"] == "counter" then
        hit_side_obj_char["strike_counter_ver_function"](hit_side_obj_char,hurt_side_obj_char)
    else
    -- nil_camera_enclose
        hit_side_obj_char["camera_enclosing_anim"] = common_game_scene_load_camera_enclose_anim_nil()
    end
    -- insert_camera_shake_enclose
    if not hit_side_obj_char["camera_enclosing_anim"]["nil_mark"] then
        table.insert(
            obj_stage_main["camera_active_application_table"],
            function()
                anim_stage_point_linear_game_scene_camera_enclosing = hit_side_obj_char["camera_enclosing_anim"]
                anim_stage_point_linear_game_scene_camera_shake_x = hit_side_obj_char["camera_x_shake_anim"]
                anim_stage_point_linear_game_scene_camera_shake_y = hit_side_obj_char["camera_y_shake_anim"]
                init_point_linear_anim_without(
                    obj_camera,anim_stage_point_linear_game_scene_camera_enclosing
                )
                init_point_linear_anim_without(
                    obj_camera,anim_stage_point_linear_game_scene_camera_shake_x
                )
                init_point_linear_anim_without(
                    obj_camera,anim_stage_point_linear_game_scene_camera_shake_y
                )
                obj_camera["enclose_position_offset"] = hit_side_obj_char["enclose_position_offset"]
                obj_camera["state"] = "active"
            end
        )
    else
        table.insert(
            obj_stage_main["camera_active_application_table"],
            function()
                anim_stage_point_linear_game_scene_camera_shake_x = hit_side_obj_char["camera_x_shake_anim"]
                anim_stage_point_linear_game_scene_camera_shake_y = hit_side_obj_char["camera_y_shake_anim"]
                init_point_linear_anim_without(
                    obj_camera,anim_stage_point_linear_game_scene_camera_shake_x
                )
                init_point_linear_anim_without(
                    obj_camera,anim_stage_point_linear_game_scene_camera_shake_y
                )
                obj_camera["state"] = "active"
            end
        )
    end
    -- character_shake
    hurt_side_obj_char["hurtstop_wiggle_x_animation"] =
    common_game_scene_create_hurtstop_wiggle_animation(
        hurt_side_obj_char["hit_hurt_blockstop_countdown"] - 1,"hurtstop_wiggle_x",15
    )
    hurt_side_obj_char["hurtstop_wiggle_y_animation"] =
    common_game_scene_create_hurtstop_wiggle_animation(
        hurt_side_obj_char["hit_hurt_blockstop_countdown"] - 1,"hurtstop_wiggle_y",7
    )
    init_point_linear_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["hurtstop_wiggle_x_animation"]
    )
    init_point_linear_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["hurtstop_wiggle_y_animation"]
    )
    hurt_side_obj_char["hurtstop_wiggle_current_x"] = (hurt_side_obj_char["hurtstop_wiggle_x"]*(math_random_get() - 0.5)*2)
    hurt_side_obj_char["hurtstop_wiggle_current_y"] = (hurt_side_obj_char["hurtstop_wiggle_y"]*(math_random_get() - 0.5)*2)
    -- hurt_animation
    if hurt_side_obj_char["height"] == "stand" then
        hurt_side_obj_char["character_animation"] = hit_side_obj_char["stand_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "crouch" then
        hurt_side_obj_char["character_animation"] = hit_side_obj_char["crouch_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "air" then
        hurt_side_obj_char["character_animation"] = hit_side_obj_char["air_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "OTG" then
        hurt_side_obj_char["character_animation"] = hit_side_obj_char["OTG_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "wallstick" then
        hurt_side_obj_char["character_animation"] = hit_side_obj_char["wallstick_hurt_animation"]
    end
    init_character_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["character_animation"]
    )
end
function common_game_scene_strike_hurt_function_common_armor(
    hit_side_obj_char,hurt_side_obj_char,obj_stage_main,obj_camera
)
    -- state
    hurt_side_obj_char["state_cache"] = hurt_side_obj_char["state"]
    hurt_side_obj_char["state"] = "hurtstop"
    -- hit_hurt_blockstop_countdown
    hurt_side_obj_char["hit_hurt_blockstop_countdown"] = hit_side_obj_char["hit_hurt_blockstop_countdown"]
    hurt_side_obj_char["last_hitstop_frame"] = 0
    -- camera_shake
    table.insert(
        obj_stage_main["camera_active_application_table"],
        function()
            anim_stage_point_linear_game_scene_camera_shake_x = hit_side_obj_char["camera_x_shake_anim"]
            anim_stage_point_linear_game_scene_camera_shake_y = hit_side_obj_char["camera_y_shake_anim"]
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_x
            )
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_y
            )
            obj_camera["state"] = "active"
        end
    )
    -- character_shake
    hurt_side_obj_char["hurtstop_wiggle_x_animation"] =
    common_game_scene_create_hurtstop_wiggle_animation(
        hurt_side_obj_char["hit_hurt_blockstop_countdown"] - 1,"hurtstop_wiggle_x",15
    )
    hurt_side_obj_char["hurtstop_wiggle_y_animation"] =
    common_game_scene_create_hurtstop_wiggle_animation(
        hurt_side_obj_char["hit_hurt_blockstop_countdown"] - 1,"hurtstop_wiggle_y",7
    )
    init_point_linear_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["hurtstop_wiggle_x_animation"]
    )
    init_point_linear_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["hurtstop_wiggle_y_animation"]
    )
    hurt_side_obj_char["hurtstop_wiggle_current_x"] = (hurt_side_obj_char["hurtstop_wiggle_x"]*(math_random_get() - 0.5)*2)
    hurt_side_obj_char["hurtstop_wiggle_current_y"] = (hurt_side_obj_char["hurtstop_wiggle_y"]*(math_random_get() - 0.5)*2)
    -- insert_GP_VFX
    insert_VFX_game_scene_char_armor(hurt_side_obj_char)
end
-- projectile
function common_game_scene_projectile_hit_function(hit_side_obj_char,hurt_side_obj_char,obj_projectile)
    -- state
    obj_projectile["state_cache"] = obj_projectile["state"]
    obj_projectile["state"] = "hitstop"
    obj_projectile["physics_lock"] = true
    -- enemy_friend_interaction
    obj_projectile["hit_active"] = false
    -- block_test
    local block_bool = common_game_scene_test_block(obj_projectile,hurt_side_obj_char)
    -- counter
    if hurt_side_obj_char["hurt_state"] == "counter" then -- idle_unblock_punish_counter_GP_parry
        obj_projectile["hit_damage"] = obj_projectile["hit_damage"]*1.1
        obj_projectile["hit_counter_VFX_insert_function"](obj_projectile,hurt_side_obj_char)
        play_audio_obj(obj_projectile["hit_counter_SFX"])
        stop_audio_obj(obj_projectile["hit_whiff_SFX"])
    elseif not block_bool then
        obj_projectile["hit_VFX_insert_function"](obj_projectile,hurt_side_obj_char)
        play_audio_obj(obj_projectile["hit_SFX"])
        stop_audio_obj(obj_projectile["hit_whiff_SFX"])
    elseif block_bool then
        obj_projectile["hit_block_VFX_insert_function"](obj_projectile,hurt_side_obj_char)
        play_audio_obj(obj_projectile["hit_block_SFX"])
        stop_audio_obj(obj_projectile["hit_whiff_SFX"])
    end
end
function common_game_scene_projectile_hurt_function(hit_side_obj_char,hurt_side_obj_char,obj_projectile)
    -- idle_unblock_punish_counter_GP_parry
    -- stand_crouch_air_OTG_wallstick
    local obj_stage_main = obj_stage_game_scene_main
    local obj_camera = obj_stage_game_scene_camera
    local wallhurt_wallstick_on_side_cache = hurt_side_obj_char["wallhurt_wallstick_on_side"]
    -- change_draw_front
    GAME_SCENE_CHARACTER_VISUAL_FRONT = hit_side_obj_char["player_side"]
    -- change_character_face
    if not common_game_scene_get_character_facing_currect(hurt_side_obj_char,hit_side_obj_char) then
        hurt_side_obj_char["sx"] = -hurt_side_obj_char["sx"]
    end
    -- state
    hurt_side_obj_char["physics_lock"] = true
    -- block_test
    local block_bool = common_game_scene_test_block(obj_projectile,hurt_side_obj_char)
    if hurt_side_obj_char["height"] ~= "air" and block_bool then
        if common_game_scene_check_crouch_direction(hurt_side_obj_char) then
            hurt_side_obj_char["height"] = "crouch"
        else
            hurt_side_obj_char["height"] = "stand"
        end
    end
    -- risk_gauge
    if hurt_side_obj_char["risk_gauge"][1] >= hurt_side_obj_char["risk_gauge"][2] and (not block_bool) then
        hurt_side_obj_char["hurt_state"] = "counter"
    end
    -- if_block
    if block_bool then
        common_game_scene_projectile_hurt_function_common_block(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,obj_stage_main,obj_camera
        )
    elseif hurt_side_obj_char["hurt_state"] == "GP" then
        common_game_scene_projectile_hurt_function_common_armor(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,obj_stage_main,obj_camera
        )
    elseif hurt_side_obj_char["hurt_state"] == "parry" then
        -- parry_function
        hurt_side_obj_char["parry_function"](obj_projectile,hurt_side_obj_char)
    else
        -- insert_VFX
        if hurt_side_obj_char["hurt_state"] == "punish" then
            insert_VFX_HUD_game_scene_punish(hit_side_obj_char)
        end
        common_game_scene_projectile_hurt_function_common_hurt(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,obj_stage_main,obj_camera
        )
    end
    -- wallbreak_test_and_apply
    local wallbreak_side = common_game_scene_test_wallbreak(
        hurt_side_obj_char,wallhurt_wallstick_on_side_cache
    )
    if wallbreak_side ~= 0 then
        common_game_scene_apply_wallbreak(
            hit_side_obj_char,hurt_side_obj_char,wallbreak_side
        )
    end
end
function common_game_scene_projectile_hurt_function_common_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,obj_stage_main,obj_camera
)
    local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side_obj_char["player_side"]]
    local hurt_side_FD_block =
        test_input_sys_press_or_hold(hurt_side_input["correction_left"])
        or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
    -- state
    hurt_side_obj_char["state_cache"] = "block"
    hurt_side_obj_char["state"] = "blockstop"
    -- hit_hurt_blockstop_countdown
    hurt_side_obj_char["hit_hurt_blockstop_countdown"] = obj_projectile["hit_hurt_blockstop_countdown"]
    hurt_side_obj_char["last_hitstop_frame"] = 0
    -- camera_shake_enclose
    table.insert(
        obj_stage_main["camera_active_application_table"],
        function()
            anim_stage_point_linear_game_scene_camera_shake_x = obj_projectile["camera_x_shake_anim"]
            anim_stage_point_linear_game_scene_camera_shake_y = obj_projectile["camera_y_shake_anim"]
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_x
            )
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_y
            )
            obj_camera["state"] = "active"
        end
    )
    -- character_shake
    hurt_side_obj_char["hurtstop_wiggle_x_animation"] =
    common_game_scene_create_hurtstop_wiggle_animation(
        hurt_side_obj_char["hit_hurt_blockstop_countdown"] - 1,"hurtstop_wiggle_x",15
    )
    hurt_side_obj_char["hurtstop_wiggle_y_animation"] =
    common_game_scene_create_hurtstop_wiggle_animation(
        hurt_side_obj_char["hit_hurt_blockstop_countdown"] - 1,"hurtstop_wiggle_y",7
    )
    init_point_linear_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["hurtstop_wiggle_x_animation"]
    )
    init_point_linear_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["hurtstop_wiggle_y_animation"]
    )
    hurt_side_obj_char["hurtstop_wiggle_current_x"] = (hurt_side_obj_char["hurtstop_wiggle_x"]*(math_random_get() - 0.5)*2)
    hurt_side_obj_char["hurtstop_wiggle_current_y"] = (hurt_side_obj_char["hurtstop_wiggle_y"]*(math_random_get() - 0.5)*2)
    -- block_animation
    if common_game_scene_check_crouch_direction(hurt_side_obj_char) and hurt_side_obj_char["height"] == "stand" then
        hurt_side_obj_char["height"] = "crouch"
    elseif common_game_scene_check_stand_direction(hurt_side_obj_char) and hurt_side_obj_char["height"] == "crouch" then
        hurt_side_obj_char["height"] = "stand"
    end
    -- FD_block
    if hurt_side_FD_block then
        if hurt_side_obj_char["height"] == "stand" then
            hurt_side_obj_char["FD_block_state_cache"] = true
            hurt_side_obj_char["FD_block_height_cache"] = hurt_side_obj_char["height"]
            hurt_side_obj_char["character_animation"] = obj_projectile["stand_block_animation"]
            common_game_scene_init_FD_block_animation(obj_projectile,hurt_side_obj_char)
        elseif hurt_side_obj_char["height"] == "crouch" then
            hurt_side_obj_char["FD_block_state_cache"] = true
            hurt_side_obj_char["FD_block_height_cache"] = hurt_side_obj_char["height"]
            hurt_side_obj_char["character_animation"] = obj_projectile["crouch_block_animation"]
            common_game_scene_init_FD_block_animation(obj_projectile,hurt_side_obj_char)
        elseif hurt_side_obj_char["height"] == "air" then
            hurt_side_obj_char["FD_block_state_cache"] = false
            hurt_side_obj_char["FD_block_height_cache"] = "none"
            hurt_side_obj_char["character_animation"] = obj_projectile["air_block_animation"]
        end
    else
        hurt_side_obj_char["FD_block_state_cache"] = false
        hurt_side_obj_char["FD_block_height_cache"] = "none"
        if hurt_side_obj_char["height"] == "stand" then
            hurt_side_obj_char["character_animation"] = obj_projectile["stand_block_animation"]
        elseif hurt_side_obj_char["height"] == "crouch" then
            hurt_side_obj_char["character_animation"] = obj_projectile["crouch_block_animation"]
        elseif hurt_side_obj_char["height"] == "air" then
            hurt_side_obj_char["character_animation"] = obj_projectile["air_block_animation"]
        end
    end
    init_character_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["character_animation"]
    )
    -- block_VFX
    if hurt_side_FD_block then
        insert_VFX_game_scene_char_FD_block(hurt_side_obj_char)
    else
        obj_projectile["hurt_block_VFX_insert_function"](hurt_side_obj_char)
    end
end
function common_game_scene_projectile_hurt_function_common_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,obj_stage_main,obj_camera
)
    -- state
    hurt_side_obj_char["state_cache"] = "hurt"
    hurt_side_obj_char["state"] = "hurtstop"
    hurt_side_obj_char["collision_move_available_cache"] = {1,1}
    -- hit_hurt_blockstop_countdown
    hurt_side_obj_char["hit_hurt_blockstop_countdown"] = obj_projectile["hit_hurt_blockstop_countdown"]
    hurt_side_obj_char["last_hitstop_frame"] = 0
    -- strike_counter_ver_function
    if hurt_side_obj_char["hurt_state"] == "counter" then
        obj_projectile["projectile_counter_ver_function"](hit_side_obj_char,hurt_side_obj_char)
    end
    -- insert_camera_shake_enclose
    if not obj_projectile["camera_enclosing_anim"]["nil_mark"] then
        table.insert(
            obj_stage_main["camera_active_application_table"],
            function()
                anim_stage_point_linear_game_scene_camera_enclosing = obj_projectile["camera_enclosing_anim"]
                anim_stage_point_linear_game_scene_camera_shake_x = obj_projectile["camera_x_shake_anim"]
                anim_stage_point_linear_game_scene_camera_shake_y = obj_projectile["camera_y_shake_anim"]
                init_point_linear_anim_without(
                    obj_camera,anim_stage_point_linear_game_scene_camera_enclosing
                )
                init_point_linear_anim_without(
                    obj_camera,anim_stage_point_linear_game_scene_camera_shake_x
                )
                init_point_linear_anim_without(
                    obj_camera,anim_stage_point_linear_game_scene_camera_shake_y
                )
                obj_camera["enclose_position_offset"] = obj_projectile["enclose_position_offset"]
                obj_camera["state"] = "active"
            end
        )
    else
        table.insert(
            obj_stage_main["camera_active_application_table"],
            function()
                anim_stage_point_linear_game_scene_camera_shake_x = obj_projectile["camera_x_shake_anim"]
                anim_stage_point_linear_game_scene_camera_shake_y = obj_projectile["camera_y_shake_anim"]
                init_point_linear_anim_without(
                    obj_camera,anim_stage_point_linear_game_scene_camera_shake_x
                )
                init_point_linear_anim_without(
                    obj_camera,anim_stage_point_linear_game_scene_camera_shake_y
                )
                obj_camera["state"] = "active"
            end
        )
    end
    -- character_shake
    hurt_side_obj_char["hurtstop_wiggle_x_animation"] =
    common_game_scene_create_hurtstop_wiggle_animation(
        hurt_side_obj_char["hit_hurt_blockstop_countdown"] - 1,"hurtstop_wiggle_x",15
    )
    hurt_side_obj_char["hurtstop_wiggle_y_animation"] =
    common_game_scene_create_hurtstop_wiggle_animation(
        hurt_side_obj_char["hit_hurt_blockstop_countdown"] - 1,"hurtstop_wiggle_y",7
    )
    init_point_linear_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["hurtstop_wiggle_x_animation"]
    )
    init_point_linear_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["hurtstop_wiggle_y_animation"]
    )
    hurt_side_obj_char["hurtstop_wiggle_current_x"] = (hurt_side_obj_char["hurtstop_wiggle_x"]*(math_random_get() - 0.5)*2)
    hurt_side_obj_char["hurtstop_wiggle_current_y"] = (hurt_side_obj_char["hurtstop_wiggle_y"]*(math_random_get() - 0.5)*2)
    -- hurt_animation
    if hurt_side_obj_char["height"] == "stand" then
        hurt_side_obj_char["character_animation"] = obj_projectile["stand_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "crouch" then
        hurt_side_obj_char["character_animation"] = obj_projectile["crouch_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "air" then
        hurt_side_obj_char["character_animation"] = obj_projectile["air_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "OTG" then
        hurt_side_obj_char["character_animation"] = obj_projectile["OTG_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "wallstick" then
        hurt_side_obj_char["character_animation"] = obj_projectile["wallstick_hurt_animation"]
    end
    init_character_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["character_animation"]
    )
end
function common_game_scene_projectile_hurt_function_common_armor(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,obj_stage_main,obj_camera
)
    -- state
    hurt_side_obj_char["state_cache"] = hurt_side_obj_char["state"]
    hurt_side_obj_char["state"] = "hurtstop"
    -- hit_hurt_blockstop_countdown
    hurt_side_obj_char["hit_hurt_blockstop_countdown"] = obj_projectile["hit_hurt_blockstop_countdown"]
    hurt_side_obj_char["last_hitstop_frame"] = 0
    -- camera_shake
    table.insert(
        obj_stage_main["camera_active_application_table"],
        function()
            anim_stage_point_linear_game_scene_camera_shake_x = obj_projectile["camera_x_shake_anim"]
            anim_stage_point_linear_game_scene_camera_shake_y = obj_projectile["camera_y_shake_anim"]
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_x
            )
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_y
            )
            obj_camera["state"] = "active"
        end
    )
    -- character_shake
    hurt_side_obj_char["hurtstop_wiggle_x_animation"] =
    common_game_scene_create_hurtstop_wiggle_animation(
        hurt_side_obj_char["hit_hurt_blockstop_countdown"] - 1,"hurtstop_wiggle_x",15
    )
    hurt_side_obj_char["hurtstop_wiggle_y_animation"] =
    common_game_scene_create_hurtstop_wiggle_animation(
        hurt_side_obj_char["hit_hurt_blockstop_countdown"] - 1,"hurtstop_wiggle_y",7
    )
    init_point_linear_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["hurtstop_wiggle_x_animation"]
    )
    init_point_linear_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["hurtstop_wiggle_y_animation"]
    )
    hurt_side_obj_char["hurtstop_wiggle_current_x"] =
    (hurt_side_obj_char["hurtstop_wiggle_x"]*(math_random_get() - 0.5)*200)
    hurt_side_obj_char["hurtstop_wiggle_current_y"] =
    (hurt_side_obj_char["hurtstop_wiggle_y"]*(math_random_get() - 0.5)*200)
    -- insert_GP_VFX
    insert_VFX_game_scene_char_armor(hurt_side_obj_char)
end
function common_game_scene_projectile_burst_burst_hurt_function(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile
)
    -- idle_unblock_punish_counter_GP_parry
    -- stand_crouch_air_OTG_wallstick
    local obj_stage_main = obj_stage_game_scene_main
    local obj_camera = obj_stage_game_scene_camera
    local wallhurt_wallstick_on_side_cache = hurt_side_obj_char["wallhurt_wallstick_on_side"]
    -- change_draw_front
    GAME_SCENE_CHARACTER_VISUAL_FRONT = hit_side_obj_char["player_side"]
    -- change_character_face
    if not common_game_scene_get_character_facing_currect(hurt_side_obj_char,hit_side_obj_char) then
        hurt_side_obj_char["sx"] = -hurt_side_obj_char["sx"]
    end
    -- state
    hurt_side_obj_char["physics_lock"] = false
    -- block_test
    local block_bool = common_game_scene_test_block(obj_projectile,hurt_side_obj_char)
    if hurt_side_obj_char["height"] ~= "air" and block_bool then
        if common_game_scene_check_crouch_direction(hurt_side_obj_char) then
            hurt_side_obj_char["height"] = "crouch"
        else
            hurt_side_obj_char["height"] = "stand"
        end
    end
    -- if_block
    if block_bool then
        common_game_scene_projectile_burst_burstw_hurt_function_common_block(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,obj_stage_main,obj_camera
        )
    else
        -- insert_VFX
        if hurt_side_obj_char["hurt_state"] == "punish" then
            insert_VFX_HUD_game_scene_punish(hit_side_obj_char)
        end
        common_game_scene_projectile_burst_burst_hurt_function_common_hurt(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,obj_stage_main,obj_camera
        )
    end
end
function common_game_scene_projectile_burst_burstw_hurt_function_common_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,obj_stage_main,obj_camera
)
    local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side_obj_char["player_side"]]
    local hurt_side_FD_block =
        test_input_sys_press_or_hold(hurt_side_input["correction_left"])
        or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
    -- state
    hurt_side_obj_char["state_cache"] = "block"
    hurt_side_obj_char["state"] = "block"
    -- hit_hurt_blockstop_countdown
    hurt_side_obj_char["hit_hurt_blockstop_countdown"] = obj_projectile["hit_hurt_blockstop_countdown"]
    hurt_side_obj_char["last_hitstop_frame"] = 0
    -- camera_shake_enclose
    table.insert(
        obj_stage_main["camera_active_application_table"],
        function()
            anim_stage_point_linear_game_scene_camera_shake_x = obj_projectile["camera_x_shake_anim"]
            anim_stage_point_linear_game_scene_camera_shake_y = obj_projectile["camera_y_shake_anim"]
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_x
            )
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_y
            )
            obj_camera["state"] = "active"
        end
    )
    -- block_animation
    if common_game_scene_check_crouch_direction(hurt_side_obj_char) and hurt_side_obj_char["height"] == "stand" then
        hurt_side_obj_char["height"] = "crouch"
    elseif common_game_scene_check_stand_direction(hurt_side_obj_char) and hurt_side_obj_char["height"] == "crouch" then
        hurt_side_obj_char["height"] = "stand"
    end
    -- FD_block
    if hurt_side_FD_block then
        if hurt_side_obj_char["height"] == "stand" then
            hurt_side_obj_char["FD_block_state_cache"] = true
            hurt_side_obj_char["FD_block_height_cache"] = hurt_side_obj_char["height"]
            hurt_side_obj_char["character_animation"] = obj_projectile["stand_block_animation"]
            common_game_scene_init_FD_block_animation(obj_projectile,hurt_side_obj_char)
        elseif hurt_side_obj_char["height"] == "crouch" then
            hurt_side_obj_char["FD_block_state_cache"] = true
            hurt_side_obj_char["FD_block_height_cache"] = hurt_side_obj_char["height"]
            hurt_side_obj_char["character_animation"] = obj_projectile["crouch_block_animation"]
            common_game_scene_init_FD_block_animation(obj_projectile,hurt_side_obj_char)
        elseif hurt_side_obj_char["height"] == "air" then
            hurt_side_obj_char["FD_block_state_cache"] = false
            hurt_side_obj_char["FD_block_height_cache"] = "none"
            hurt_side_obj_char["character_animation"] = obj_projectile["air_block_animation"]
        end
    else
        hurt_side_obj_char["FD_block_state_cache"] = false
        hurt_side_obj_char["FD_block_height_cache"] = "none"
        if hurt_side_obj_char["height"] == "stand" then
            hurt_side_obj_char["character_animation"] = obj_projectile["stand_block_animation"]
        elseif hurt_side_obj_char["height"] == "crouch" then
            hurt_side_obj_char["character_animation"] = obj_projectile["crouch_block_animation"]
        elseif hurt_side_obj_char["height"] == "air" then
            hurt_side_obj_char["character_animation"] = obj_projectile["air_block_animation"]
        end
    end
    init_character_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["character_animation"]
    )
    -- block_VFX
    if hurt_side_FD_block then
        insert_VFX_game_scene_char_FD_block(hurt_side_obj_char)
    else
        obj_projectile["hurt_block_VFX_insert_function"](hurt_side_obj_char)
    end
end
function common_game_scene_projectile_burst_burst_hurt_function_common_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,obj_stage_main,obj_camera
)
    -- state
    hurt_side_obj_char["state_cache"] = "hurt"
    hurt_side_obj_char["state"] = "hurt"
    -- collide
    hurt_side_obj_char["collision_move_available_cache"] = {1,1}
    -- hit_hurt_blockstop_countdown
    hurt_side_obj_char["hit_hurt_blockstop_countdown"] = obj_projectile["hit_hurt_blockstop_countdown"]
    hurt_side_obj_char["last_hitstop_frame"] = 0
    -- strike_counter_ver_function
    if hurt_side_obj_char["hurt_state"] == "counter" then
        obj_projectile["projectile_counter_ver_function"](hit_side_obj_char,hurt_side_obj_char)
    end
    -- insert_camera_shake_enclose
    table.insert(
        obj_stage_main["camera_active_application_table"],
        function()
            anim_stage_point_linear_game_scene_camera_shake_x = obj_projectile["camera_x_shake_anim"]
            anim_stage_point_linear_game_scene_camera_shake_y = obj_projectile["camera_y_shake_anim"]
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_x
            )
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_y
            )
            obj_camera["state"] = "active"
        end
    )
    -- hurt_animation
    if hurt_side_obj_char["height"] == "stand" then
        hurt_side_obj_char["character_animation"] = obj_projectile["stand_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "crouch" then
        hurt_side_obj_char["character_animation"] = obj_projectile["crouch_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "air" then
        hurt_side_obj_char["character_animation"] = obj_projectile["air_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "OTG" then
        hurt_side_obj_char["character_animation"] = obj_projectile["OTG_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "wallstick" then
        hurt_side_obj_char["character_animation"] = obj_projectile["wallstick_hurt_animation"]
    end
    init_character_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["character_animation"]
    )
end
function common_game_scene_projectile_RC_red_yellow_hurt_function(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile
)
    -- idle_unblock_punish_counter_GP_parry
    -- stand_crouch_air_OTG_wallstick
    local obj_stage_main = obj_stage_game_scene_main
    local obj_camera = obj_stage_game_scene_camera
    local wallhurt_wallstick_on_side_cache = hurt_side_obj_char["wallhurt_wallstick_on_side"]
    -- change_draw_front
    GAME_SCENE_CHARACTER_VISUAL_FRONT = hit_side_obj_char["player_side"]
    -- change_character_face
    if not common_game_scene_get_character_facing_currect(hurt_side_obj_char,hit_side_obj_char) then
        hurt_side_obj_char["sx"] = -hurt_side_obj_char["sx"]
    end
    -- state
    hurt_side_obj_char["physics_lock"] = false
    -- block_test
    local block_bool = common_game_scene_test_block(obj_projectile,hurt_side_obj_char)
    if hurt_side_obj_char["height"] ~= "air" and block_bool then
        if common_game_scene_check_crouch_direction(hurt_side_obj_char) then
            hurt_side_obj_char["height"] = "crouch"
        else
            hurt_side_obj_char["height"] = "stand"
        end
    end
    -- if_block
    if block_bool then
        common_game_scene_projectile_RC_red_yellow_hurt_function_common_block(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,obj_stage_main,obj_camera
        )
    else
        -- insert_VFX
        if hurt_side_obj_char["hurt_state"] == "punish" then
            insert_VFX_HUD_game_scene_punish(hit_side_obj_char)
        end
        common_game_scene_projectile_RC_red_yellow_hurt_function_common_hurt(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,obj_stage_main,obj_camera
        )
    end
end
function common_game_scene_projectile_RC_red_yellow_hurt_function_common_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,obj_stage_main,obj_camera
)
    local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side_obj_char["player_side"]]
    local hurt_side_FD_block =
        test_input_sys_press_or_hold(hurt_side_input["correction_left"])
        or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
    -- state
    hurt_side_obj_char["state_cache"] = "block"
    hurt_side_obj_char["state"] = "block"
    -- hit_hurt_blockstop_countdown
    hurt_side_obj_char["hit_hurt_blockstop_countdown"] = obj_projectile["hit_hurt_blockstop_countdown"]
    hurt_side_obj_char["last_hitstop_frame"] = 0
    -- camera_shake_enclose
    table.insert(
        obj_stage_main["camera_active_application_table"],
        function()
            anim_stage_point_linear_game_scene_camera_shake_x = obj_projectile["camera_x_shake_anim"]
            anim_stage_point_linear_game_scene_camera_shake_y = obj_projectile["camera_y_shake_anim"]
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_x
            )
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_y
            )
            obj_camera["state"] = "active"
        end
    )
    -- block_animation
    if common_game_scene_check_crouch_direction(hurt_side_obj_char) and hurt_side_obj_char["height"] == "stand" then
        hurt_side_obj_char["height"] = "crouch"
    elseif common_game_scene_check_stand_direction(hurt_side_obj_char) and hurt_side_obj_char["height"] == "crouch" then
        hurt_side_obj_char["height"] = "stand"
    end
    -- FD_block
    if hurt_side_FD_block then
        if hurt_side_obj_char["height"] == "stand" then
            hurt_side_obj_char["FD_block_state_cache"] = true
            hurt_side_obj_char["FD_block_height_cache"] = hurt_side_obj_char["height"]
            hurt_side_obj_char["character_animation"] = obj_projectile["stand_block_animation"]
            common_game_scene_init_FD_block_animation(obj_projectile,hurt_side_obj_char)
        elseif hurt_side_obj_char["height"] == "crouch" then
            hurt_side_obj_char["FD_block_state_cache"] = true
            hurt_side_obj_char["FD_block_height_cache"] = hurt_side_obj_char["height"]
            hurt_side_obj_char["character_animation"] = obj_projectile["crouch_block_animation"]
            common_game_scene_init_FD_block_animation(obj_projectile,hurt_side_obj_char)
        elseif hurt_side_obj_char["height"] == "air" then
            hurt_side_obj_char["FD_block_state_cache"] = false
            hurt_side_obj_char["FD_block_height_cache"] = "none"
            hurt_side_obj_char["character_animation"] = obj_projectile["air_block_animation"]
        end
    else
        hurt_side_obj_char["FD_block_state_cache"] = false
        hurt_side_obj_char["FD_block_height_cache"] = "none"
        if hurt_side_obj_char["height"] == "stand" then
            hurt_side_obj_char["character_animation"] = obj_projectile["stand_block_animation"]
        elseif hurt_side_obj_char["height"] == "crouch" then
            hurt_side_obj_char["character_animation"] = obj_projectile["crouch_block_animation"]
        elseif hurt_side_obj_char["height"] == "air" then
            hurt_side_obj_char["character_animation"] = obj_projectile["air_block_animation"]
        end
    end
    init_character_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["character_animation"]
    )
    -- block_VFX
    if hurt_side_FD_block then
        insert_VFX_game_scene_char_FD_block(hurt_side_obj_char)
    else
        obj_projectile["hurt_block_VFX_insert_function"](hurt_side_obj_char)
    end
end
function common_game_scene_projectile_RC_red_yellow_hurt_function_common_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,obj_stage_main,obj_camera
)
    -- state
    hurt_side_obj_char["state_cache"] = "hurt"
    hurt_side_obj_char["state"] = "hurt"
    -- collide
    hurt_side_obj_char["collision_move_available_cache"] = {1,1}
    -- hit_hurt_blockstop_countdown
    hurt_side_obj_char["hit_hurt_blockstop_countdown"] = obj_projectile["hit_hurt_blockstop_countdown"]
    hurt_side_obj_char["last_hitstop_frame"] = 0
    -- strike_counter_ver_function
    if hurt_side_obj_char["hurt_state"] == "counter" then
        obj_projectile["projectile_counter_ver_function"](hit_side_obj_char,hurt_side_obj_char)
    end
    -- insert_camera_shake_enclose
    table.insert(
        obj_stage_main["camera_active_application_table"],
        function()
            anim_stage_point_linear_game_scene_camera_enclosing = obj_projectile["camera_enclosing_anim"]
            anim_stage_point_linear_game_scene_camera_shake_x = obj_projectile["camera_x_shake_anim"]
            anim_stage_point_linear_game_scene_camera_shake_y = obj_projectile["camera_y_shake_anim"]
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_enclosing
            )
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_x
            )
            init_point_linear_anim_without(
                obj_camera,anim_stage_point_linear_game_scene_camera_shake_y
            )
            obj_camera["enclose_position_offset"] = obj_projectile["enclose_position_offset"]
            obj_camera["state"] = "active"
        end
    )
    -- hurt_animation
    if hurt_side_obj_char["height"] == "stand" then
        hurt_side_obj_char["character_animation"] = obj_projectile["stand_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "crouch" then
        hurt_side_obj_char["character_animation"] = obj_projectile["crouch_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "air" then
        hurt_side_obj_char["character_animation"] = obj_projectile["air_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "OTG" then
        hurt_side_obj_char["character_animation"] = obj_projectile["OTG_hurt_animation"]
    elseif hurt_side_obj_char["height"] == "wallstick" then
        hurt_side_obj_char["character_animation"] = obj_projectile["wallstick_hurt_animation"]
    end
    init_character_anim_with(
        hurt_side_obj_char,hurt_side_obj_char["character_animation"]
    )
end
function common_game_scene_projectile_RC_blue_purple_hurt_function(
    hit_side_obj_char,hurt_side_obj_char,game_speed_application
)
    local hit_side = hit_side_obj_char["player_side"]
    -- change_draw_front
    GAME_SCENE_CHARACTER_VISUAL_FRONT = hit_side
    -- game_speed
    common_game_scene_game_speed_load_application(
        hurt_side_obj_char,game_speed_application
    )
end
-- throw
function common_game_scene_throw_hit_function(hit_side_obj_char,hurt_side_obj_char)
    local hurt_side = hurt_side_obj_char["player_side"]
    -- change_draw_front
    GAME_SCENE_CHARACTER_VISUAL_FRONT = hurt_side
    -- change_character_face
    if not common_game_scene_get_character_facing_currect(hit_side_obj_char,hurt_side_obj_char) then
        hit_side_obj_char["sx"] = -hit_side_obj_char["sx"]
    end
    -- state
    hit_side_obj_char["physics_lock"] = true
    -- set_min_height_of_air_throw
    if hurt_side_obj_char["height"] == "air" then
        hit_side_obj_char["y"] = math.min(hit_side_obj_char["y"],-240)
    end
    hurt_side_obj_char["y"] = hit_side_obj_char["y"]
    -- hit_side_state
    hit_side_obj_char["f"] = 0
    hit_side_obj_char["state"] = "throw_testing"
    hit_side_obj_char["throw_active"] = false
    hit_side_obj_char["strike_inv"] = true
    hit_side_obj_char["strike_inv_countdown"] = 10
    hit_side_obj_char["throw_inv"] = true
    hit_side_obj_char["throw_inv_countdown"] = 10
    hit_side_obj_char["projectile_inv"] = true
    hit_side_obj_char["projectile_inv_countdown"] = 10
    hit_side_obj_char["velocity"] = {0,0}
    -- play_SFX
    play_audio_obj(hit_side_obj_char["hit_throw_SFX"])
    -- game_speed
    common_game_scene_game_speed_load_application(
        hit_side_obj_char,{1,1,1,0,0,0}
    )
end
function common_game_scene_throw_hurt_function(hit_side_obj_char,hurt_side_obj_char)
    local obj_camera = obj_stage_game_scene_camera
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local collision_ground_height_offset = nil
    -- change_character_face
    if not common_game_scene_get_character_facing_currect(hurt_side_obj_char,hit_side_obj_char) then
        hurt_side_obj_char["sx"] = -hurt_side_obj_char["sx"]
    end
    -- state
    hurt_side_obj_char[8] = 4
    hurt_side_obj_char["f"] = 0
    if hurt_side_obj_char["height"] == "air" then
        hurt_side_obj_char["sprite_sheet"] = "1_4_7_air_block"
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data["air_thrown_tested"]
        sprite_sheet = hurt_side_obj_char["sprite_sheet"]
        collision_ground_height_offset = 185
    else
        hurt_side_obj_char["height"] = "stand"
        hurt_side_obj_char["sprite_sheet"] = "4_stand_block_high"
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data["ground_thrown_tested"]
        sprite_sheet = hurt_side_obj_char["sprite_sheet"]
        collision_ground_height_offset = 0
    end
    hurt_side_obj_char["state"] = "throw_tested"
    hurt_side_obj_char["idle_cancel"] = false
    hurt_side_obj_char["physics_lock"] = true
    -- state_number
    hurt_side_obj_char["velocity"] = {0,0}
    -- enemy_friend_interaction
    hurt_side_obj_char["strike_inv"] = true
    hurt_side_obj_char["strike_inv_countdown"] = 10
    hurt_side_obj_char["throw_inv"] = true
    hurt_side_obj_char["throw_inv_countdown"] = 10
    hurt_side_obj_char["projectile_inv"] = true
    hurt_side_obj_char["projectile_inv_countdown"] = 10
    -- frame_data
    hurt_side_obj_char["startup_frame"] = 0
    hurt_side_obj_char["active_frame"] = 0
    hurt_side_obj_char["recovery_frame"] = 0
    -- game_speed
    common_game_scene_game_speed_load_application(
        hurt_side_obj_char,{1,1,1,0,0,0}
    )
    -- collide
    hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
    hurt_side_obj_char["pushbox_opponent_collision_active"] = false
    hurt_side_obj_char["hitbox_table"] = {}
    hurt_side_obj_char["hurtbox_table"] = {}
    hurt_side_obj_char["collision_ground_height_offset"] = collision_ground_height_offset
    hit_side_obj_char["x"] = hurt_side_obj_char["x"] + hurt_side_obj_char["sx"]*160
    collision_pushbox_stage_relocate_x(hit_side_obj_char)
    hurt_side_obj_char["x"] = hit_side_obj_char["x"] + hit_side_obj_char["sx"]*160
end
function common_game_scene_hurt_animation_oscillator_obj_8(obj_char,option_0,option_1)
    if obj_char[8] == option_0 then
        obj_char[8] = option_1
    else
        obj_char[8] = option_0
    end
end
-- counter_ver
function common_game_scene_counter_ver0(hit_side_obj_char,hurt_side_obj_char)
    -- hit_side
    -- insert_VFX
    insert_VFX_HUD_game_scene_counter_ver0_2(hit_side_obj_char)
end
function common_game_scene_counter_ver1(hit_side_obj_char,hurt_side_obj_char)
    -- hit_side
    -- insert_VFX
    insert_VFX_HUD_game_scene_counter_ver0_2(hit_side_obj_char)
    -- hurt_side
    -- game_speed
    hurt_side_obj_char["hit_hurt_block_slowdown_countdown"] = 11
end
function common_game_scene_counter_ver2(hit_side_obj_char,hurt_side_obj_char)
    -- hit_side
    -- game_speed
    hit_side_obj_char["hit_hurt_blockstop_countdown"] = 21
    hit_side_obj_char["hit_hurt_block_slowdown_countdown"] = 0
    -- insert_VFX
    insert_VFX_HUD_game_scene_counter_ver0_2(hit_side_obj_char)
    --hurt_side
    -- game_speed
    hurt_side_obj_char["hit_hurt_blockstop_countdown"] = 21
    hurt_side_obj_char["hit_hurt_block_slowdown_countdown"] = 25
end
function common_game_scene_counter_ver3(hit_side_obj_char,hurt_side_obj_char)
    local obj_camera = obj_stage_game_scene_camera
    -- hit_side
    -- game_speed
    hit_side_obj_char["hit_hurt_blockstop_countdown"] = 31
    hit_side_obj_char["hit_hurt_block_slowdown_countdown"] = 0
    -- camera
    hit_side_obj_char["camera_enclosing_anim"] = common_game_scene_load_camera_enclose_anim_counter_ver3()
    hit_side_obj_char["enclose_position_offset"] = {
        (hit_side_obj_char["x"] + hurt_side_obj_char["x"])/2 - obj_camera["3d_pos_x"],
        80,
        100
    }
    -- insert_VFX
    insert_VFX_HUD_game_scene_counter_ver3(hit_side_obj_char)
    -- hurt_side
    -- game_speed
    hurt_side_obj_char["hit_hurt_blockstop_countdown"] = 31
    hurt_side_obj_char["hit_hurt_block_slowdown_countdown"] = 35
end
-- clash
function common_update_game_scene_char_strike_clash()
end
function common_update_game_scene_char_throw_clash()
    obj_char_game_scene_char_LP["throw_active"] = false
    obj_char_game_scene_char_RP["throw_active"] = false
end
function common_update_game_scene_projetile_clash(projectile_LP,projectile_RP)
    if projectile_LP["projectile_clash_type"] == 0 or projectile_RP["projectile_clash_type"] == 0 then
        return
    end
    -- 逐对对比双方的 projectile_clash_box_table（可能不止一个box），任一box接触即触发相杀
    for i = 1,#projectile_LP["projectile_clash_box_table"] do
        local current_clash_box_LP = collision_box_to_real_world_box(
            projectile_LP,projectile_LP["projectile_clash_box_table"][i]
        )
        for j = 1,#projectile_RP["projectile_clash_box_table"] do
            local current_clash_box_RP = collision_box_to_real_world_box(
                projectile_RP,projectile_RP["projectile_clash_box_table"][j]
            )
            if collision_box_aabb_detection(current_clash_box_LP,current_clash_box_RP) then
                if projectile_LP["projectile_clash_type"] == -1 or projectile_RP["projectile_clash_type"] == -1 then
                    projectile_LP["projectile_clashed_function"]()
                    projectile_RP["projectile_clashed_function"]()
                    return
                end
                if projectile_LP["projectile_clash_type"] == projectile_RP["projectile_clash_type"] then
                    projectile_LP["projectile_clashed_function"]()
                    projectile_RP["projectile_clashed_function"]()
                    return
                end
                if projectile_LP["projectile_clash_type"] > projectile_RP["projectile_clash_type"] then
                    projectile_RP["projectile_clashed_function"]()
                    return
                end
                if projectile_RP["projectile_clash_type"] > projectile_LP["projectile_clash_type"] then
                    projectile_LP["projectile_clashed_function"]()
                    return
                end
            end
        end
    end
end
-- 遍历某一方的飞行道具表列表（前表+后表），按顺序应用函数
function common_game_scene_projectile_table_apply(
    projectile_table_list,
    apply_function
)
    for a = 1,#projectile_table_list do
        local projectile_table = projectile_table_list[a]
        for i = 1,#projectile_table do
            apply_function(projectile_table[i])
        end
    end
end
-- 双方飞行道具两两对比（前表+后表），按顺序对比（反向遍历便于删除）
function common_game_scene_projectile_pair_interact(
    projectile_table_list_A,
    projectile_table_list_B,
    interact_function
)
    for a = 1,#projectile_table_list_A do
        local projectile_table_A = projectile_table_list_A[a]
        for i = #projectile_table_A,1,-1 do
            local projectile_A = projectile_table_A[i]
            for b = 1,#projectile_table_list_B do
                local projectile_table_B = projectile_table_list_B[b]
                for j = #projectile_table_B,1,-1 do
                    interact_function(projectile_A,projectile_table_B[j])
                end
            end
        end
    end
end
-- damage/velocity_apply
function common_game_scene_char_apply_damage(
    hit_side_obj_char,hurt_side_obj_char,block_or_hurt,FD_block
)
    local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side_obj_char["player_side"]]
    local hurt_damage = 
        hit_side_obj_char["hit_damage"]*
        hurt_side_obj_char["damage_correction"]*
        hit_side_obj_char["positive_bonus_hit_damage_buff"]*
        hurt_side_obj_char["positive_bonus_hurt_damage_buff"]
    local hurt_overdrive_gain =
        hurt_damage/
        hurt_side_obj_char["health_gauge"][2]*
        hit_side_obj_char["overdrive_gauge"][2]
    if block_or_hurt == "hurt" then
        -- hit_side
            -- apply_heat_gain
            hit_side_obj_char["heat_gauge"][1] = math.min(
                hit_side_obj_char["heat_gauge"][1] +
                (
                    hit_side_obj_char["hit_heat_gain"]*
                    hit_side_obj_char["heat_penalty"]*
                    hit_side_obj_char["positive_bonus_heat_gain_buff"]
                ),
                hit_side_obj_char["heat_gauge"][2]
            )
        -- hurt_side
            -- apply_hit_damage
            hurt_side_obj_char["health_gauge"][1] = math.max(
                hurt_side_obj_char["health_gauge"][1] - hurt_damage,
                0
            )
            -- apply_heat_gain
            hurt_side_obj_char["heat_gauge"][1] = math.min(
                hurt_side_obj_char["heat_gauge"][1] +
                (
                    hit_side_obj_char["hurt_heat_gain"]*
                    hurt_side_obj_char["heat_penalty"]*
                    hurt_side_obj_char["positive_bonus_heat_gain_buff"]
                ),
                hurt_side_obj_char["heat_gauge"][2]
            )
            -- apply_overdrive_gain
            hurt_side_obj_char["overdrive_gauge"][1] = math.min(
                hurt_side_obj_char["overdrive_gauge"][1] + hurt_overdrive_gain,
                hurt_side_obj_char["overdrive_gauge"][2]
            )
            -- apply_risk_gauge_and_damage_correction
            if hurt_side_obj_char["risk_gauge"][1] <= 0 then
                hurt_side_obj_char["damage_correction"] =
                hurt_side_obj_char["damage_correction"]*
                hit_side_obj_char["hit_damage_correction_factor"] -- hit_damage_correction_factor
            else
                hurt_side_obj_char["risk_gauge"][1] = math.max(hurt_side_obj_char["risk_gauge"][1] - 100,0)
            end
            -- apply_wallbreak_damage
            hurt_side_obj_char["wallstick_gauge"][1] = math.min(
                hurt_side_obj_char["wallstick_gauge"][1] + hit_side_obj_char["hit_wallbreak_damage"],
                hurt_side_obj_char["wallstick_gauge"][2]
            )
    elseif not FD_block then
        -- hit_side
            -- apply_heat_gain
            hit_side_obj_char["heat_gauge"][1] = math.min(
                hit_side_obj_char["heat_gauge"][1] +
                (
                    hit_side_obj_char["blocked_heat_gain"]*
                    hit_side_obj_char["heat_penalty"]*
                    hit_side_obj_char["positive_bonus_heat_gain_buff"]
                ),
                hit_side_obj_char["heat_gauge"][2]
            )
        -- hurt_side
            -- apply_heat_gain
            hurt_side_obj_char["heat_gauge"][1] = math.min(
                hurt_side_obj_char["heat_gauge"][1] +
                (
                    hit_side_obj_char["block_heat_gain"]*
                    hurt_side_obj_char["heat_penalty"]*
                    hurt_side_obj_char["positive_bonus_heat_gain_buff"]
                ),
                hurt_side_obj_char["heat_gauge"][2]
            )
            -- apply_risk_gauge
            hurt_side_obj_char["risk_gauge"][1] = math.min(
                hurt_side_obj_char["risk_gauge"][1] + hit_side_obj_char["block_risk_gauge_gain"],
                hurt_side_obj_char["risk_gauge"][2]
            )
    else
        -- hit_side
            -- apply_heat_gain
            hit_side_obj_char["heat_gauge"][1] = math.min(
                hit_side_obj_char["heat_gauge"][1] +
                (
                    hit_side_obj_char["blocked_heat_gain"]*
                    hit_side_obj_char["heat_penalty"]*
                    hit_side_obj_char["positive_bonus_heat_gain_buff"]
                ),
                hit_side_obj_char["heat_gauge"][2]
            )
        -- hurt_side
            -- apply_heat_drain
            hurt_side_obj_char["heat_gauge"][1] = math.max(
                hurt_side_obj_char["heat_gauge"][1] - hit_side_obj_char["FD_block_heat_drain"],
                0
            )
    end
end
function common_game_scene_projectile_apply_damage(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,block_or_hurt,FD_block
)
    local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side_obj_char["player_side"]]
    local hurt_damage = 
        obj_projectile["hit_damage"]*
        hurt_side_obj_char["damage_correction"]*
        hit_side_obj_char["positive_bonus_hit_damage_buff"]*
        hurt_side_obj_char["positive_bonus_hurt_damage_buff"]
    local hurt_overdrive_gain =
        hurt_damage/
        hurt_side_obj_char["health_gauge"][2]*
        hit_side_obj_char["overdrive_gauge"][2]
    if block_or_hurt == "hurt" then
        -- hit_side
            -- apply_heat_gain
            hit_side_obj_char["heat_gauge"][1] = math.min(
                hit_side_obj_char["heat_gauge"][1] +
                (
                    obj_projectile["hit_heat_gain"]*
                    hit_side_obj_char["heat_penalty"]*
                    hit_side_obj_char["positive_bonus_heat_gain_buff"]
                ),
                hit_side_obj_char["heat_gauge"][2]
            )
        -- hurt_side
            -- apply_hit_damage
            hurt_side_obj_char["health_gauge"][1] = math.max(
                hurt_side_obj_char["health_gauge"][1] - hurt_damage,
                0
            )
            -- apply_heat_gain
            hurt_side_obj_char["heat_gauge"][1] = math.min(
                hurt_side_obj_char["heat_gauge"][1] +
                (
                    obj_projectile["hurt_heat_gain"]*
                    hurt_side_obj_char["heat_penalty"]*
                    hurt_side_obj_char["positive_bonus_heat_gain_buff"]
                ),
                hurt_side_obj_char["heat_gauge"][2]
            )
            -- apply_overdrive_gain
            hurt_side_obj_char["overdrive_gauge"][1] = math.min(
                hurt_side_obj_char["overdrive_gauge"][1] + hurt_overdrive_gain,
                hurt_side_obj_char["overdrive_gauge"][2]
            )
            -- apply_risk_gauge_and_damage_correction
            if hurt_side_obj_char["risk_gauge"][1] < 0 then
                hurt_side_obj_char["damage_correction"] =
                hurt_side_obj_char["damage_correction"]*
                obj_projectile["hit_damage_correction_factor"]
            else
                hurt_side_obj_char["risk_gauge"][1] = math.max(hurt_side_obj_char["risk_gauge"][1] - 100,0)
            end
            -- apply_wallbreak_damage
            hurt_side_obj_char["wallstick_gauge"][1] = math.min(
                hurt_side_obj_char["wallstick_gauge"][1] + obj_projectile["hit_wallbreak_damage"],
                hurt_side_obj_char["wallstick_gauge"][2]
            )
    elseif not FD_block then
        -- hit_side
            -- apply_heat_gain
            hit_side_obj_char["heat_gauge"][1] = math.min(
                hit_side_obj_char["heat_gauge"][1] +
                (
                    obj_projectile["blocked_heat_gain"]*
                    hit_side_obj_char["heat_penalty"]*
                    hit_side_obj_char["positive_bonus_heat_gain_buff"]
                ),
                hit_side_obj_char["heat_gauge"][2]
            )
        -- hurt_side
            -- apply_heat_gain
            hurt_side_obj_char["heat_gauge"][1] = math.min(
                hurt_side_obj_char["heat_gauge"][1] +
                (
                    obj_projectile["block_heat_gain"]*
                    hurt_side_obj_char["heat_penalty"]*
                    hurt_side_obj_char["positive_bonus_heat_gain_buff"]
                ),
                hurt_side_obj_char["heat_gauge"][2]
            )
            -- apply_risk_gauge
            hurt_side_obj_char["risk_gauge"][1] = math.min(
                hurt_side_obj_char["risk_gauge"][1] + obj_projectile["block_risk_gauge_gain"],
                hurt_side_obj_char["risk_gauge"][2]
            )
    else
        -- hit_side
            -- apply_heat_gain
            hit_side_obj_char["heat_gauge"][1] = math.min(
                hit_side_obj_char["heat_gauge"][1] +
                (
                    obj_projectile["blocked_heat_gain"]*
                    hit_side_obj_char["heat_penalty"]*
                    hit_side_obj_char["positive_bonus_heat_gain_buff"]
                ),
                hit_side_obj_char["heat_gauge"][2]
            )
        -- hurt_side
            -- apply_heat_drain
            hurt_side_obj_char["heat_gauge"][1] = math.max(
                hurt_side_obj_char["heat_gauge"][1] - obj_projectile["FD_block_heat_drain"],
                0
            )
    end
end
function common_game_scene_char_apply_hurt_velocity(
    hit_side_obj_char,hurt_side_obj_char,FD_block,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    fix_direction
)
    hurt_horizontal_velocity = fix_direction
    and hit_side_obj_char["sx"]*hurt_horizontal_velocity*hurt_side_obj_char["horizontal_velocity_correction"]
    or common_game_scene_get_character_hurt_direction(
        hit_side_obj_char,hurt_side_obj_char,hurt_horizontal_velocity
    )*hurt_side_obj_char["horizontal_velocity_correction"]
    common_game_scene_char_apply_hurt_velocity_sub_hit_side(
        hit_side_obj_char,hurt_side_obj_char,
        hurt_horizontal_friction,hurt_horizontal_velocity,
        FD_block
    )
    common_game_scene_char_apply_hurt_velocity_sub_hurt_side(
        hit_side_obj_char,hurt_side_obj_char,
        hurt_horizontal_velocity,hurt_horizontal_friction,
        hurt_vertical_velocity,hurt_vertical_gravity,
        FD_block
    )
    hurt_side_obj_char["horizontal_velocity_correction"] =
    hurt_side_obj_char["horizontal_velocity_correction"]*hurt_horizontal_velocity_correction
    hurt_side_obj_char["gravity_correction"] = hurt_side_obj_char["gravity_correction"]*hurt_vertical_gravity_correction
end
function common_game_scene_char_apply_knockdown_velocity(
    hit_side_obj_char,hurt_side_obj_char,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction
)
    hurt_horizontal_velocity =
    hurt_side_obj_char["sx"]*hurt_horizontal_velocity*hurt_side_obj_char["horizontal_velocity_correction"]
    hurt_side_obj_char["friction"] = hurt_horizontal_friction
    hurt_side_obj_char["gravity"] = hurt_vertical_gravity*hurt_side_obj_char["gravity_correction"]
    hurt_side_obj_char["velocity"] = {hurt_horizontal_velocity,hurt_vertical_velocity}
    hurt_side_obj_char["gravity_correction"] = hurt_side_obj_char["gravity_correction"]*hurt_vertical_gravity_correction
    hurt_side_obj_char["horizontal_velocity_correction"] =
    hurt_side_obj_char["horizontal_velocity_correction"]*hurt_horizontal_velocity_correction
end
function common_game_scene_projectile_apply_hurt_velocity(
    hit_side_obj_char,hurt_side_obj_char,projectile,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    fix_direction,velocity_center
)
    hurt_horizontal_velocity = (fix_direction and (projectile[5]*hurt_horizontal_velocity))
    or (velocity_center == "character" 
            and common_game_scene_get_character_hurt_direction(
                hit_side_obj_char,hurt_side_obj_char,hurt_horizontal_velocity
            )
        )
    or (velocity_center == "projectile" 
            and common_game_scene_get_character_hurt_direction(
                projectile,hurt_side_obj_char,hurt_horizontal_velocity
            )
        )
    or 0
    hurt_horizontal_velocity = hurt_horizontal_velocity*hurt_side_obj_char["horizontal_velocity_correction"]
    hurt_side_obj_char["friction"] = hurt_horizontal_friction
    hurt_side_obj_char["gravity"] = hurt_vertical_gravity*hurt_side_obj_char["gravity_correction"]
    hurt_side_obj_char["velocity"] =
    {hurt_horizontal_velocity + hurt_side_obj_char["velocity"][1]*0.15,hurt_vertical_velocity}
    hurt_side_obj_char["gravity_correction"] = hurt_side_obj_char["gravity_correction"]*hurt_vertical_gravity_correction
    hurt_side_obj_char["horizontal_velocity_correction"] =
    hurt_side_obj_char["horizontal_velocity_correction"]*hurt_horizontal_velocity_correction
end
function common_game_scene_char_apply_hurt_velocity_sub_hit_side(
    hit_side_obj_char,hurt_side_obj_char,
    hurt_horizontal_friction,hurt_horizontal_velocity,
    FD_block
)
    if (hurt_horizontal_velocity >= 0 and hurt_side_obj_char["collision_move_available"][2] == 0)
    or (hurt_horizontal_velocity <= 0 and hurt_side_obj_char["collision_move_available"][1] == 0) then
        if FD_block then
            hurt_horizontal_velocity = hurt_horizontal_velocity*1.5
        end
        hit_side_obj_char["friction"] = hurt_horizontal_friction
        -- hit_side_obj_char["gravity"] = hit_side_obj_char["gravity"]
        hit_side_obj_char["velocity"] = {
            - hurt_horizontal_velocity + math.max(hit_side_obj_char["velocity"][1],0)*0.15,
            hit_side_obj_char["velocity"][2]
        }
        return
    end
    if (hurt_horizontal_velocity >= 0 and hit_side_obj_char["collision_move_available"][1] == 0)
    or (hurt_horizontal_velocity <= 0 and hit_side_obj_char["collision_move_available"][2] == 0) then
        return
    end
    if FD_block then
        hit_side_obj_char["friction"] = hurt_horizontal_friction
        -- hit_side_obj_char["gravity"] = hit_side_obj_char["gravity"]
        hit_side_obj_char["velocity"] = {
            - 0.5*hurt_horizontal_velocity + math.max(hit_side_obj_char["velocity"][1],0)*0.15,
            hit_side_obj_char["velocity"][2]
        }
        return
    end
end
function common_game_scene_char_apply_hurt_velocity_sub_hurt_side(
    hit_side_obj_char,hurt_side_obj_char,
    hurt_horizontal_velocity,hurt_horizontal_friction,
    hurt_vertical_velocity,hurt_vertical_gravity,
    FD_block
)
    if (hurt_horizontal_velocity >= 0 and hit_side_obj_char["collision_move_available"][1] == 0)
    or (hurt_horizontal_velocity <= 0 and hit_side_obj_char["collision_move_available"][2] == 0) then
        hurt_horizontal_velocity = FD_block and hurt_horizontal_velocity*1.5 or hurt_horizontal_velocity
    end
    hurt_side_obj_char["friction"] = hurt_horizontal_friction
    hurt_side_obj_char["gravity"] = hurt_vertical_gravity*hurt_side_obj_char["gravity_correction"]
    if (hurt_horizontal_velocity >= 0 and hurt_side_obj_char["collision_move_available"][2] == 0)
    or (hurt_horizontal_velocity <= 0 and hurt_side_obj_char["collision_move_available"][1] == 0) then
        hurt_side_obj_char["velocity"] = {0,hurt_vertical_velocity}
    else
        hurt_side_obj_char["velocity"] =
        {hurt_horizontal_velocity + hurt_side_obj_char["velocity"][1]*0.15,hurt_vertical_velocity}
    end
end
-- game_speed
-- game_speed_application 槽位:
--  [1]=触发标记
--  [2]=game_speed
--  [3]=game_speed_subframe
--  [4]=game_speed_abnormal_realtime_countdown
--  [5]=game_speed_force_0_countdown
--  [6]=game_speed_force_1_countdown
-- 计算角色本帧最终生效的 game_speed (force_1 -> 1, force_0 -> 0)
function common_game_scene_get_character_effective_game_speed(obj_char)
    local game_speed = obj_char["game_speed"]
    if obj_char["game_speed_force_1_countdown"] > 0 then
        game_speed = 1
    end
    if obj_char["game_speed_force_0_countdown"] > 0 then
        game_speed = 0
    end
    return game_speed
end
function common_game_scene_game_speed_load_application(obj_char,application_table)
    for i = 1,6 do
        if application_table[i] ~= nil then
            obj_char["game_speed_application"][i] = application_table[i]
        end
    end
end
function common_game_scene_game_speed_apply_application()
    local char_LP = obj_char_game_scene_char_LP
    local char_RP = obj_char_game_scene_char_RP
    if char_LP["game_speed_application"][1] == 1 then
        for i = 2,6 do
            if char_LP["game_speed_application"][i] ~= nil then
                char_LP[GAME_SCENE_GAME_SPEED_APPLY_FIELD_NAME_TABLE[i]] = char_LP["game_speed_application"][i]
            end
        end
        char_LP["game_speed_application"] = {0,nil,nil,nil,nil,nil}
    end
    if char_RP["game_speed_application"][1] == 1 then
        for i = 2,6 do
            if char_RP["game_speed_application"][i] ~= nil then
                char_RP[GAME_SCENE_GAME_SPEED_APPLY_FIELD_NAME_TABLE[i]] = char_RP["game_speed_application"][i]
            end
        end
        char_RP["game_speed_application"] = {0,nil,nil,nil,nil,nil}
    end
end
-- 角色本帧是否推进一个逻辑帧 (subframe 越过最终生效的 game_speed)
function common_game_scene_character_run_at_this_frame(obj_char)
    local game_speed = common_game_scene_get_character_effective_game_speed(obj_char)
    return (game_speed == 1) or (game_speed ~= 0 and obj_char["game_speed_subframe"] > game_speed)
end
-- 本帧是否推进 sub_frame (需要未冻结且非 physics_lock)
function common_game_scene_character_run_at_this_sub_frame(obj_char)
    return obj_char["game_speed_force_0_countdown"] == 0 and (not obj_char["physics_lock"])
end
-- animation_creater
-- hurtstop_wiggle
function common_game_scene_create_hurtstop_wiggle_animation(
    length,prop,wiggle_amount
)
    local mid_length = (length - length%4)/4
    local res_anim = {}
    res_anim[0] = {0,mid_length}
    res_anim[mid_length] = {wiggle_amount/8,length}
    res_anim[length] = {0,length}
    res_anim["prop"] = prop
    res_anim["length"] = length
    res_anim["loop"] = false
    res_anim["fix_type"] = true
    return res_anim
end
-- camera
-- shake_anim
function common_game_scene_nil_load_camear_shake_anim()
    local anim = {}
    anim[0] = {0,1}
    anim[1] = {0,1}
    anim["prop"] = "3d_pos_x"
    anim["length"] = 1
    anim["loop"] = false
    anim["fix_type"] = false
    return anim,anim
end
function common_game_scene_hit_load_camera_shake_anim(multiplyer,animation_length)
    local x = 0
    local function linear_return(i)
        return (animation_length - i)/animation_length
    end
    local function random_function()
        x = (x + 0.61803398875) % 1
        return x
    end
    local anim = {}
    for i = 0,animation_length - 1 do
        anim[i] = {(random_function() - 0.5)*3*linear_return(i)*13*multiplyer,i + 1}
    end
    anim[animation_length] = {0*multiplyer,animation_length}
    anim["prop"] = "3d_pos_x"
    anim["length"] = animation_length
    anim["loop"] = false
    anim["fix_type"] = false
    local anim_x = anim
    anim = {}
    for i = 0,animation_length - 1 do
        anim[i] = {(random_function() - 0.5)*3*linear_return(i)*3*multiplyer,i + 1}
    end
    anim[animation_length] = {0*multiplyer,animation_length}
    anim["prop"] = "3d_pos_y"
    anim["length"] = animation_length
    anim["loop"] = false
    anim["fix_type"] = false
    return anim_x,anim
end
function common_game_scene_overdrive_load_camera_shake_anim(multiplyer)
    local anim = {}
    -- x_anim
    anim = {}
    anim[0] = {0.00*multiplyer,28}
    anim[28] = {0.00*multiplyer,29}
    anim[29] = {3.25*multiplyer,30}
    anim[30] = {-10.34*multiplyer,31}
    anim[31] = {-3.93*multiplyer,32}
    anim[32] = {-1.02*multiplyer,33}
    anim[33] = {-12.10*multiplyer,34}
    anim[34] = {-6.69*multiplyer,35}
    anim[35] = {4.72*multiplyer,36}
    anim[36] = {6.47*multiplyer,37}
    anim[37] = {-3.78*multiplyer,38}
    anim[38] = {2.46*multiplyer,39}
    anim[39] = {18.31*multiplyer,40}
    anim[40] = {10.65*multiplyer,41}
    anim[41] = {11.00*multiplyer,42}
    anim[42] = {17.81*multiplyer,43}
    anim[43] = {2.63*multiplyer,44}
    anim[44] = {11.94*multiplyer,45}
    anim[45] = {13.25*multiplyer,46}
    anim[46] = {-2.44*multiplyer,47}
    anim[47] = {-4.13*multiplyer,48}
    anim[48] = {15.69*multiplyer,49}
    anim[49] = {13.50*multiplyer,50}
    anim[50] = {-2.19*multiplyer,51}
    anim[51] = {8.63*multiplyer,52}
    anim[52] = {5.44*multiplyer,53}
    anim[53] = {1.35*multiplyer,54}
    anim[54] = {-2.74*multiplyer,55}
    anim[55] = {2.18*multiplyer,57}
    anim[57] = {0.00*multiplyer,78}
    anim[78] = {0.00*multiplyer,78}
    anim["prop"] = "3d_pos_x"
    anim["length"] = 78
    anim["loop"] = false
    anim["fix_type"] = false
    local anim_x = anim
    -- y_anim
    anim = {}
    anim[0] = {0.00*multiplyer,28}
    anim[28] = {0.00*multiplyer,29}
    anim[29] = {0.35*multiplyer,30}
    anim[30] = {-0.92*multiplyer,31}
    anim[31] = {2.67*multiplyer,32}
    anim[32] = {-4.00*multiplyer,33}
    anim[33] = {-5.26*multiplyer,34}
    anim[34] = {0.60*multiplyer,35}
    anim[35] = {-2.15*multiplyer,36}
    anim[36] = {0.35*multiplyer,37}
    anim[37] = {0.04*multiplyer,38}
    anim[38] = {1.75*multiplyer,39}
    anim[39] = {1.44*multiplyer,40}
    anim[40] = {-2.69*multiplyer,41}
    anim[41] = {-4.00*multiplyer,42}
    anim[42] = {2.67*multiplyer,43}
    anim[43] = {-3.13*multiplyer,44}
    anim[44] = {4.11*multiplyer,45}
    anim[45] = {4.55*multiplyer,46}
    anim[46] = {-1.82*multiplyer,47}
    anim[47] = {1.75*multiplyer,48}
    anim[48] = {-0.95*multiplyer,49}
    anim[49] = {-2.15*multiplyer,50}
    anim[50] = {-0.08*multiplyer,51}
    anim[51] = {4.11*multiplyer,52}
    anim[52] = {0.79*multiplyer,53}
    anim[53] = {2.67*multiplyer,54}
    anim[54] = {-0.95*multiplyer,55}
    anim[55] = {0.50*multiplyer,57}
    anim[57] = {0.00*multiplyer,78}
    anim[78] = {0.00*multiplyer,78}
    anim["prop"] = "3d_pos_y"
    anim["length"] = 78
    anim["loop"] = false
    anim["fix_type"] = false
    return anim_x,anim
end
function common_game_scene_wallstick_load_camera_shake_anim(multiplyer)
    local anim_x = {}
    local anim_y = {}
    anim_x[0] = {13.25*multiplyer,1}
    anim_x[1] = {-10.34*multiplyer,2}
    anim_x[2] = {-9.93*multiplyer,3}
    anim_x[3] = {9.02*multiplyer,4}
    anim_x[4] = {-8.10*multiplyer,5}
    anim_x[5] = {8.69*multiplyer,6}
    anim_x[6] = {-6.72*multiplyer,7}
    anim_x[7] = {6.47*multiplyer,8}
    anim_x[8] = {-5.78*multiplyer,9}
    anim_x[9] = {5.46*multiplyer,10}
    anim_x[10] = {4.31*multiplyer,11}
    anim_x[11] = {-4.65*multiplyer,12}
    anim_x[12] = {2.00*multiplyer,13}
    anim_x[13] = {-2.81*multiplyer,14}
    anim_x[14] = {1.63*multiplyer,15}
    anim_x[15] = {0*multiplyer,15}
    anim_x["prop"] = "3d_pos_x"
    anim_x["length"] = 15
    anim_x["loop"] = false
    anim_x["fix_type"] = false
    local multiplyer_fix = multiplyer*0.2
    anim_y = {}
    anim_y[0] = {10.92*multiplyer_fix,1}
    anim_y[1] = {2.67*multiplyer_fix,2}
    anim_y[2] = {-4.00*multiplyer_fix,3}
    anim_y[3] = {-8.26*multiplyer_fix,4}
    anim_y[4] = {3.60*multiplyer_fix,5}
    anim_y[5] = {8.15*multiplyer_fix,6}
    anim_y[6] = {-2.35*multiplyer_fix,7}
    anim_y[7] = {-6.04*multiplyer_fix,8}
    anim_y[8] = {1.75*multiplyer_fix,9}
    anim_y[9] = {5.44*multiplyer_fix,10}
    anim_y[10] = {-1.69*multiplyer_fix,11}
    anim_y[11] = {1.00*multiplyer_fix,12}
    anim_y[12] = {3.67*multiplyer_fix,13}
    anim_y[13] = {-1.13*multiplyer_fix,14}
    anim_y[14] = {2.11*multiplyer_fix,15}
    anim_y[15] = {0*multiplyer_fix,15}
    anim_y["prop"] = "3d_pos_y"
    anim_y["length"] = 15
    anim_y["loop"] = false
    anim_y["fix_type"] = false
    return anim_x,anim_y
end
-- enclose_anim
function common_game_scene_load_camera_enclose_anim_nil()
    local obj_camera = obj_stage_game_scene_camera
    local anim = {}
    anim[0] = {obj_camera["enclose_percentage"],5}
    anim[5] = {obj_camera["enclose_percentage"]*0.25,10}
    anim[10] = {obj_camera["enclose_percentage"]*0.125,15}
    anim[15] = {0.00,15}
    anim["prop"] = "enclose_percentage"
    anim["length"] = 15
    anim["loop"] = false
    anim["fix_type"] = true
    anim["nil_mark"] = true
    return anim
end
function common_game_scene_load_camera_enclose_anim_red_yellow_RC_hit()
    local anim = {}
    local obj_camera = obj_stage_game_scene_camera
    anim[0] = {obj_camera["enclose_percentage"],2}
    anim[2] = {obj_camera["enclose_percentage"]*0.2 + 0.8,5}
    anim[5] = {obj_camera["enclose_percentage"]*0.05 + 0.95,10}
    anim[10] = {obj_camera["enclose_percentage"]*0.0125 + 0.9875,15}
    anim[15] = {1.00,20}
    anim[20] = {0.43,25}
    anim[25] = {0.17,30}
    anim[30] = {0.00,30}
    anim["prop"] = "enclose_percentage"
    anim["length"] = 30
    anim["loop"] = false
    anim["fix_type"] = true
    anim["nil_mark"] = false
    return anim
end
function common_game_scene_load_camera_enclose_anim_counter_ver3()
    local anim = {}
    local obj_camera = obj_stage_game_scene_camera
    anim[0] = {obj_camera["enclose_percentage"],5}
    anim[5] = {obj_camera["enclose_percentage"]*0.5 + 0.5,10}
    anim[10] = {obj_camera["enclose_percentage"]*0.25 + 0.75,20}
    anim[20] = {obj_camera["enclose_percentage"]*0.0625 + 0.9375,30}
    anim[30] = {obj_camera["enclose_percentage"]*0.0156 + 0.9844,40}
    anim[40] = {1.00,45}
    anim[45] = {1.00,50}
    anim[50] = {0.97,60}
    anim[60] = {0.69,70}
    anim[70] = {0.20,80}
    anim[80] = {0.03,90}
    anim[90] = {0.00,90}
    anim["prop"] = "enclose_percentage"
    anim["length"] = 90
    anim["loop"] = false
    anim["fix_type"] = true
    anim["nil_mark"] = false
    return anim
end
function common_game_scene_load_camera_enclose_anim_UA()
    local anim = {}
    local obj_camera = obj_stage_game_scene_camera
    anim[0] = {obj_camera["enclose_percentage"],5}
    anim[5] = {obj_camera["enclose_percentage"]*0.5 + 0.5,10}
    anim[10] = {obj_camera["enclose_percentage"]*0.25 + 0.75,20}
    anim[20] = {obj_camera["enclose_percentage"]*0.0625 + 0.9375,30}
    anim[30] = {obj_camera["enclose_percentage"]*0.0156 + 0.9844,35}
    anim[35] = {1.00,40}
    anim[40] = {0.97,45}
    anim[45] = {0.69,50}
    anim[50] = {0.20,55}
    anim[55] = {0.03,60}
    anim[60] = {0.00,60}
    anim["prop"] = "enclose_percentage"
    anim["length"] = 60
    anim["loop"] = false
    anim["fix_type"] = true
    anim["nil_mark"] = false
    return anim
end
-- countdown
function common_update_game_scene_char_hitstop_countdown(obj_char)
    if obj_char["hit_hurt_blockstop_countdown"] > 1 then
        obj_char["hit_hurt_blockstop_countdown"] = obj_char["hit_hurt_blockstop_countdown"] - 1
    else
        obj_char["hit_hurt_blockstop_countdown"] = 0
        obj_char["hit_hurt_block_slowdown_countdown"] = 0
    end
end
function common_update_game_scene_char_blockstop_hurtstop_countdown(obj_char)
    if obj_char["hit_hurt_blockstop_countdown"] > 1 then
        obj_char["hit_hurt_blockstop_countdown"] = obj_char["hit_hurt_blockstop_countdown"] - 1
        point_linear_animator(
            obj_char,obj_char["hurtstop_wiggle_x_animation"]
        )
        point_linear_animator(
            obj_char,obj_char["hurtstop_wiggle_y_animation"]
        )
        obj_char["hurtstop_wiggle_current_x"] = (obj_char["hurtstop_wiggle_x"]*(math_random_get() - 0.5)*2)
        obj_char["hurtstop_wiggle_current_y"] = (obj_char["hurtstop_wiggle_y"]*(math_random_get() - 0.5)*2)
    else
        if obj_char["hit_hurt_block_slowdown_countdown"] > 0 then
            common_game_scene_game_speed_load_application(
                obj_char,{1,2,1,obj_char["hit_hurt_block_slowdown_countdown"],nil,nil}
            )
        end
        obj_char["hit_hurt_blockstop_countdown"] = 0
        obj_char["hit_hurt_block_slowdown_countdown"] = 0
        obj_char["hurtstop_wiggle_x"] = 0
        obj_char["hurtstop_wiggle_y"] = 0
        obj_char["hurtstop_wiggle_current_x"] = 0
        obj_char["hurtstop_wiggle_current_y"] = 0
    end
end
function common_update_game_scene_char_game_speed_abnormal_realtime_countdown(obj_char)
    if obj_char["game_speed_force_0_countdown"] >= 1 then
        obj_char["game_speed_force_0_countdown"] = obj_char["game_speed_force_0_countdown"] - 1
        return
    end
    if obj_char["game_speed_force_1_countdown"] >= 1 then
        obj_char["game_speed_force_1_countdown"] = obj_char["game_speed_force_1_countdown"] - 1
        return
    end
    if obj_char["game_speed"] ~= 1 then
        obj_char["game_speed_subframe"] = obj_char["game_speed_subframe"] + 1
        if obj_char["game_speed_abnormal_realtime_countdown"] > 1 then
            obj_char["game_speed_abnormal_realtime_countdown"] = obj_char["game_speed_abnormal_realtime_countdown"] - 1
        else
            obj_char["game_speed"] = 1
            obj_char["game_speed_subframe"] = 1
            obj_char["game_speed_abnormal_realtime_countdown"] = 0
        end
    end
end
-- friction
function common_game_scene_reset_velocity_by_ground_friction(obj_char)
    if obj_char["friction"] == 1 then
        obj_char["velocity"][1] = 0
    end
end
-- scene_init
function common_game_scene_init_chars_trainning()
    load_game_scene_common_obj()
    load_game_scene_common_anim()
    local obj_camera = obj_stage_game_scene_camera
    if test_input_sys_press_or_hold(INPUT_SYS_CURRENT_COMMAND_STATE["L"]["up"]) then
        if DEBUG_TRAINNING_SPAWN_SIDE == 0 then
            DEBUG_TRAINNING_SPAWN_SIDE = 1
        else
            DEBUG_TRAINNING_SPAWN_SIDE = 0
        end
    elseif test_input_sys_press_or_hold(INPUT_SYS_CURRENT_COMMAND_STATE["L"]["down"]) then
        DEBUG_TRAINNING_SPAWN_POS = 1
    elseif test_input_sys_press_or_hold(INPUT_SYS_CURRENT_COMMAND_STATE["L"]["left"]) then
        DEBUG_TRAINNING_SPAWN_POS = 0
    elseif test_input_sys_press_or_hold(INPUT_SYS_CURRENT_COMMAND_STATE["L"]["right"]) then
        DEBUG_TRAINNING_SPAWN_POS = 2
    end
    if DEBUG_TRAINNING_SPAWN_POS == 0 then
        obj_camera[1] = -1350
        obj_camera["3d_pos_x"] = -1350
        obj_camera["3d_pos_x_target"] = -1350
    elseif DEBUG_TRAINNING_SPAWN_POS == 1 then
        obj_camera[1] = 0
        obj_camera["3d_pos_x"] = 0
        obj_camera["3d_pos_x_target"] = 0
    elseif DEBUG_TRAINNING_SPAWN_POS == 2 then
        obj_camera[1] = 1350
        obj_camera["3d_pos_x"] = 1350
        obj_camera["3d_pos_x_target"] = 1350
    end
    obj_char_game_scene_char_LP["x"] =
    DEBUG_TRAINNING_SPAWN_ARRAY[DEBUG_TRAINNING_SPAWN_POS][DEBUG_TRAINNING_SPAWN_SIDE][1]
    obj_char_game_scene_char_RP["x"] =
    DEBUG_TRAINNING_SPAWN_ARRAY[DEBUG_TRAINNING_SPAWN_POS][DEBUG_TRAINNING_SPAWN_SIDE][2]
    obj_char_game_scene_char_LP["sx"] =
    DEBUG_TRAINNING_SPAWN_ARRAY[DEBUG_TRAINNING_SPAWN_POS][DEBUG_TRAINNING_SPAWN_SIDE][3]
    obj_char_game_scene_char_RP["sx"] =
    DEBUG_TRAINNING_SPAWN_ARRAY[DEBUG_TRAINNING_SPAWN_POS][DEBUG_TRAINNING_SPAWN_SIDE][4]
    obj_char_game_scene_char_LP["brightness"] = -0.05
    obj_char_game_scene_char_LP["brightness_const"] = -0.05
    obj_char_game_scene_char_LP["brightness_overdrive_const"] = 0.15
    obj_char_game_scene_char_LP["overdrive_brightness_state"] = "default"
    obj_char_game_scene_char_LP["contrast"] = 0.8
    obj_char_game_scene_char_RP["brightness"] = -0.05
    obj_char_game_scene_char_RP["brightness_const"] = -0.05
    obj_char_game_scene_char_RP["overdrive_brightness_state"] = "default"
    obj_char_game_scene_char_RP["contrast"] = 0.8
    obj_char_game_scene_char_RP["brightness_overdrive_const"] = 0.15
    if CHAR_SELECT_LR["L"] == CHAR_SELECT_LR["R"] then
        obj_char_game_scene_char_RP["brightness"] = -0.5
        obj_char_game_scene_char_RP["brightness_const"] = -0.5
        obj_char_game_scene_char_RP["brightness_overdrive_const"] = -0.3
        obj_char_game_scene_char_RP["contrast"] = 1
    end
    preset_game_scene_training()
end