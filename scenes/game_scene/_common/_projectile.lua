-- global_projectile_prop_table
-- 1-8 type life x y velocity projectile_clash_type f
-- state_state_cache_physics_lock_sprite_sheet
-- projectile_clashed_function	projectile_clash_box_table
-- enemy_interact_function		hitbox hit_type	hit_guard_type hit_hurt_blockstop_countdown
--                              hit_damage hit_damage_correction_factor
--                              hit_heat_gain hit_wallbreak_damage hurt_heat_gain
--                              blocked_heat_gain block_heat_gain block_risk_gauge_gain FD_block_heat_drain
--                              stand_hurt_animation stand_block_animation
--                              crouch_hurt_animation crouch_block_animation
--                              air_hurt_animation air_block_animation
--                              OTG_hurt_animation wallstick_hurt_animation
--                              projectile_active projectile_counter_ver_function
--                              block_SFX counter_SFX hit_SFX_whiff_SFX
--                              hit_VFX_dynamic_spawn_pos
--                              hit_VFX_insert_function hit_VFX_insert_function_argument
--                              hit_counter_VFX_insert_function hit_counter_VFX_insert_function_argument
--                              hit_block_VFX_insert_function hit_block_VFX_insert_function_argument
--                              hurt_block_VFX_insert_function
-- friendly_interact_function   same_as_above
-- friction_update_function	    friction
-- gravity_update_function		gravity
-- animation                    projectile_animation camera_x_shake_anim camera_y_shake_anim camera_enclosing_anim enclose_position_offset
-- update/update_sub_frame/draw
-- uncommon
-- projectile_init_fix
-- min_require_common_projectile_hit_function
    -- state
    -- state_cache
    -- physics_lock
    -- hit_damage
    -- hit_damage_correction_factor
    -- hit_heat_gain
    -- hit_wallbreak_damage
    -- hurt_heat_gain
    -- blocked_heat_gain
    -- block_heat_gain
    -- block_risk_gauge_gain
    -- FD_block_heat_drain
    -- hit_VFX_insert_function
    -- hit_SFX
    -- hit_block_VFX_insert_function
    -- hit_block_SFX
    -- hit_counter_VFX_insert_function
    -- hit_counter_SFX
-- min_require_common_projectile_hurt_function
    -- hit_guard_type
    -- hit_hurt_blockstop_countdown
    -- camera_x_shake_anim
    -- camera_y_shake_anim
    -- camera_enclosing_anim
    -- enclose_position_offset
    -- stand_block_animation_crouch_block_animation_air_block_animation
    -- stand_hurt_animation_crouch_hurt_animation_air_hurt_animation_OTG_hurt_animation_wallstick_hurt_animation
    -- projectile_counter_ver_function
    -- hurt_block_VFX_insert_function
    -- hurt_block_SFX
-- min_require_common_projectile_clashed_by_char
    -- state
    -- state_cache
    -- physics_lock
    -- projectile_clash_box_table
function load_game_scene_anim_projectile_RC_main(obj_projectile)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 15
    for i = 0,14 do
        res[i*2] = function()
            obj_projectile[8] = i
        end
    end
    res[1] = function()
        -- collision
        obj_projectile["hitbox_table"] = {}
    end
    res[15] = function()
        -- animation_end
    end
    return res
end
-- insert_projectile_game_scene_char_common_RC_shockwave_red
-- 1-8 type life x y velocity projectile_clash_type f
-- enemy_interact_function		hitbox hit_guard_type hit_damage hit_damage_correction_factor
--                              hit_heat_gain hit_wallbreak_damage hurt_heat_gain
--                              blocked_heat_gain block_heat_gain block_risk_gauge_gain FD_block_heat_drain
--                              stand_hurt_animation stand_block_animation
--                              crouch_hurt_animation crouch_block_animation
--                              air_hurt_animation air_block_animation
--                              OTG_hurt_animation wallstick_hurt_animation
--                              projectile_active projectile_counter_ver_function
--                              block_SFX counter_SFX hit_SFX_whiff_SFX
--                              hit_VFX_insert_function
--                              hurt_block_VFX_insert_function
-- animation                    projectile_animation camera_x_shake_anim camera_y_shake_anim camera_enclosing_anim enclose_position_offset
-- update/update_sub_frame/draw
-- uncommon
-- projectile_init_fix
function insert_projectile_game_scene_char_common_RC_shockwave_red(hit_side_obj_char,hurt_side_obj_char)
    local obj_projectile = {0,0,0,1,1,1,0,0}
    obj_projectile["sx"] = 1 -- 逻辑朝向(与绘制缓存 [5] 分离, 下面会按角色朝向覆盖)
    obj_projectile["sy"] = 1 -- 逻辑 y 缩放(与绘制缓存 [6] 分离)
    local obj_camera = obj_stage_game_scene_camera
    local image_sprite_sheet = image_sprite_sheet_projectile_game_scene_RC_shockwave
    local shockwave_color = {1.00,0.28,0.22}
    local hit_side = hit_side_obj_char["player_side"]
    local hit_side_move_SFX_table = common_game_scene_get_SFX_move(hit_side)
    -- clear_projectile_RC_table
    hit_side_obj_char["projectile_burst_RC_table"] = {}
    -- common
    obj_projectile["type"] = "projectile"
    obj_projectile["life"] = 30
    obj_projectile["x"] = hit_side_obj_char["x"]
    obj_projectile["y"] = hit_side_obj_char["y"]
    obj_projectile["velocity"] = {hit_side_obj_char["velocity"][1],hit_side_obj_char["velocity"][2]}
    obj_projectile["projectile_clash_type"] = 0 -- -1: 只要接触双方同时必然消失 0: 不与其他飞道交互 1-3：飞行道具等级
    obj_projectile["f"] = -1
    -- enemy_interact_function
    obj_projectile["hitbox_table"] = {{0,0,1000,800},{0,0,800,1000}}
    obj_projectile["hit_guard_type"] = "all"
    obj_projectile["hit_damage"] = 0
    obj_projectile["hit_damage_correction_factor"] = 1
    obj_projectile["hit_heat_gain"] = 0
    obj_projectile["hit_wallbreak_damage"] = 0
    obj_projectile["hurt_heat_gain"] = 0
    obj_projectile["blocked_heat_gain"] = 0
    obj_projectile["block_heat_gain"] = 0
    obj_projectile["block_risk_gauge_gain"] = 0
    obj_projectile["FD_block_heat_drain"] = 0
    obj_projectile["stand_hurt_animation"] = load_game_scene_anim_char_RC_red_projectile_ground_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.00,-7.5,1.0,1.00,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -5,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-290) end
    )
    obj_projectile["stand_block_animation"] = load_game_scene_anim_char_RC_red_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"4_stand_block_high","stand","5_stand_idle",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,function() end
    )
    obj_projectile["crouch_hurt_animation"] = load_game_scene_anim_char_RC_red_projectile_ground_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.00,-7.5,1.0,1.00,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -5,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-290) end
    )
    obj_projectile["crouch_block_animation"] = load_game_scene_anim_char_RC_red_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"1_crouch_block","crouch","1_2_3_crouch",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,function() end
    )
    obj_projectile["air_hurt_animation"] = load_game_scene_anim_char_RC_red_projectile_ground_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.00,-7.5,1.0,1.00,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -5,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-290) end
    )
    obj_projectile["air_block_animation"] = load_game_scene_anim_char_RC_red_projectile_air_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"1_4_7_air_block","air","5_stand_idle",
        7.5,5,1.00,-7.5,2.5,1.00,
        nil,nil,nil,nil,function() end
    )
    obj_projectile["OTG_hurt_animation"] = load_game_scene_anim_char_RC_red_projectile_ground_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.00,-5,2.5,1.00,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -5,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["wallstick_hurt_animation"] = load_game_scene_anim_char_RC_red_projectile_ground_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.00,-15,1.0,1.00,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -5,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["projectile_active"] = true
    obj_projectile["projectile_counter_ver_function"] = function() end
    obj_projectile["hit_VFX_insert_function"] = insert_VFX_game_scene_char_blast_special_projectile
    obj_projectile["hurt_block_VFX_insert_function"] = insert_VFX_game_scene_char_block_RC_red
    obj_projectile["hit_SFX"] = hit_side_move_SFX_table["red_RC_hit"]
    obj_projectile["hit_block_SFX"] = hit_side_move_SFX_table["red_RC_block"]
    obj_projectile["hit_counter_SFX"] = hit_side_move_SFX_table["red_RC_counter"]
    obj_projectile["hit_whiff_SFX"] = hit_side_move_SFX_table["red_RC_whiff"]
    obj_projectile["enemy_interact_function"] = function()
        -- if_hit
        if collision_uncondicational_hit_confirm_test(obj_projectile,hurt_side_obj_char)
        and obj_projectile["projectile_active"] and (not hurt_side_obj_char["strike_inv"]) then
            -- projectile_active
            obj_projectile["projectile_active"] = false
            -- block_test
            local block_bool = common_game_scene_test_block(obj_projectile,hurt_side_obj_char)
            -- risk_gauge
            if hurt_side_obj_char["risk_gauge"][1] >= hurt_side_obj_char["risk_gauge"][2] and (not block_bool) then
                hurt_side_obj_char["hurt_state"] = "counter"
            end
            -- insert_projectile_VFX_SFX_counter_apply
            if hurt_side_obj_char["hurt_state"] == "counter" then -- idle_unblock_punish_counter_GP_parry
                obj_projectile["projectile_counter_ver_function"]()
                obj_projectile["hit_VFX_insert_function"](hit_side_obj_char,hurt_side_obj_char)
                play_obj_audio(obj_projectile["hit_counter_SFX"])
                stop_obj_audio(obj_projectile["hit_whiff_SFX"])
            elseif not block_bool then
                obj_projectile["hit_VFX_insert_function"](hit_side_obj_char,hurt_side_obj_char)
                play_obj_audio(obj_projectile["hit_SFX"])
                stop_obj_audio(obj_projectile["hit_whiff_SFX"])
            else
                play_obj_audio(obj_projectile["hit_block_SFX"])
                stop_obj_audio(obj_projectile["hit_whiff_SFX"])
            end
            -- common_hurt_function
            common_game_scene_projectile_RC_red_yellow_hurt_function(
                hit_side_obj_char,hurt_side_obj_char,obj_projectile
            )
        end
    end
    -- animation
        -- projectile_animation
    obj_projectile["projectile_animation"] = load_game_scene_anim_projectile_RC_main(obj_projectile)
    init_character_anim_without(
        obj_projectile,obj_projectile["projectile_animation"]
    )
        -- camera_animation
    obj_projectile["camera_x_shake_anim"] = nil
    obj_projectile["camera_y_shake_anim"] = nil
    obj_projectile["camera_enclosing_anim"] = nil
    obj_projectile["enclose_position_offset"] = {0,0,0}
    -- update
    obj_projectile["update"] = function()
        -- 朝向跟随释放方(参与 hitbox 换算, 必须在仿真里更新, 不能只在 draw 里写)
        obj_projectile["sx"] = hit_side_obj_char["sx"]
        if hit_side_obj_char["height"] == "air" then
            obj_projectile["y_offset"] = 150
        else
            obj_projectile["y_offset"] = 280
        end
        obj_projectile["x"] = hit_side_obj_char["x"]
        obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
        character_animator(
            obj_projectile,obj_projectile["projectile_animation"]
        )
        obj_projectile["life"] = obj_projectile["life"] - 1
    end
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = function()
        -- 朝向跟随释放方(参与 hitbox 换算, 必须在仿真里更新, 不能只在 draw 里写)
        obj_projectile["sx"] = hit_side_obj_char["sx"]
        obj_projectile["x"] = hit_side_obj_char["x"]
        obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
    end
    -- draw
    obj_projectile["draw"] = function()
        obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
        obj_projectile[6] = obj_projectile["sy"]
        obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char["sx"]*600
        obj_projectile[2] = obj_projectile["y"] - 600
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
        )
        love.graphics.setColor(shockwave_color[1],shockwave_color[2],shockwave_color[3],0.5)
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setColor(1,1,1,1)
    end
    -- uncommon_nil
    -- projectile_init_fix
    if hit_side_obj_char["height"] == "air" then
        obj_projectile["y_offset"] = 150
    else
        obj_projectile["y_offset"] = 280
    end
    obj_projectile["x"] = hit_side_obj_char["x"]
    obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
    obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char["sx"]*600
    obj_projectile[2] = obj_projectile["y"] - 600
    obj_projectile["sx"] = hit_side_obj_char["sx"]
    -- insert_projectile
    table.insert(hit_side_obj_char["projectile_burst_RC_table"],obj_projectile)
