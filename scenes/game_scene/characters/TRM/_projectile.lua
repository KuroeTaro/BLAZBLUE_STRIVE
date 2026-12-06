-- [[自动生成, 请勿手改]]
-- 人类可读源: scenes/game_scene/_source/characters/TRM/_projectile.lua
-- 源指纹: dbad3d79c4ea
-- 重新生成: node tools/simulation/build_game_scene_ops.js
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
    obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char[6]*hurt_side_obj_char["pushbox"][4]/2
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
    obj_projectile["enemy_interact_function"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"call",{"g","collision_projectile_hit_confirm_test"},{{"self"},{"v",hurt_side_obj_char}}},{{"set",{"self"},{"s","projectile_active"},{"b",false}},{"local","hurt_side_block_bool",{"call",{"g","character_function_game_scene_TRM_shot_sys_at_the_ready_block_test"},{{"self"},{"v",hurt_side_obj_char}}}},{"if",{"lg","and",{"bin",">=",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","risk_gauge"}},{"n",1}},{"idx",{"idx",{"v",hurt_side_obj_char},{"s","risk_gauge"}},{"n",2}}},{"un","not",{"lv","hurt_side_block_bool"}}},{{"set",{"v",hurt_side_obj_char},{"s","hurt_state"},{"s","counter"}}},nil},{"if",{"bin","==",{"idx",{"v",hurt_side_obj_char},{"s","hurt_state"}},{"s","counter"}},{{"set",{"self"},{"s","hit_damage"},{"bin","*",{"idx",{"self"},{"s","hit_damage"}},{"n",1.1}}},{"call",{"g","insert_VFX_game_scene_char_TRM_5H_at_the_ready_projectile_hit_blast"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char}}},{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","hit_counter_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","hit_whiff_SFX"}}}}},{"if",{"un","not",{"lv","hurt_side_block_bool"}},{{"call",{"g","insert_VFX_game_scene_char_TRM_5H_at_the_ready_projectile_hit_blast"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char}}},{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","hit_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","hit_whiff_SFX"}}}}},{"if",{"lv","hurt_side_block_bool"},{{"call",{"g","insert_VFX_game_scene_char_TRM_5H_at_the_ready_projectile_hit_blast"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char}}},{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","hit_block_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","hit_whiff_SFX"}}}}},nil}}},{"call",{"g","common_game_scene_projectile_hurt_function"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"self"}}}},nil}},obj_projectile)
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
    obj_projectile["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","x"},{"idx",{"v",hurt_side_obj_char},{"s","x"}}},{"set",{"self"},{"s","y"},{"bin","-",{"idx",{"v",hurt_side_obj_char},{"s","y"}},{"bin","/",{"bin","*",{"idx",{"v",hurt_side_obj_char},{"n",6}},{"idx",{"idx",{"v",hurt_side_obj_char},{"s","pushbox"}},{"n",4}}},{"n",2}}}},{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_projectile)
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","x"},{"idx",{"v",hurt_side_obj_char},{"s","x"}}},{"set",{"self"},{"s","y"},{"bin","-",{"idx",{"v",hurt_side_obj_char},{"s","y"}},{"bin","/",{"bin","*",{"idx",{"v",hurt_side_obj_char},{"n",6}},{"idx",{"idx",{"v",hurt_side_obj_char},{"s","pushbox"}},{"n",4}}},{"n",2}}}}},obj_projectile)
    -- draw
    obj_projectile["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"idx",{"v",hit_side_projectile_sprite_sheet_table},{"idx",{"self"},{"s","sprite_sheet"}}}},{"if",{"lg","and",{"bin","==",{"idx",{"self"},{"s","sprite_sheet"}},{"s","5H_hit_projectile"}},{"bin","~=",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_state"}},{"s","off"}}},{{"set",{"self"},{"n",1},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",1}}},{"set",{"self"},{"n",2},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",2}}}},nil},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_projectile)
    -- uncommon_nil
    -- projectile_init_fix
    obj_projectile[1] = hit_side_obj_char["shot_sys_reticle"][1]
    obj_projectile[2] = hit_side_obj_char["shot_sys_reticle"][2]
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
        res[i*2] = {{"set",{"v",obj_projectile},{"n",8},{"v",i}}}
    end
    res[0] = {{"set",{"v",obj_projectile},{"n",1},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",1}}},{"set",{"v",obj_projectile},{"n",2},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",2}}},{"if",{"v",hit_side_test_shot_sys_at_the_ready_ban_state},{{"set",{"v",obj_projectile},{"s","projectile_active"},{"b",false}}},nil},{"set",{"v",obj_projectile},{"n",8},{"n",0}},{"call",{"g","play_obj_audio"},{{"idx",{"v",obj_projectile},{"s","hit_whiff_SFX"}}}}}
    res[1] = {{"set",{"v",obj_projectile},{"n",1},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",1}}},{"set",{"v",obj_projectile},{"n",2},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",2}}},{"if",{"v",hit_side_test_shot_sys_at_the_ready_ban_state},{{"set",{"v",obj_projectile},{"s","projectile_active"},{"b",false}}},nil}}
    res[2] = {{"set",{"v",obj_projectile},{"n",1},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",1}}},{"set",{"v",obj_projectile},{"n",2},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",2}}},{"set",{"v",obj_projectile},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",obj_projectile},{"s","projectile_active"},{"b",false}},{"set",{"v",obj_projectile},{"n",8},{"n",1}}}
    res[40] = {}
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
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"v",fix_direction},{"v",velocity_center}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[10] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[12] = {}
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
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"v",fix_direction},{"v",velocity_center}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",character_uncommon_init},{}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}},{"call",{"v",update_before_land},{}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_before_land},{}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_land},{}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",3}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}},{"call",{"v",update_before_land},{}}}
    res[13] = {}
    res[16] = {{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",6}}}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",6}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}}}
    res[22] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",7}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}}}
    res[26] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[28] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",8}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",8}}}
    res[32] = {}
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
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"v",fix_direction},{"v",velocity_center}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[10] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[11] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[13] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[15] = {}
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
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"v",fix_direction},{"v",velocity_center}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_wallbounce_hurt_animation"},{"v",self_wallbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_groundbounce_hurt_animation"},{"v",self_groundbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"v",self_knockdown_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"v",self_knockdown_recovery_animation}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",update_before_land},{}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}},{"call",{"v",update_before_land},{}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_land},{}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",3}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_before_land},{}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}},{"call",{"v",update_before_land},{}}}
    res[15] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",5}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"call",{"v",update_before_land},{}}}
    res[18] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}},{"call",{"v",update_before_land},{}}}
    res[21] = {{"if",{"bin","<=",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","velocity"}},{"n",2}},{"bin","*",{"call",{"mem",{"g","math"},"abs"},{{"idx",{"idx",{"v",hurt_side_obj_char},{"s","velocity"}},{"n",1}}}},{"n",2}}},{{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",7}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}}},{{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",15}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}}}},{"call",{"v",update_before_land},{}}}
    res[24] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",8}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",8}},{"call",{"v",update_before_land},{}}}
    res[27] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",9}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",9}},{"call",{"v",update_before_land},{}}}
    res[30] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",10}},{"call",{"v",update_before_land},{}}}
    res[33] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",27}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",9}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",9}},{"call",{"v",update_before_land},{}}}
    res[34] = {}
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
    obj_projectile["enemy_interact_function"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"lg","or",{"call",{"g","collision_uncondicational_hit_confirm_test"},{{"self"},{"v",hurt_side_obj_char}}},{"call",{"g","collision_projectile_hit_confirm_test"},{{"self"},{"v",hurt_side_obj_char}}}},{{"set",{"self"},{"s","velocity"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}},{"set",{"self"},{"s","sprite_sheet"},{"s","6SP_P_curse_ball_blast_projectile"}},{"set",{"self"},{"s","state"},{"s","blast"}},{"set",{"self"},{"s","hitbox_table"},{"tbl",{}}},{"set",{"self"},{"s","projectile_active"},{"b",false}},{"call",{"idx",{"self"},{"s","hit_VFX_insert_function"}},{}},{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","hit_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","hit_whiff_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","ground_bounce_SFX"}}}},{"set",{"self"},{"s","gravity"},{"n",0}},{"set",{"self"},{"s","projectile_animation"},{"call",{"g","load_game_scene_anim_char_TRM_6SP_P_projectile_blast"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"self"}}}},{"call",{"g","init_character_anim_with"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"set",{"v",hit_side_obj_char},{"s","shot_sys_curse"},{"b",true}},{"set",{"v",hit_side_obj_char},{"s","shot_sys_curse_countdown"},{"n",420}}},nil}},obj_projectile)
    -- gravity_update_function
    obj_projectile["gravity"] = 0
    obj_projectile["gravity_update_function"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"un","not",{"call",{"g","common_game_scene_character_run_at_this_sub_frame"},{{"v",hit_side_obj_char}}}},{{"ret"}},nil},{"set",{"idx",{"self"},{"s","velocity"}},{"n",2},{"bin","+",{"idx",{"idx",{"self"},{"s","velocity"}},{"n",2}},{"idx",{"self"},{"s","gravity"}}}}},obj_projectile)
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
    obj_projectile["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"un","not",{"call",{"g","common_game_scene_character_run_at_this_frame"},{{"v",hit_side_obj_char}}}},{{"ret"}},nil},{"if",{"bin","==",{"idx",{"v",hurt_side_obj_char},{"s","state_cache"}},{"s","wallstick"}},{{"ret"}},nil},{"local","switch",{"tbl",{{"kv",{"s","spawn"},{"fn",{{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"set",{"self"},{"s","x"},{"bin","+",{"idx",{"v",hit_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",hit_side_obj_char},{"n",5}},{"idx",{"self"},{"s","spawn_offset_x"}}}}},{"set",{"self"},{"s","y"},{"bin","+",{"idx",{"v",hit_side_obj_char},{"s","y"}},{"idx",{"self"},{"s","spawn_offset_y"}}}},{"if",{"call",{"g","get_character_anim_end_state"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{{"set",{"self"},{"n",8},{"n",0}},{"set",{"self"},{"s","velocity"},{"tbl",{{"pos",{"bin","*",{"idx",{"self"},{"n",5}},{"n",60}}},{"pos",{"un","-",{"n",22.5}}}}}},{"set",{"self"},{"s","state"},{"s","in_air"}},{"set",{"self"},{"s","hitbox_table"},{"tbl",{{"pos",{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}},{"pos",{"n",110}},{"pos",{"n",135}}}}},{"pos",{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}},{"pos",{"n",135}},{"pos",{"n",110}}}}}}}},{"set",{"self"},{"s","gravity"},{"n",5}},{"set",{"self"},{"s","projectile_animation"},{"call",{"g","load_game_scene_anim_char_TRM_6SP_P_projectile_in_air"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"self"}}}},{"call",{"g","init_character_anim_with"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}}},nil}}}},{"kv",{"s","in_air"},{"fn",{{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}},{"if",{"bin","<=",{"idx",{"self"},{"s","life"}},{"n",45}},{{"set",{"self"},{"s","velocity"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}},{"set",{"self"},{"s","state"},{"s","blast"}},{"set",{"self"},{"s","sprite_sheet"},{"s","6SP_P_curse_ball_blast_projectile"}},{"set",{"self"},{"s","hitbox_table"},{"tbl",{}}},{"set",{"self"},{"s","projectile_active"},{"b",false}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","hit_whiff_SFX"}}}},{"set",{"self"},{"s","gravity"},{"n",0}},{"set",{"self"},{"s","projectile_animation"},{"call",{"g","load_game_scene_anim_char_TRM_6SP_P_projectile_blast"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"self"}}}},{"call",{"g","init_character_anim_with"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}}},nil}}}},{"kv",{"s","blast"},{"fn",{{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"if",{"call",{"g","get_character_anim_end_state"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{{"set",{"self"},{"s","life"},{"n",0}}},nil}}}}}}},{"local","this_function",{"idx",{"lv","switch"},{"idx",{"self"},{"s","state"}}}},{"if",{"lv","this_function"},{{"call",{"lv","this_function"},{}}},nil}},obj_projectile)
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"un","not",{"call",{"g","common_game_scene_character_run_at_this_sub_frame"},{{"v",hit_side_obj_char}}}},{{"ret"}},nil},{"local","switch",{"tbl",{{"kv",{"s","spawn"},{"fn",{{"set",{"self"},{"s","x"},{"bin","+",{"idx",{"v",hit_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",hit_side_obj_char},{"n",5}},{"idx",{"self"},{"s","spawn_offset_x"}}}}},{"set",{"self"},{"s","y"},{"bin","+",{"idx",{"v",hit_side_obj_char},{"s","y"}},{"idx",{"self"},{"s","spawn_offset_y"}}}}}}},{"kv",{"s","in_air"},{"fn",{{"if",{"bin",">",{"idx",{"self"},{"s","y"}},{"un","-",{"n",25}}},{{"set",{"self"},{"s","y"},{"un","-",{"n",25}}},{"set",{"self"},{"s","velocity"},{"tbl",{{"pos",{"bin","*",{"idx",{"self"},{"n",5}},{"n",60}}},{"pos",{"un","-",{"n",62.5}}}}}},{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","ground_bounce_SFX"}}}}},nil}}}},{"kv",{"s","blast"},{"fn",{}}}}}},{"local","this_function",{"idx",{"lv","switch"},{"idx",{"self"},{"s","state"}}}},{"if",{"lv","this_function"},{{"call",{"lv","this_function"},{}}},nil}},obj_projectile)
    -- draw
    obj_projectile["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","switch",{"tbl",{{"kv",{"s","spawn"},{"fn",{{"local","image_sprite_sheet",{"idx",{"v",hit_side_projectile_sprite_sheet_table},{"idx",{"self"},{"s","sprite_sheet"}}}},{"set",{"self"},{"n",1},{"bin","-",{"idx",{"self"},{"s","x"}},{"bin","*",{"idx",{"v",hit_side_obj_char},{"n",5}},{"n",80}}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"self"},{"s","y"}},{"n",80}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"idx",{"self"},{"n",4}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}}}},{"kv",{"s","in_air"},{"fn",{{"local","image_sprite_sheet",{"idx",{"v",hit_side_projectile_sprite_sheet_table},{"idx",{"self"},{"s","sprite_sheet"}}}},{"set",{"self"},{"n",1},{"bin","-",{"idx",{"self"},{"s","x"}},{"bin","*",{"idx",{"v",hit_side_obj_char},{"n",5}},{"n",80}}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"self"},{"s","y"}},{"n",80}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"idx",{"self"},{"n",4}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}}}},{"kv",{"s","blast"},{"fn",{{"local","image_sprite_sheet",{"idx",{"v",hit_side_projectile_sprite_sheet_table},{"idx",{"self"},{"s","sprite_sheet"}}}},{"set",{"self"},{"n",1},{"bin","-",{"idx",{"self"},{"s","x"}},{"bin","*",{"idx",{"v",hit_side_obj_char},{"n",5}},{"n",250}}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"self"},{"s","y"}},{"n",250}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"idx",{"self"},{"n",4}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}}}}}}},{"local","this_function",{"idx",{"lv","switch"},{"idx",{"self"},{"s","state"}}}},{"if",{"lv","this_function"},{{"call",{"lv","this_function"},{}}},nil}},obj_projectile)
    -- uncommon
    obj_projectile["spawn_offset_x"] = 0
    obj_projectile["spawn_offset_y"] = 0
    -- projectile_init_fix
    obj_projectile["x"] = hit_side_obj_char["x"] + obj_projectile["spawn_offset_x"]*hit_side_obj_char[5]
    obj_projectile["y"] = hit_side_obj_char["y"] + obj_projectile["spawn_offset_y"]
    obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char[5]*80
    obj_projectile[2] = obj_projectile["y"] - 80
    obj_projectile[5] = hit_side_obj_char[5]
    -- insert_projectile
    table.insert(hit_side_obj_char["projectile_front_table"],obj_projectile)
