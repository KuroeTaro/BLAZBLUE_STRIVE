-- [[自动生成, 请勿手改]]
-- 人类可读源: scenes/game_scene/_source/_common/_projectile.lua
-- 源指纹: a7f1fdeecf4a
-- 重新生成: node tools/simulation/build_game_scene_ops.js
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
        res[i*2] = {{"set",{"v",obj_projectile},{"n",8},{"v",i}}}
    end
    res[1] = {{"set",{"v",obj_projectile},{"s","hitbox_table"},{"tbl",{}}}}
    res[15] = {}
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
    obj_projectile["projectile_counter_ver_function"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_projectile)
    obj_projectile["hit_VFX_insert_function"] = insert_VFX_game_scene_char_blast_special_projectile
    obj_projectile["hurt_block_VFX_insert_function"] = insert_VFX_game_scene_char_block_RC_red
    obj_projectile["hit_SFX"] = hit_side_move_SFX_table["red_RC_hit"]
    obj_projectile["hit_block_SFX"] = hit_side_move_SFX_table["red_RC_block"]
    obj_projectile["hit_counter_SFX"] = hit_side_move_SFX_table["red_RC_counter"]
    obj_projectile["hit_whiff_SFX"] = hit_side_move_SFX_table["red_RC_whiff"]
    obj_projectile["enemy_interact_function"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"lg","and",{"lg","and",{"call",{"g","collision_uncondicational_hit_confirm_test"},{{"self"},{"v",hurt_side_obj_char}}},{"idx",{"self"},{"s","projectile_active"}}},{"un","not",{"idx",{"v",hurt_side_obj_char},{"s","strike_inv"}}}},{{"set",{"self"},{"s","projectile_active"},{"b",false}},{"local","block_bool",{"call",{"g","common_game_scene_test_block"},{{"self"},{"v",hurt_side_obj_char}}}},{"if",{"lg","and",{"bin",">=",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","risk_gauge"}},{"n",1}},{"idx",{"idx",{"v",hurt_side_obj_char},{"s","risk_gauge"}},{"n",2}}},{"un","not",{"lv","block_bool"}}},{{"set",{"v",hurt_side_obj_char},{"s","hurt_state"},{"s","counter"}}},nil},{"if",{"bin","==",{"idx",{"v",hurt_side_obj_char},{"s","hurt_state"}},{"s","counter"}},{{"call",{"idx",{"self"},{"s","projectile_counter_ver_function"}},{}},{"call",{"idx",{"self"},{"s","hit_VFX_insert_function"}},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char}}},{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","hit_counter_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","hit_whiff_SFX"}}}}},{"if",{"un","not",{"lv","block_bool"}},{{"call",{"idx",{"self"},{"s","hit_VFX_insert_function"}},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char}}},{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","hit_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","hit_whiff_SFX"}}}}},{{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","hit_block_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","hit_whiff_SFX"}}}}}}},{"call",{"g","common_game_scene_projectile_RC_red_yellow_hurt_function"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"self"}}}},nil}},obj_projectile)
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
    obj_projectile["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",hit_side_obj_char},{"s","height"}},{"s","air"}},{{"set",{"self"},{"s","y_offset"},{"n",150}}},{{"set",{"self"},{"s","y_offset"},{"n",280}}}},{"set",{"self"},{"s","x"},{"idx",{"v",hit_side_obj_char},{"s","x"}}},{"set",{"self"},{"s","y"},{"bin","-",{"idx",{"v",hit_side_obj_char},{"s","y"}},{"idx",{"self"},{"s","y_offset"}}}},{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_projectile)
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","x"},{"idx",{"v",hit_side_obj_char},{"s","x"}}},{"set",{"self"},{"s","y"},{"bin","-",{"idx",{"v",hit_side_obj_char},{"s","y"}},{"idx",{"self"},{"s","y_offset"}}}}},obj_projectile)
    -- draw
    obj_projectile["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","-",{"idx",{"self"},{"s","x"}},{"bin","*",{"idx",{"v",hit_side_obj_char},{"n",5}},{"n",600}}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"self"},{"s","y"}},{"n",600}}},{"set",{"self"},{"n",5},{"idx",{"v",hit_side_obj_char},{"n",5}}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"idx",{"v",shockwave_color},{"n",1}},{"idx",{"v",shockwave_color},{"n",2}},{"idx",{"v",shockwave_color},{"n",3}},{"n",0.5}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_projectile)
    -- uncommon_nil
    -- projectile_init_fix
    if hit_side_obj_char["height"] == "air" then
        obj_projectile["y_offset"] = 150
    else
        obj_projectile["y_offset"] = 280
    end
    obj_projectile["x"] = hit_side_obj_char["x"]
    obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
    obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char[5]*600
    obj_projectile[2] = obj_projectile["y"] - 600
    obj_projectile[5] = hit_side_obj_char[5]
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
    res[0] = {{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false},{"s","character"}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",hurt_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"n",2}},{"pos",{"n",1}},{"pos",{"n",39}},{"pos",{"bin","-",{"n",45},{"n",27}}},{"pos",{"n",0}}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[10] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[12] = {}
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
    res[0] = {{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false},{"s","character"}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",hurt_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"n",2}},{"pos",{"n",1}},{"pos",{"n",39}},{"pos",{"bin","-",{"n",45},{"n",27}}},{"pos",{"n",0}}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",character_uncommon_init},{}}}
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
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false},{"s","character"}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_wallbounce_hurt_animation"},{"v",self_wallbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_groundbounce_hurt_animation"},{"v",self_groundbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"v",self_knockdown_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"v",self_knockdown_recovery_animation}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",hurt_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"n",2}},{"pos",{"n",1}},{"pos",{"n",39}},{"pos",{"bin","-",{"n",45},{"n",27}}},{"pos",{"n",0}}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",update_before_land},{}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}},{"call",{"v",update_before_land},{}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_land},{}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_land},{}}}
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
    obj_projectile["enemy_interact_function"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"lg","and",{"call",{"g","collision_uncondicational_hit_confirm_test"},{{"self"},{"v",hurt_side_obj_char}}},{"idx",{"self"},{"s","projectile_active"}}},{{"set",{"v",hurt_side_obj_char},{"s","physics_lock"},{"b",false}},{"set",{"self"},{"s","projectile_active"},{"b",false}},{"call",{"g","common_game_scene_projectile_RC_blue_purple_hurt_function"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"n",2}},{"pos",{"n",1}},{"pos",{"n",59}},{"pos",{"bin","-",{"n",45},{"n",27}}},{"pos",{"nil"}}}}}}},nil}},obj_projectile)
    -- animation
        -- projectile_animation
    obj_projectile["projectile_animation"] = load_game_scene_anim_projectile_RC_main(obj_projectile)
    init_character_anim_without(
        obj_projectile,obj_projectile["projectile_animation"]
    )
    -- update
    obj_projectile["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",hit_side_obj_char},{"s","height"}},{"s","air"}},{{"set",{"self"},{"s","y_offset"},{"n",150}}},{{"set",{"self"},{"s","y_offset"},{"n",280}}}},{"set",{"self"},{"s","x"},{"idx",{"v",hit_side_obj_char},{"s","x"}}},{"set",{"self"},{"s","y"},{"bin","-",{"idx",{"v",hit_side_obj_char},{"s","y"}},{"idx",{"self"},{"s","y_offset"}}}},{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_projectile)
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","x"},{"idx",{"v",hit_side_obj_char},{"s","x"}}},{"set",{"self"},{"s","y"},{"bin","-",{"idx",{"v",hit_side_obj_char},{"s","y"}},{"idx",{"self"},{"s","y_offset"}}}}},obj_projectile)
    -- draw
    obj_projectile["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","-",{"idx",{"self"},{"s","x"}},{"bin","*",{"idx",{"v",hit_side_obj_char},{"n",5}},{"n",600}}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"self"},{"s","y"}},{"n",600}}},{"set",{"self"},{"n",5},{"idx",{"v",hit_side_obj_char},{"n",5}}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"idx",{"v",shockwave_color},{"n",1}},{"idx",{"v",shockwave_color},{"n",2}},{"idx",{"v",shockwave_color},{"n",3}},{"n",0.5}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_projectile)
    -- uncommon
    -- projectile_init_fix
    if hit_side_obj_char["height"] == "air" then
        obj_projectile["y_offset"] = 150
    else
        obj_projectile["y_offset"] = 280
    end
    obj_projectile["x"] = hit_side_obj_char["x"]
    obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
    obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char[5]*600
    obj_projectile[2] = obj_projectile["y"] - 600
    obj_projectile[5] = hit_side_obj_char[5]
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
    obj_projectile["enemy_interact_function"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"lg","and",{"call",{"g","collision_uncondicational_hit_confirm_test"},{{"self"},{"v",hurt_side_obj_char}}},{"idx",{"self"},{"s","projectile_active"}}},{{"set",{"v",hurt_side_obj_char},{"s","physics_lock"},{"b",false}},{"set",{"self"},{"s","projectile_active"},{"b",false}},{"call",{"g","common_game_scene_projectile_RC_blue_purple_hurt_function"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"n",2}},{"pos",{"n",1}},{"pos",{"n",19}},{"pos",{"bin","-",{"n",45},{"n",27}}},{"pos",{"nil"}}}}}}},nil}},obj_projectile)
    -- animation
        -- projectile_animation
    obj_projectile["projectile_animation"] = load_game_scene_anim_projectile_RC_main(obj_projectile)
    init_character_anim_without(
        obj_projectile,obj_projectile["projectile_animation"]
    )
    -- update
    obj_projectile["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",hit_side_obj_char},{"s","height"}},{"s","air"}},{{"set",{"self"},{"s","y_offset"},{"n",150}}},{{"set",{"self"},{"s","y_offset"},{"n",280}}}},{"set",{"self"},{"s","x"},{"idx",{"v",hit_side_obj_char},{"s","x"}}},{"set",{"self"},{"s","y"},{"bin","-",{"idx",{"v",hit_side_obj_char},{"s","y"}},{"idx",{"self"},{"s","y_offset"}}}},{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_projectile)
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","x"},{"idx",{"v",hit_side_obj_char},{"s","x"}}},{"set",{"self"},{"s","y"},{"bin","-",{"idx",{"v",hit_side_obj_char},{"s","y"}},{"idx",{"self"},{"s","y_offset"}}}}},obj_projectile)
    -- draw
    obj_projectile["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","-",{"idx",{"self"},{"s","x"}},{"bin","*",{"idx",{"v",hit_side_obj_char},{"n",5}},{"n",600}}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"self"},{"s","y"}},{"n",600}}},{"set",{"self"},{"n",5},{"idx",{"v",hit_side_obj_char},{"n",5}}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"idx",{"v",shockwave_color},{"n",1}},{"idx",{"v",shockwave_color},{"n",2}},{"idx",{"v",shockwave_color},{"n",3}},{"n",0.5}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_projectile)
    -- uncommon
    -- projectile_init_fix
    if hit_side_obj_char["height"] == "air" then
        obj_projectile["y_offset"] = 150
    else
        obj_projectile["y_offset"] = 280
    end
    obj_projectile["x"] = hit_side_obj_char["x"]
    obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
    obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char[5]*600
    obj_projectile[2] = obj_projectile["y"] - 600
    obj_projectile[5] = hit_side_obj_char[5]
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
    obj_projectile["projectile_counter_ver_function"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_projectile)
    obj_projectile["hit_VFX_insert_function"] = function() end
    obj_projectile["hurt_block_VFX_insert_function"] = insert_VFX_game_scene_char_block_RC_yellow
    obj_projectile["hit_SFX"] = hit_side_move_SFX_table["yellow_RC_hit"]
    obj_projectile["hit_block_SFX"] = hit_side_move_SFX_table["yellow_RC_block"]
    obj_projectile["hit_counter_SFX"] = hit_side_move_SFX_table["yellow_RC_counter"]
    obj_projectile["hit_whiff_SFX"] = hit_side_move_SFX_table["yellow_RC_whiff"]
    obj_projectile["enemy_interact_function"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"lg","and",{"lg","and",{"call",{"g","collision_uncondicational_hit_confirm_test"},{{"self"},{"v",hurt_side_obj_char}}},{"idx",{"self"},{"s","projectile_active"}}},{"un","not",{"idx",{"v",hurt_side_obj_char},{"s","strike_inv"}}}},{{"set",{"self"},{"s","projectile_active"},{"b",false}},{"local","block_bool",{"call",{"g","common_game_scene_test_block"},{{"self"},{"v",hurt_side_obj_char}}}},{"if",{"lg","and",{"bin",">=",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","risk_gauge"}},{"n",1}},{"idx",{"idx",{"v",hurt_side_obj_char},{"s","risk_gauge"}},{"n",2}}},{"un","not",{"lv","block_bool"}}},{{"set",{"v",hurt_side_obj_char},{"s","hurt_state"},{"s","counter"}}},nil},{"if",{"bin","==",{"idx",{"v",hurt_side_obj_char},{"s","hurt_state"}},{"s","counter"}},{{"call",{"idx",{"self"},{"s","projectile_counter_ver_function"}},{}},{"call",{"idx",{"self"},{"s","hit_VFX_insert_function"}},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char}}},{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","hit_counter_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","hit_whiff_SFX"}}}}},{"if",{"un","not",{"lv","block_bool"}},{{"call",{"idx",{"self"},{"s","hit_VFX_insert_function"}},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char}}},{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","hit_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","hit_whiff_SFX"}}}}},{{"call",{"g","play_obj_audio"},{{"idx",{"self"},{"s","hit_block_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"self"},{"s","hit_whiff_SFX"}}}}}}},{"call",{"g","common_game_scene_projectile_RC_red_yellow_hurt_function"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"self"}}}},nil}},obj_projectile)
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
    obj_projectile["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",hit_side_obj_char},{"s","height"}},{"s","air"}},{{"set",{"self"},{"s","y_offset"},{"n",150}}},{{"set",{"self"},{"s","y_offset"},{"n",280}}}},{"set",{"self"},{"s","x"},{"idx",{"v",hit_side_obj_char},{"s","x"}}},{"set",{"self"},{"s","y"},{"bin","-",{"idx",{"v",hit_side_obj_char},{"s","y"}},{"idx",{"self"},{"s","y_offset"}}}},{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_projectile)
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","x"},{"idx",{"v",hit_side_obj_char},{"s","x"}}},{"set",{"self"},{"s","y"},{"bin","-",{"idx",{"v",hit_side_obj_char},{"s","y"}},{"idx",{"self"},{"s","y_offset"}}}}},obj_projectile)
    -- draw
    obj_projectile["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","-",{"idx",{"self"},{"s","x"}},{"bin","*",{"idx",{"v",hit_side_obj_char},{"n",5}},{"n",600}}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"self"},{"s","y"}},{"n",600}}},{"set",{"self"},{"n",5},{"idx",{"v",hit_side_obj_char},{"n",5}}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"idx",{"v",shockwave_color},{"n",1}},{"idx",{"v",shockwave_color},{"n",2}},{"idx",{"v",shockwave_color},{"n",3}},{"n",0.5}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_projectile)
    -- uncommon_nil
    -- projectile_init_fix
    if hit_side_obj_char["height"] == "air" then
        obj_projectile["y_offset"] = 150
    else
        obj_projectile["y_offset"] = 280
    end
    obj_projectile["x"] = hit_side_obj_char["x"]
    obj_projectile["y"] = hit_side_obj_char["y"] - obj_projectile["y_offset"]
    obj_projectile[1] = obj_projectile["x"] - hit_side_obj_char[5]*600
    obj_projectile[2] = obj_projectile["y"] - 600
    obj_projectile[5] = hit_side_obj_char[5]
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
    res[0] = {{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false},{"s","character"}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",hurt_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}},{"pos",{"n",1}},{"pos",{"n",0}},{"pos",{"n",0}},{"pos",{"n",0}}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[11] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[14] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[17] = {}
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
    res[0] = {{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false},{"s","character"}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",hurt_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}},{"pos",{"n",1}},{"pos",{"n",0}},{"pos",{"n",0}},{"pos",{"n",0}}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",character_uncommon_init},{}}}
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
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false},{"s","character"}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_wallbounce_hurt_animation"},{"v",self_wallbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_groundbounce_hurt_animation"},{"v",self_groundbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"v",self_knockdown_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"v",self_knockdown_recovery_animation}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",hurt_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}},{"pos",{"n",1}},{"pos",{"n",0}},{"pos",{"n",0}},{"pos",{"n",0}}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",update_before_land},{}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}},{"call",{"v",update_before_land},{}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_land},{}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_land},{}}}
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
-- burst shockwave 的帧时间轴:0..life-1 每帧推进一步,直接喂给 shader 的 time
-- (和 load_game_scene_anim_projectile_RC_main 同构,只是步长改成 1 帧、长度取自 config)
function load_game_scene_anim_projectile_burst_shockwave(obj_projectile)
    local res = {}
    res["prop_f"] = "f"
    res["anim_length"] = 24
    for i = 0,24 - 1 do
        res[i + 1] = {{"set",{"v",obj_projectile},{"n",8},{"v",i}}}
    end
    res[2] = {{"set",{"v",obj_projectile},{"n",8},{"n",1}},{"set",{"v",obj_projectile},{"s","hitbox_table"},{"tbl",{{"pos",{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}},{"pos",{"n",4000}},{"pos",{"n",4000}}}}}}}},{"set",{"v",obj_projectile},{"s","projectile_active"},{"b",true}}}
    res[3] = {{"set",{"v",obj_projectile},{"n",8},{"n",2}},{"set",{"v",obj_projectile},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",obj_projectile},{"s","projectile_active"},{"b",false}}}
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
    obj_projectile["projectile_counter_ver_function"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_projectile)
    obj_projectile["hit_VFX_insert_function"] = function() end
    -- 目前没有 burst 专用的 block VFX,沿用 RC_yellow 的(同一套 block_ver1 通用特效)
    obj_projectile["hurt_block_VFX_insert_function"] = insert_VFX_game_scene_char_block_burst
    obj_projectile["enemy_interact_function"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"lg","and",{"lg","and",{"call",{"g","collision_uncondicational_hit_confirm_test"},{{"self"},{"v",hurt_side_obj_char}}},{"idx",{"self"},{"s","projectile_active"}}},{"un","not",{"idx",{"v",hurt_side_obj_char},{"s","strike_inv"}}}},{{"set",{"self"},{"s","projectile_active"},{"b",false}},{"local","block_bool",{"call",{"g","common_game_scene_test_block"},{{"self"},{"v",hurt_side_obj_char}}}},{"if",{"lg","and",{"bin",">=",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","risk_gauge"}},{"n",1}},{"idx",{"idx",{"v",hurt_side_obj_char},{"s","risk_gauge"}},{"n",2}}},{"un","not",{"lv","block_bool"}}},{{"set",{"v",hurt_side_obj_char},{"s","hurt_state"},{"s","counter"}}},nil},{"call",{"g","common_game_scene_projectile_RC_red_yellow_hurt_function"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"self"}}}},nil}},obj_projectile)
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
    obj_projectile["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",hit_side_obj_char},{"s","height"}},{"s","air"}},{{"set",{"self"},{"s","y_offset"},{"n",150}}},{{"set",{"self"},{"s","y_offset"},{"n",280}}}},{"set",{"self"},{"s","x"},{"idx",{"v",hit_side_obj_char},{"s","x"}}},{"set",{"self"},{"s","y"},{"bin","-",{"idx",{"v",hit_side_obj_char},{"s","y"}},{"idx",{"self"},{"s","y_offset"}}}},{"call",{"g","character_animator"},{{"self"},{"idx",{"self"},{"s","projectile_animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_projectile)
    -- update_sub_frame
    obj_projectile["update_sub_frame"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","x"},{"idx",{"v",hit_side_obj_char},{"s","x"}}},{"set",{"self"},{"s","y"},{"bin","-",{"idx",{"v",hit_side_obj_char},{"s","y"}},{"idx",{"self"},{"s","y_offset"}}}}},obj_projectile)
    -- draw
    obj_projectile["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"idx",{"self"},{"s","x"}}},{"set",{"self"},{"n",2},{"idx",{"self"},{"s","y"}}},{"set",{"self"},{"n",5},{"idx",{"v",hit_side_obj_char},{"n",5}}},{"if",{"bin","==",{"call",{"mem",{"mem",{"g","love"},"graphics"},"getCanvas"},{}},{"nil"}},{{"call",{"g","draw_projectile_game_scene_burst_shockwave"},{{"v",shader},{"self"},{"idx",{"self"},{"n",8}},{"idx",{"self"},{"n",4}}}}},nil}},obj_projectile)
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
    obj_projectile[5] = hit_side_obj_char[5]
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
    res[0] = {{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false},{"s","character"}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",hurt_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}},{"pos",{"n",1}},{"pos",{"n",0}},{"pos",{"n",0}},{"pos",{"n",0}}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[11] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[14] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[17] = {}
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
    res[0] = {{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false},{"s","character"}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",hurt_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}},{"pos",{"n",1}},{"pos",{"n",0}},{"pos",{"n",0}},{"pos",{"n",0}}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",character_uncommon_init},{}}}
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
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_projectile_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false},{"s","character"}}},{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_wallbounce_hurt_animation"},{"v",self_wallbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_groundbounce_hurt_animation"},{"v",self_groundbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"v",self_knockdown_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"v",self_knockdown_recovery_animation}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",hurt_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}},{"pos",{"n",1}},{"pos",{"n",0}},{"pos",{"n",0}},{"pos",{"n",0}}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",update_before_land},{}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}},{"call",{"v",update_before_land},{}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_land},{}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_land},{}}}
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