end
function load_game_scene_anim_char_RC_red_projectile_ground_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,fix_direction,velocity_center,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 12
    res["block_type"] = "normal"
    res[0] = function()
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            false,"character"
        )
        common_game_scene_projectile_apply_damage(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"block",hurt_side_FD_block
        )
        -- enemy_friend_interaction
        hurt_side_obj_char["wallhurt_wallstick_on_side"] = 0
        hurt_side_obj_char["wallhurt_wallstickable"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreak_adv"] = false
        hurt_side_obj_char["strike_inv"] = false
        hurt_side_obj_char["strike_inv_countdown"] = 0
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = res["anim_length"] + 5
        hurt_side_obj_char["projectile_inv"] = false
        hurt_side_obj_char["projectile_inv_countdown"] = 0
        -- frame_data
        hurt_side_obj_char["startup_frame"] = 0
        hurt_side_obj_char["active_frame"] = 0
        hurt_side_obj_char["recovery_frame"] = 0
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
        -- game_speed
        common_game_scene_game_speed_load_application(
            hurt_side_obj_char,{1,2,1,39,45 - 27,0}
        )
        -- collide
        hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][0])
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][0])
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = common_table_deepcopy(hurt_side_anchor_data[sprite_sheet])
        -- insert_VFX
        insert_VFX_game_scene_stage_smoke_horizontal_shot(
            hurt_side_obj_char,hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][1],
            hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][2],0.5,-1,1,0
        )
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[3] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 3
    end
    res[6] = function()
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
        -- draw_correction
        hurt_side_obj_char[8] = 2
    end
    res[9] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 1
    end
    res[10] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 0
    end
    res[12] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_RC_red_projectile_air_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,fix_direction,velocity_center,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
        if collision_test_char_on_ground(hurt_side_obj_char) then
            -- state
            hurt_side_obj_char["y"] = 0
            hurt_side_obj_char["f"] = 13
            hurt_side_obj_char["height"] = "stand"
            -- state_number
            hurt_side_obj_char["friction"] = 7
            hurt_side_obj_char["gravity"] = 2.5
            -- enemy_friend_interaction
            hurt_side_obj_char["throw_inv"] = true
            hurt_side_obj_char["throw_inv_countdown"] = res["anim_length"] + 5 - 13
            -- collide
            hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][6])
            hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][6])
            hurt_side_obj_char["collision_ground_height_offset"] = 0
            -- draw_correction
            hurt_side_obj_char[8] = 6
            -- insert_VFX
            insert_VFX_game_scene_stage_smoke_land_blow(
                hurt_side_obj_char,hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][1],
                hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][2],0.5,1,1,0
            )
        end
    end
    res["prop_f"] = "f"
    res["anim_length"] = 32
    res["block_type"] = "normal"
    res[0] = function()
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            false,"character"
        )
        common_game_scene_projectile_apply_damage(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"block",hurt_side_FD_block
        )
        -- enemy_friend_interaction
        hurt_side_obj_char["wallhurt_wallstick_on_side"] = 0
        hurt_side_obj_char["wallhurt_wallstickable"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreak_adv"] = false
        hurt_side_obj_char["strike_inv"] = false
        hurt_side_obj_char["strike_inv_countdown"] = 0
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
        hurt_side_obj_char["projectile_inv"] = false
        hurt_side_obj_char["projectile_inv_countdown"] = 0
        -- frame_data
        hurt_side_obj_char["startup_frame"] = 0
        hurt_side_obj_char["active_frame"] = 0
        hurt_side_obj_char["recovery_frame"] = 0
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
        -- game_speed
        common_game_scene_game_speed_load_application(
            hurt_side_obj_char,{1,2,1,39,45 - 27,0}
        )
        -- collide
        hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][0])
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][0])
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = common_table_deepcopy(hurt_side_anchor_data[sprite_sheet])
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[3] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 4
        -- update
        update_before_land()
    end
    res[6] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 3
        -- update
        update_before_land()
    end
    res[9] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 2
        -- update
        update_before_land()
    end
    res[12] = function()
        -- state
        hurt_side_obj_char["f"] = 3
        -- draw_correction
        hurt_side_obj_char[8] = 4
        -- update
        update_before_land()
    end
    res[13] = function()
        -- land_animation_start
    end
    res[16] = function()
        -- collide
        hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][6])
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][6])
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 6
    end
    res[22] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][7])
        -- draw_correction
        hurt_side_obj_char[8] = 7
    end
    res[26] = function()
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
    end
    res[28] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][8])
        -- draw_correction
        hurt_side_obj_char[8] = 8
    end
    res[32] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_RC_red_projectile_ground_air_and_OTG_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,fix_direction,velocity_center,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
    end
    res["prop_f"] = "f"
    res["anim_length"] = 34
    for i = 0,33 do
        res[i] = function()
            update_before_land()
        end
    end
    res[0] = function()
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "unblock" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            false,"character"
        )
        common_game_scene_projectile_apply_damage(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"hurt",false
        )
        -- enemy_friend_interaction
        hurt_side_obj_char["wallhurt_wallstick_on_side"] = 0
        hurt_side_obj_char["wallhurt_wallstickable"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreak_adv"] = false
        hurt_side_obj_char["self_wallbounce_hurt_animation"] = self_wallbounce_hurt_animation
        hurt_side_obj_char["self_groundbounce_hurt_animation"] = self_groundbounce_hurt_animation
        hurt_side_obj_char["self_knockdown_animation"] = self_knockdown_animation
        hurt_side_obj_char["self_knockdown_recovery_animation"] = self_knockdown_recovery_animation
        hurt_side_obj_char["strike_inv"] = false
        hurt_side_obj_char["strike_inv_countdown"] = 0
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
        hurt_side_obj_char["projectile_inv"] = false
        hurt_side_obj_char["projectile_inv_countdown"] = 0
        -- frame_data
        hurt_side_obj_char["startup_frame"] = 0
        hurt_side_obj_char["active_frame"] = 0
        hurt_side_obj_char["recovery_frame"] = 0
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
        -- game_speed
        common_game_scene_game_speed_load_application(
            hurt_side_obj_char,{1,2,1,39,45 - 27,0}
        )
        -- collide
        hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][0])
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][1])
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        common_game_scene_hurt_animation_oscillator_obj_8(hurt_side_obj_char,0,1)
        hurt_side_obj_char["anchor_pos"] = common_table_deepcopy(hurt_side_anchor_data[sprite_sheet])
        -- update
        update_before_land()
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[1] = function()
        -- state
        hurt_side_obj_char["state_cache"] = state_cache
        -- update
        update_before_land()
    end
    res[3] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 1
        -- update
        update_before_land()
    end
    res[6] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 2
        -- update
        update_before_land()
    end
    res[9] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][3])
        -- draw_correction
        hurt_side_obj_char[8] = 3
        -- update
        update_before_land()
    end
    res[12] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 4
        -- update
        update_before_land()
    end
    res[15] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][5])
        -- draw_correction
        hurt_side_obj_char[8] = 5
        -- update
        update_before_land()
    end
    res[18] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 6
        -- update
        update_before_land()
    end
    res[21] = function()
        -- state
        if hurt_side_obj_char["velocity"][2] <= math.abs(hurt_side_obj_char["velocity"][1])*2 then
            -- collide
            hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][7])
            -- draw_correction
            hurt_side_obj_char[8] = 7
        else
            -- state
            hurt_side_obj_char["f"] = 15
            -- draw_correction
            hurt_side_obj_char[8] = 5
        end
        -- update
        update_before_land()
    end
    res[24] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][8])
        -- draw_correction
        hurt_side_obj_char[8] = 8
        -- update
        update_before_land()
    end
    res[27] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][9])
        -- draw_correction
        hurt_side_obj_char[8] = 9
        -- update
        update_before_land()
    end
    res[30] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 10
        -- update
        update_before_land()
    end
    res[33] = function()
        -- state
        hurt_side_obj_char["f"] = 27
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][9])
        -- draw_correction
        hurt_side_obj_char[8] = 9
        -- update
        update_before_land()
    end
    res[34] = function()
        -- animation_end
    end
    return res