end
function load_game_scene_anim_char_TRM_6SP_P_projectile_spawn(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 4
    res[0] = {{"set",{"v",obj_projectile},{"s","spawn_offset_x"},{"n",105.0}},{"set",{"v",obj_projectile},{"s","spawn_offset_y"},{"un","-",{"n",175.0}}},{"set",{"v",obj_projectile},{"n",8},{"n",0}}}
    res[1] = {{"set",{"v",obj_projectile},{"s","spawn_offset_x"},{"n",111.7}},{"set",{"v",obj_projectile},{"s","spawn_offset_y"},{"un","-",{"n",175.8}}}}
    res[2] = {{"set",{"v",obj_projectile},{"s","spawn_offset_x"},{"n",118.3}},{"set",{"v",obj_projectile},{"s","spawn_offset_y"},{"un","-",{"n",176.6}}},{"set",{"v",obj_projectile},{"n",8},{"n",1}}}
    res[3] = {{"set",{"v",obj_projectile},{"s","spawn_offset_x"},{"n",125.0}},{"set",{"v",obj_projectile},{"s","spawn_offset_y"},{"un","-",{"n",177.5}}}}
    res[4] = {}
    return res
end
function load_game_scene_anim_char_TRM_6SP_P_projectile_in_air(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 61
    for i = 0,29 do
        res[i*2] = {{"set",{"v",obj_projectile},{"n",8},{"v",i}}}
    end
    res[60] = {{"set",{"v",obj_projectile},{"n",8},{"n",0}},{"set",{"v",obj_projectile},{"s","f"},{"n",0}}}
    res[61] = {}
    return res
end
function load_game_scene_anim_char_TRM_6SP_P_projectile_blast(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 45
    for i = 0,22 do
        res[i*2] = {{"set",{"v",obj_projectile},{"n",8},{"v",i}}}
    end
    res[45] = {}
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
        play_obj_audio(projectile["ease_out_SFX"])
        stop_obj_audio(projectile["ease_in_SFX"])
    end
    -- common
    obj_projectile["type"] = "projectile"
    obj_projectile["life"] = 15
    obj_projectile["x"] = active_op_side_obj_char["x"]
    obj_projectile["y"] = 0
    obj_projectile["velocity"] = {0,0}
    obj_projectile["projectile_clash_type"] = -1 -- -1: 只要接触双方同时必然消失 0: 不与其他飞道交互 1-3：飞行道具等级
    obj_projectile["f"] = -1
    obj_projectile["state"] = "ease_in"
    obj_projectile["state_cache"] = "none"
    obj_projectile["sprite_sheet"] = "6SP_K_scapegoat_ease_in_projectile"
    -- projectile_clashed_function
    obj_projectile["projectile_clash_box_table"] = {{0,-215,170,430},{0,-445,100,30}}
    obj_projectile["projectile_clashed_function"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","sprite_sheet"},{"s","6SP_K_scapegoat_hurt_projectile"}},{"set",{"self"},{"s","state"},{"s","hurt"}},{"set",{"self"},{"s","hurtbox_table"},{"tbl",{}}},{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","ease_out_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","ease_in_SFX"}}}},{"set",{"self"},{"s","projectile_animation"},{"call",{"g","load_game_scene_anim_char_TRM_6SP_K_projectile_hurt"},{{"v",active_op_side_obj_char},{"v",passive_op_side_obj_char},{"self"}}}},{"call",{"g","init_character_anim_with"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"set",{"v",active_op_side_obj_char},{"s","shot_sys_scapegoat_exist"},{"b",false}}},obj_projectile)
    -- enemy_interact_function
    obj_projectile["hurtbox_table"] = {{0,-215,170,430},{0,-445,100,30}}
    obj_projectile["projectile_active"] = true
    obj_projectile["ease_in_SFX"] = active_side_move_SFX_table["6SP_K_scapegoat_ease_in"]
    obj_projectile["ease_out_SFX"] = active_side_move_SFX_table["6SP_K_scapegoat_ease_out"]
    obj_projectile["enemy_interact_function"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"lg","and",{"call",{"g","collision_strike_hit_confirm_test"},{{"v",passive_op_side_obj_char},{"self"}}},{"idx",{"self"},{"s","projectile_active"}}},{{"call",{"idx",{"v",passive_op_side_obj_char},{"s","hit_function"}},{{"v",passive_op_side_obj_char},{"self"}}},{"set",{"self"},{"s","state_cache"},{"s","hurt"}},{"set",{"self"},{"s","state"},{"s","hurtstop"}},{"set",{"self"},{"s","hit_hurt_blockstop_countdown"},{"idx",{"v",passive_op_side_obj_char},{"s","hit_hurt_blockstop_countdown"}}},{"call",{"g","UNI_LIB.session.simulation.commands.cmd_camera"},{{"v",passive_op_side_obj_char},{"b",false}}},{"set",{"self"},{"s","hurtstop_wiggle_x_animation"},{"call",{"g","common_game_scene_create_hurtstop_wiggle_animation"},{{"bin","-",{"idx",{"self"},{"s","hit_hurt_blockstop_countdown"}},{"n",1}},{"s","hurtstop_wiggle_x"},{"n",15}}}},{"set",{"self"},{"s","hurtstop_wiggle_y_animation"},{"call",{"g","common_game_scene_create_hurtstop_wiggle_animation"},{{"bin","-",{"idx",{"self"},{"s","hit_hurt_blockstop_countdown"}},{"n",1}},{"s","hurtstop_wiggle_y"},{"n",7}}}},{"call",{"g","init_point_linear_anim_with"},{{"self"},{"idx",{"self"},{"s","hurtstop_wiggle_x_animation"}}}},{"call",{"g","init_point_linear_anim_with"},{{"self"},{"idx",{"self"},{"s","hurtstop_wiggle_y_animation"}}}},{"set",{"self"},{"s","hurtstop_wiggle_current_x"},{"bin","*",{"bin","*",{"idx",{"self"},{"s","hurtstop_wiggle_x"}},{"bin","-",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.5}}},{"n",2}}},{"set",{"self"},{"s","hurtstop_wiggle_current_y"},{"bin","*",{"bin","*",{"idx",{"self"},{"s","hurtstop_wiggle_y"}},{"bin","-",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.5}}},{"n",2}}},{"set",{"self"},{"s","projectile_animation"},{"call",{"g","load_game_scene_anim_char_TRM_6SP_K_projectile_hurt"},{{"v",active_op_side_obj_char},{"v",passive_op_side_obj_char},{"self"}}}},{"call",{"g","init_character_anim_with"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"set",{"self"},{"s","projectile_active"},{"b",false}},{"set",{"self"},{"s","hurtbox_table"},{"tbl",{}}},{"set",{"self"},{"s","sprite_sheet"},{"s","6SP_K_scapegoat_hurt_projectile"}},{"set",{"v",active_op_side_obj_char},{"s","shot_sys_scapegoat_exist"},{"b",false}},{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","ease_out_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","ease_in_SFX"}}}}},nil}},obj_projectile)
    -- animation
    obj_projectile["projectile_animation"] = load_game_scene_anim_char_TRM_6SP_K_projectile_ease_in(
        active_op_side_obj_char,passive_op_side_obj_char,obj_projectile
    )
    init_character_anim_without(
        obj_projectile,obj_projectile["projectile_animation"]
    )
    -- update
    obj_projectile["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"un","not",{"call",{"g","common_game_scene_character_run_at_this_frame"},{{"v",active_op_side_obj_char}}}},{{"ret"}},nil},{"if",{"bin","==",{"idx",{"v",passive_op_side_obj_char},{"s","state_cache"}},{"s","wallstick"}},{{"ret"}},nil},{"local","switch",{"tbl",{{"kv",{"s","ease_in"},{"fn",{{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"set",{"self"},{"s","projectile_exist_countdown"},{"bin","-",{"idx",{"self"},{"s","projectile_exist_countdown"}},{"n",1}}},{"if",{"call",{"g","get_character_anim_end_state"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{{"set",{"self"},{"s","state"},{"s","idle"}},{"set",{"self"},{"s","sprite_sheet"},{"s","6SP_K_scapegoat_idle_projectile"}},{"set",{"self"},{"s","projectile_animation"},{"call",{"g","load_game_scene_anim_char_TRM_6SP_K_projectile_idle"},{{"v",active_op_side_obj_char},{"v",passive_op_side_obj_char},{"self"}}}},{"set",{"self"},{"s","projectile_buff_animation"},{"call",{"g","load_game_scene_anim_char_TRM_6SP_K_projectile_buff"},{{"v",active_op_side_obj_char},{"v",passive_op_side_obj_char},{"self"}}}},{"call",{"g","init_character_anim_with"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"call",{"g","init_character_anim_with"},{{"self"},{"idx",{"self"},{"s","projectile_buff_animation"}}}},{"set",{"self"},{"s","f"},{"n",31}},{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}}},nil}}}},{"kv",{"s","idle"},{"fn",{{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_buff_animation"}}}},{"set",{"self"},{"s","projectile_exist_countdown"},{"bin","-",{"idx",{"self"},{"s","projectile_exist_countdown"}},{"n",1}}},{"if",{"bin","<=",{"idx",{"self"},{"s","projectile_exist_countdown"}},{"n",0}},{{"call",{"v",scapegoat_projectile_ease_out},{{"self"}}},{"set",{"v",active_op_side_obj_char},{"s","shot_sys_scapegoat_exist"},{"b",false}}},nil}}}},{"kv",{"s","ease_out"},{"fn",{{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"if",{"call",{"g","get_character_anim_end_state"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{{"set",{"self"},{"s","life"},{"n",0}}},nil}}}},{"kv",{"s","hurt"},{"fn",{{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"if",{"call",{"g","get_character_anim_end_state"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{{"set",{"self"},{"s","life"},{"n",0}}},nil}}}},{"kv",{"s","hurtstop"},{"fn",{{"call",{"g","common_game_scene_update_char_blockstop_hurtstop_countdown"},{{"self"}}},{"if",{"bin","<=",{"idx",{"self"},{"s","hit_hurt_blockstop_countdown"}},{"n",0}},{{"set",{"self"},{"s","state"},{"idx",{"self"},{"s","state_cache"}}}},nil}}}}}}},{"local","this_function",{"idx",{"lv","switch"},{"idx",{"self"},{"s","state"}}}},{"if",{"lv","this_function"},{{"call",{"lv","this_function"},{}}},nil}},obj_projectile)
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_projectile)
    -- draw_sync
    obj_projectile["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","-",{"bin","+",{"idx",{"self"},{"s","x"}},{"idx",{"self"},{"s","hurtstop_wiggle_current_x"}}},{"bin","*",{"idx",{"self"},{"n",5}},{"idx",{"idx",{"self"},{"s","projectile_anchor_pos"}},{"n",1}}}}},{"set",{"self"},{"n",2},{"bin","-",{"bin","+",{"idx",{"self"},{"s","y"}},{"idx",{"self"},{"s","hurtstop_wiggle_current_y"}}},{"bin","*",{"idx",{"self"},{"n",6}},{"idx",{"idx",{"self"},{"s","projectile_anchor_pos"}},{"n",2}}}}}},obj_projectile)
    -- draw
    obj_projectile["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","shader",{"g","shader_game_scene_brightness_contrast"}},{"mcall",{"lv","shader"},"send",{{"s","contrast"},{"idx",{"self"},{"s","contrast"}}}},{"mcall",{"lv","shader"},"send",{{"s","brightness"},{"idx",{"self"},{"s","brightness"}}}},{"local","switch",{"tbl",{{"kv",{"s","ease_in"},{"fn",{{"local","image_sprite_sheet",{"idx",{"v",active_side_projectile_sprite_sheet_table},{"idx",{"self"},{"s","sprite_sheet"}}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setShader"},{{"lv","shader"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setShader"},{}},{"setlv","image_sprite_sheet",{"idx",{"v",active_side_projectile_sprite_sheet_table},{"idx",{"self"},{"s","projectile_buff_sprite_sheet"}}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"self"},{"s","projectile_buff"}},{"lv","image_sprite_sheet"},{"idx",{"idx",{"self"},{"s","projectile_buff"}},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"idx",{"idx",{"self"},{"s","projectile_buff"}},{"n",4}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}}}},{"kv",{"s","idle"},{"fn",{{"local","image_sprite_sheet",{"idx",{"v",active_side_projectile_sprite_sheet_table},{"idx",{"self"},{"s","sprite_sheet"}}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setShader"},{{"lv","shader"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setShader"},{}},{"setlv","image_sprite_sheet",{"idx",{"v",active_side_projectile_sprite_sheet_table},{"idx",{"self"},{"s","projectile_buff_sprite_sheet"}}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"self"},{"s","projectile_buff"}},{"lv","image_sprite_sheet"},{"idx",{"idx",{"self"},{"s","projectile_buff"}},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"idx",{"idx",{"self"},{"s","projectile_buff"}},{"n",4}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}}}},{"kv",{"s","ease_out"},{"fn",{{"local","image_sprite_sheet",{"idx",{"v",active_side_projectile_sprite_sheet_table},{"idx",{"self"},{"s","sprite_sheet"}}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setShader"},{{"lv","shader"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setShader"},{}}}}},{"kv",{"s","hurt"},{"fn",{{"local","image_sprite_sheet",{"idx",{"v",active_side_projectile_sprite_sheet_table},{"idx",{"self"},{"s","sprite_sheet"}}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setShader"},{{"lv","shader"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setShader"},{}}}}},{"kv",{"s","hurtstop"},{"fn",{{"local","image_sprite_sheet",{"idx",{"v",active_side_projectile_sprite_sheet_table},{"idx",{"self"},{"s","sprite_sheet"}}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setShader"},{{"lv","shader"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setShader"},{}}}}}}}},{"local","this_function",{"idx",{"lv","switch"},{"idx",{"self"},{"s","state"}}}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"if",{"lv","this_function"},{{"call",{"lv","this_function"},{}}},nil}},obj_projectile)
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
    -- compatibility_draw
    obj_projectile["contrast"] = active_op_side_obj_char["contrast"]
    obj_projectile["brightness"] = active_op_side_obj_char["brightness_const"]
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
    obj_projectile[1] = obj_projectile["x"] - active_op_side_obj_char[5]*obj_projectile["projectile_anchor_pos"][1]
    obj_projectile[2] = obj_projectile["y"] - obj_projectile["projectile_anchor_pos"][2]
    obj_projectile[5] = active_op_side_obj_char[5]
    obj_projectile["projectile_buff"][1] =
    active_op_side_obj_char["x"] - active_op_side_obj_char[5]*obj_projectile["projectile_buff_anchor_pos"][1]
    obj_projectile["projectile_buff"][2] =
    active_op_side_obj_char["y"] - obj_projectile["projectile_buff_anchor_pos"][2]
    obj_projectile["projectile_buff"][5] = active_op_side_obj_char[5]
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
        res[i*4] = {{"set",{"v",obj_projectile},{"n",8},{"v",i}}}
    end
    res[32] = {}
    return res
