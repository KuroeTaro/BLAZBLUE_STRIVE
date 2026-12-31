-- insert_projectile_game_scene_char_TRM_5H_at_the_ready_shot
-- 1-8 type life x y velocity projectile_clash_type f
-- sprite_sheet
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
--                              hurt_block_VFX_insert_function
-- animation                    projectile_animation camera_x_shake_anim camera_y_shake_anim camera_enclosing_anim enclose_position_offset
-- update/update_sub_frame/draw
-- uncommon
-- projectile_init_fix
function insert_projectile_game_scene_char_TRM_5H_at_the_ready_shot(hit_side_obj_char,hurt_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_projectile = {0,0,0,0.75,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local hit_side = hit_side_obj_char["player_side"]
    local hit_side_projectile_sprite_sheet_table = common_game_scene_get_projectile_sprite_sheet_table(hit_side)
    local hit_side_move_SFX_table = common_game_scene_get_SFX_move(hit_side)
    -- common
    obj_projectile["type"] = "projectile"
    obj_projectile["life"] = 40
    obj_projectile["x"] = hurt_side_obj_char["x"]
    obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char["sy"]*hurt_side_obj_char["pushbox"][4]/2
    obj_projectile["sx"] = 1 -- 逻辑朝向(与绘制缓存 [5] 分离, 下面会按角色朝向覆盖)
    obj_projectile["sy"] = 1 -- 逻辑 y 缩放(与绘制缓存 [6] 分离)
    obj_projectile["velocity"] = {0,0}
    obj_projectile["projectile_clash_type"] = 0 -- -1: 只要接触双方同时必然消失 0: 不与其他飞道交互 1-3：飞行道具等级
    obj_projectile["f"] = -1
    obj_projectile["sprite_sheet"] = "5H_miss_projectile"
    -- projectile_clashed_function_nil
    -- enemy_interact_function
    obj_projectile["hitbox_table"] = {}
    obj_projectile["hit_type"] = "strike"
    obj_projectile["hit_guard_type"] = "all"
    obj_projectile["hit_hurt_blockstop_countdown"] = 12
    obj_projectile["hit_damage"] = 300.0
    obj_projectile["hit_damage_correction_factor"] = 0.9
    obj_projectile["hit_heat_gain"] = 5.0
    obj_projectile["hit_wallbreak_damage"] = 20.0
    obj_projectile["hurt_heat_gain"] = 2.0
    obj_projectile["blocked_heat_gain"] = 8.0
    obj_projectile["block_heat_gain"] = 2.0
    obj_projectile["block_risk_gauge_gain"] = 25.0
    obj_projectile["FD_block_heat_drain"] = 5.0
    obj_projectile["stand_hurt_animation"] = load_game_scene_anim_char_TRM_5H_at_the_ready_projectile_ground_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_stand_hurt_high","stand","5_stand_idle",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["stand_block_animation"] = load_game_scene_anim_char_TRM_5H_at_the_ready_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"4_stand_block_high","stand","5_stand_idle",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["crouch_hurt_animation"] = load_game_scene_anim_char_TRM_5H_at_the_ready_projectile_ground_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_crouch_hurt","crouch","1_2_3_crouch",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["crouch_block_animation"] = load_game_scene_anim_char_TRM_5H_at_the_ready_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_crouch_block","crouch","1_2_3_crouch",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["air_hurt_animation"] = load_game_scene_anim_char_TRM_5H_at_the_ready_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown_recovery",
        17.5,5,1.035,-25,2.5,1.035,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["air_block_animation"] = load_game_scene_anim_char_TRM_5H_at_the_ready_projectile_air_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_4_7_air_block","air","5_stand_idle",
        12.5,5,1.00,-7.5,12.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["OTG_hurt_animation"] = load_game_scene_anim_char_TRM_5H_at_the_ready_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown_recovery",
        20,5,1.035,-6.25,2.5,1.035,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["wallstick_hurt_animation"] = load_game_scene_anim_char_common_0_general_hurt_wallbreak(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true
    )
    obj_projectile["projectile_active"] = false
    obj_projectile["projectile_counter_ver_function"] = common_game_scene_counter_ver0
    obj_projectile["hit_SFX"] = hit_side_move_SFX_table["5H_projectile_hit"]
    obj_projectile["hit_block_SFX"] = hit_side_move_SFX_table["5H_projectile_block"]
    obj_projectile["hit_counter_SFX"] = hit_side_move_SFX_table["5H_projectile_counter"]
    obj_projectile["hit_whiff_SFX"] = hit_side_move_SFX_table["5H_projectile_whiff"]
    obj_projectile["hurt_block_VFX_insert_function"] = insert_VFX_game_scene_char_block_ver1
    obj_projectile["enemy_interact_function"] = function()
        if collision_projectile_hit_confirm_test(obj_projectile,hurt_side_obj_char) then
            -- projectile_active
            obj_projectile["projectile_active"] = false
            -- block_test
            local hurt_side_block_bool = character_function_game_scene_TRM_shot_sys_at_the_ready_block_test(
                obj_projectile,hurt_side_obj_char
            )
            -- risk_gauge
            if hurt_side_obj_char["risk_gauge"][1] >= hurt_side_obj_char["risk_gauge"][2] 
            and (not hurt_side_block_bool) then
                hurt_side_obj_char["hurt_state"] = "counter"
            end
            -- counter/hit/block
            if hurt_side_obj_char["hurt_state"] == "counter" then -- idle_unblock_punish_counter_GP_parry
                -- state_number
                obj_projectile["hit_damage"] = obj_projectile["hit_damage"]*1.1
                -- insert_VFX
                insert_VFX_game_scene_char_TRM_5H_at_the_ready_projectile_hit_blast(
                    hit_side_obj_char,hurt_side_obj_char
                )
                -- play_SFX
                play_audio_obj(obj_projectile["hit_counter_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            elseif not hurt_side_block_bool then
                -- insert_VFX
                insert_VFX_game_scene_char_TRM_5H_at_the_ready_projectile_hit_blast(
                    hit_side_obj_char,hurt_side_obj_char
                )
                -- play_SFX
                play_audio_obj(obj_projectile["hit_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            elseif hurt_side_block_bool then
                -- insert_VFX
                insert_VFX_game_scene_char_TRM_5H_at_the_ready_projectile_hit_blast(
                    hit_side_obj_char,hurt_side_obj_char
                )
                -- play_SFX
                play_audio_obj(obj_projectile["hit_block_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            end
            -- common_hurt_function
            common_game_scene_projectile_hurt_function(hit_side_obj_char,hurt_side_obj_char,obj_projectile)
        end
    end
    -- friendly_interact_function_nil
    -- friction_update_function_nil
    -- gravity_update_function_nil
    -- animation
        -- projectile_animation
        -- this projectile is spwaned by an attchment of charcter,so the animation is init and play at same frame with spawning.
    obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_5H_at_the_ready_projectile_main(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile
    )
    init_character_anim_with(
        obj_projectile,obj_projectile["projectile_animation"]
    )
        -- camera_animation
    obj_projectile["camera_x_shake_anim"] = nil
    obj_projectile["camera_y_shake_anim"] = nil
    obj_projectile["camera_enclosing_anim"] = nil
    obj_projectile["enclose_position_offset"] = nil
    obj_projectile["camera_x_shake_anim"],obj_projectile["camera_y_shake_anim"] =
    common_game_scene_hit_load_camera_shake_anim(0.25,15)
    obj_projectile["camera_enclosing_anim"] = common_game_scene_load_camera_enclose_anim_nil()
    -- update
    obj_projectile["update"] = function()
        obj_projectile["x"] = hurt_side_obj_char["x"]
        obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char["sy"]*hurt_side_obj_char["pushbox"][4]/2
        character_animator(
            obj_projectile,obj_projectile["projectile_animation"]
        )
        obj_projectile["life"] = obj_projectile["life"] - 1
    end
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = function()
        obj_projectile["x"] = hurt_side_obj_char["x"]
        obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char["sy"]*hurt_side_obj_char["pushbox"][4]/2
    end
    -- draw
    obj_projectile["draw"] = function()
        local image_sprite_sheet = hit_side_projectile_sprite_sheet_table[obj_projectile["sprite_sheet"]]
        -- 命中弹绘制位置跟随角色准星; shot_sys 为 off 时准星已失效, 保持当前 obj_projectile[1][2]
        if obj_projectile["sprite_sheet"] == "5H_hit_projectile"
        and hit_side_obj_char["shot_sys_state"] ~= "off" then
            obj_projectile[1] = hit_side_obj_char["shot_sys_reticle"][1]
            obj_projectile[2] = hit_side_obj_char["shot_sys_reticle"][2]
        end
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    -- uncommon_nil
    -- projectile_init_fix
    obj_projectile[1] = hit_side_obj_char["shot_sys_reticle"][1]
    obj_projectile[2] = hit_side_obj_char["shot_sys_reticle"][2]
    obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
    obj_projectile[6] = obj_projectile["sy"]
    if (hit_side_obj_char["shot_sys_aim_process"][1] >= hit_side_obj_char["shot_sys_aim_process"][3]) then
        obj_projectile["sprite_sheet"] = "5H_hit_projectile"
        obj_projectile["hitbox_table"] = {{0,0,200,200}}
        obj_projectile["projectile_active"] = true
    end
    character_function_game_scene_TRM_shot_sys_at_the_ready_aim_process_init(
        hit_side_obj_char,hurt_side_obj_char
    )
    -- insert_projectile
    table.insert(hit_side_obj_char["projectile_front_table"],obj_projectile)
end
function load_game_scene_anim_char_TRM_5H_at_the_ready_projectile_main(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile
)
    local res = {}
    local hit_side_test_shot_sys_at_the_ready_ban_state =
    hit_side_obj_char["shot_sys_at_the_ready_ban_state"][hit_side_obj_char["state"]]
    res["prop_f"] = "f"
    res["anim_length"] = 40
    for i = 0,19 do
        res[i*2] = function()
            -- draw_correction
            obj_projectile[8] = i
        end
    end
    res[0] = function()
        -- state
        obj_projectile[1] = hit_side_obj_char["shot_sys_reticle"][1]
        obj_projectile[2] = hit_side_obj_char["shot_sys_reticle"][2]
        if hit_side_test_shot_sys_at_the_ready_ban_state then
            obj_projectile["projectile_active"] = false
        end
        -- draw_correction
        obj_projectile[8] = 0
        -- play_SFX
        play_audio_obj(obj_projectile["hit_whiff_SFX"])
    end
    res[1] = function()
        -- state
        obj_projectile[1] = hit_side_obj_char["shot_sys_reticle"][1]
        obj_projectile[2] = hit_side_obj_char["shot_sys_reticle"][2]
        if hit_side_test_shot_sys_at_the_ready_ban_state then
            obj_projectile["projectile_active"] = false
        end
    end
    res[2] = function()
        -- state
        obj_projectile[1] = hit_side_obj_char["shot_sys_reticle"][1]
        obj_projectile[2] = hit_side_obj_char["shot_sys_reticle"][2]
        -- collide
        obj_projectile["hitbox_table"] = {}
        obj_projectile["projectile_active"] = false
        -- draw_correction
        obj_projectile[8] = 1
    end
    res[40] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_5H_at_the_ready_projectile_ground_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
function load_game_scene_anim_char_TRM_5H_at_the_ready_projectile_air_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
            hurt_side_obj_char["throw_inv"] = true
            hurt_side_obj_char["throw_inv_countdown"] = res["anim_length"] + 5 - 13
            hurt_side_obj_char["friction"] = 7
            hurt_side_obj_char["gravity"] = 2.5
            -- collide
            hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][6]
            hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][6]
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
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][6]
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][6]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 6
    end
    res[22] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][7]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][8]
        -- draw_correction
        hurt_side_obj_char[8] = 8
    end
    res[32] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_5H_at_the_ready_projectile_ground_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
    character_uncommon_init
)
    local res = {}
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 15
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
            fix_direction,velocity_center
        )
        common_game_scene_projectile_apply_damage(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"hurt",false
        )
        -- enemy_friend_interaction
        hurt_side_obj_char["wallhurt_wallstick_on_side"] = 0
        hurt_side_obj_char["wallhurt_wallstickable"] = true
        hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = true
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        common_game_scene_hurt_animation_oscillator_obj_8(hurt_side_obj_char,0,1)
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
        -- insert_VFX
        insert_VFX_game_scene_stage_smoke_horizontal_shot(
            hurt_side_obj_char,hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][1],
            hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][2],0.5,-1,1,0
        )
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[1] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][2]
        -- draw_correction
        hurt_side_obj_char[8] = 2
    end
    res[10] = function()
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
    end
    res[11] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][1]
        -- draw_correction
        hurt_side_obj_char[8] = 1
    end
    res[13] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        -- draw_correction
        hurt_side_obj_char[8] = 0
    end
    res[15] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_5H_at_the_ready_projectile_air_and_OTG_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
            fix_direction,velocity_center
        )
        common_game_scene_projectile_apply_damage(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"hurt",false
        )
        -- enemy_friend_interaction
        hurt_side_obj_char["wallhurt_wallstick_on_side"] = 0
        hurt_side_obj_char["wallhurt_wallstickable"] = true
        hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = true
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        common_game_scene_hurt_animation_oscillator_obj_8(hurt_side_obj_char,0,1)
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][1]
        -- draw_correction
        hurt_side_obj_char[8] = 2
        -- update
        update_before_land()
    end
    res[9] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][3]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][5]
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
            hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][7]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][8]
        -- draw_correction
        hurt_side_obj_char[8] = 8
        -- update
        update_before_land()
    end
    res[27] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][9]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][9]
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
-- insert_projectile_game_scene_char_TRM_6SP_P
-- 1-8 type life x y velocity projectile_clash_type f
-- state_sprite_sheet
-- enemy_interact_function		hitbox projectile_active
--                              block_SFX counter_SFX hit_SFX_whiff_SFX
--                              hit_VFX_insert_function
-- gravity_update_function		gravity
-- animation                    projectile_animation
-- update/update_sub_frame/draw
-- uncommon                     spawn_offset_x spawn_offset_y
-- projectile_init_fix
function insert_projectile_game_scene_char_TRM_6SP_P(hit_side_obj_char,hurt_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_projectile = {0,0,0,0.875,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local hit_side = hit_side_obj_char["player_side"]
    local hit_side_projectile_sprite_sheet_table = common_game_scene_get_projectile_sprite_sheet_table(hit_side)
    local hit_side_move_SFX_table = common_game_scene_get_SFX_move(hit_side)
    -- common
    obj_projectile["type"] = "projectile"
    obj_projectile["life"] = 42 + 45
    obj_projectile["x"] = hit_side_obj_char["x"]
    obj_projectile["y"] = hit_side_obj_char["y"]
    obj_projectile["sx"] = 1 -- 逻辑朝向(与绘制缓存 [5] 分离, 下面会按角色朝向覆盖)
    obj_projectile["sy"] = 1 -- 逻辑 y 缩放(与绘制缓存 [6] 分离)
    obj_projectile["velocity"] = {0,0}
    obj_projectile["projectile_clash_type"] = 0 -- -1: 只要接触双方同时必然消失 0: 不与其他飞道交互 1-3：飞行道具等级
    obj_projectile["f"] = -1
    obj_projectile["state"] = "spawn"
    obj_projectile["sprite_sheet"] = "6SP_P_curse_ball_loop_projectile"
    -- projectile_clashed_function_nil
    -- enemy_interact_function
    obj_projectile["hitbox_table"] = {}
    obj_projectile["projectile_active"] = true
    obj_projectile["hit_SFX"] = hit_side_move_SFX_table["6SP_P_curse_ball_hit"]
    obj_projectile["hit_whiff_SFX"] = hit_side_move_SFX_table["6SP_P_whiff"]
    obj_projectile["ground_bounce_SFX"] = hit_side_move_SFX_table["6SP_P_curse_ball_ground_bounce"]
    obj_projectile["hit_VFX_insert_function"] = function()
        for i = 1,#hurt_side_obj_char["VFX_status_back_table"] do
            local current_VFX = hurt_side_obj_char["VFX_status_back_table"][i]
            if current_VFX["status_name"] == "TRM_6SP_P_arua" and current_VFX["state"] ~= "end" then
                return
            end
        end
        insert_VFX_game_scene_char_TRM_6SP_P_arua(hit_side_obj_char,hurt_side_obj_char)
    end
    obj_projectile["enemy_interact_function"] = function()
        if collision_uncondicational_hit_confirm_test(obj_projectile,hurt_side_obj_char)
        or collision_projectile_hit_confirm_test(obj_projectile,hurt_side_obj_char)
        then
            -- blast_state_init
            obj_projectile["velocity"] = {0,0}
            obj_projectile["sprite_sheet"] = "6SP_P_curse_ball_blast_projectile"
            obj_projectile["state"] = "blast"
            obj_projectile["hitbox_table"] = {}
            obj_projectile["projectile_active"] = false
            -- insert_VFX
            obj_projectile["hit_VFX_insert_function"]()
            -- play_SFX
            play_audio_obj(obj_projectile["hit_SFX"])
            stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            stop_audio_obj(obj_projectile["ground_bounce_SFX"])
            -- gravity_update_function
            obj_projectile["gravity"] = 0
            -- animation
            obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_6SP_P_projectile_blast(
                hit_side_obj_char,hurt_side_obj_char,obj_projectile
            )
            init_character_anim_with(
                obj_projectile,obj_projectile["projectile_animation"]
            )
            -- shot_sys_curse
            hit_side_obj_char["shot_sys_curse"] = true
            hit_side_obj_char["shot_sys_curse_countdown"] = 420
        end
    end
    -- gravity_update_function
    obj_projectile["gravity"] = 0
    obj_projectile["gravity_update_function"] = function()
        -- 实时判定(冻结/物理锁时立即停止累加重力), 不读 owner 的缓存字段
        if not common_game_scene_character_run_at_this_sub_frame(hit_side_obj_char) then
            return
        end
        obj_projectile["velocity"][2] = obj_projectile["velocity"][2] + obj_projectile["gravity"]
    end
    -- animation
        -- projectile_animation
        -- this projectile is spwaned by an attchment of charcter,so the animation is init and play at same frame with spawning
    obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_6SP_P_projectile_spawn(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile
    )
    init_character_anim_without(
        obj_projectile,obj_projectile["projectile_animation"]
    )
    -- update
    obj_projectile["update"] = function()
        -- 实时判定(慢速只跑逻辑帧/冻结停止), 不读 owner 的缓存字段
        if not common_game_scene_character_run_at_this_frame(hit_side_obj_char) then
            return
        end
        if hurt_side_obj_char["state_cache"] == "wallstick" then
            return
        end
        local switch = {
            ["spawn"] = function()
                character_animator(
                    obj_projectile,obj_projectile["projectile_animation"]
                )
                obj_projectile["x"] = hit_side_obj_char["x"] + hit_side_obj_char["sx"]*obj_projectile["spawn_offset_x"]
                obj_projectile["y"] = hit_side_obj_char["y"] + obj_projectile["spawn_offset_y"]
                if get_character_anim_end_state(
                    obj_projectile,obj_projectile["projectile_animation"]
                ) then
                    obj_projectile[8] = 0
                    obj_projectile["velocity"] = {obj_projectile["sx"]*60,-22.5}
                    obj_projectile["state"] = "in_air"
                    obj_projectile["hitbox_table"] = {{0,0,110,135},{0,0,135,110}}
                    obj_projectile["gravity"] = 5
                    obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_6SP_P_projectile_in_air(
                        hit_side_obj_char,hurt_side_obj_char,obj_projectile
                    )
                    init_character_anim_with(
                        obj_projectile,obj_projectile["projectile_animation"]
                    )
                end
            end,
            ["in_air"] = function()
                character_animator(
                    obj_projectile,obj_projectile["projectile_animation"]
                )
                obj_projectile["life"] = obj_projectile["life"] - 1
                if obj_projectile["life"] <= 45 then
                    -- blast_state_init
                    obj_projectile["velocity"] = {0,0}
                    obj_projectile["state"] = "blast"
                    obj_projectile["sprite_sheet"] = "6SP_P_curse_ball_blast_projectile"
                    obj_projectile["hitbox_table"] = {}
                    obj_projectile["projectile_active"] = false
                    stop_audio_obj(obj_projectile["hit_whiff_SFX"])
                    obj_projectile["gravity"] = 0
                    obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_6SP_P_projectile_blast(
                        hit_side_obj_char,hurt_side_obj_char,obj_projectile
                    )
                    init_character_anim_with(
                        obj_projectile,obj_projectile["projectile_animation"]
                    )
                end
            end,
            ["blast"] = function()
                character_animator(
                    obj_projectile,obj_projectile["projectile_animation"]
                )
                if get_character_anim_end_state(
                    obj_projectile,obj_projectile["projectile_animation"]
                ) then
                    obj_projectile["life"] = 0
                end
            end
        }
        local this_function = switch[obj_projectile["state"]]
        if this_function then this_function() end
    end
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = function()
        -- 实时判定(冻结/物理锁时立即停止), 不读 owner 的缓存字段
        if not common_game_scene_character_run_at_this_sub_frame(hit_side_obj_char) then
            return
        end
        local switch = {
            ["spawn"] = function()
                obj_projectile["x"] = hit_side_obj_char["x"] + hit_side_obj_char["sx"]*obj_projectile["spawn_offset_x"]
                obj_projectile["y"] = hit_side_obj_char["y"] + obj_projectile["spawn_offset_y"]
            end,
            ["in_air"] = function()
                -- 位置位移统一由 main_blocks 的中央积分推进(已按 owner 的 game_speed 缩放/force_0 冻结),
                -- 这里只做地面反弹判定, 不再自加 velocity, 避免双倍位移与无视慢速/冻结。
                if obj_projectile["y"] > -25 then
                    obj_projectile["y"] = -25
                    obj_projectile["velocity"] = {obj_projectile["sx"]*60,-62.5}
                    play_audio_obj(obj_projectile["ground_bounce_SFX"])
                end
            end,
            ["blast"] = function()
            end
        }
        local this_function = switch[obj_projectile["state"]]
        if this_function then this_function() end
    end
    -- draw
    obj_projectile["draw"] = function()
        local switch = {
            ["spawn"] = function()
                local image_sprite_sheet = hit_side_projectile_sprite_sheet_table[obj_projectile["sprite_sheet"]]
                obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char["sx"]*80
                obj_projectile[2] = obj_projectile["y"] - 80
                obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
                obj_projectile[6] = obj_projectile["sy"]
                image_sprite_sheet["sprite_batch"]:clear()
                draw_3d_image_sprite_batch(
                    obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
                )
                love.graphics.setColor(1,1,1,obj_projectile[4])
                love.graphics.draw(image_sprite_sheet["sprite_batch"])
                love.graphics.setColor(1,1,1,1)
            end,
            ["in_air"] = function()
                local image_sprite_sheet = hit_side_projectile_sprite_sheet_table[obj_projectile["sprite_sheet"]]
                obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char["sx"]*80
                obj_projectile[2] = obj_projectile["y"] - 80
                obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
                obj_projectile[6] = obj_projectile["sy"]
                image_sprite_sheet["sprite_batch"]:clear()
                draw_3d_image_sprite_batch(
                    obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
                )
                love.graphics.setColor(1,1,1,obj_projectile[4])
                love.graphics.draw(image_sprite_sheet["sprite_batch"])
                love.graphics.setColor(1,1,1,1)
            end,
            ["blast"] = function()
                local image_sprite_sheet = hit_side_projectile_sprite_sheet_table[obj_projectile["sprite_sheet"]]
                obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char["sx"]*250
                obj_projectile[2] = obj_projectile["y"] - 250
                obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
                obj_projectile[6] = obj_projectile["sy"]
                image_sprite_sheet["sprite_batch"]:clear()
                draw_3d_image_sprite_batch(
                    obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
                )
                love.graphics.setColor(1,1,1,obj_projectile[4])
                love.graphics.draw(image_sprite_sheet["sprite_batch"])
                love.graphics.setColor(1,1,1,1)
            end
        }
        local this_function = switch[obj_projectile["state"]]
        if this_function then this_function() end
    end
    -- uncommon
    obj_projectile["spawn_offset_x"] = 0
    obj_projectile["spawn_offset_y"] = 0
    -- projectile_init_fix
    obj_projectile["x"] = hit_side_obj_char["x"] + obj_projectile["spawn_offset_x"]*hit_side_obj_char["sx"]
    obj_projectile["y"] = hit_side_obj_char["y"] + obj_projectile["spawn_offset_y"]
    obj_projectile["sx"] = hit_side_obj_char["sx"]
    obj_projectile["sy"] = hit_side_obj_char["sy"]
    -- insert_projectile
    table.insert(hit_side_obj_char["projectile_front_table"],obj_projectile)
end
function load_game_scene_anim_char_TRM_6SP_P_projectile_spawn(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 4
    res[0] = function()
        obj_projectile["spawn_offset_x"] = 105.0
        obj_projectile["spawn_offset_y"] = -175.0
        obj_projectile[8] = 0
    end
    res[1] = function()
        obj_projectile["spawn_offset_x"] = 111.7
        obj_projectile["spawn_offset_y"] = -175.8
    end
    res[2] = function()
        obj_projectile["spawn_offset_x"] = 118.3
        obj_projectile["spawn_offset_y"] = -176.6
        obj_projectile[8] = 1
    end
    res[3] = function()
        obj_projectile["spawn_offset_x"] = 125.0
        obj_projectile["spawn_offset_y"] = -177.5
    end
    res[4] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_6SP_P_projectile_in_air(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 61
    for i = 0,29 do
        res[i*2] = function() obj_projectile[8] = i end
    end
    res[60] = function()
        obj_projectile[8] = 0
        obj_projectile["f"] = 0
    end
    res[61] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_6SP_P_projectile_blast(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 45
    for i = 0,22 do
        res[i*2] = function() obj_projectile[8] = i end
    end
    res[45] = function()
        -- animation_end
    end
    return res
end
-- insert_projectile_game_scene_char_TRM_6SP_K
-- 1-8 type life x y projectile_clash_type f
-- state_sprite_sheet
-- projectile_clashed_function	projectile_clash_box_table
-- enemy_interact_function      hurtbox projectile_active
--                              ease_in_SFX ease_out_SFX
-- animation                    projectile_animation
-- update/update_sub_frame/draw
-- uncommon                     projectile_name projectile_exist_countdown projectile_anchor_pos
--                              projectile_buff projectile_buff_f projectile_buff_animation projectile_buff_anchor_pos
--                              state_cache VFX_hit_front_table VFX_hit_back_table
-- projectile_init_fix
function insert_projectile_game_scene_char_TRM_6SP_K(active_op_side_obj_char,passive_op_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_projectile = {0,0,0,1,1,1,0,0}
    local obj_stage_main = obj_stage_game_scene_main
    local obj_camera = obj_stage_game_scene_camera
    local active_side = active_op_side_obj_char["player_side"]
    local active_side_projectile_back_table = active_op_side_obj_char["projectile_back_table"]
    local active_side_projectile_sprite_sheet_table = common_game_scene_get_projectile_sprite_sheet_table(active_side)
    local active_side_move_SFX_table = common_game_scene_get_SFX_move(active_side)
    local scapegoat_ease_out_state = {
        ["hurt"] = true,
        ["throw_hurt_success"] = true,
        ["throw_tested"] = true,
        ["hurtstop"] = true,
        ["wallstick"] = true,
        ["wallbreak_hurt"] = true,
        ["knockdown"] = true,
        ["knockdown_recovery"] = true,
        ["knockout"] = true
    }
    local function scapegoat_projectile_ease_out(projectile)
        -- state
        projectile["state"] = "ease_out"
        projectile["sprite_sheet"] = "6SP_K_scapegoat_ease_out_projectile"
        -- init_animation
        projectile["projectile_animation"] = load_game_scene_anim_char_TRM_6SP_K_projectile_ease_out(
            active_op_side_obj_char,passive_op_side_obj_char,projectile
        )
        init_character_anim_with(
            projectile,projectile["projectile_animation"]
        )
        -- uncommon
        -- state
        projectile["projectile_active"] = false
        -- collision
        projectile["hurtbox_table"] = {}
        -- play_SFX
        play_audio_obj(projectile["ease_out_SFX"])
        stop_audio_obj(projectile["ease_in_SFX"])
    end
    -- common
    obj_projectile["type"] = "projectile"
    obj_projectile["life"] = 15
    obj_projectile["x"] = active_op_side_obj_char["x"]
    obj_projectile["y"] = 0
    obj_projectile["sx"] = 1 -- 逻辑朝向(与绘制缓存 [5] 分离, 下面会按角色朝向覆盖)
    obj_projectile["sy"] = 1 -- 逻辑 y 缩放(与绘制缓存 [6] 分离)
    obj_projectile["velocity"] = {0,0}
    obj_projectile["projectile_clash_type"] = -1 -- -1: 只要接触双方同时必然消失 0: 不与其他飞道交互 1-3：飞行道具等级
    obj_projectile["f"] = -1
    obj_projectile["state"] = "ease_in"
    obj_projectile["state_cache"] = "none"
    obj_projectile["sprite_sheet"] = "6SP_K_scapegoat_ease_in_projectile"
    -- projectile_clashed_function
    obj_projectile["projectile_clash_box_table"] = {{0,-215,170,430},{0,-445,100,30}}
    obj_projectile["projectile_clashed_function"] = function()
        -- hurt_state_init
        obj_projectile["sprite_sheet"] = "6SP_K_scapegoat_hurt_projectile"
        obj_projectile["state"] = "hurt"
        obj_projectile["hurtbox_table"] = {}
        obj_projectile["projectile_clash_type"] = 0
        obj_projectile["projectile_clash_box_table"] = {}
        obj_projectile["projectile_active"] = false
        -- play_SFX
        play_audio_obj(obj_projectile["ease_out_SFX"])
        stop_audio_obj(obj_projectile["ease_in_SFX"])
        -- animation
        obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_6SP_K_projectile_hurt(
            active_op_side_obj_char,passive_op_side_obj_char,obj_projectile
        )
        init_character_anim_with(
            obj_projectile,obj_projectile["projectile_animation"]
        )
        -- shot_sys_scapegoat
        active_op_side_obj_char["shot_sys_scapegoat_exist"] = false
    end
    -- enemy_interact_function
    obj_projectile["hurtbox_table"] = {{0,-215,170,430},{0,-445,100,30}}
    obj_projectile["projectile_active"] = true
    obj_projectile["ease_in_SFX"] = active_side_move_SFX_table["6SP_K_scapegoat_ease_in"]
    obj_projectile["ease_out_SFX"] = active_side_move_SFX_table["6SP_K_scapegoat_ease_out"]
    obj_projectile["enemy_interact_function"] = function()
        if collision_strike_hit_confirm_test(passive_op_side_obj_char,obj_projectile)
        and obj_projectile["projectile_active"] then
            -- hit_side_hit_function
            passive_op_side_obj_char["hit_function"](passive_op_side_obj_char,obj_projectile)
            -- state
            obj_projectile["state_cache"] = "hurt"
            obj_projectile["state"] = "hurtstop"
            -- hit_hurt_blockstop_countdown
            obj_projectile["hit_hurt_blockstop_countdown"] = passive_op_side_obj_char["hit_hurt_blockstop_countdown"]
            -- camera_shake_enclose
            table.insert(
                obj_stage_main["camera_active_application_table"],
                function()
                    anim_stage_point_linear_game_scene_camera_shake_x = passive_op_side_obj_char["camera_x_shake_anim"]
                    anim_stage_point_linear_game_scene_camera_shake_y = passive_op_side_obj_char["camera_y_shake_anim"]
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
            obj_projectile["hurtstop_wiggle_x_animation"] =
            common_game_scene_create_hurtstop_wiggle_animation(
                obj_projectile["hit_hurt_blockstop_countdown"] - 1,"hurtstop_wiggle_x",15
            )
            obj_projectile["hurtstop_wiggle_y_animation"] =
            common_game_scene_create_hurtstop_wiggle_animation(
                obj_projectile["hit_hurt_blockstop_countdown"] - 1,"hurtstop_wiggle_y",7
            )
            init_point_linear_anim_with(
                obj_projectile,obj_projectile["hurtstop_wiggle_x_animation"]
            )
            init_point_linear_anim_with(
                obj_projectile,obj_projectile["hurtstop_wiggle_y_animation"]
            )
            obj_projectile["hurtstop_wiggle_current_x"] = (obj_projectile["hurtstop_wiggle_x"]*(math_random_get() - 0.5)*2)
            obj_projectile["hurtstop_wiggle_current_y"] = (obj_projectile["hurtstop_wiggle_y"]*(math_random_get() - 0.5)*2)
            -- animation
            obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_6SP_K_projectile_hurt(
                active_op_side_obj_char,passive_op_side_obj_char,obj_projectile
            )
            init_character_anim_with(
                obj_projectile,obj_projectile["projectile_animation"]
            )
            -- uncommon
            -- state
            obj_projectile["projectile_active"] = false
            -- collision
            obj_projectile["hurtbox_table"] = {}
            -- projectile_anchor_pos
            obj_projectile["sprite_sheet"] = "6SP_K_scapegoat_hurt_projectile"
            -- shot_sys_scapegoat
            active_op_side_obj_char["shot_sys_scapegoat_exist"] = false
            -- play_SFX
            play_audio_obj(obj_projectile["ease_out_SFX"])
            stop_audio_obj(obj_projectile["ease_in_SFX"])
        end
    end
    -- animation
    obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_6SP_K_projectile_ease_in(
        active_op_side_obj_char,passive_op_side_obj_char,obj_projectile
    )
    init_character_anim_without(
        obj_projectile,obj_projectile["projectile_animation"]
    )
    -- update
    obj_projectile["update"] = function()
        -- 实时判定(慢速只跑逻辑帧/冻结停止), 不读 owner 的缓存字段
        if not common_game_scene_character_run_at_this_frame(active_op_side_obj_char) then
            return
        end
        if passive_op_side_obj_char["state_cache"] == "wallstick" then
            return
        end
        local switch = {
            ["ease_in"] = function()
                character_animator(
                    obj_projectile,obj_projectile["projectile_animation"]
                )
                obj_projectile["projectile_exist_countdown"] = obj_projectile["projectile_exist_countdown"] - 1
                if get_character_anim_end_state(
                    obj_projectile,obj_projectile["projectile_animation"]
                ) then
                    -- state
                    obj_projectile["state"] = "idle"
                    obj_projectile["sprite_sheet"] = "6SP_K_scapegoat_idle_projectile"
                    -- init_animation
                    obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_6SP_K_projectile_idle(
                        active_op_side_obj_char,passive_op_side_obj_char,obj_projectile
                    )
                    obj_projectile["projectile_buff_animation"] = load_game_scene_anim_char_TRM_6SP_K_projectile_buff(
                        active_op_side_obj_char,passive_op_side_obj_char,obj_projectile
                    )
                    init_character_anim_with(
                        obj_projectile,obj_projectile["projectile_animation"]
                    )
                    init_character_anim_with(
                        obj_projectile,obj_projectile["projectile_buff_animation"]
                    )
                    obj_projectile["f"] = 31
                    character_animator(
                        obj_projectile,obj_projectile["projectile_animation"]
                    )
                end
            end,
            ["idle"] = function()
                character_animator(
                    obj_projectile,obj_projectile["projectile_animation"]
                )
                character_animator(
                    obj_projectile,obj_projectile["projectile_buff_animation"]
                )
                obj_projectile["projectile_exist_countdown"] = obj_projectile["projectile_exist_countdown"] - 1
                if obj_projectile["projectile_exist_countdown"] <= 0 then
                    -- ease_out_transition
                    scapegoat_projectile_ease_out(obj_projectile)
                    -- shot_sys_scapegoat
                    active_op_side_obj_char["shot_sys_scapegoat_exist"] = false
                end
                if scapegoat_ease_out_state[active_op_side_obj_char["state"]] then
                    -- ease_out_transition
                    scapegoat_projectile_ease_out(obj_projectile)
                    -- shot_sys_scapegoat
                    active_op_side_obj_char["shot_sys_scapegoat_exist"] = false
                end
            end,
            ["ease_out"] = function()
                character_animator(
                    obj_projectile,obj_projectile["projectile_animation"]
                )
                if get_character_anim_end_state(
                    obj_projectile,obj_projectile["projectile_animation"]
                ) then
                    obj_projectile["life"] = 0
                end
            end,
            ["hurt"] = function()
                character_animator(
                    obj_projectile,obj_projectile["projectile_animation"]
                )
                if get_character_anim_end_state(
                    obj_projectile,obj_projectile["projectile_animation"]
                ) then
                    obj_projectile["life"] = 0
                end
            end,
            ["hurtstop"] = function()
                common_update_game_scene_char_blockstop_hurtstop_countdown(obj_projectile)
                if obj_projectile["hit_hurt_blockstop_countdown"] <= 0 then
                    obj_projectile["state"] = obj_projectile["state_cache"]
                end
            end
        }
        local this_function = switch[obj_projectile["state"]]
        if this_function then this_function() end
    end
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = function()
    end
    -- draw_sync
    obj_projectile["draw_sync"] = function()
        obj_projectile[1] = obj_projectile["x"] + obj_projectile["hurtstop_wiggle_current_x"] -
        obj_projectile["sx"]*obj_projectile["projectile_anchor_pos"][1]
        obj_projectile[2] = obj_projectile["y"] + obj_projectile["hurtstop_wiggle_current_y"] -
        obj_projectile["sy"]*obj_projectile["projectile_anchor_pos"][2]
        obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
        obj_projectile[6] = obj_projectile["sy"]
    end
    -- draw
    obj_projectile["draw"] = function()
        local shader = shader_game_scene_brightness_contrast
        shader:send("contrast",active_op_side_obj_char["contrast"]*1.15)
        shader:send("brightness",-0.15)
        local switch = {
            ["ease_in"] = function()
                local image_sprite_sheet = active_side_projectile_sprite_sheet_table[obj_projectile["sprite_sheet"]]
                image_sprite_sheet["sprite_batch"]:clear()
                draw_3d_image_sprite_batch(
                    obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
                )
                love.graphics.setShader(shader)
                love.graphics.draw(image_sprite_sheet["sprite_batch"])
                love.graphics.setShader()
                image_sprite_sheet =
                active_side_projectile_sprite_sheet_table[obj_projectile["projectile_buff_sprite_sheet"]]
                image_sprite_sheet["sprite_batch"]:clear()
                draw_3d_image_sprite_batch(
                    obj_camera,obj_projectile["projectile_buff"],image_sprite_sheet,
                    obj_projectile["projectile_buff"][8]
                )
                love.graphics.setColor(1,1,1,obj_projectile["projectile_buff"][4])
                love.graphics.draw(image_sprite_sheet["sprite_batch"])
                love.graphics.setColor(1,1,1,1)
            end,
            ["idle"] = function()
                local image_sprite_sheet = active_side_projectile_sprite_sheet_table[obj_projectile["sprite_sheet"]]
                image_sprite_sheet["sprite_batch"]:clear()
                draw_3d_image_sprite_batch(
                    obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
                )
                love.graphics.setShader(shader)
                love.graphics.draw(image_sprite_sheet["sprite_batch"])
                love.graphics.setShader()
                image_sprite_sheet =
                active_side_projectile_sprite_sheet_table[obj_projectile["projectile_buff_sprite_sheet"]]
                image_sprite_sheet["sprite_batch"]:clear()
                draw_3d_image_sprite_batch(
                    obj_camera,obj_projectile["projectile_buff"],image_sprite_sheet,
                    obj_projectile["projectile_buff"][8]
                )
                love.graphics.setColor(1,1,1,obj_projectile["projectile_buff"][4])
                love.graphics.draw(image_sprite_sheet["sprite_batch"])
                love.graphics.setColor(1,1,1,1)
            end,
            ["ease_out"] = function()
                local image_sprite_sheet = active_side_projectile_sprite_sheet_table[obj_projectile["sprite_sheet"]]
                image_sprite_sheet["sprite_batch"]:clear()
                draw_3d_image_sprite_batch(
                    obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
                )
                love.graphics.setShader(shader)
                love.graphics.draw(image_sprite_sheet["sprite_batch"])
                love.graphics.setShader()
            end,
            ["hurt"] = function()
                local image_sprite_sheet = active_side_projectile_sprite_sheet_table[obj_projectile["sprite_sheet"]]
                image_sprite_sheet["sprite_batch"]:clear()
                draw_3d_image_sprite_batch(
                    obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
                )
                love.graphics.setShader(shader)
                love.graphics.draw(image_sprite_sheet["sprite_batch"])
                love.graphics.setShader()
            end,
            ["hurtstop"] = function()
                local image_sprite_sheet = active_side_projectile_sprite_sheet_table[obj_projectile["sprite_sheet"]]
                image_sprite_sheet["sprite_batch"]:clear()
                draw_3d_image_sprite_batch(
                    obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
                )
                love.graphics.setShader(shader)
                love.graphics.draw(image_sprite_sheet["sprite_batch"])
                love.graphics.setShader()
            end
        }
        local this_function = switch[obj_projectile["state"]]
        obj_projectile["draw_sync"]()
        if this_function then this_function() end
    end
    -- uncommon
    -- compatibility_with_common_hit_function
    obj_projectile["state_cache"] = "none"
    obj_projectile["hurt_state"] = "none"
    obj_projectile["direction_input"] = 5
    obj_projectile["player_side"] = active_side
    obj_projectile["risk_gauge"] = {0,1}
    -- compatibility_with_common_hit_VFX_insert_function
    obj_projectile["VFX_hit_front_table"] = {}
    obj_projectile["VFX_hit_back_table"] = {}
    -- compatibility_with_hurtstop
    obj_projectile["LCT"] = {0,0,0,0,0,0,0,0}
    obj_projectile["LCD"] = {0,0,0,0,0,0,0,0}
    obj_projectile["hit_hurt_blockstop_countdown"] = 0
    obj_projectile["hit_hurt_block_slowdown_countdown"] = 0
    obj_projectile["hurtstop_wiggle_x_animation"] = nil
    obj_projectile["hurtstop_wiggle_y_animation"] = nil
    obj_projectile["hurtstop_wiggle_x"] = 0
    obj_projectile["hurtstop_wiggle_y"] = 0
    obj_projectile["hurtstop_wiggle_current_x"] = 0
    obj_projectile["hurtstop_wiggle_current_y"] = 0
    -- unique
    obj_projectile["projectile_name"] = "scapegoat"
    obj_projectile["projectile_exist_countdown"] = 240
    obj_projectile["projectile_anchor_pos"] = {185,515}
    obj_projectile["projectile_buff"] = {0,0,0,1,1,1,0,0}
    obj_projectile["projectile_buff_f"] = 0
    obj_projectile["projectile_buff_sprite_sheet"] = "6SP_K_scapegoat_buff_flow_projectile"
    obj_projectile["projectile_buff_animation"] = nil
    obj_projectile["projectile_buff_anchor_pos"] = {180,375}
    -- projectile_init_fix
    obj_projectile["x"] = active_op_side_obj_char["x"]
    obj_projectile["y"] = 0
    obj_projectile["sx"] = active_op_side_obj_char["sx"]
    obj_projectile["sy"] = active_op_side_obj_char["sy"]
    obj_projectile[1] = obj_projectile["x"] - obj_projectile["sx"]*obj_projectile["projectile_anchor_pos"][1]
    obj_projectile[2] = obj_projectile["y"] - obj_projectile["projectile_anchor_pos"][2]
    obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 锚点定位用到 sx/sy
    obj_projectile[6] = obj_projectile["sy"]
    obj_projectile["projectile_buff"][1] =
    active_op_side_obj_char["x"] - active_op_side_obj_char["sx"]*obj_projectile["projectile_buff_anchor_pos"][1]
    obj_projectile["projectile_buff"][2] =
    active_op_side_obj_char["y"] - obj_projectile["projectile_buff_anchor_pos"][2]
    obj_projectile["projectile_buff"][5] = active_op_side_obj_char["sx"]
    -- insert_projectile
    -- 上一个 scapegoat 还存在时, 先让它 ease_out 收招再召唤新的(场上同时只有一个可用的 scapegoat)
    for j = 1,#active_side_projectile_back_table do
        local current_projectile = active_side_projectile_back_table[j]
        -- 只顶替还存活(ease_in/idle)的; 已在收招/受击的交给它自己的状态机走完
        if current_projectile["projectile_name"] == "scapegoat"
        and current_projectile["projectile_active"] then
            scapegoat_projectile_ease_out(current_projectile)
        end
    end
    table.insert(active_op_side_obj_char["projectile_back_table"],obj_projectile)
end
function load_game_scene_anim_char_TRM_6SP_K_projectile_ease_in(
    active_op_side_obj_char,passive_op_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 32
    for i = 0,7 do
        res[i*4] = function() obj_projectile[8] = i end
    end
    res[32] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_6SP_K_projectile_ease_out(
    active_op_side_obj_char,passive_op_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 20
    for i = 0,4 do
        res[i*4] = function() obj_projectile[8] = i end
    end
    res[20] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_6SP_K_projectile_hurt(
    active_op_side_obj_char,passive_op_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 20
    for i = 0,4 do
        res[i*4] = function() obj_projectile[8] = i end
    end
    res[20] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_6SP_K_projectile_idle(
    active_op_side_obj_char,passive_op_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 61
    for i = 0,14 do
        res[i*4] = function() obj_projectile[8] = i end
    end
    res[60] = function()
        obj_projectile[8] = 0
        obj_projectile["f"] = 0
    end
    res[61] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_6SP_K_projectile_buff(
    active_op_side_obj_char,passive_op_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "projectile_buff_f"
    res["anim_length"] = 61
    for i = 0,27 do
        res[i] = function() obj_projectile["projectile_buff"][8] = i end
    end
    res[60] = function()
        obj_projectile["projectile_buff"][8] = 0
        obj_projectile["projectile_buff_f"] = 0
    end
    res[61] = function()
        -- animation_end
    end
    return res
end
-- insert_projectile_game_scene_char_TRM_4SP_S_H_at_the_steady_shot
-- 1-8 type life x y velocity projectile_clash_type f
-- sprite_sheet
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
--                              hurt_block_VFX_insert_function
-- animation                    projectile_animation camera_x_shake_anim camera_y_shake_anim camera_enclosing_anim enclose_position_offset
-- update/update_sub_frame/draw
-- uncommon
-- projectile_init_fix
function insert_projectile_game_scene_char_TRM_4SP_S_H_at_the_steady_shot(hit_side_obj_char,hurt_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_projectile = {0,0,0,0.75,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local hit_side = hit_side_obj_char["player_side"]
    local hit_side_projectile_sprite_sheet_table = common_game_scene_get_projectile_sprite_sheet_table(hit_side)
    local hit_side_move_SFX_table = common_game_scene_get_SFX_move(hit_side)
    -- 数值(集中于此便于调整): 帧数与击飞/空中打防性能套用 5H, clean_hit 只提升伤害与 hitstop
    local hit_damage = 300.0
    local clean_hit_hit_damage = 450.0
    local stand_hurt_animation_cache = load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_rotate","air","knockdown_recovery",
        3.25,5,1.147,-40,2.0,1.071,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    local stand_block_animation_cache = load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"4_stand_block_high","stand","5_stand_idle",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    local crouch_hurt_animation_cache = load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_rotate","air","knockdown_recovery",
        3.25,5,1.147,-40,2.0,1.071,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    local crouch_block_animation_cache = load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_crouch_block","crouch","1_2_3_crouch",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    local air_hurt_animation_cache = load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_rotate","air","knockdown_recovery",
        3.25,5,1.147,-40,2.0,1.071,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    local air_block_animation_cache = load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_air_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_4_7_air_block","air","5_stand_idle",
        12.5,5,1.00,-12.5,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    local OTG_hurt_animation_cache = load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_rotate","air","knockdown_recovery",
        3.25,5,1.147,-40,2.0,1.071,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    local wallstick_hurt_animation_cache = load_game_scene_anim_char_common_0_general_hurt_wallbreak(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true
    )
    if hit_side_obj_char["shot_sys_at_the_steady_clean_hit"] then
        hit_damage = clean_hit_hit_damage
        stand_block_animation_cache = load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_clean_hit_guard_crash_block(    
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"4_stand_block_guard_crash","stand","5_stand_idle",
            12,5,1.00,0,2.5,1.00,
            nil,nil,nil,nil,false,"character",function() end
        )
        crouch_block_animation_cache = load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_clean_hit_guard_crash_block(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_crouch_block_guard_crash","crouch","1_2_3_crouch",
            12,5,1.00,0,2.5,1.00,
            nil,nil,nil,nil,false,"character",function() end
        )
        air_block_animation_cache = load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_clean_hit_guard_crash_air_block(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_4_7_air_block","air","5_stand_idle",
            12.5,5,1.00,-12.5,2.5,1.00,
            nil,nil,nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
        )
    end
    -- common
    obj_projectile["type"] = "projectile"
    obj_projectile["life"] = 40
    obj_projectile["x"] = hurt_side_obj_char["x"]
    obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char["sy"]*hurt_side_obj_char["pushbox"][4]/2
    obj_projectile["sx"] = 1 -- 逻辑朝向(与绘制缓存 [5] 分离, 下面会按角色朝向覆盖)
    obj_projectile["sy"] = 1 -- 逻辑 y 缩放(与绘制缓存 [6] 分离)
    obj_projectile["velocity"] = {0,0}
    obj_projectile["projectile_clash_type"] = 0 -- -1: 只要接触双方同时必然消失 0: 不与其他飞道交互 1-3：飞行道具等级
    obj_projectile["f"] = -1
    obj_projectile["sprite_sheet"] = "4SP_S_H_miss_projectile"
    -- projectile_clashed_function_nil
    -- enemy_interact_function
    obj_projectile["hitbox_table"] = {}
    obj_projectile["hit_type"] = "strike"
    obj_projectile["hit_guard_type"] = "all"
    obj_projectile["hit_hurt_blockstop_countdown"] = 12
    obj_projectile["hit_damage"] = hit_damage
    obj_projectile["hit_damage_correction_factor"] = 0.9
    obj_projectile["hit_heat_gain"] = 5.0
    obj_projectile["hit_wallbreak_damage"] = 20.0
    obj_projectile["hurt_heat_gain"] = 2.0
    obj_projectile["blocked_heat_gain"] = 8.0
    obj_projectile["block_heat_gain"] = 2.0
    obj_projectile["block_risk_gauge_gain"] = 25.0
    obj_projectile["FD_block_heat_drain"] = 5.0
    obj_projectile["stand_hurt_animation"] = stand_hurt_animation_cache
    obj_projectile["stand_block_animation"] = stand_block_animation_cache
    obj_projectile["crouch_hurt_animation"] = crouch_hurt_animation_cache
    obj_projectile["crouch_block_animation"] = crouch_block_animation_cache
    obj_projectile["air_hurt_animation"] = air_hurt_animation_cache
    obj_projectile["air_block_animation"] = air_block_animation_cache
    obj_projectile["OTG_hurt_animation"] = OTG_hurt_animation_cache
    obj_projectile["wallstick_hurt_animation"] = wallstick_hurt_animation_cache
    obj_projectile["projectile_active"] = false
    obj_projectile["projectile_counter_ver_function"] = common_game_scene_counter_ver0
    obj_projectile["hurt_block_VFX_insert_function"] = insert_VFX_game_scene_char_block_ver1
    obj_projectile["hit_SFX"] = hit_side_move_SFX_table["4SP_S_H_projectile_hit"]
    obj_projectile["hit_block_SFX"] = hit_side_move_SFX_table["4SP_S_H_projectile_block"]
    obj_projectile["hit_counter_SFX"] = hit_side_move_SFX_table["4SP_S_H_projectile_counter"]
    obj_projectile["hit_whiff_SFX"] = hit_side_move_SFX_table["4SP_S_H_projectile_whiff"]
    obj_projectile["enemy_interact_function"] = function()
        if collision_projectile_hit_confirm_test(obj_projectile,hurt_side_obj_char) then
            -- projectile_active
            obj_projectile["projectile_active"] = false
            -- block_test
            local hurt_side_block_bool = character_function_game_scene_TRM_shot_sys_at_the_ready_block_test(
                obj_projectile,hurt_side_obj_char
            )
            -- risk_gauge
            if hurt_side_obj_char["risk_gauge"][1] >= hurt_side_obj_char["risk_gauge"][2]
            and (not hurt_side_block_bool) then
                hurt_side_obj_char["hurt_state"] = "counter"
            end
            -- counter/hit/block
            if hurt_side_obj_char["hurt_state"] == "counter" then -- idle_unblock_punish_counter_GP_parry
                -- state_number
                obj_projectile["hit_damage"] = obj_projectile["hit_damage"]*1.1
                -- insert_VFX
                insert_VFX_game_scene_char_blast_special_projectile(hit_side_obj_char,hurt_side_obj_char)
                insert_VFX_game_scene_char_TRM_4SP_S_H_at_the_steady_projectile_hit_blast(
                    hit_side_obj_char,hurt_side_obj_char
                )
                -- play_SFX
                play_audio_obj(obj_projectile["hit_counter_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            elseif not hurt_side_block_bool then
                -- insert_VFX
                insert_VFX_game_scene_char_blast_special_projectile(hit_side_obj_char,hurt_side_obj_char)
                insert_VFX_game_scene_char_TRM_4SP_S_H_at_the_steady_projectile_hit_blast(
                    hit_side_obj_char,hurt_side_obj_char
                )
                -- play_SFX
                play_audio_obj(obj_projectile["hit_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            elseif hurt_side_block_bool then
                -- insert_VFX
                insert_VFX_game_scene_char_TRM_4SP_S_H_at_the_steady_projectile_hit_blast(
                    hit_side_obj_char,hurt_side_obj_char
                )
                -- play_SFX
                play_audio_obj(obj_projectile["hit_block_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            end
            -- common_hurt_function
            common_game_scene_projectile_hurt_function(hit_side_obj_char,hurt_side_obj_char,obj_projectile)
        end
    end
    -- friendly_interact_function_nil
    -- friction_update_function_nil
    -- gravity_update_function_nil
    -- animation
        -- projectile_animation
        -- this projectile is spwaned by an attchment of charcter,so the animation is init and play at same frame with spawning.
    obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_main(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile
    )
    init_character_anim_with(
        obj_projectile,obj_projectile["projectile_animation"]
    )
        -- camera_animation
    obj_projectile["camera_x_shake_anim"] = nil
    obj_projectile["camera_y_shake_anim"] = nil
    obj_projectile["camera_enclosing_anim"] = nil
    obj_projectile["enclose_position_offset"] = nil
    obj_projectile["camera_x_shake_anim"],obj_projectile["camera_y_shake_anim"] =
    common_game_scene_hit_load_camera_shake_anim(0.35,15)
    obj_projectile["camera_enclosing_anim"] = common_game_scene_load_camera_enclose_anim_nil()
    -- update
    obj_projectile["update"] = function()
        obj_projectile["x"] = hurt_side_obj_char["x"]
        obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char["sy"]*hurt_side_obj_char["pushbox"][4]/2
        character_animator(
            obj_projectile,obj_projectile["projectile_animation"]
        )
        obj_projectile["life"] = obj_projectile["life"] - 1
    end
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = function()
        obj_projectile["x"] = hurt_side_obj_char["x"]
        obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char["sy"]*hurt_side_obj_char["pushbox"][4]/2
    end
    -- draw
    obj_projectile["draw"] = function()
        local image_sprite_sheet = hit_side_projectile_sprite_sheet_table[obj_projectile["sprite_sheet"]]
        -- 命中弹绘制位置跟随角色准星; shot_sys 为 off 时准星已失效, 保持当前 obj_projectile[1][2]
        if obj_projectile["sprite_sheet"] == "4SP_S_H_hit_projectile"
        and hit_side_obj_char["shot_sys_state"] ~= "off" then
            obj_projectile[1] = hit_side_obj_char["shot_sys_reticle"][1]
            obj_projectile[2] = hit_side_obj_char["shot_sys_reticle"][2]
        end
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    -- uncommon_nil
    -- projectile_init_fix
    obj_projectile[1] = hit_side_obj_char["shot_sys_reticle"][1]
    obj_projectile[2] = hit_side_obj_char["shot_sys_reticle"][2]
    obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
    obj_projectile[6] = obj_projectile["sy"]
    if (hit_side_obj_char["shot_sys_aim_process"][1] >= hit_side_obj_char["shot_sys_aim_process"][3]) then
        obj_projectile["sprite_sheet"] = "4SP_S_H_hit_projectile"
        obj_projectile["hitbox_table"] = {{0,0,200,200}}
        obj_projectile["projectile_active"] = true
    end
    character_function_game_scene_TRM_shot_sys_at_the_ready_aim_process_init(
        hit_side_obj_char,hurt_side_obj_char
    )
    -- insert_projectile
    table.insert(hit_side_obj_char["projectile_front_table"],obj_projectile)
end
function load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_main(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile
)
    local res = {}
    -- 受击/防御等状态会取消本次射击(与 at_the_ready 共用禁用状态表)
    local hit_side_test_shot_sys_ban_state =
        hit_side_obj_char["shot_sys_at_the_steady_ban_state"][hit_side_obj_char["state"]]
    res["prop_f"] = "f"
    res["anim_length"] = 40
    for i = 0,19 do
        res[i*2] = function()
            -- draw_correction
            obj_projectile[8] = i
        end
    end
    res[0] = function()
        -- state
        obj_projectile[1] = hit_side_obj_char["shot_sys_reticle"][1]
        obj_projectile[2] = hit_side_obj_char["shot_sys_reticle"][2]
        if hit_side_test_shot_sys_ban_state then
            obj_projectile["projectile_active"] = false
        end
        -- draw_correction
        obj_projectile[8] = 0
        -- play_SFX
        play_audio_obj(obj_projectile["hit_whiff_SFX"])
    end
    res[1] = function()
        -- state
        obj_projectile[1] = hit_side_obj_char["shot_sys_reticle"][1]
        obj_projectile[2] = hit_side_obj_char["shot_sys_reticle"][2]
        if hit_side_test_shot_sys_ban_state then
            obj_projectile["projectile_active"] = false
        end
    end
    res[2] = function()
        -- state
        obj_projectile[1] = hit_side_obj_char["shot_sys_reticle"][1]
        obj_projectile[2] = hit_side_obj_char["shot_sys_reticle"][2]
        -- collide
        obj_projectile["hitbox_table"] = {}
        obj_projectile["projectile_active"] = false
        -- draw_correction
        obj_projectile[8] = 1
    end
    res[40] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
    res["anim_length"] = 17
    for i = 0,16 do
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
            fix_direction,velocity_center
        )
        common_game_scene_projectile_apply_damage(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"hurt",false
        )
        -- enemy_friend_interaction
        hurt_side_obj_char["wallhurt_wallstick_on_side"] = 0
        hurt_side_obj_char["wallhurt_wallstickable"] = true
        hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = true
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        common_game_scene_hurt_animation_oscillator_obj_8(hurt_side_obj_char,0,1)
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
    res[4] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 1
        -- update
        update_before_land()
    end
    res[8] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 2
        -- update
        update_before_land()
    end
    res[12] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 3
        -- update
        update_before_land()
    end
    res[16] = function()
        -- state
        hurt_side_obj_char["f"] = 0
        hurt_side_obj_char[8] = 0
        -- update
        update_before_land()
    end
    res[17] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_ground_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
    character_uncommon_init
)
    local res = {}
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 23
    res["block_type"] = "normal"
    res[0] = function()
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
    res[7] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 3
    end
    res[12] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 2
    end
    res[15] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 1
    end
    res[18] = function()
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
    end
    res[19] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 0
    end
    res[23] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_air_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
            hurt_side_obj_char["velocity"][2] = 0
            hurt_side_obj_char["gravity"] = 2.5
            -- enemy_friend_interaction
            hurt_side_obj_char["throw_inv"] = true
            hurt_side_obj_char["throw_inv_countdown"] = res["anim_length"] + 5 - 13
            -- collide
            hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][6]
            hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][6]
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
    for i = 0,12 do
        res[i] = function()
            update_before_land()
        end
    end
    res["prop_f"] = "f"
    res["anim_length"] = 32
    res["block_type"] = "normal"
    res[0] = function()
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[1] = function()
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
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][6]
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][6]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 6
    end
    res[22] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][7]
        -- draw_correction
        hurt_side_obj_char[8] = 7
    end
    res[27] = function()
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
    end
    res[28] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][8]
        -- draw_correction
        hurt_side_obj_char[8] = 8
    end
    res[32] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_clean_hit_guard_crash_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
    character_uncommon_init
)
    local res = {}
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 35
    res["block_type"] = "guard_crash"
    res[0] = function()
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        hurt_side_obj_char["throw_inv_countdown"] = res["anim_length"]
        hurt_side_obj_char["projectile_inv"] = false
        hurt_side_obj_char["projectile_inv_countdown"] = 0
        -- frame_data
        hurt_side_obj_char["startup_frame"] = 0
        hurt_side_obj_char["active_frame"] = 0
        hurt_side_obj_char["recovery_frame"] = 0
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 0
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
        hurt_side_obj_char[8] = 1
    end
    res[7] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 2
    end
    res[21] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 3
    end
    res[27] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 4
    end
    res[30] = function()
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
    end
    res[35] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_4SP_S_H_at_the_steady_projectile_clean_hit_guard_crash_air_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
            hurt_side_obj_char["sprite_sheet"] = "1_4_7_air_block"
            hurt_side_obj_char["y"] = 0
            hurt_side_obj_char["f"] = 24
            hurt_side_obj_char["height"] = "stand"
            -- state_number
            hurt_side_obj_char["velocity"][2] = 0
            hurt_side_obj_char["gravity"] = 2.5
            -- enemy_friend_interaction
            hurt_side_obj_char["throw_inv"] = true
            hurt_side_obj_char["throw_inv_countdown"] = res["anim_length"] - 24
            -- collide
            hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data["1_4_7_air_block"][6]
            hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data["1_4_7_air_block"][6]
            hurt_side_obj_char["collision_ground_height_offset"] = 0
            -- draw_correction
            hurt_side_obj_char[8] = 6
            hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data["1_4_7_air_block"]
            -- insert_VFX
            insert_VFX_game_scene_stage_smoke_land_blow(
                hurt_side_obj_char,hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"]["1_4_7_air_block"][1],
                hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"]["1_4_7_air_block"][2],0.5,1,1,0
            )
        end
    end
    for i = 0,23 do
        res[i] = function()
            update_before_land()
        end
    end
    res["prop_f"] = "f"
    res["anim_length"] = 43
    res["block_type"] = "guard_crash"
    res[0] = function()
        -- state
        hurt_side_obj_char["sprite_sheet"] = "1_4_7_air_block_guard_crash"
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data["1_4_7_air_block_guard_crash"][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data["1_4_7_air_block_guard_crash"][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 0
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data["1_4_7_air_block_guard_crash"]
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[1] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 1
        -- update
        update_before_land()
    end
    res[5] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 2
        -- update
        update_before_land()
    end
    res[13] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 3
        -- update
        update_before_land()
    end
    res[23] = function()
        -- state
        hurt_side_obj_char["f"] = 22
        -- draw_correction
        hurt_side_obj_char[8] = 4
        -- update
        update_before_land()
    end
    res[24] = function()
        -- land_animation_start
    end
    res[27] = function()
        -- state
        hurt_side_obj_char["sprite_sheet"] = "1_4_7_air_block"
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data["1_4_7_air_block"][6]
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data["1_4_7_air_block"][6]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 6
    end
    res[33] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data["1_4_7_air_block"][7]
        -- draw_correction
        hurt_side_obj_char[8] = 7
    end
    res[38] = function()
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
    end
    res[39] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data["1_4_7_air_block"][8]
        -- draw_correction
        hurt_side_obj_char[8] = 8
    end
    res[43] = function()
        -- animation_end
    end
    return res
end
-- insert_projectile_game_scene_char_TRM_5UA_shot_loop
-- 1-8 type life x y velocity projectile_clash_type f
-- sprite_sheet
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
--                              hurt_block_VFX_insert_function
-- animation                    projectile_animation camera_x_shake_anim camera_y_shake_anim camera_enclosing_anim enclose_position_offset
-- update/update_sub_frame/draw
-- uncommon
-- projectile_init_fix
function insert_projectile_game_scene_char_TRM_5UA_shot_loop(hit_side_obj_char,hurt_side_obj_char,angle)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_projectile = {0,0,0,0.75,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local hit_side = hit_side_obj_char["player_side"]
    local hit_side_move_SFX_table = common_game_scene_get_SFX_move(hit_side)
    -- common
    obj_projectile["type"] = "projectile"
    obj_projectile["life"] = 5
    obj_projectile["x"] = hurt_side_obj_char["x"]
    obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char["sy"]*hurt_side_obj_char["pushbox"][4]/2
    obj_projectile["sx"] = 1 -- 逻辑朝向(与绘制缓存 [5] 分离)
    obj_projectile["sy"] = 1 -- 逻辑 y 缩放(与绘制缓存 [6] 分离)
    obj_projectile["velocity"] = {0,0}
    obj_projectile["projectile_clash_type"] = 0 -- -1: 只要接触双方同时必然消失 0: 不与其他飞道交互 1-3：飞行道具等级
    obj_projectile["f"] = -1
    -- 不使用 5H_miss_projectile / 5H_hit_projectile 美术资产, 不设置 sprite_sheet, draw 为空
    -- 命中VFX(insert_VFX_game_scene_char_TRM_5UA_loop_shot_hit)的旋转角, 由发射方传入
    obj_projectile["angle"] = angle or 0
    -- projectile_clashed_function_nil
    -- enemy_interact_function
    obj_projectile["hitbox_table"] = {}
    obj_projectile["hit_type"] = "strike"
    obj_projectile["hit_guard_type"] = "all"
    obj_projectile["hit_hurt_blockstop_countdown"] = 3
    obj_projectile["hit_damage"] = 300.0
    obj_projectile["hit_damage_correction_factor"] = 0.9
    obj_projectile["hit_heat_gain"] = 5.0
    obj_projectile["hit_wallbreak_damage"] = 20.0
    obj_projectile["hurt_heat_gain"] = 2.0
    obj_projectile["blocked_heat_gain"] = 8.0
    obj_projectile["block_heat_gain"] = 2.0
    obj_projectile["block_risk_gauge_gain"] = 25.0
    obj_projectile["FD_block_heat_drain"] = 5.0
    -- 受击只用浮空动画, 命中即击飞: stand/crouch/air/OTG 全部共用 air_and_OTG_hurt
    -- 不上墙不碎墙
    obj_projectile["stand_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown_recovery",
        2.5,5,1.0,-7.5,1.5,1.0,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["stand_block_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"4_stand_block_high","stand","5_stand_idle",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["crouch_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown_recovery",
        2.5,5,1.0,-7.5,1.5,1.0,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["crouch_block_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_crouch_block","crouch","1_2_3_crouch",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["air_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown_recovery",
        2.5,5,1.0,-7.5,1.5,1.0,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["air_block_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_air_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_4_7_air_block","air","5_stand_idle",
        12.5,5,1.00,-7.5,12.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["OTG_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown_recovery",
        2.5,5,1.0,-7.5,1.5,1.0,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["wallstick_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown_recovery",
        2.5,5,1.0,-7.5,1.5,1.0,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["projectile_active"] = false
    obj_projectile["projectile_counter_ver_function"] = common_game_scene_counter_ver0
    obj_projectile["hit_SFX"] = hit_side_move_SFX_table["5UA_projectile_loop_shot_hit"]
    obj_projectile["hit_block_SFX"] = hit_side_move_SFX_table["5UA_projectile_loop_shot_block"]
    obj_projectile["hit_counter_SFX"] = hit_side_move_SFX_table["5UA_projectile_loop_shot_counter"]
    obj_projectile["hit_whiff_SFX"] = hit_side_move_SFX_table["5UA_projectile_whiff"]
    obj_projectile["hurt_block_VFX_insert_function"] = insert_VFX_game_scene_char_block_ver1
    obj_projectile["enemy_interact_function"] = function()
        if collision_projectile_hit_confirm_test(obj_projectile,hurt_side_obj_char) then
            -- projectile_active
            obj_projectile["projectile_active"] = false
            -- block_test
            local hurt_side_block_bool = character_function_game_scene_TRM_shot_sys_at_the_ready_block_test(
                obj_projectile,hurt_side_obj_char
            )
            -- risk_gauge
            if hurt_side_obj_char["risk_gauge"][1] >= hurt_side_obj_char["risk_gauge"][2]
            and (not hurt_side_block_bool) then
                hurt_side_obj_char["hurt_state"] = "counter"
            end
            -- counter/hit/block
            if hurt_side_obj_char["hurt_state"] == "counter" then -- idle_unblock_punish_counter_GP_parry
                -- state_number
                obj_projectile["hit_damage"] = obj_projectile["hit_damage"]*1.1
                -- insert_VFX
                insert_VFX_game_scene_char_TRM_5UA_loop_shot_hit(
                    hit_side_obj_char,hurt_side_obj_char,obj_projectile["angle"]
                )
                -- play_SFX
                play_audio_obj(obj_projectile["hit_counter_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            elseif not hurt_side_block_bool then
                -- insert_VFX
                insert_VFX_game_scene_char_TRM_5UA_loop_shot_hit(
                    hit_side_obj_char,hurt_side_obj_char,obj_projectile["angle"]
                )
                -- play_SFX
                play_audio_obj(obj_projectile["hit_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            elseif hurt_side_block_bool then
                -- insert_VFX
                insert_VFX_game_scene_char_TRM_5UA_loop_shot_hit(
                    hit_side_obj_char,hurt_side_obj_char,obj_projectile["angle"]
                )
                -- play_SFX
                play_audio_obj(obj_projectile["hit_block_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            end
            -- common_hurt_function
            common_game_scene_projectile_hurt_function(hit_side_obj_char,hurt_side_obj_char,obj_projectile)
        end
    end
    -- friendly_interact_function_nil
    -- friction_update_function_nil
    -- gravity_update_function_nil
    -- animation
        -- projectile_animation
        -- this projectile is spwaned by an attchment of charcter,so the animation is init and play at same frame with spawning.
    obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_main(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile
    )
    init_character_anim_with(
        obj_projectile,obj_projectile["projectile_animation"]
    )
        -- camera_animation
    obj_projectile["camera_x_shake_anim"] = nil
    obj_projectile["camera_y_shake_anim"] = nil
    obj_projectile["camera_enclosing_anim"] = nil
    obj_projectile["enclose_position_offset"] = nil
    obj_projectile["camera_x_shake_anim"],obj_projectile["camera_y_shake_anim"] =
    common_game_scene_hit_load_camera_shake_anim(0.25,15)
    obj_projectile["camera_enclosing_anim"] = common_game_scene_load_camera_enclose_anim_nil()
    -- update
    obj_projectile["update"] = function()
        obj_projectile["x"] = hurt_side_obj_char["x"]
        obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char["sy"]*hurt_side_obj_char["pushbox"][4]/2
        character_animator(
            obj_projectile,obj_projectile["projectile_animation"]
        )
        obj_projectile["life"] = obj_projectile["life"] - 1
    end
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = function()
        obj_projectile["x"] = hurt_side_obj_char["x"]
        obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char["sy"]*hurt_side_obj_char["pushbox"][4]/2
    end
    -- draw
    obj_projectile["draw"] = function()
        -- 不使用 5H_miss_projectile 美术资产, 不进行实际绘制
    end
    -- uncommon_nil
    -- projectile_init_fix
    obj_projectile[1] = obj_projectile["x"]
    obj_projectile[2] = obj_projectile["y"]
    obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
    obj_projectile[6] = obj_projectile["sy"]
    obj_projectile["hitbox_table"] = {{0,0,200,200}}
    obj_projectile["projectile_active"] = true
    -- insert_projectile
    table.insert(hit_side_obj_char["projectile_front_table"],obj_projectile)
end
function load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_main(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 5
    res[0] = function()
        -- draw_correction
        obj_projectile[8] = 0
        -- play_SFX
        play_audio_obj(obj_projectile["hit_whiff_SFX"])
    end
    res[2] = function()
        -- collide
        obj_projectile["hitbox_table"] = {}
        obj_projectile["projectile_active"] = false
    end
    res[5] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_ground_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
        -- insert_VFX
        insert_VFX_game_scene_stage_smoke_horizontal_shot(
            hurt_side_obj_char,hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][1],
            hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][2],0.5,-1,1,0
        )
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[4] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 3
    end
    res[7] = function()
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
function load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_air_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
            hurt_side_obj_char["throw_inv"] = true
            hurt_side_obj_char["throw_inv_countdown"] = res["anim_length"] + 5 - 13
            hurt_side_obj_char["friction"] = 7
            hurt_side_obj_char["gravity"] = 2.5
            -- collide
            hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][6]
            hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][6]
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
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][6]
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][6]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 6
    end
    res[22] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][7]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][8]
        -- draw_correction
        hurt_side_obj_char[8] = 8
    end
    res[32] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_air_and_OTG_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 0
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][1]
        -- draw_correction
        hurt_side_obj_char[8] = 2
        -- update
        update_before_land()
    end
    res[9] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][3]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][5]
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
            hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][7]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][8]
        -- draw_correction
        hurt_side_obj_char[8] = 8
        -- update
        update_before_land()
    end
    res[27] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][9]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][9]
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
-- insert_projectile_game_scene_char_TRM_5UA_last_blast
-- 1-8 type life x y velocity projectile_clash_type f
-- sprite_sheet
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
--                              hurt_block_VFX_insert_function
-- animation                    projectile_animation camera_x_shake_anim camera_y_shake_anim camera_enclosing_anim enclose_position_offset
-- update/update_sub_frame/draw
-- uncommon wallbreaks
-- projectile_init_fix
function insert_projectile_game_scene_char_TRM_5UA_last_blast(hit_side_obj_char,hurt_side_obj_char,wallbreaks)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_projectile = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local hit_side = hit_side_obj_char["player_side"]
    local hit_side_projectile_sprite_sheet_table = common_game_scene_get_projectile_sprite_sheet_table(hit_side)
    local hit_side_move_SFX_table = common_game_scene_get_SFX_move(hit_side)
    -- common
    obj_projectile["type"] = "projectile"
    obj_projectile["life"] = 24 -- 12 帧, 每 2 tick 换 1 帧(60fps 下等效 30fps)
    obj_projectile["x"] = hurt_side_obj_char["x"]
    obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char["sy"]*hurt_side_obj_char["pushbox"][4]/2
    obj_projectile["sx"] = 1 -- 逻辑朝向(与绘制缓存 [5] 分离)
    obj_projectile["sy"] = 1 -- 逻辑 y 缩放(与绘制缓存 [6] 分离)
    obj_projectile["velocity"] = {0,0}
    obj_projectile["projectile_clash_type"] = 0 -- -1: 只要接触双方同时必然消失 0: 不与其他飞道交互 1-3：飞行道具等级
    obj_projectile["f"] = -1
    obj_projectile["sprite_sheet"] = "5UA_last_blast_projectile"
    -- projectile_clashed_function_nil
    -- enemy_interact_function
    obj_projectile["hitbox_table"] = {}
    obj_projectile["hit_type"] = "strike"
    obj_projectile["hit_guard_type"] = "all"
    obj_projectile["hit_hurt_blockstop_countdown"] = 1
    obj_projectile["hit_damage"] = 300.0
    obj_projectile["hit_damage_correction_factor"] = 0.9
    obj_projectile["hit_heat_gain"] = 5.0
    obj_projectile["hit_wallbreak_damage"] = 20.0
    obj_projectile["hurt_heat_gain"] = 2.0
    obj_projectile["blocked_heat_gain"] = 8.0
    obj_projectile["block_heat_gain"] = 2.0
    obj_projectile["block_risk_gauge_gain"] = 25.0
    obj_projectile["FD_block_heat_drain"] = 5.0
    -- 受击动画类型与 shot_loop 一致: 全部高度共用 air_and_OTG_hurt(浮空击飞)
    -- 具体击飞速度/阻力/重力等先沿用 shot_loop 的数值, 之后可单独调整
    obj_projectile["stand_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.125,-37.5,2.5,1.07,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -12,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() 
            hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200)
            hurt_side_obj_char["wallhurt_wallstickable"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = wallbreaks
        end
    )
    obj_projectile["stand_block_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"4_stand_block_high","stand","5_stand_idle",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["crouch_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.125,-37.5,2.5,1.07,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -12,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() 
            hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200)
            hurt_side_obj_char["wallhurt_wallstickable"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = wallbreaks
        end
    )
    obj_projectile["crouch_block_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_crouch_block","crouch","1_2_3_crouch",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["air_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.125,-37.5,2.5,1.07,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -12,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() 
            hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200)
            hurt_side_obj_char["wallhurt_wallstickable"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = wallbreaks
        end
    )
    obj_projectile["air_block_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_air_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_4_7_air_block","air","5_stand_idle",
        12.5,5,1.00,-7.5,12.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["OTG_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.125,-37.5,2.5,1.07,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -12,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() 
            hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200)
            hurt_side_obj_char["wallhurt_wallstickable"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = wallbreaks
        end
    )
    obj_projectile["wallstick_hurt_animation"] = load_game_scene_anim_char_common_0_general_hurt_wallbreak(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true
    )
    obj_projectile["projectile_active"] = false
    obj_projectile["projectile_counter_ver_function"] = common_game_scene_counter_ver0
    obj_projectile["hit_SFX"] = hit_side_move_SFX_table["5UA_projectile_loop_shot_hit"] -- 暂时沿用 5UA 射击循环音效
    obj_projectile["hit_block_SFX"] = hit_side_move_SFX_table["5UA_projectile_loop_shot_block"]
    obj_projectile["hit_counter_SFX"] = hit_side_move_SFX_table["5UA_projectile_loop_shot_counter"]
    obj_projectile["hit_whiff_SFX"] = hit_side_move_SFX_table["5UA_projectile_whiff"]
    obj_projectile["hurt_block_VFX_insert_function"] = insert_VFX_game_scene_char_block_ver1
    obj_projectile["enemy_interact_function"] = function()
        if collision_projectile_hit_confirm_test(obj_projectile,hurt_side_obj_char) then
            -- projectile_active
            obj_projectile["projectile_active"] = false
            -- block_test
            local hurt_side_block_bool = character_function_game_scene_TRM_shot_sys_at_the_ready_block_test(
                obj_projectile,hurt_side_obj_char
            )
            -- risk_gauge
            if hurt_side_obj_char["risk_gauge"][1] >= hurt_side_obj_char["risk_gauge"][2]
            and (not hurt_side_block_bool) then
                hurt_side_obj_char["hurt_state"] = "counter"
            end
            -- counter/hit/block
            if hurt_side_obj_char["hurt_state"] == "counter" then -- idle_unblock_punish_counter_GP_parry
                -- state_number
                obj_projectile["hit_damage"] = obj_projectile["hit_damage"]*1.1
                -- play_SFX
                play_audio_obj(obj_projectile["hit_counter_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            elseif not hurt_side_block_bool then
                -- play_SFX
                play_audio_obj(obj_projectile["hit_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            elseif hurt_side_block_bool then
                -- play_SFX
                play_audio_obj(obj_projectile["hit_block_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            end
            -- common_hurt_function
            common_game_scene_projectile_hurt_function(hit_side_obj_char,hurt_side_obj_char,obj_projectile)
        end
    end
    -- friendly_interact_function_nil
    -- friction_update_function_nil
    -- gravity_update_function_nil
    -- animation
        -- projectile_animation
        -- this projectile is spwaned by an attchment of charcter,so the animation is init and play at same frame with spawning.
    obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_main(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile
    )
    init_character_anim_with(
        obj_projectile,obj_projectile["projectile_animation"]
    )
        -- camera_animation
    obj_projectile["camera_x_shake_anim"] = nil
    obj_projectile["camera_y_shake_anim"] = nil
    obj_projectile["camera_enclosing_anim"] = nil
    obj_projectile["enclose_position_offset"] = nil
    obj_projectile["camera_x_shake_anim"],obj_projectile["camera_y_shake_anim"] =
    common_game_scene_hit_load_camera_shake_anim(0.25,15)
    obj_projectile["camera_enclosing_anim"] = common_game_scene_load_camera_enclose_anim_nil()
    -- update
    obj_projectile["update"] = function()
        character_animator(
            obj_projectile,obj_projectile["projectile_animation"]
        )
        obj_projectile["life"] = obj_projectile["life"] - 1
    end
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = function()
    end
    -- draw
    obj_projectile["draw"] = function()
        local image_sprite_sheet = hit_side_projectile_sprite_sheet_table[obj_projectile["sprite_sheet"]]
        -- 贴图 1000x1000, 视觉中心在帧中心(500,500); 绘制坐标为左上角
        obj_projectile[1] = obj_projectile["x"] - obj_projectile["sx"]*500
        obj_projectile[2] = obj_projectile["y"] - obj_projectile["sy"]*500
        obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
        obj_projectile[6] = obj_projectile["sy"]
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    -- uncommon
    -- projectile_init_fix
    obj_projectile[1] = obj_projectile["x"] - obj_projectile["sx"]*500
    obj_projectile[2] = obj_projectile["y"] - obj_projectile["sy"]*500
    obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
    obj_projectile[6] = obj_projectile["sy"]
    -- hitbox 依据美术资产实体范围(alpha>128 约 790~870px)取 800x800, 中心对齐帧中心
    obj_projectile["hitbox_table"] = {{0,0,800,800}}
    obj_projectile["projectile_active"] = true
    -- insert_projectile
    table.insert(hit_side_obj_char["projectile_front_table"],obj_projectile)
end
function load_game_scene_anim_char_TRM_5UA_last_blast_projectile_main(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 24
    for i = 0,11 do
        res[i*2] = function()
            -- draw_correction
            obj_projectile[8] = i
        end
    end
    res[0] = function()
        -- draw_correction
        obj_projectile[8] = 0
        -- play_SFX
        play_audio_obj(obj_projectile["hit_whiff_SFX"])
    end
    res[16] = function()
        -- collide
        obj_projectile["hitbox_table"] = {}
        obj_projectile["projectile_active"] = false
        -- draw_correction
        obj_projectile[8] = 8
    end
    res[24] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_5UA_last_blast_projectile_ground_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
function load_game_scene_anim_char_TRM_5UA_last_blast_projectile_air_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
            hurt_side_obj_char["throw_inv"] = true
            hurt_side_obj_char["throw_inv_countdown"] = res["anim_length"] + 5 - 13
            hurt_side_obj_char["friction"] = 7
            hurt_side_obj_char["gravity"] = 2.5
            -- collide
            hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][6]
            hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][6]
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
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][6]
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][6]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 6
    end
    res[22] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][7]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][8]
        -- draw_correction
        hurt_side_obj_char[8] = 8
    end
    res[32] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_5UA_last_blast_projectile_air_and_OTG_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 0
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][1]
        -- draw_correction
        hurt_side_obj_char[8] = 2
        -- update
        update_before_land()
    end
    res[9] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][3]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][5]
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
            hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][7]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][8]
        -- draw_correction
        hurt_side_obj_char[8] = 8
        -- update
        update_before_land()
    end
    res[27] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][9]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][9]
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
-- insert_projectile_game_scene_char_TRM_5UA_last_explosion
-- 1-8 type life x y velocity projectile_clash_type f
-- sprite_sheet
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
--                              hurt_block_VFX_insert_function
-- animation                    projectile_animation camera_x_shake_anim camera_y_shake_anim camera_enclosing_anim enclose_position_offset
-- update/update_sub_frame/draw
-- uncommon
-- projectile_init_fix
function insert_projectile_game_scene_char_TRM_5UA_last_explosion(hit_side_obj_char,hurt_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_projectile = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local hit_side = hit_side_obj_char["player_side"]
    local hit_side_projectile_sprite_sheet_table = common_game_scene_get_projectile_sprite_sheet_table(hit_side)
    local hit_side_move_SFX_table = common_game_scene_get_SFX_move(hit_side)
    -- common
    obj_projectile["type"] = "projectile"
    obj_projectile["life"] = 32 -- 16 帧, 每 2 tick 换 1 帧(60fps 下等效 30fps)
    obj_projectile["x"] = hurt_side_obj_char["x"]
    obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char["sy"]*hurt_side_obj_char["pushbox"][4]/2
    obj_projectile["sx"] = 1 -- 逻辑朝向(与绘制缓存 [5] 分离)
    obj_projectile["sy"] = 1 -- 逻辑 y 缩放(与绘制缓存 [6] 分离)
    obj_projectile["velocity"] = {0,0}
    obj_projectile["projectile_clash_type"] = 0 -- -1: 只要接触双方同时必然消失 0: 不与其他飞道交互 1-3：飞行道具等级
    obj_projectile["f"] = -1
    obj_projectile["sprite_sheet"] = "5UA_last_explosion_projectile"
    -- projectile_clashed_function_nil
    -- enemy_interact_function
    obj_projectile["hitbox_table"] = {}
    obj_projectile["hit_type"] = "strike"
    obj_projectile["hit_guard_type"] = "all"
    obj_projectile["hit_hurt_blockstop_countdown"] = 1
    obj_projectile["hit_damage"] = 300.0
    obj_projectile["hit_damage_correction_factor"] = 0.9
    obj_projectile["hit_heat_gain"] = 5.0
    obj_projectile["hit_wallbreak_damage"] = 20.0
    obj_projectile["hurt_heat_gain"] = 2.0
    obj_projectile["blocked_heat_gain"] = 8.0
    obj_projectile["block_heat_gain"] = 2.0
    obj_projectile["block_risk_gauge_gain"] = 25.0
    obj_projectile["FD_block_heat_drain"] = 5.0
    -- 受击动画类型与 shot_loop 一致: 全部高度共用 air_and_OTG_hurt(浮空击飞)
    -- 具体击飞速度/阻力/重力等先沿用 shot_loop 的数值, 之后可单独调整
    obj_projectile["stand_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_last_explosion_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.125,-37.5,2.5,1.07,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -12,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["stand_block_animation"] = load_game_scene_anim_char_TRM_5UA_last_explosion_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"4_stand_block_high","stand","5_stand_idle",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["crouch_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_last_explosion_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.125,-37.5,2.5,1.07,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -12,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["crouch_block_animation"] = load_game_scene_anim_char_TRM_5UA_last_explosion_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_crouch_block","crouch","1_2_3_crouch",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["air_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_last_explosion_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.125,-37.5,2.5,1.07,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -12,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["air_block_animation"] = load_game_scene_anim_char_TRM_5UA_last_explosion_projectile_air_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_4_7_air_block","air","5_stand_idle",
        12.5,5,1.00,-7.5,12.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["OTG_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_last_explosion_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.125,-37.5,2.5,1.07,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -12,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["wallstick_hurt_animation"] = load_game_scene_anim_char_common_0_general_hurt_wallbreak(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true
    )
    obj_projectile["projectile_active"] = false
    obj_projectile["projectile_counter_ver_function"] = common_game_scene_counter_ver0
    obj_projectile["hit_SFX"] = hit_side_move_SFX_table["5UA_projectile_loop_shot_hit"] -- 暂时沿用 5UA 射击循环音效
    obj_projectile["hit_block_SFX"] = hit_side_move_SFX_table["5UA_projectile_loop_shot_block"]
    obj_projectile["hit_counter_SFX"] = hit_side_move_SFX_table["5UA_projectile_loop_shot_counter"]
    obj_projectile["hit_whiff_SFX"] = hit_side_move_SFX_table["5UA_projectile_whiff"]
    obj_projectile["hurt_block_VFX_insert_function"] = insert_VFX_game_scene_char_block_ver1
    obj_projectile["enemy_interact_function"] = function()
        if collision_projectile_hit_confirm_test(obj_projectile,hurt_side_obj_char) then
            -- projectile_active
            obj_projectile["projectile_active"] = false
            -- block_test
            local hurt_side_block_bool = character_function_game_scene_TRM_shot_sys_at_the_ready_block_test(
                obj_projectile,hurt_side_obj_char
            )
            -- risk_gauge
            if hurt_side_obj_char["risk_gauge"][1] >= hurt_side_obj_char["risk_gauge"][2]
            and (not hurt_side_block_bool) then
                hurt_side_obj_char["hurt_state"] = "counter"
            end
            -- counter/hit/block
            if hurt_side_obj_char["hurt_state"] == "counter" then -- idle_unblock_punish_counter_GP_parry
                -- state_number
                obj_projectile["hit_damage"] = obj_projectile["hit_damage"]*1.1
                -- play_SFX
                play_audio_obj(obj_projectile["hit_counter_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            elseif not hurt_side_block_bool then
                -- play_SFX
                play_audio_obj(obj_projectile["hit_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            elseif hurt_side_block_bool then
                -- play_SFX
                play_audio_obj(obj_projectile["hit_block_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            end
            -- common_hurt_function
            common_game_scene_projectile_hurt_function(hit_side_obj_char,hurt_side_obj_char,obj_projectile)
        end
    end
    -- friendly_interact_function_nil
    -- friction_update_function_nil
    -- gravity_update_function_nil
    -- animation
        -- projectile_animation
        -- this projectile is spwaned by an attchment of charcter,so the animation is init and play at same frame with spawning.
    obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_5UA_last_explosion_projectile_main(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile
    )
    init_character_anim_with(
        obj_projectile,obj_projectile["projectile_animation"]
    )
        -- camera_animation
    obj_projectile["camera_x_shake_anim"] = nil
    obj_projectile["camera_y_shake_anim"] = nil
    obj_projectile["camera_enclosing_anim"] = nil
    obj_projectile["enclose_position_offset"] = nil
    obj_projectile["camera_x_shake_anim"],obj_projectile["camera_y_shake_anim"] =
    common_game_scene_hit_load_camera_shake_anim(0.25,15)
    obj_projectile["camera_enclosing_anim"] = common_game_scene_load_camera_enclose_anim_nil()
    -- update
    obj_projectile["update"] = function()
        character_animator(
            obj_projectile,obj_projectile["projectile_animation"]
        )
        obj_projectile["life"] = obj_projectile["life"] - 1
    end
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = function()
    end
    -- draw
    obj_projectile["draw"] = function()
        local image_sprite_sheet = hit_side_projectile_sprite_sheet_table[obj_projectile["sprite_sheet"]]
        -- 贴图 1000x1000, 视觉中心在帧中心(500,500); 绘制坐标为左上角
        obj_projectile[1] = obj_projectile["x"] - obj_projectile["sx"]*500
        obj_projectile[2] = obj_projectile["y"] - obj_projectile["sy"]*500
        obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
        obj_projectile[6] = obj_projectile["sy"]
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    -- uncommon
    -- projectile_init_fix
    obj_projectile[1] = obj_projectile["x"] - obj_projectile["sx"]*500
    obj_projectile[2] = obj_projectile["y"] - obj_projectile["sy"]*500
    obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
    obj_projectile[6] = obj_projectile["sy"]
    -- hitbox 依据美术资产实体范围(alpha>128 约 745px)取 760x760, 中心对齐帧中心
    obj_projectile["hitbox_table"] = {{0,0,760,760}}
    obj_projectile["projectile_active"] = true
    -- insert_projectile
    table.insert(hit_side_obj_char["projectile_front_table"],obj_projectile)
end
function load_game_scene_anim_char_TRM_5UA_last_explosion_projectile_main(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 32
    for i = 0,15 do
        res[i*2] = function()
            -- draw_correction
            obj_projectile[8] = i
        end
    end
    res[0] = function()
        -- draw_correction
        obj_projectile[8] = 0
        -- play_SFX
        play_audio_obj(obj_projectile["hit_whiff_SFX"])
    end
    res[26] = function()
        -- collide
        obj_projectile["hitbox_table"] = {}
        obj_projectile["projectile_active"] = false
        -- draw_correction
        obj_projectile[8] = 13
    end
    res[32] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_5UA_last_explosion_projectile_ground_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
function load_game_scene_anim_char_TRM_5UA_last_explosion_projectile_air_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
            hurt_side_obj_char["throw_inv"] = true
            hurt_side_obj_char["throw_inv_countdown"] = res["anim_length"] + 5 - 13
            hurt_side_obj_char["friction"] = 7
            hurt_side_obj_char["gravity"] = 2.5
            -- collide
            hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][6]
            hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][6]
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
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][6]
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][6]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 6
    end
    res[22] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][7]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][8]
        -- draw_correction
        hurt_side_obj_char[8] = 8
    end
    res[32] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_5UA_last_explosion_projectile_air_and_OTG_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
            fix_direction,velocity_center
        )
        common_game_scene_projectile_apply_damage(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"hurt",false
        )
        -- enemy_friend_interaction
        hurt_side_obj_char["wallhurt_wallstick_on_side"] = 0
        hurt_side_obj_char["wallhurt_wallstickable"] = true
        hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = true
        hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = true
        hurt_side_obj_char["wallhurt_wallbreak_adv"] = true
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 0
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][1]
        -- draw_correction
        hurt_side_obj_char[8] = 2
        -- update
        update_before_land()
    end
    res[9] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][3]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][5]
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
            hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][7]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][8]
        -- draw_correction
        hurt_side_obj_char[8] = 8
        -- update
        update_before_land()
    end
    res[27] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][9]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][9]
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
-- insert_projectile_game_scene_char_TRM_5UA_hit_blast
-- 1-8 type life x y velocity projectile_clash_type f
-- sprite_sheet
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
--                              hurt_block_VFX_insert_function
-- animation                    projectile_animation camera_x_shake_anim camera_y_shake_anim camera_enclosing_anim enclose_position_offset
-- update/update_sub_frame/draw
-- uncommon
-- projectile_init_fix
function insert_projectile_game_scene_char_TRM_5UA_hit_blast(hit_side_obj_char,hurt_side_obj_char,x_offset,y_offset,angle)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_projectile = {0,0,0,0.75,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local hit_side = hit_side_obj_char["player_side"]
    local hit_side_move_SFX_table = common_game_scene_get_SFX_move(hit_side)
    -- common
    obj_projectile["type"] = "projectile"
    obj_projectile["life"] = 5
    obj_projectile["x"] = hurt_side_obj_char["x"]
    obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char["sy"]*hurt_side_obj_char["pushbox"][4]/2
    obj_projectile["sx"] = 1 -- 逻辑朝向(与绘制缓存 [5] 分离)
    obj_projectile["sy"] = 1 -- 逻辑 y 缩放(与绘制缓存 [6] 分离)
    obj_projectile["velocity"] = {0,0}
    obj_projectile["projectile_clash_type"] = 0 -- -1: 只要接触双方同时必然消失 0: 不与其他飞道交互 1-3：飞行道具等级
    obj_projectile["f"] = -1
    -- 不使用 5H_miss_projectile / 5H_hit_projectile 美术资产, 不设置 sprite_sheet, draw 为空
    -- 命中VFX(insert_VFX_game_scene_char_TRM_5UA_loop_shot_hit)的旋转角, 由发射方传入
    obj_projectile["angle"] = angle or 0
    -- projectile_clashed_function_nil
    -- enemy_interact_function
    obj_projectile["hitbox_table"] = {}
    obj_projectile["hit_type"] = "strike"
    obj_projectile["hit_guard_type"] = "all"
    obj_projectile["hit_hurt_blockstop_countdown"] = 3
    obj_projectile["hit_damage"] = 300.0
    obj_projectile["hit_damage_correction_factor"] = 0.9
    obj_projectile["hit_heat_gain"] = 5.0
    obj_projectile["hit_wallbreak_damage"] = 20.0
    obj_projectile["hurt_heat_gain"] = 2.0
    obj_projectile["blocked_heat_gain"] = 8.0
    obj_projectile["block_heat_gain"] = 2.0
    obj_projectile["block_risk_gauge_gain"] = 25.0
    obj_projectile["FD_block_heat_drain"] = 5.0
    -- 受击只用浮空动画, 命中即击飞: stand/crouch/air/OTG 全部共用 air_and_OTG_hurt
    -- 不上墙不碎墙
    obj_projectile["stand_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown_recovery",
        2.5,5,1.0,-7.5,1.5,1.0,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["stand_block_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"4_stand_block_high","stand","5_stand_idle",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["crouch_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown_recovery",
        2.5,5,1.0,-7.5,1.5,1.0,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["crouch_block_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_crouch_block","crouch","1_2_3_crouch",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["air_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown_recovery",
        2.5,5,1.0,-7.5,1.5,1.0,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["air_block_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_air_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_4_7_air_block","air","5_stand_idle",
        12.5,5,1.00,-7.5,12.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["OTG_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown_recovery",
        2.5,5,1.0,-7.5,1.5,1.0,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["wallstick_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown_recovery",
        2.5,5,1.0,-7.5,1.5,1.0,
        nil,
        load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_soft_recovery_ground","stand","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200) end
    )
    obj_projectile["projectile_active"] = false
    obj_projectile["projectile_counter_ver_function"] = common_game_scene_counter_ver0
    obj_projectile["hit_SFX"] = hit_side_move_SFX_table["5UA_projectile_loop_shot_hit"]
    obj_projectile["hit_block_SFX"] = hit_side_move_SFX_table["5UA_projectile_loop_shot_block"]
    obj_projectile["hit_counter_SFX"] = hit_side_move_SFX_table["5UA_projectile_loop_shot_counter"]
    obj_projectile["hit_whiff_SFX"] = hit_side_move_SFX_table["5UA_projectile_whiff"]
    obj_projectile["hurt_block_VFX_insert_function"] = insert_VFX_game_scene_char_block_ver1
    obj_projectile["enemy_interact_function"] = function()
        if collision_projectile_hit_confirm_test(obj_projectile,hurt_side_obj_char) then
            -- projectile_active
            obj_projectile["projectile_active"] = false
            -- block_test
            local hurt_side_block_bool = character_function_game_scene_TRM_shot_sys_at_the_ready_block_test(
                obj_projectile,hurt_side_obj_char
            )
            -- risk_gauge
            if hurt_side_obj_char["risk_gauge"][1] >= hurt_side_obj_char["risk_gauge"][2]
            and (not hurt_side_block_bool) then
                hurt_side_obj_char["hurt_state"] = "counter"
            end
            -- counter/hit/block
            if hurt_side_obj_char["hurt_state"] == "counter" then -- idle_unblock_punish_counter_GP_parry
                -- state_number
                obj_projectile["hit_damage"] = obj_projectile["hit_damage"]*1.1
                -- insert_VFX
                insert_VFX_game_scene_char_TRM_5UA_loop_shot_hit(
                    hit_side_obj_char,hurt_side_obj_char,obj_projectile["angle"]
                )
                -- play_SFX
                play_audio_obj(obj_projectile["hit_counter_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            elseif not hurt_side_block_bool then
                -- insert_VFX
                insert_VFX_game_scene_char_TRM_5UA_loop_shot_hit(
                    hit_side_obj_char,hurt_side_obj_char,obj_projectile["angle"]
                )
                -- play_SFX
                play_audio_obj(obj_projectile["hit_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            elseif hurt_side_block_bool then
                -- insert_VFX
                insert_VFX_game_scene_char_TRM_5UA_loop_shot_hit(
                    hit_side_obj_char,hurt_side_obj_char,obj_projectile["angle"]
                )
                -- play_SFX
                play_audio_obj(obj_projectile["hit_block_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            end
            -- common_hurt_function
            common_game_scene_projectile_hurt_function(hit_side_obj_char,hurt_side_obj_char,obj_projectile)
        end
    end
    -- friendly_interact_function_nil
    -- friction_update_function_nil
    -- gravity_update_function_nil
    -- animation
        -- projectile_animation
        -- this projectile is spwaned by an attchment of charcter,so the animation is init and play at same frame with spawning.
    obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_5UA_shot_loop_projectile_main(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile
    )
    init_character_anim_with(
        obj_projectile,obj_projectile["projectile_animation"]
    )
        -- camera_animation
    obj_projectile["camera_x_shake_anim"] = nil
    obj_projectile["camera_y_shake_anim"] = nil
    obj_projectile["camera_enclosing_anim"] = nil
    obj_projectile["enclose_position_offset"] = nil
    obj_projectile["camera_x_shake_anim"],obj_projectile["camera_y_shake_anim"] =
    common_game_scene_hit_load_camera_shake_anim(0.25,15)
    obj_projectile["camera_enclosing_anim"] = common_game_scene_load_camera_enclose_anim_nil()
    -- update
    obj_projectile["update"] = function()
        obj_projectile["x"] = hurt_side_obj_char["x"]
        obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char["sy"]*hurt_side_obj_char["pushbox"][4]/2
        character_animator(
            obj_projectile,obj_projectile["projectile_animation"]
        )
        obj_projectile["life"] = obj_projectile["life"] - 1
    end
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = function()
        obj_projectile["x"] = hurt_side_obj_char["x"]
        obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char["sy"]*hurt_side_obj_char["pushbox"][4]/2
    end
    -- draw
    obj_projectile["draw"] = function()
        -- 不使用 5H_miss_projectile 美术资产, 不进行实际绘制
    end
    -- uncommon_nil
    -- projectile_init_fix
    obj_projectile[1] = obj_projectile["x"]
    obj_projectile[2] = obj_projectile["y"]
    obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
    obj_projectile[6] = obj_projectile["sy"]
    obj_projectile["hitbox_table"] = {{0,0,200,200}}
    obj_projectile["projectile_active"] = true
    -- insert_projectile
    table.insert(hit_side_obj_char["projectile_front_table"],obj_projectile)
end
function load_game_scene_anim_char_TRM_5UA_hit_blast_projectile_main(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 5
    res[0] = function()
        -- draw_correction
        obj_projectile[8] = 0
        -- play_SFX
        play_audio_obj(obj_projectile["hit_whiff_SFX"])
    end
    res[2] = function()
        -- collide
        obj_projectile["hitbox_table"] = {}
        obj_projectile["projectile_active"] = false
    end
    res[5] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_5UA_hit_blast_projectile_ground_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
        -- insert_VFX
        insert_VFX_game_scene_stage_smoke_horizontal_shot(
            hurt_side_obj_char,hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][1],
            hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][2],0.5,-1,1,0
        )
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[4] = function()
        -- draw_correction
        hurt_side_obj_char[8] = 3
    end
    res[7] = function()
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
function load_game_scene_anim_char_TRM_5UA_hit_blast_projectile_air_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
            hurt_side_obj_char["throw_inv"] = true
            hurt_side_obj_char["throw_inv_countdown"] = res["anim_length"] + 5 - 13
            hurt_side_obj_char["friction"] = 7
            hurt_side_obj_char["gravity"] = 2.5
            -- collide
            hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][6]
            hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][6]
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
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][6]
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][6]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 6
    end
    res[22] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][7]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][8]
        -- draw_correction
        hurt_side_obj_char[8] = 8
    end
    res[32] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_5UA_hit_blast_projectile_ground_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
    character_uncommon_init
)
    local res = {}
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 15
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
            fix_direction,velocity_center
        )
        common_game_scene_projectile_apply_damage(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"hurt",false
        )
        -- enemy_friend_interaction
        hurt_side_obj_char["wallhurt_wallstick_on_side"] = 0
        hurt_side_obj_char["wallhurt_wallstickable"] = true
        hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = true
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        common_game_scene_hurt_animation_oscillator_obj_8(hurt_side_obj_char,0,1)
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
        -- insert_VFX
        insert_VFX_game_scene_stage_smoke_horizontal_shot(
            hurt_side_obj_char,hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][1],
            hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][2],0.5,-1,1,0
        )
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[1] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][2]
        -- draw_correction
        hurt_side_obj_char[8] = 2
    end
    res[10] = function()
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
    end
    res[11] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][1]
        -- draw_correction
        hurt_side_obj_char[8] = 1
    end
    res[13] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        -- draw_correction
        hurt_side_obj_char[8] = 0
    end
    res[15] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_5UA_hit_blast_projectile_air_and_OTG_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 0
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][1]
        -- draw_correction
        hurt_side_obj_char[8] = 2
        -- update
        update_before_land()
    end
    res[9] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][3]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][5]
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
            hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][7]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][8]
        -- draw_correction
        hurt_side_obj_char[8] = 8
        -- update
        update_before_land()
    end
    res[27] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][9]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][9]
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
-- insert_projectile_game_scene_char_TRM_5UA_hit_blast_mass
-- 1-8 type life x y velocity projectile_clash_type f
-- sprite_sheet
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
--                              hurt_block_VFX_insert_function
-- animation                    projectile_animation camera_x_shake_anim camera_y_shake_anim camera_enclosing_anim enclose_position_offset
-- update/update_sub_frame/draw
-- uncommon wallbreaks
-- projectile_init_fix
function insert_projectile_game_scene_char_TRM_5UA_hit_blast_mass(hit_side_obj_char,hurt_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_projectile = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local hit_side = hit_side_obj_char["player_side"]
    local hit_side_projectile_sprite_sheet_table = common_game_scene_get_projectile_sprite_sheet_table(hit_side)
    local hit_side_move_SFX_table = common_game_scene_get_SFX_move(hit_side)
    -- common
    obj_projectile["type"] = "projectile"
    obj_projectile["life"] = 24 -- 12 帧, 每 2 tick 换 1 帧(60fps 下等效 30fps)
    obj_projectile["x"] = hurt_side_obj_char["x"]
    obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char["sy"]*hurt_side_obj_char["pushbox"][4]/2
    obj_projectile["sx"] = 1 -- 逻辑朝向(与绘制缓存 [5] 分离)
    obj_projectile["sy"] = 1 -- 逻辑 y 缩放(与绘制缓存 [6] 分离)
    obj_projectile["velocity"] = {0,0}
    obj_projectile["projectile_clash_type"] = 0 -- -1: 只要接触双方同时必然消失 0: 不与其他飞道交互 1-3：飞行道具等级
    obj_projectile["f"] = -1
    obj_projectile["sprite_sheet"] = "5UA_last_blast_projectile"
    -- projectile_clashed_function_nil
    -- enemy_interact_function
    obj_projectile["hitbox_table"] = {}
    obj_projectile["hit_type"] = "strike"
    obj_projectile["hit_guard_type"] = "all"
    obj_projectile["hit_hurt_blockstop_countdown"] = 1
    obj_projectile["hit_damage"] = 300.0
    obj_projectile["hit_damage_correction_factor"] = 0.9
    obj_projectile["hit_heat_gain"] = 5.0
    obj_projectile["hit_wallbreak_damage"] = 20.0
    obj_projectile["hurt_heat_gain"] = 2.0
    obj_projectile["blocked_heat_gain"] = 8.0
    obj_projectile["block_heat_gain"] = 2.0
    obj_projectile["block_risk_gauge_gain"] = 25.0
    obj_projectile["FD_block_heat_drain"] = 5.0
    -- 受击动画类型与 shot_loop 一致: 全部高度共用 air_and_OTG_hurt(浮空击飞)
    -- 具体击飞速度/阻力/重力等先沿用 shot_loop 的数值, 之后可单独调整
    obj_projectile["stand_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.125,-37.5,2.5,1.07,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -12,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() 
            hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200)
            hurt_side_obj_char["wallhurt_wallstickable"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = wallbreaks
        end
    )
    obj_projectile["stand_block_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"4_stand_block_high","stand","5_stand_idle",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["crouch_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.125,-37.5,2.5,1.07,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -12,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() 
            hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200)
            hurt_side_obj_char["wallhurt_wallstickable"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = wallbreaks
        end
    )
    obj_projectile["crouch_block_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_ground_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_crouch_block","crouch","1_2_3_crouch",
        8,5,1.00,0,2.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["air_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.125,-37.5,2.5,1.07,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -12,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() 
            hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200)
            hurt_side_obj_char["wallhurt_wallstickable"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = wallbreaks
        end
    )
    obj_projectile["air_block_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_air_block(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"1_4_7_air_block","air","5_stand_idle",
        12.5,5,1.00,-7.5,12.5,1.00,
        nil,nil,nil,nil,false,"character",function() end
    )
    obj_projectile["OTG_hurt_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_air_and_OTG_hurt(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,"0_general_hurt_launched_high","air","knockdown",
        7.5,5,1.125,-37.5,2.5,1.07,
        load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_knockdown_up","air","knockdown_recovery",
            -12,5,1.00,-10,2.5,1.00,
            nil,nil,nil,nil,function() end
        ),
        load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
            hit_side_obj_char,hurt_side_obj_char,"0_general_hurt_hard_recovery_up","OTG","5_stand_idle",
            nil,nil,nil,nil,nil,nil,
            nil,nil,nil,nil,function() end
        ),
        nil,nil,false,"character",function() 
            hurt_side_obj_char["y"] = math.min(hurt_side_obj_char["y"],-200)
            hurt_side_obj_char["wallhurt_wallstickable"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = wallbreaks
            hurt_side_obj_char["wallhurt_wallbreakable_without_wallstick"] = wallbreaks
        end
    )
    obj_projectile["wallstick_hurt_animation"] = load_game_scene_anim_char_common_0_general_hurt_wallbreak(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile,true
    )
    obj_projectile["projectile_active"] = false
    obj_projectile["projectile_counter_ver_function"] = common_game_scene_counter_ver0
    obj_projectile["hit_SFX"] = hit_side_move_SFX_table["5UA_projectile_loop_shot_hit"] -- 暂时沿用 5UA 射击循环音效
    obj_projectile["hit_block_SFX"] = hit_side_move_SFX_table["5UA_projectile_loop_shot_block"]
    obj_projectile["hit_counter_SFX"] = hit_side_move_SFX_table["5UA_projectile_loop_shot_counter"]
    obj_projectile["hit_whiff_SFX"] = hit_side_move_SFX_table["5UA_projectile_whiff"]
    obj_projectile["hurt_block_VFX_insert_function"] = insert_VFX_game_scene_char_block_ver1
    obj_projectile["enemy_interact_function"] = function()
        if collision_projectile_hit_confirm_test(obj_projectile,hurt_side_obj_char) then
            -- projectile_active
            obj_projectile["projectile_active"] = false
            -- block_test
            local hurt_side_block_bool = character_function_game_scene_TRM_shot_sys_at_the_ready_block_test(
                obj_projectile,hurt_side_obj_char
            )
            -- risk_gauge
            if hurt_side_obj_char["risk_gauge"][1] >= hurt_side_obj_char["risk_gauge"][2]
            and (not hurt_side_block_bool) then
                hurt_side_obj_char["hurt_state"] = "counter"
            end
            -- counter/hit/block
            if hurt_side_obj_char["hurt_state"] == "counter" then -- idle_unblock_punish_counter_GP_parry
                -- state_number
                obj_projectile["hit_damage"] = obj_projectile["hit_damage"]*1.1
                -- play_SFX
                play_audio_obj(obj_projectile["hit_counter_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            elseif not hurt_side_block_bool then
                -- play_SFX
                play_audio_obj(obj_projectile["hit_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            elseif hurt_side_block_bool then
                -- play_SFX
                play_audio_obj(obj_projectile["hit_block_SFX"])
                stop_audio_obj(obj_projectile["hit_whiff_SFX"])
            end
            -- common_hurt_function
            common_game_scene_projectile_hurt_function(hit_side_obj_char,hurt_side_obj_char,obj_projectile)
        end
    end
    -- friendly_interact_function_nil
    -- friction_update_function_nil
    -- gravity_update_function_nil
    -- animation
        -- projectile_animation
        -- this projectile is spwaned by an attchment of charcter,so the animation is init and play at same frame with spawning.
    obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_5UA_last_blast_projectile_main(
        hit_side_obj_char,hurt_side_obj_char,obj_projectile
    )
    init_character_anim_with(
        obj_projectile,obj_projectile["projectile_animation"]
    )
        -- camera_animation
    obj_projectile["camera_x_shake_anim"] = nil
    obj_projectile["camera_y_shake_anim"] = nil
    obj_projectile["camera_enclosing_anim"] = nil
    obj_projectile["enclose_position_offset"] = nil
    obj_projectile["camera_x_shake_anim"],obj_projectile["camera_y_shake_anim"] =
    common_game_scene_hit_load_camera_shake_anim(0.25,15)
    obj_projectile["camera_enclosing_anim"] = common_game_scene_load_camera_enclose_anim_nil()
    -- update
    obj_projectile["update"] = function()
        character_animator(
            obj_projectile,obj_projectile["projectile_animation"]
        )
        obj_projectile["life"] = obj_projectile["life"] - 1
    end
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = function()
    end
    -- draw
    obj_projectile["draw"] = function()
        local image_sprite_sheet = hit_side_projectile_sprite_sheet_table[obj_projectile["sprite_sheet"]]
        -- 贴图 1000x1000, 视觉中心在帧中心(500,500); 绘制坐标为左上角
        obj_projectile[1] = obj_projectile["x"] - obj_projectile["sx"]*500
        obj_projectile[2] = obj_projectile["y"] - obj_projectile["sy"]*500
        obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
        obj_projectile[6] = obj_projectile["sy"]
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_projectile,image_sprite_sheet,obj_projectile[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    -- uncommon
    -- projectile_init_fix
    obj_projectile[1] = obj_projectile["x"] - obj_projectile["sx"]*500
    obj_projectile[2] = obj_projectile["y"] - obj_projectile["sy"]*500
    obj_projectile[5] = obj_projectile["sx"] -- 绘制缓存: 由逻辑 sx/sy 派生
    obj_projectile[6] = obj_projectile["sy"]
    -- hitbox 依据美术资产实体范围(alpha>128 约 790~870px)取 800x800, 中心对齐帧中心
    obj_projectile["hitbox_table"] = {{0,0,800,800}}
    obj_projectile["projectile_active"] = true
    -- insert_projectile
    table.insert(hit_side_obj_char["projectile_front_table"],obj_projectile)
end
function load_game_scene_anim_char_TRM_5UA_hit_blast_mass_projectile_main(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 24
    for i = 0,11 do
        res[i*2] = function()
            -- draw_correction
            obj_projectile[8] = i
        end
    end
    res[0] = function()
        -- draw_correction
        obj_projectile[8] = 0
        -- play_SFX
        play_audio_obj(obj_projectile["hit_whiff_SFX"])
    end
    res[16] = function()
        -- collide
        obj_projectile["hitbox_table"] = {}
        obj_projectile["projectile_active"] = false
        -- draw_correction
        obj_projectile[8] = 8
    end
    res[24] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_5UA_hit_blast_mass_projectile_ground_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
function load_game_scene_anim_char_TRM_5UA_hit_blast_mass_projectile_air_block(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
            hurt_side_obj_char["throw_inv"] = true
            hurt_side_obj_char["throw_inv_countdown"] = res["anim_length"] + 5 - 13
            hurt_side_obj_char["friction"] = 7
            hurt_side_obj_char["gravity"] = 2.5
            -- collide
            hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][6]
            hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][6]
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
        -- state
        hurt_side_obj_char["sprite_sheet"] = sprite_sheet
        hurt_side_obj_char["height"] = height -- stand_crouch_air_OTG_wallstick
        hurt_side_obj_char["hurt_state_target"] = "idle" -- idle_unblock_punish_counter_GP_parry
        hurt_side_obj_char["move_state"] = "recovery" -- none_startup_active_recovery
        hurt_side_obj_char["idle_cancel"] = false
        -- state_number
        local hurt_side_input = INPUT_SYS_CURRENT_COMMAND_STATE[hurt_side]
        local hurt_side_FD_block =
            test_input_sys_press_or_hold(hurt_side_input["correction_left"])
            or test_input_sys_press_or_hold(hurt_side_input["correction_right"])
        common_game_scene_projectile_apply_hurt_velocity(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,
            hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
            hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 5
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][6]
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][6]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        hurt_side_obj_char[8] = 6
    end
    res[22] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][7]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][8]
        -- draw_correction
        hurt_side_obj_char[8] = 8
    end
    res[32] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_5UA_hit_blast_mass_projectile_ground_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
    character_uncommon_init
)
    local res = {}
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 15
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
            fix_direction,velocity_center
        )
        common_game_scene_projectile_apply_damage(
            hit_side_obj_char,hurt_side_obj_char,obj_projectile,"hurt",false
        )
        -- enemy_friend_interaction
        hurt_side_obj_char["wallhurt_wallstick_on_side"] = 0
        hurt_side_obj_char["wallhurt_wallstickable"] = true
        hurt_side_obj_char["wallhurt_wallbreakable_with_wallstick"] = true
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 0
        -- draw_correction
        common_game_scene_hurt_animation_oscillator_obj_8(hurt_side_obj_char,0,1)
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
        -- insert_VFX
        insert_VFX_game_scene_stage_smoke_horizontal_shot(
            hurt_side_obj_char,hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][1],
            hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][2],0.5,-1,1,0
        )
        -- character_uncommon_init
        character_uncommon_init()
    end
    res[1] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][2]
        -- draw_correction
        hurt_side_obj_char[8] = 2
    end
    res[10] = function()
        -- input_sys_cache
        hurt_side_obj_char["input_sys_state"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_init(hurt_side)(hurt_side_obj_char)
    end
    res[11] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][1]
        -- draw_correction
        hurt_side_obj_char[8] = 1
    end
    res[13] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        -- draw_correction
        hurt_side_obj_char[8] = 0
    end
    res[15] = function()
        -- animation_end
    end
    return res
end
function load_game_scene_anim_char_TRM_5UA_hit_blast_mass_projectile_air_and_OTG_hurt(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    fix_direction,velocity_center,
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
            fix_direction,velocity_center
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
        -- collide
        hurt_side_obj_char["pushbox"] = hurt_side_pushbox_data[sprite_sheet][0]
        hurt_side_obj_char["pushbox_opponent_collision_active"] = true
        hurt_side_obj_char["hitbox_table"] = {}
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][0]
        hurt_side_obj_char["collision_ground_height_offset"] = 185
        -- draw_correction
        hurt_side_obj_char[8] = 0
        hurt_side_obj_char["anchor_pos"] = hurt_side_anchor_data[sprite_sheet]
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
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][1]
        -- draw_correction
        hurt_side_obj_char[8] = 2
        -- update
        update_before_land()
    end
    res[9] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][3]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][5]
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
            hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][7]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][8]
        -- draw_correction
        hurt_side_obj_char[8] = 8
        -- update
        update_before_land()
    end
    res[27] = function()
        -- collide
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][9]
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
        hurt_side_obj_char["hurtbox_table"] = hurt_side_hurtbox_data[sprite_sheet][9]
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