end
-- insert_projectile_game_scene_char_common_RC_shockwave_blue
-- 1-8 type life x y velocity projectile_clash_type f
-- enemy_interact_function		hitbox projectile_active
-- animation                    projectile_animation
-- update/update_sub_frame/draw
-- uncommon
-- projectile_init_fix
function insert_projectile_game_scene_char_common_RC_shockwave_blue(hit_side_obj_char,hurt_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_projectile = {0,0,0,1,1,1,0,0}
    obj_projectile["sx"] = 1 -- 逻辑朝向(与绘制缓存 [5] 分离, 下面会按角色朝向覆盖)
    obj_projectile["sy"] = 1 -- 逻辑 y 缩放(与绘制缓存 [6] 分离)
    local obj_camera = obj_stage_game_scene_camera
    local image_sprite_sheet = image_sprite_sheet_projectile_game_scene_RC_shockwave
    local shockwave_color = {0.35,0.65,1.00}
    -- clear_projectile_RC_table
    hit_side_obj_char["projectile_burst_RC_table"] = {}
    -- common
    obj_projectile["type"] = "projectile"
    obj_projectile["life"] = 30
    obj_projectile["x"] = hit_side_obj_char["x"]
    obj_projectile["y"] = hit_side_obj_char["y"]
    obj_projectile["velocity"] = {hit_side_obj_char["velocity"][1],hit_side_obj_char["velocity"][2]}
    obj_projectile["projectile_clash_type"] = 0 -- -1: 只要接触双方同时必然消失 0: 不与其他飞道交互 1-3：飞行道具等级
    obj_projectile["f"] = -1
    -- enemy_interact_function
    obj_projectile["hitbox_table"] = {{0,0,1000,800},{0,0,800,1000}}
    obj_projectile["projectile_active"] = true
    obj_projectile["enemy_interact_function"] = function()
        -- if_hit
        if collision_uncondicational_hit_confirm_test(obj_projectile,hurt_side_obj_char)
        and obj_projectile["projectile_active"] then
            -- physics_lock
            hurt_side_obj_char["physics_lock"] = false
            -- projectile_hit_active
            obj_projectile["projectile_active"] = false
            -- common_hurt_function
            common_game_scene_projectile_RC_blue_purple_hurt_function(
                hit_side_obj_char,hurt_side_obj_char,{1,2,1,59,45 - 27,nil}
            )
        end
    end
    -- animation
        -- projectile_animation
    obj_projectile["projectile_animation"] = load_game_scene_anim_projectile_RC_main(obj_projectile)
    init_character_anim_without(
        obj_projectile,obj_projectile["projectile_animation"]
    )
    -- update
    obj_projectile["update"] = function()
        -- 朝向跟随释放方(参与 hitbox 换算, 必须在仿真里更新, 不能只在 draw 里写)
        obj_projectile["sx"] = hit_side_obj_char["sx"]
        if hit_side_obj_char["height"] == "air" then
            obj_projectile["y_offset"] = 150
        else
            obj_projectile["y_offset"] = 280
        end
        obj_projectile["x"] = hit_side_obj_char["x"]
        obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
        character_animator(
            obj_projectile,obj_projectile["projectile_animation"]
        )
        obj_projectile["life"] = obj_projectile["life"] - 1
    end
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = function()
        -- 朝向跟随释放方(参与 hitbox 换算, 必须在仿真里更新, 不能只在 draw 里写)
        obj_projectile["sx"] = hit_side_obj_char["sx"]
        obj_projectile["x"] = hit_side_obj_char["x"]
        obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
    end
    -- draw
    obj_projectile["draw"] = function()
        obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
        obj_projectile[6] = obj_projectile["sy"]
        obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char["sx"]*600
        obj_projectile[2] = obj_projectile["y"] - 600
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
        )
        love.graphics.setColor(shockwave_color[1],shockwave_color[2],shockwave_color[3],0.5)
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setColor(1,1,1,1)
    end
    -- uncommon
    -- projectile_init_fix
    if hit_side_obj_char["height"] == "air" then
        obj_projectile["y_offset"] = 150
    else
        obj_projectile["y_offset"] = 280
    end
    obj_projectile["x"] = hit_side_obj_char["x"]
    obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
    obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char["sx"]*600
    obj_projectile[2] = obj_projectile["y"] - 600
    obj_projectile["sx"] = hit_side_obj_char["sx"]
    -- insert_projectile
    table.insert(hit_side_obj_char["projectile_burst_RC_table"],obj_projectile)