end
function load_game_scene_anim_char_TRM_6SP_K_projectile_ease_out(
    active_op_side_obj_char,passive_op_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 20
    for i = 0,4 do
        res[i*4] = {{"set",{"v",obj_projectile},{"n",8},{"v",i}}}
    end
    res[20] = {}
    return res
end
function load_game_scene_anim_char_TRM_6SP_K_projectile_hurt(
    active_op_side_obj_char,passive_op_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 20
    for i = 0,4 do
        res[i*4] = {{"set",{"v",obj_projectile},{"n",8},{"v",i}}}
    end
    res[20] = {}
    return res
end
function load_game_scene_anim_char_TRM_6SP_K_projectile_idle(
    active_op_side_obj_char,passive_op_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 61
    for i = 0,14 do
        res[i*4] = {{"set",{"v",obj_projectile},{"n",8},{"v",i}}}
    end
    res[60] = {{"set",{"v",obj_projectile},{"n",8},{"n",0}},{"set",{"v",obj_projectile},{"s","f"},{"n",0}}}
    res[61] = {}
    return res
end
function load_game_scene_anim_char_TRM_6SP_K_projectile_buff(
    active_op_side_obj_char,passive_op_side_obj_char,obj_projectile
)
    local res = {}
    res["prop_f"] = "projectile_buff_f"
    res["anim_length"] = 61
    for i = 0,27 do
        res[i] = {{"set",{"idx",{"v",obj_projectile},{"s","projectile_buff"}},{"n",8},{"v",i}}}
    end
    res[60] = {{"set",{"idx",{"v",obj_projectile},{"s","projectile_buff"}},{"n",8},{"n",0}},{"set",{"v",obj_projectile},{"s","projectile_buff_f"},{"n",0}}}
    res[61] = {}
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
    obj_projectile["y"] = hurt_side_obj_char["y"] - hurt_side_obj_char[6]*hurt_side_obj_char["pushbox"][4]/2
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
    obj_projectile["enemy_interact_function"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"call",{"g","collision_projectile_hit_confirm_test"},{{"self"},{"v",hurt_side_obj_char}}},{{"set",{"self"},{"s","projectile_active"},{"b",false}},{"local","hurt_side_block_bool",{"call",{"g","character_function_game_scene_TRM_shot_sys_at_the_ready_block_test"},{{"self"},{"v",hurt_side_obj_char}}}},{"if",{"lg","and",{"bin",">=",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","risk_gauge"}},{"n",1}},{"idx",{"idx",{"v",hurt_side_obj_char},{"s","risk_gauge"}},{"n",2}}},{"un","not",{"lv","hurt_side_block_bool"}}},{{"set",{"v",hurt_side_obj_char},{"s","hurt_state"},{"s","counter"}}},nil},{"if",{"bin","==",{"idx",{"v",hurt_side_obj_char},{"s","hurt_state"}},{"s","counter"}},{{"set",{"self"},{"s","hit_damage"},{"bin","*",{"idx",{"self"},{"s","hit_damage"}},{"n",1.1}}},{"call",{"g","insert_VFX_game_scene_char_blast_special_projectile"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char}}},{"call",{"g","insert_VFX_game_scene_char_TRM_4SP_S_H_at_the_steady_projectile_hit_blast"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char}}},{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","hit_counter_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","hit_whiff_SFX"}}}}},{"if",{"un","not",{"lv","hurt_side_block_bool"}},{{"call",{"g","insert_VFX_game_scene_char_blast_special_projectile"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char}}},{"call",{"g","insert_VFX_game_scene_char_TRM_4SP_S_H_at_the_steady_projectile_hit_blast"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char}}},{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","hit_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","hit_whiff_SFX"}}}}},{"if",{"lv","hurt_side_block_bool"},{{"call",{"g","insert_VFX_game_scene_char_TRM_4SP_S_H_at_the_steady_projectile_hit_blast"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char}}},{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","hit_block_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","hit_whiff_SFX"}}}}},nil}}},{"call",{"g","common_game_scene_projectile_hurt_function"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"self"}}}},nil}},obj_projectile)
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
    obj_projectile["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","x"},{"idx",{"v",hurt_side_obj_char},{"s","x"}}},{"set",{"self"},{"s","y"},{"bin","-",{"idx",{"v",hurt_side_obj_char},{"s","y"}},{"bin","/",{"bin","*",{"idx",{"v",hurt_side_obj_char},{"n",6}},{"idx",{"idx",{"v",hurt_side_obj_char},{"s","pushbox"}},{"n",4}}},{"n",2}}}},{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_projectile)
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","x"},{"idx",{"v",hurt_side_obj_char},{"s","x"}}},{"set",{"self"},{"s","y"},{"bin","-",{"idx",{"v",hurt_side_obj_char},{"s","y"}},{"bin","/",{"bin","*",{"idx",{"v",hurt_side_obj_char},{"n",6}},{"idx",{"idx",{"v",hurt_side_obj_char},{"s","pushbox"}},{"n",4}}},{"n",2}}}}},obj_projectile)
    -- draw
    obj_projectile["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"idx",{"v",hit_side_projectile_sprite_sheet_table},{"idx",{"self"},{"s","sprite_sheet"}}}},{"if",{"lg","and",{"bin","==",{"idx",{"self"},{"s","sprite_sheet"}},{"s","4SP_S_H_hit_projectile"}},{"bin","~=",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_state"}},{"s","off"}}},{{"set",{"self"},{"n",1},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",1}}},{"set",{"self"},{"n",2},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",2}}}},nil},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_projectile)
    -- uncommon_nil
    -- projectile_init_fix
    obj_projectile[1] = hit_side_obj_char["shot_sys_reticle"][1]
    obj_projectile[2] = hit_side_obj_char["shot_sys_reticle"][2]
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
        res[i*2] = {{"set",{"v",obj_projectile},{"n",8},{"v",i}}}
    end
    res[0] = {{"set",{"v",obj_projectile},{"n",1},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",1}}},{"set",{"v",obj_projectile},{"n",2},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",2}}},{"if",{"v",hit_side_test_shot_sys_ban_state},{{"set",{"v",obj_projectile},{"s","projectile_active"},{"b",false}}},nil},{"set",{"v",obj_projectile},{"n",8},{"n",0}},{"call",{"g","play_obj_audio"},{{"idx",{"v",obj_projectile},{"s","hit_whiff_SFX"}}}}}
    res[1] = {{"set",{"v",obj_projectile},{"n",1},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",1}}},{"set",{"v",obj_projectile},{"n",2},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",2}}},{"if",{"v",hit_side_test_shot_sys_ban_state},{{"set",{"v",obj_projectile},{"s","projectile_active"},{"b",false}}},nil}}
    res[2] = {{"set",{"v",obj_projectile},{"n",1},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",1}}},{"set",{"v",obj_projectile},{"n",2},{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",2}}},{"set",{"v",obj_projectile},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",obj_projectile},{"s","projectile_active"},{"b",false}},{"set",{"v",obj_projectile},{"n",8},{"n",1}}}
    res[40] = {}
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
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"v",fix_direction},{"v",velocity_center}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_wallbounce_hurt_animation"},{"v",self_wallbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_groundbounce_hurt_animation"},{"v",self_groundbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"v",self_knockdown_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"v",self_knockdown_recovery_animation}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",update_before_land},{}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}},{"call",{"v",update_before_land},{}}}
    res[4] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_land},{}}}
    res[8] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_land},{}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_before_land},{}}}
    res[16] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}},{"call",{"v",update_before_land},{}}}
    res[17] = {}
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
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"v",fix_direction},{"v",velocity_center}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}}}
    res[7] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[15] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[18] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[19] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[23] = {}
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
    for i = 0,12 do
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res["prop_f"] = "f"
    res["anim_length"] = 32
    res["block_type"] = "normal"
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"v",fix_direction},{"v",velocity_center}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}},{"call",{"v",update_before_land},{}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_before_land},{}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_land},{}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",3}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}},{"call",{"v",update_before_land},{}}}
    res[13] = {}
    res[16] = {{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",6}}}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",6}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}}}
    res[22] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",7}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}}}
    res[27] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[28] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",8}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",8}}}
    res[32] = {}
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
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"v",fix_direction},{"v",velocity_center}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"idx",{"v",res},{"s","anim_length"}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[7] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[21] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[27] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}}}
    res[30] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[35] = {}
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
            hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data["1_4_7_air_block"][6])
            hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data["1_4_7_air_block"][6])
            hurt_side_obj_char["collision_ground_height_offset"] = 0
            -- draw_correction
            hurt_side_obj_char[8] = 6
            hurt_side_obj_char["anchor_pos"] = common_table_deepcopy(hurt_side_anchor_data["1_4_7_air_block"])
            -- insert_VFX
            insert_VFX_game_scene_stage_smoke_land_blow(
                hurt_side_obj_char,hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"]["1_4_7_air_block"][1],
                hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"]["1_4_7_air_block"][2],0.5,1,1,0
            )
        end
    end
    for i = 0,23 do
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res["prop_f"] = "f"
    res["anim_length"] = 43
    res["block_type"] = "guard_crash"
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"s","1_4_7_air_block_guard_crash"}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"v",fix_direction},{"v",velocity_center}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"s","1_4_7_air_block_guard_crash"}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"s","1_4_7_air_block_guard_crash"}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"s","1_4_7_air_block_guard_crash"}}}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_land},{}}}
    res[5] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_land},{}}}
    res[13] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_before_land},{}}}
    res[23] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",22}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}},{"call",{"v",update_before_land},{}}}
    res[24] = {}
    res[27] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"s","1_4_7_air_block"}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"s","1_4_7_air_block"}},{"n",6}}}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"s","1_4_7_air_block"}},{"n",6}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}}}
    res[33] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"s","1_4_7_air_block"}},{"n",7}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}}}
    res[38] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[39] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"s","1_4_7_air_block"}},{"n",8}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",8}}}
    res[43] = {}
    return res
end