end
-- insert_projectile_game_scene_char_common_RC_shockwave_purple
-- 1-8 type life x y velocity projectile_clash_type f
-- enemy_interact_function		hitbox projectile_active
-- animation                    projectile_animation camera_animation
-- update/update_sub_frame/draw
-- uncommon
-- projectile_init_fix
function insert_projectile_game_scene_char_common_RC_shockwave_purple(hit_side_obj_char,hurt_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_projectile = {0,0,0,1,1,1,0,0}
    obj_projectile["sx"] = 1 -- 逻辑朝向(与绘制缓存 [5] 分离, 下面会按角色朝向覆盖)
    obj_projectile["sy"] = 1 -- 逻辑 y 缩放(与绘制缓存 [6] 分离)
    local obj_camera = obj_stage_game_scene_camera
    local image_sprite_sheet = image_sprite_sheet_projectile_game_scene_RC_shockwave
    local shockwave_color = {0.78,0.40,1.00}
    -- clear_projectile_RC_table
    hit_side_obj_char["projectile_burst_RC_table"] = {}
    -- common
    obj_projectile["type"] = "projectile"
    obj_projectile["life"] = 30
    obj_projectile["x"] = hit_side_obj_char["x"]
    obj_projectile["y"] = hit_side_obj_char["y"]
    obj_projectile["velocity"] = {hit_side_obj_char["velocity"][1],hit_side_obj_char["velocity"][2]}
    obj_projectile["projectile_clash_type"] = 0 -- -1: 只要接触双方同时必然消失 0: 不与其他飞道交互 1-3：飞行道具等级
    obj_projectile["f"] = -1
    -- enemy_interact_function
    obj_projectile["hitbox_table"] = {{0,0,1000,800},{0,0,800,1000}}
    obj_projectile["projectile_active"] = true
    obj_projectile["enemy_interact_function"] = function()
        -- if_hit
        if collision_uncondicational_hit_confirm_test(obj_projectile,hurt_side_obj_char)
        and obj_projectile["projectile_active"] then
            -- physics_lock
            hurt_side_obj_char["physics_lock"] = false
            -- projectile_hit_active
            obj_projectile["projectile_active"] = false
            -- common_hurt_function
            common_game_scene_projectile_RC_blue_purple_hurt_function(
                hit_side_obj_char,hurt_side_obj_char,{1,2,1,19,45 - 27,nil}
            )
        end
    end
    -- animation
        -- projectile_animation
    obj_projectile["projectile_animation"] = load_game_scene_anim_projectile_RC_main(obj_projectile)
    init_character_anim_without(
        obj_projectile,obj_projectile["projectile_animation"]
    )
    -- update
    obj_projectile["update"] = function()
        -- 朝向跟随释放方(参与 hitbox 换算, 必须在仿真里更新, 不能只在 draw 里写)
        obj_projectile["sx"] = hit_side_obj_char["sx"]
        if hit_side_obj_char["height"] == "air" then
            obj_projectile["y_offset"] = 150
        else
            obj_projectile["y_offset"] = 280
        end
        obj_projectile["x"] = hit_side_obj_char["x"]
        obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
        character_animator(
            obj_projectile,obj_projectile["projectile_animation"]
        )
        obj_projectile["life"] = obj_projectile["life"] - 1
    end
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = function()
        -- 朝向跟随释放方(参与 hitbox 换算, 必须在仿真里更新, 不能只在 draw 里写)
        obj_projectile["sx"] = hit_side_obj_char["sx"]
        obj_projectile["x"] = hit_side_obj_char["x"]
        obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
    end
    -- draw
    obj_projectile["draw"] = function()
        obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
        obj_projectile[6] = obj_projectile["sy"]
        obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char["sx"]*600
        obj_projectile[2] = obj_projectile["y"] - 600
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
        )
        love.graphics.setColor(shockwave_color[1],shockwave_color[2],shockwave_color[3],0.5)
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setColor(1,1,1,1)
    end
    -- uncommon
    -- projectile_init_fix
    if hit_side_obj_char["height"] == "air" then
        obj_projectile["y_offset"] = 150
    else
        obj_projectile["y_offset"] = 280
    end
    obj_projectile["x"] = hit_side_obj_char["x"]
    obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
    obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char["sx"]*600
    obj_projectile[2] = obj_projectile["y"] - 600
    obj_projectile["sx"] = hit_side_obj_char["sx"]
    -- insert_projectile
    table.insert(hit_side_obj_char["projectile_burst_RC_table"],obj_projectile)
end
-- insert_projectile_game_scene_char_common_RC_shockwave_yellow
-- 1-8 type life x y velocity projectile_clash_type f
-- enemy_interact_function		hitbox hit_guard_type hit_damage hit_damage_correction_factor
--                              hit_heat_gain hit_wallbreak_damage hurt_heat_gain
--                              blocked_heat_gain block_heat_gain block_risk_gauge_gain FD_block_heat_drain
--                              stand_hurt_animation stand_block_animation
--                              crouch_hurt_animation crouch_block_animation
--                              air_hurt_animation air_block_animation
--                              OTG_hurt_animation wallstick_hurt_animation
--                              projectile_active projectile_counter_ver_function
--                              block_SFX counter_SFX hit_SFX_whiff_SFX
--                              hit_VFX_insert_function hit_SFX
--                              hurt_block_VFX_insert_function,hurt_block_SFX
-- animation                    projectile_animation camera_x_shake_anim camera_y_shake_anim camera_enclosing_anim enclose_position_offset
-- update/update_sub_frame/draw
-- uncommon
-- projectile_init_fix
function insert_projectile_game_scene_char_common_RC_shockwave_yellow(hit_side_obj_char,hurt_side_obj_char)
    local obj_projectile = {0,0,0,1,1,1,0,0}
    obj_projectile["sx"] = 1 -- 逻辑朝向(与绘制缓存 [5] 分离, 下面会按角色朝向覆盖)
    obj_projectile["sy"] = 1 -- 逻辑 y 缩放(与绘制缓存 [6] 分离)
    local obj_camera = obj_stage_game_scene_camera
    local image_sprite_sheet = image_sprite_sheet_projectile_game_scene_RC_shockwave
    local shockwave_color = {1.00,0.88,0.30}
    local hit_side = hit_side_obj_char["player_side"]
    local hit_side_move_SFX_table = common_game_scene_get_SFX_move(hit_side)
    -- clear_projectile_RC_table
    hit_side_obj_char["projectile_burst_RC_table"] = {}
    -- common
    obj_projectile["type"] = "projectile"
    obj_projectile["life"] = 30
    obj_projectile["x"] = hit_side_obj_char["x"]
    obj_projectile["y"] = hit_side_obj_char["y"]
    obj_projectile["velocity"] = {hit_side_obj_char["velocity"][1],hit_side_obj_char["velocity"][2]}
    obj_projectile["projectile_clash_type"] = 0 -- -1: 只要接触双方同时必然消失 0: 不与其他飞道交互 1-3：飞行道具等级
    obj_projectile["f"] = -1
    -- enemy_interact_function
    obj_projectile["hitbox_table"] = {{0,0,1000,800},{0,0,800,1000}}
    obj_projectile["hit_guard_type"] = "all"
    obj_projectile["hit_damage"] = 0
    obj_projectile["hit_damage_correction_factor"] = 1
    obj_projectile["hit_heat_gain"] = 0
    obj_projectile["hit_wallbreak_damage"] = 0
    obj_projectile["hurt_heat_gain"] = 0
    obj_projectile["blocked_heat_gain"] = 0
    obj_projectile["block_heat_gain"] = 0
    obj_projectile["block_risk_gauge_gain"] = 0
    obj_projectile["FD_block_heat_drain"] = 0
    obj_projectile["stand_hurt_animation"] = load_game_scene_anim_char_RC_yellow_projectile_ground_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"0_general_hurt_launched_high","air","knockdown_recovery",
        30,5,1.00,-2.5,0.5,1.00,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["stand_block_animation"] = load_game_scene_anim_char_RC_yellow_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"4_stand_block_high","stand","5_stand_idle",
        42.5,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,function() end
    )
    obj_projectile["crouch_hurt_animation"] = load_game_scene_anim_char_RC_yellow_projectile_ground_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"0_general_hurt_launched_high","air","knockdown_recovery",
        30,5,1.00,-2.5,0.5,1.00,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["crouch_block_animation"] = load_game_scene_anim_char_RC_yellow_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"1_crouch_block","crouch","1_2_3_crouch",
        42.5,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,function() end
    )
    obj_projectile["air_hurt_animation"] = load_game_scene_anim_char_RC_yellow_projectile_ground_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"0_general_hurt_launched_high","air","knockdown_recovery",
        30,5,1.00,-2.5,1.0,1.00,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["air_block_animation"] = load_game_scene_anim_char_RC_yellow_projectile_air_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"1_4_7_air_block","air","5_stand_idle",
        7.5,5,1.00,-7.5,2.5,1.00,
        nil,nil,nil,nil,function() end
    )
    obj_projectile["OTG_hurt_animation"] = load_game_scene_anim_char_RC_yellow_projectile_ground_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"0_general_hurt_launched_high","air","knockdown_recovery",
        30,5,1.00,-2.5,1.0,1.00,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["wallstick_hurt_animation"] = load_game_scene_anim_char_RC_yellow_projectile_ground_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"0_general_hurt_launched_high","air","knockdown_recovery",
        30,5,1.00,-2.5,1.0,1.00,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["projectile_active"] = true
    obj_projectile["projectile_counter_ver_function"] = function() end
    obj_projectile["hit_VFX_insert_function"] = function() end
    obj_projectile["hurt_block_VFX_insert_function"] = insert_VFX_game_scene_char_block_RC_yellow
    obj_projectile["hit_SFX"] = hit_side_move_SFX_table["yellow_RC_hit"]
    obj_projectile["hit_block_SFX"] = hit_side_move_SFX_table["yellow_RC_block"]
    obj_projectile["hit_counter_SFX"] = hit_side_move_SFX_table["yellow_RC_counter"]
    obj_projectile["hit_whiff_SFX"] = hit_side_move_SFX_table["yellow_RC_whiff"]
    obj_projectile["enemy_interact_function"] = function()
        -- if_hit
        if collision_uncondicational_hit_confirm_test(obj_projectile,hurt_side_obj_char)
        and obj_projectile["projectile_active"] and (not hurt_side_obj_char["strike_inv"]) then
            -- projectile_active
            obj_projectile["projectile_active"] = false
            -- block_test
            local block_bool = common_game_scene_test_block(obj_projectile,hurt_side_obj_char)
            -- risk_gauge
            if hurt_side_obj_char["risk_gauge"][1] >= hurt_side_obj_char["risk_gauge"][2] and (not block_bool) then
                hurt_side_obj_char["hurt_state"] = "counter"
            end
            -- insert_projectile_VFX_SFX_counter_apply
            if hurt_side_obj_char["hurt_state"] == "counter" then -- idle_unblock_punish_counter_GP_parry
                obj_projectile["projectile_counter_ver_function"]()
                obj_projectile["hit_VFX_insert_function"](hit_side_obj_char,hurt_side_obj_char)
                play_obj_audio(obj_projectile["hit_counter_SFX"])
                stop_obj_audio(obj_projectile["hit_whiff_SFX"])
            elseif not block_bool then
                obj_projectile["hit_VFX_insert_function"](hit_side_obj_char,hurt_side_obj_char)
                play_obj_audio(obj_projectile["hit_SFX"])
                stop_obj_audio(obj_projectile["hit_whiff_SFX"])
            else
                play_obj_audio(obj_projectile["hit_block_SFX"])
                stop_obj_audio(obj_projectile["hit_whiff_SFX"])
            end
            -- common_hurt_function
            common_game_scene_projectile_RC_red_yellow_hurt_function(
                hit_side_obj_char,hurt_side_obj_char,obj_projectile
            )
        end
    end
    -- animation
        -- projectile_animation
    obj_projectile["projectile_animation"] = load_game_scene_anim_projectile_RC_main(obj_projectile)
    init_character_anim_without(
        obj_projectile,obj_projectile["projectile_animation"]
    )
        -- camera_animation
    obj_projectile["camera_x_shake_anim"] = nil
    obj_projectile["camera_y_shake_anim"] = nil
    obj_projectile["camera_enclosing_anim"] = nil
    obj_projectile["enclose_position_offset"] = {0,0,0}
    -- update
    obj_projectile["update"] = function()
        -- 朝向跟随释放方(参与 hitbox 换算, 必须在仿真里更新, 不能只在 draw 里写)
        obj_projectile["sx"] = hit_side_obj_char["sx"]
        if hit_side_obj_char["height"] == "air" then
            obj_projectile["y_offset"] = 150
        else
            obj_projectile["y_offset"] = 280
        end
        obj_projectile["x"] = hit_side_obj_char["x"]
        obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
        character_animator(
            obj_projectile,obj_projectile["projectile_animation"]
        )
        obj_projectile["life"] = obj_projectile["life"] - 1
    end
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = function()
        -- 朝向跟随释放方(参与 hitbox 换算, 必须在仿真里更新, 不能只在 draw 里写)
        obj_projectile["sx"] = hit_side_obj_char["sx"]
        obj_projectile["x"] = hit_side_obj_char["x"]
        obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
    end
    -- draw
    obj_projectile["draw"] = function()
        obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
        obj_projectile[6] = obj_projectile["sy"]
        obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char["sx"]*600
        obj_projectile[2] = obj_projectile["y"] - 600
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
        )
        love.graphics.setColor(shockwave_color[1],shockwave_color[2],shockwave_color[3],0.5)
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setColor(1,1,1,1)
    end
    -- uncommon_nil
    -- projectile_init_fix
    if hit_side_obj_char["height"] == "air" then
        obj_projectile["y_offset"] = 150
    else
        obj_projectile["y_offset"] = 280
    end
    obj_projectile["x"] = hit_side_obj_char["x"]
    obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
    obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char["sx"]*600
    obj_projectile[2] = obj_projectile["y"] - 600
    obj_projectile["sx"] = hit_side_obj_char["sx"]
    -- insert_projectile
    table.insert(hit_side_obj_char["projectile_burst_RC_table"],obj_projectile)
end
function load_game_scene_anim_char_RC_yellow_projectile_ground_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,fix_direction,velocity_center,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 17
    res["block_type"] = "normal"
    res[0] = function()
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            false,"character"
        )
        common_game_scene_projectile_apply_damage(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"block",hurt_side_FD_block
        )
        -- enemy_friend_interaction
        hurt_side_obj_char["wallhurt_wallstick_on_side"] = 0
        hurt_side_obj_char["wallhurt_wallstickable"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreak_adv"] = false
        hurt_side_obj_char["strike_inv"] = false
        hurt_side_obj_char["strike_inv_countdown"] = 0
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = res["anim_length"] + 5
        hurt_side_obj_char["projectile_inv"] = false
        hurt_side_obj_char["projectile_inv_countdown"] = 0
        -- frame_data
        hurt_side_obj_char["startup_frame"] = 0
        hurt_side_obj_char["active_frame"] = 0
        hurt_side_obj_char["recovery_frame"] = 0
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
        -- game_speed
        common_game_scene_game_speed_load_application(
            hurt_side_obj_char,{1,1,1,0,0,0}
        )
        -- collide
        hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][0])
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][0])
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = common_table_deepcopy(hurt_side_anchor_data[sprite_sheet])
        -- insert_VFX
        insert_VFX_game_scene_stage_smoke_horizontal_shot(
            hurt_side_obj_char,hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][1],
            hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][2],0.5,-1,1,0
        )
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[1] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 4
    end
    res[6] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 3
    end
    res[9] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 2
    end
    res[11] = function()
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
    end
    res[12] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 1
    end
    res[14] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 0
    end
    res[17] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_RC_yellow_projectile_air_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,fix_direction,velocity_center,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
        if collision_test_char_on_ground(hurt_side_obj_char) then
            -- state
            hurt_side_obj_char["y"] = 0
            hurt_side_obj_char["f"] = 13
            hurt_side_obj_char["height"] = "stand"
            -- state_number
            hurt_side_obj_char["friction"] = 7
            hurt_side_obj_char["gravity"] = 2.5
            -- enemy_friend_interaction
            hurt_side_obj_char["throw_inv"] = true
            hurt_side_obj_char["throw_inv_countdown"] = res["anim_length"] + 5 - 13
            -- collide
            hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][6])
            hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][6])
            hurt_side_obj_char["collision_ground_height_offset"] = 0
            -- draw_correction
            hurt_side_obj_char[8] = 6
            -- insert_VFX
            insert_VFX_game_scene_stage_smoke_land_blow(
                hurt_side_obj_char,hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][1],
                hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][2],0.5,1,1,0
            )
        end
    end
    res["prop_f"] = "f"
    res["anim_length"] = 32
    res["block_type"] = "normal"
    res[0] = function()
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            false,"character"
        )
        common_game_scene_projectile_apply_damage(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"block",hurt_side_FD_block
        )
        -- enemy_friend_interaction
        hurt_side_obj_char["wallhurt_wallstick_on_side"] = 0
        hurt_side_obj_char["wallhurt_wallstickable"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreak_adv"] = false
        hurt_side_obj_char["strike_inv"] = false
        hurt_side_obj_char["strike_inv_countdown"] = 0
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
        hurt_side_obj_char["projectile_inv"] = false
        hurt_side_obj_char["projectile_inv_countdown"] = 0
        -- frame_data
        hurt_side_obj_char["startup_frame"] = 0
        hurt_side_obj_char["active_frame"] = 0
        hurt_side_obj_char["recovery_frame"] = 0
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
        -- game_speed
        common_game_scene_game_speed_load_application(
            hurt_side_obj_char,{1,1,1,0,0,0}
        )
        -- collide
        hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][0])
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][0])
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = common_table_deepcopy(hurt_side_anchor_data[sprite_sheet])
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[3] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 4
        -- update
        update_before_land()
    end
    res[6] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 3
        -- update
        update_before_land()
    end
    res[9] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 2
        -- update
        update_before_land()
    end
    res[12] = function()
        -- state
        hurt_side_obj_char["f"] = 3
        -- draw_correction
        hurt_side_obj_char[8] = 4
        -- update
        update_before_land()
    end
    res[13] = function()
        -- land_animation_start
    end
    res[16] = function()
        -- collide
        hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][6])
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][6])
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 6
    end
    res[22] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][7])
        -- draw_correction
        hurt_side_obj_char[8] = 7
    end
    res[26] = function()
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
    end
    res[28] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][8])
        -- draw_correction
        hurt_side_obj_char[8] = 8
    end
    res[32] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_RC_yellow_projectile_ground_air_and_OTG_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,fix_direction,velocity_center,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
    end
    res["prop_f"] = "f"
    res["anim_length"] = 34
    for i = 0,33 do
        res[i] = function()
            update_before_land()
        end
    end
    res[0] = function()
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "unblock" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            false,"character"
        )
        common_game_scene_projectile_apply_damage(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"hurt",false
        )
        -- enemy_friend_interaction
        hurt_side_obj_char["wallhurt_wallstick_on_side"] = 0
        hurt_side_obj_char["wallhurt_wallstickable"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreak_adv"] = false
        hurt_side_obj_char["self_wallbounce_hurt_animation"] = self_wallbounce_hurt_animation
        hurt_side_obj_char["self_groundbounce_hurt_animation"] = self_groundbounce_hurt_animation
        hurt_side_obj_char["self_knockdown_animation"] = self_knockdown_animation
        hurt_side_obj_char["self_knockdown_recovery_animation"] = self_knockdown_recovery_animation
        hurt_side_obj_char["strike_inv"] = false
        hurt_side_obj_char["strike_inv_countdown"] = 0
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
        hurt_side_obj_char["projectile_inv"] = false
        hurt_side_obj_char["projectile_inv_countdown"] = 0
        -- frame_data
        hurt_side_obj_char["startup_frame"] = 0
        hurt_side_obj_char["active_frame"] = 0
        hurt_side_obj_char["recovery_frame"] = 0
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
        -- game_speed
        common_game_scene_game_speed_load_application(
            hurt_side_obj_char,{1,1,1,0,0,0}
        )
        -- collide
        hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][0])
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][1])
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        common_game_scene_hurt_animation_oscillator_obj_8(hurt_side_obj_char,0,1)
        hurt_side_obj_char["anchor_pos"] = common_table_deepcopy(hurt_side_anchor_data[sprite_sheet])
        -- update
        update_before_land()
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[1] = function()
        -- state
        hurt_side_obj_char["state_cache"] = state_cache
        -- update
        update_before_land()
    end
    res[3] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 1
        -- update
        update_before_land()
    end
    res[6] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 2
        -- update
        update_before_land()
    end
    res[9] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][3])
        -- draw_correction
        hurt_side_obj_char[8] = 3
        -- update
        update_before_land()
    end
    res[12] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 4
        -- update
        update_before_land()
    end
    res[15] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][5])
        -- draw_correction
        hurt_side_obj_char[8] = 5
        -- update
        update_before_land()
    end
    res[18] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 6
        -- update
        update_before_land()
    end
    res[21] = function()
        -- state
        if hurt_side_obj_char["velocity"][2] <= math.abs(hurt_side_obj_char["velocity"][1])*2 then
            -- collide
            hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][7])
            -- draw_correction
            hurt_side_obj_char[8] = 7
        else
            -- state
            hurt_side_obj_char["f"] = 15
            -- draw_correction
            hurt_side_obj_char[8] = 5
        end
        -- update
        update_before_land()
    end
    res[24] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][8])
        -- draw_correction
        hurt_side_obj_char[8] = 8
        -- update
        update_before_land()
    end
    res[27] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][9])
        -- draw_correction
        hurt_side_obj_char[8] = 9
        -- update
        update_before_land()
    end
    res[30] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 10
        -- update
        update_before_land()
    end
    res[33] = function()
        -- state
        hurt_side_obj_char["f"] = 27
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][9])
        -- draw_correction
        hurt_side_obj_char[8] = 9
        -- update
        update_before_land()
    end
    res[34] = function()
        -- animation_end
    end
    return res
end
-- burst shockwave 的帧时间轴:0..life-1 每帧推进一步,直接喂给 shader 的 time
-- (和 load_game_scene_anim_projectile_RC_main 同构,只是步长改成 1 帧、长度取自 config)
function load_game_scene_anim_projectile_burst_shockwave(obj_projectile)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 24
    for i = 0,24 - 1 do
        res[i + 1] = function()
            obj_projectile[8] = i
        end
    end
    res[2] = function()
        obj_projectile[8] = 1
        obj_projectile["hitbox_table"] = {{0,0,4000,4000}}
        obj_projectile["projectile_active"] = true
    end
    res[3] = function()
        obj_projectile[8] = 2
        obj_projectile["hitbox_table"] = {}
        obj_projectile["projectile_active"] = false
    end
    return res
end
-- insert_projectile_game_scene_char_common_burst_shockwave
-- 1-8 type life x y velocity projectile_clash_type f
-- enemy_interact_function		hitbox hit_guard_type hit_damage hit_damage_correction_factor
--                              hit_heat_gain hit_wallbreak_damage hurt_heat_gain
--                              blocked_heat_gain block_heat_gain block_risk_gauge_gain FD_block_heat_drain
--                              stand_hurt_animation stand_block_animation
--                              crouch_hurt_animation crouch_block_animation
--                              air_hurt_animation air_block_animation
--                              OTG_hurt_animation wallstick_hurt_animation
--                              projectile_active projectile_counter_ver_function
--                              block_SFX counter_SFX hit_SFX_whiff_SFX
--                              hit_VFX_insert_function hit_SFX
--                              hurt_block_VFX_insert_function,hurt_block_SFX
-- animation                    projectile_animation camera_x_shake_anim camera_y_shake_anim camera_enclosing_anim enclose_position_offset
-- update/update_sub_frame/draw
-- uncommon
-- projectile_init_fix
-- 与 RC_shockwave_yellow 只有两处不同:
--   1) 受击 / 格挡动画用 burst_shockwave_projectile_* 那一套;
--   2) 画面不画序列帧,由 shaders/burst_shockwave_projectile_3d.glsl 程序化生成,
--      数值见 BURST_SHOCKWAVE_PROJECTILE_CONFIG。
function insert_projectile_game_scene_char_common_burst_shockwave(hit_side_obj_char,hurt_side_obj_char)
    local obj_projectile = {0,0,0,1,1,1,0,0}
    obj_projectile["sx"] = 1 -- 逻辑朝向(与绘制缓存 [5] 分离, 下面会按角色朝向覆盖)
    obj_projectile["sy"] = 1 -- 逻辑 y 缩放(与绘制缓存 [6] 分离)
    local obj_camera = obj_stage_game_scene_camera
    local shader = shader_game_scene_burst_shockwave_projectile_3d
    local hit_side = hit_side_obj_char["player_side"]
    local hit_side_move_SFX_table = common_game_scene_get_SFX_move(hit_side)
    -- clear_projectile_RC_table
    hit_side_obj_char["projectile_burst_RC_table"] = {}
    -- common
    obj_projectile["type"] = "projectile"
    obj_projectile["life"] = 24
    obj_projectile["x"] = hit_side_obj_char["x"]
    obj_projectile["y"] = hit_side_obj_char["y"]
    obj_projectile["velocity"] = {hit_side_obj_char["velocity"][1],hit_side_obj_char["velocity"][2]}
    obj_projectile["projectile_clash_type"] = 0 -- -1: 只要接触双方同时必然消失 0: 不与其他飞道交互 1-3：飞行道具等级
    obj_projectile["f"] = -1
    obj_projectile[3] = hit_side_obj_char[3]
    -- enemy_interact_function
    obj_projectile["hitbox_table"] = {}
    obj_projectile["hit_guard_type"] = "all"
    obj_projectile["hit_damage"] = 0
    obj_projectile["hit_damage_correction_factor"] = 1
    obj_projectile["hit_heat_gain"] = 0
    obj_projectile["hit_wallbreak_damage"] = 0
    obj_projectile["hurt_heat_gain"] = 0
    obj_projectile["blocked_heat_gain"] = 0
    obj_projectile["block_heat_gain"] = 0
    obj_projectile["block_risk_gauge_gain"] = 0
    obj_projectile["FD_block_heat_drain"] = 0
    obj_projectile["stand_hurt_animation"] = load_game_scene_anim_char_burst_shockwave_projectile_ground_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"0_general_hurt_launched_high","air","knockdown_recovery",
        30,5,1.00,-27.5,2.5,1.00,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["stand_block_animation"] = load_game_scene_anim_char_burst_shockwave_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"4_stand_block_high","stand","5_stand_idle",
        42.5,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,function() end
    )
    obj_projectile["crouch_hurt_animation"] = load_game_scene_anim_char_burst_shockwave_projectile_ground_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"0_general_hurt_launched_high","air","knockdown_recovery",
        30,5,1.00,-27.5,2.5,1.00,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["crouch_block_animation"] = load_game_scene_anim_char_burst_shockwave_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"1_crouch_block","crouch","1_2_3_crouch",
        42.5,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,function() end
    )
    obj_projectile["air_hurt_animation"] = load_game_scene_anim_char_burst_shockwave_projectile_ground_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"0_general_hurt_launched_high","air","knockdown_recovery",
        30,5,1.00,-27.5,2.5,1.00,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["air_block_animation"] = load_game_scene_anim_char_burst_shockwave_projectile_air_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"1_4_7_air_block","air","5_stand_idle",
        7.5,5,1.00,-7.5,2.5,1.00,
        nil,nil,nil,nil,function() end
    )
    obj_projectile["OTG_hurt_animation"] = load_game_scene_anim_char_burst_shockwave_projectile_ground_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"0_general_hurt_launched_high","air","knockdown_recovery",
        30,5,1.00,-27.5,2.5,1.00,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["wallstick_hurt_animation"] = load_game_scene_anim_char_burst_shockwave_projectile_ground_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true,nil,"0_general_hurt_launched_high","air","knockdown_recovery",
        30,5,1.00,-27.5,2.5,1.00,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["projectile_active"] = false
    obj_projectile["projectile_counter_ver_function"] = function() end
    obj_projectile["hit_VFX_insert_function"] = function() end
    -- 目前没有 burst 专用的 block VFX,沿用 RC_yellow 的(同一套 block_ver1 通用特效)
    obj_projectile["hurt_block_VFX_insert_function"] = insert_VFX_game_scene_char_block_burst
    obj_projectile["enemy_interact_function"] = function()
        -- if_hit
        if collision_uncondicational_hit_confirm_test(obj_projectile,hurt_side_obj_char)
        and obj_projectile["projectile_active"] and (not hurt_side_obj_char["strike_inv"]) then
            -- projectile_active
            obj_projectile["projectile_active"] = false
            -- block_test
            local block_bool = common_game_scene_test_block(obj_projectile,hurt_side_obj_char)
            -- risk_gauge
            if hurt_side_obj_char["risk_gauge"][1] >= hurt_side_obj_char["risk_gauge"][2] and (not block_bool) then
                hurt_side_obj_char["hurt_state"] = "counter"
            end
            -- common_hurt_function
            common_game_scene_projectile_RC_red_yellow_hurt_function(
                hit_side_obj_char,hurt_side_obj_char,obj_projectile
            )
        end
    end
    -- animation
        -- projectile_animation
    obj_projectile["projectile_animation"] = load_game_scene_anim_projectile_burst_shockwave(obj_projectile)
    init_character_anim_without(
        obj_projectile,obj_projectile["projectile_animation"]
    )
        -- camera_animation
    obj_projectile["camera_x_shake_anim"] = nil
    obj_projectile["camera_y_shake_anim"] = nil
    obj_projectile["camera_enclosing_anim"] = nil
    obj_projectile["enclose_position_offset"] = {0,0,0}
    -- update
    obj_projectile["update"] = function()
        -- 朝向跟随释放方(参与 hitbox 换算, 必须在仿真里更新, 不能只在 draw 里写)
        obj_projectile["sx"] = hit_side_obj_char["sx"]
        if hit_side_obj_char["height"] == "air" then
            obj_projectile["y_offset"] = 150
        else
            obj_projectile["y_offset"] = 280
        end
        obj_projectile["x"] = hit_side_obj_char["x"]
        obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
        character_animator(
            obj_projectile,obj_projectile["projectile_animation"]
        )
        obj_projectile["life"] = obj_projectile["life"] - 1
    end
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = function()
        -- 朝向跟随释放方(参与 hitbox 换算, 必须在仿真里更新, 不能只在 draw 里写)
        obj_projectile["sx"] = hit_side_obj_char["sx"]
        obj_projectile["x"] = hit_side_obj_char["x"]
        obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
    end
    -- draw
    obj_projectile["draw"] = function()
        obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
        obj_projectile[6] = obj_projectile["sy"]
        -- [1][2] 直接放世界坐标:shader 自己按 center 求值,不需要序列帧的锚点偏移
        obj_projectile[1] = obj_projectile["x"]
        obj_projectile[2] = obj_projectile["y"]
        -- 画角色阴影时 projectile["draw"] 也会被调用一次(画进 DRAW_CHARACTER_CANVAS),
        -- 全屏 shader 会把那张 canvas 的 alpha 填满 -> 只在主画布(getCanvas() == nil)上画
        if love.graphics.getCanvas() == nil then
            draw_projectile_game_scene_burst_shockwave(
                shader,obj_projectile,obj_projectile[8],obj_projectile[4]
            )
        end
    end
    -- uncommon_nil
    -- projectile_init_fix
    if hit_side_obj_char["height"] == "air" then
        obj_projectile["y_offset"] = 150
    else
        obj_projectile["y_offset"] = 280
    end
    obj_projectile["x"] = hit_side_obj_char["x"]
    obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
    obj_projectile[1] = obj_projectile["x"]
    obj_projectile[2] = obj_projectile["y"]
    obj_projectile["sx"] = hit_side_obj_char["sx"]
    -- insert_projectile
    table.insert(hit_side_obj_char["projectile_burst_RC_table"],obj_projectile)
end
function load_game_scene_anim_char_burst_shockwave_projectile_ground_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,fix_direction,velocity_center,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 17
    res["block_type"] = "normal"
    res[0] = function()
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            false,"character"
        )
        common_game_scene_projectile_apply_damage(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"block",hurt_side_FD_block
        )
        -- enemy_friend_interaction
        hurt_side_obj_char["wallhurt_wallstick_on_side"] = 0
        hurt_side_obj_char["wallhurt_wallstickable"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreak_adv"] = false
        hurt_side_obj_char["strike_inv"] = false
        hurt_side_obj_char["strike_inv_countdown"] = 0
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = res["anim_length"] + 5
        hurt_side_obj_char["projectile_inv"] = false
        hurt_side_obj_char["projectile_inv_countdown"] = 0
        -- frame_data
        hurt_side_obj_char["startup_frame"] = 0
        hurt_side_obj_char["active_frame"] = 0
        hurt_side_obj_char["recovery_frame"] = 0
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
        -- game_speed
        common_game_scene_game_speed_load_application(
            hurt_side_obj_char,{1,1,1,0,0,0}
        )
        -- collide
        hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][0])
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][0])
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = common_table_deepcopy(hurt_side_anchor_data[sprite_sheet])
        -- insert_VFX
        insert_VFX_game_scene_stage_smoke_horizontal_shot(
            hurt_side_obj_char,hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][1],
            hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][2],0.5,-1,1,0
        )
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[1] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 4
    end
    res[6] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 3
    end
    res[9] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 2
    end
    res[11] = function()
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
    end
    res[12] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 1
    end
    res[14] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 0
    end
    res[17] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_burst_shockwave_projectile_air_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,fix_direction,velocity_center,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
        if collision_test_char_on_ground(hurt_side_obj_char) then
            -- state
            hurt_side_obj_char["y"] = 0
            hurt_side_obj_char["f"] = 13
            hurt_side_obj_char["height"] = "stand"
            -- state_number
            hurt_side_obj_char["friction"] = 7
            hurt_side_obj_char["gravity"] = 2.5
            -- enemy_friend_interaction
            hurt_side_obj_char["throw_inv"] = true
            hurt_side_obj_char["throw_inv_countdown"] = res["anim_length"] + 5 - 13
            -- collide
            hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][6])
            hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][6])
            hurt_side_obj_char["collision_ground_height_offset"] = 0
            -- draw_correction
            hurt_side_obj_char[8] = 6
            -- insert_VFX
            insert_VFX_game_scene_stage_smoke_land_blow(
                hurt_side_obj_char,hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][1],
                hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][2],0.5,1,1,0
            )
        end
    end
    res["prop_f"] = "f"
    res["anim_length"] = 32
    res["block_type"] = "normal"
    res[0] = function()
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            false,"character"
        )
        common_game_scene_projectile_apply_damage(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"block",hurt_side_FD_block
        )
        -- enemy_friend_interaction
        hurt_side_obj_char["wallhurt_wallstick_on_side"] = 0
        hurt_side_obj_char["wallhurt_wallstickable"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreak_adv"] = false
        hurt_side_obj_char["strike_inv"] = false
        hurt_side_obj_char["strike_inv_countdown"] = 0
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
        hurt_side_obj_char["projectile_inv"] = false
        hurt_side_obj_char["projectile_inv_countdown"] = 0
        -- frame_data
        hurt_side_obj_char["startup_frame"] = 0
        hurt_side_obj_char["active_frame"] = 0
        hurt_side_obj_char["recovery_frame"] = 0
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
        -- game_speed
        common_game_scene_game_speed_load_application(
            hurt_side_obj_char,{1,1,1,0,0,0}
        )
        -- collide
        hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][0])
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][0])
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = common_table_deepcopy(hurt_side_anchor_data[sprite_sheet])
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[3] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 4
        -- update
        update_before_land()
    end
    res[6] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 3
        -- update
        update_before_land()
    end
    res[9] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 2
        -- update
        update_before_land()
    end
    res[12] = function()
        -- state
        hurt_side_obj_char["f"] = 3
        -- draw_correction
        hurt_side_obj_char[8] = 4
        -- update
        update_before_land()
    end
    res[13] = function()
        -- land_animation_start
    end
    res[16] = function()
        -- collide
        hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][6])
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][6])
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 6
    end
    res[22] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][7])
        -- draw_correction
        hurt_side_obj_char[8] = 7
    end
    res[26] = function()
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
    end
    res[28] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][8])
        -- draw_correction
        hurt_side_obj_char[8] = 8
    end
    res[32] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_burst_shockwave_projectile_ground_air_and_OTG_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,fix_direction,velocity_center,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
    end
    res["prop_f"] = "f"
    res["anim_length"] = 34
    for i = 0,33 do
        res[i] = function()
            update_before_land()
        end
    end
    res[0] = function()
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "unblock" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            false,"character"
        )
        common_game_scene_projectile_apply_damage(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"hurt",false
        )
        -- enemy_friend_interaction
        hurt_side_obj_char["wallhurt_wallstick_on_side"] = 0
        hurt_side_obj_char["wallhurt_wallstickable"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = false
        hurt_side_obj_char["wallhurt_wallbreak_adv"] = false
        hurt_side_obj_char["self_wallbounce_hurt_animation"] = self_wallbounce_hurt_animation
        hurt_side_obj_char["self_groundbounce_hurt_animation"] = self_groundbounce_hurt_animation
        hurt_side_obj_char["self_knockdown_animation"] = self_knockdown_animation
        hurt_side_obj_char["self_knockdown_recovery_animation"] = self_knockdown_recovery_animation
        hurt_side_obj_char["strike_inv"] = false
        hurt_side_obj_char["strike_inv_countdown"] = 0
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
        hurt_side_obj_char["projectile_inv"] = false
        hurt_side_obj_char["projectile_inv_countdown"] = 0
        -- frame_data
        hurt_side_obj_char["startup_frame"] = 0
        hurt_side_obj_char["active_frame"] = 0
        hurt_side_obj_char["recovery_frame"] = 0
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
        -- game_speed
        common_game_scene_game_speed_load_application(
            hurt_side_obj_char,{1,1,1,0,0,0}
        )
        -- collide
        hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][0])
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][1])
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        common_game_scene_hurt_animation_oscillator_obj_8(hurt_side_obj_char,0,1)
        hurt_side_obj_char["anchor_pos"] = common_table_deepcopy(hurt_side_anchor_data[sprite_sheet])
        -- update
        update_before_land()
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[1] = function()
        -- state
        hurt_side_obj_char["state_cache"] = state_cache
        -- update
        update_before_land()
    end
    res[3] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 1
        -- update
        update_before_land()
    end
    res[6] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 2
        -- update
        update_before_land()
    end
    res[9] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][3])
        -- draw_correction
        hurt_side_obj_char[8] = 3
        -- update
        update_before_land()
    end
    res[12] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 4
        -- update
        update_before_land()
    end
    res[15] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][5])
        -- draw_correction
        hurt_side_obj_char[8] = 5
        -- update
        update_before_land()
    end
    res[18] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 6
        -- update
        update_before_land()
    end
    res[21] = function()
        -- state
        if hurt_side_obj_char["velocity"][2] <= math.abs(hurt_side_obj_char["velocity"][1])*2 then
            -- collide
            hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][7])
            -- draw_correction
            hurt_side_obj_char[8] = 7
        else
            -- state
            hurt_side_obj_char["f"] = 15
            -- draw_correction
            hurt_side_obj_char[8] = 5
        end
        -- update
        update_before_land()
    end
    res[24] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][8])
        -- draw_correction
        hurt_side_obj_char[8] = 8
        -- update
        update_before_land()
    end
    res[27] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][9])
        -- draw_correction
        hurt_side_obj_char[8] = 9
        -- update
        update_before_land()
    end
    res[30] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 10
        -- update
        update_before_land()
    end
    res[33] = function()
        -- state
        hurt_side_obj_char["f"] = 27
        -- collide
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][9])
        -- draw_correction
        hurt_side_obj_char[8] = 9
        -- update
        update_before_land()
    end
    res[34] = function()
        -- animation_end
    end
    return res
end