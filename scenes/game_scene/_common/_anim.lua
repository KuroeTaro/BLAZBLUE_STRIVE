-- [[自动生成, 请勿手改]]
-- 人类可读源: scenes/game_scene/_source/_common/_anim.lua
-- 源指纹: 47354396fcdf
-- 重新生成: node tools/simulation/build_game_scene_ops.js
-- 0_general_hurt_falled_knockout
    -- 需要修改的角色属性
        -- 打击方
            -- velocity
        -- 受击方
            -- sprite_sheet
            -- height
            -- hurt_state_target
            -- move_state
            -- startup_frame
            -- active_frame
            -- recovery_frame
            -- frame_adv
            -- current_animation_length
            -- strike_inv
            -- strike_inv_countdown
            -- throw_inv
            -- throw_inv_countdown
            -- projectile_inv
            -- projectile_inv_countdown
            -- velocity
            -- gravity
            -- friction
            -- horizontal_velocity_correction
            -- gravity_correction
            -- damage_correction
            -- pushbox
            -- hitbox_table
            -- hurtbox_table
            -- collision_ground_height_offset
            -- 8
            -- anchor_pos
            ------
function load_game_scene_anim_char_common_0_general_hurt_falled_knockout(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_falled_knockout"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 95
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","velocity"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","friction"},{"n",10}},{"set",{"v",hurt_side_obj_char},{"s","gravity"},{"n",2.5}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",1000}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1000}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",1000}},{"set",{"v",hurt_side_obj_char},{"s","horizontal_velocity_correction"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","gravity_correction"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","damage_correction"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",character_uncommon_init},{}}}
    res[11] = {{"set",{"v",hurt_side_obj_char},{"s","height"},{"s","crouch"}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[20] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[31] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[37] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}}}
    res[44] = {{"call",{"g","insert_VFX_game_scene_stage_smoke_land_blow"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"n",1},{"n",1},{"n",0}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}}}
    res[49] = {{"set",{"idx",{"v",hurt_side_obj_char},{"s","velocity"}},{"n",1},{"bin","*",{"n",6.0},{"idx",{"v",hurt_side_obj_char},{"n",5}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}}}
    res[78] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}}}
    res[84] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",8}}}
    res[89] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",9}}}
    res[93] = {{"set",{"v",hurt_side_obj_char},{"s","height"},{"s","OTG"}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",10}}}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",10}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",10}}}
    res[95] = {}
    return res
end
-- 0_ground_hurt
    -- 需要修改的角色属性
        -- 打击方
            -- velocity
        -- 受击方
            -- sprite_sheet
            -- height
            -- hurt_state_target
            -- move_state
            -- startup_frame
            -- active_frame
            -- recovery_frame
            -- frame_adv
            -- current_animation_length
            -- strike_inv
            -- strike_inv_countdown
            -- throw_inv
            -- throw_inv_countdown
            -- projectile_inv
            -- projectile_inv_countdown
            -- velocity
            -- gravity
            -- friction
            -- horizontal_velocity_correction
            -- gravity_correction
            -- pushbox
            -- hitbox_table
            -- hurtbox_table
            -- collision_ground_height_offset
            -- 8
            -- anchor_pos
            ------
function load_game_scene_anim_char_common_0_ground_hurt_lv0(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_ground_hurt_lv0"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 13
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"b",false},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[8] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[11] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[13] = {}
    return res
end
function load_game_scene_anim_char_common_0_ground_hurt_lv1(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_ground_hurt_lv1"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 15
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"b",false},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[10] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[11] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[13] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[15] = {}
    return res
end
function load_game_scene_anim_char_common_0_ground_hurt_lv2(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_ground_hurt_lv2"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 17
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"b",false},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[13] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[15] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[17] = {}
    return res
end
function load_game_scene_anim_char_common_0_ground_hurt_lv3(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_ground_hurt_lv3"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 20
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"b",false},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[15] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[16] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[18] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[20] = {}
    return res
end
function load_game_scene_anim_char_common_0_ground_hurt_lv4(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_ground_hurt_lv4"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 22
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"b",false},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[17] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[18] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[20] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[22] = {}
    return res
end
-- 0_ground_block
    -- 需要修改的角色属性
        -- 打击方
            -- velocity
        -- 受击方
            -- sprite_sheet
            -- height
            -- hurt_state_target
            -- move_state
            -- startup_frame
            -- active_frame
            -- recovery_frame
            -- frame_adv
            -- current_animation_length
            -- strike_inv
            -- strike_inv_countdown
            -- throw_inv
            -- throw_inv_countdown
            -- projectile_inv
            -- projectile_inv_countdown
            -- velocity
            -- gravity
            -- friction
            -- horizontal_velocity_correction
            -- gravity_correction
            -- pushbox
            -- hitbox_table
            -- hurtbox_table
            -- collision_ground_height_offset
            -- 8
            -- anchor_pos
            ------
function load_game_scene_anim_char_common_0_ground_block_lv0(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_ground_block_lv0"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 10
    res["block_type"] = "normal"
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"lv","hurt_side_FD_block"},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[5] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[8] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[10] = {}
    return res
end
function load_game_scene_anim_char_common_0_ground_block_lv1(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_ground_block_lv1"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 12
    res["block_type"] = "normal"
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"lv","hurt_side_FD_block"},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[7] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[10] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[12] = {}
    return res
end
function load_game_scene_anim_char_common_0_ground_block_lv2(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_ground_block_lv2"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 14
    res["block_type"] = "normal"
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"lv","hurt_side_FD_block"},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[14] = {}
    return res
end
function load_game_scene_anim_char_common_0_ground_block_lv3(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_ground_block_lv3"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 17
    res["block_type"] = "normal"
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"lv","hurt_side_FD_block"},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[14] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[17] = {}
    return res
end
function load_game_scene_anim_char_common_0_ground_block_lv4(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_ground_block_lv4"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 19
    res["block_type"] = "normal"
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"lv","hurt_side_FD_block"},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[14] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[16] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}}}
    res[19] = {}
    return res
end
-- 0_ground_FD_block
function load_game_scene_anim_char_common_0_ground_FD_block(
    obj_char,block_animation
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_ground_FD_block"
    local prop_f = block_animation["prop_f"]
    local anim_length = block_animation["anim_length"]
    local block_type = block_animation["block_type"]
    res["prop_f"] = prop_f
    res["anim_length"] = anim_length
    res["block_type"] = anim_length
    for i = 0,anim_length do
        local block_frame_function = block_animation[i]
        local FD_frame = 2 + math.floor(i/4)%3
        res[i] = {{"if",{"g","block_frame_function"},{{"call",{"g","block_frame_function"},{}}},nil},{"set",{"v",obj_char},{"n",8},{"g","FD_frame"}}}
    end
    return res
end
function load_game_scene_anim_char_common_0_air_block(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_air_block"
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
                hurt_side_obj_char,
                hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][1],
                hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"][sprite_sheet][2],
                0.5,1,1,0
            )
        end
    end
    for i = 0,12 do
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res["prop_f"] = "f"
    res["anim_length"] = 32
    res["block_type"] = "normal"
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"lv","hurt_side_FD_block"},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",character_uncommon_init},{}}}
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
function load_game_scene_anim_char_common_0_air_block_guard_crash(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_air_block_guard_crash"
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
                hurt_side_obj_char,
                hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"]["1_4_7_air_block"][1],
                hurt_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"]["1_4_7_air_block"][2],
                0.5,1,1,0
            )
        end
    end
    for i = 0,23 do
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res["prop_f"] = "f"
    res["anim_length"] = 43
    res["block_type"] = "guard_crash"
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"s","1_4_7_air_block_guard_crash"}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"local","hurt_side_input",{"idx",{"g","INPUT_SYS_CURRENT_COMMAND_STATE"},{"v",hurt_side}}},{"local","hurt_side_FD_block",{"lg","or",{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_left"}}}},{"call",{"g","test_input_sys_press_or_hold"},{{"idx",{"lv","hurt_side_input"},{"s","correction_right"}}}}}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"lv","hurt_side_FD_block"},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","block"},{"lv","hurt_side_FD_block"}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"s","1_4_7_air_block_guard_crash"}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"s","1_4_7_air_block_guard_crash"}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"s","1_4_7_air_block_guard_crash"}}}}},{"call",{"v",character_uncommon_init},{}}}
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
-- teching_teched
function load_game_scene_anim_char_common_0_Launcher_throw_tech(
    hit_side_obj_char,hurt_side_obj_char,teching_or_teched
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_Launcher_throw_tech"
    local hit_side = hit_side_obj_char["player_side"]
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    local sprite_sheet = nil
    local pushbox = nil
    local collision_ground_height_offset = nil
    local velocity = nil
    local function update_1f_15f_air(i)
        -- state_number
        if hit_side_obj_char["height"] == "air" then
            hit_side_obj_char["velocity"][1] = -hit_side_obj_char[5]*(32 - 2*i)
        end
    end
    res["prop_f"] = "f"
    res["anim_length"] = 30
    if hit_side_obj_char["height"] == "air" then
        hit_side_obj_char["y"] = math.min(hit_side_obj_char["y"],-240)
        if teching_or_teched == "teching" then
            sprite_sheet = "0_air_Launcher_teching"
        elseif teching_or_teched == "teched" then
            sprite_sheet = "0_air_Launcher_teched"
        end
        velocity = {-hit_side_obj_char[5]*32,-37.5}
        pushbox = hurt_side_pushbox_data["1_4_7_air_block"][0]
        collision_ground_height_offset = 185
    else
        hit_side_obj_char["y"] = 0
        if teching_or_teched == "teching" then
            sprite_sheet = "0_ground_Launcher_teching"
        elseif teching_or_teched == "teched" then
            sprite_sheet = "0_ground_Launcher_teched"
        end
        velocity = {-hit_side_obj_char[5]*60,0}
        pushbox = hurt_side_pushbox_data["4_stand_block_high"][0]
        collision_ground_height_offset = 0
    end
    for i = 1,15 do
        res[i] = {{"call",{"v",update_1f_15f_air},{{"v",i}}}}
    end
    res[0] = {{"set",{"v",hit_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hit_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hit_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hit_side_obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"v",hit_side_obj_char},{"s","velocity"},{"v",velocity}},{"set",{"v",hit_side_obj_char},{"s","velocity_cache"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}},{"set",{"v",hit_side_obj_char},{"s","friction"},{"n",5}},{"set",{"v",hit_side_obj_char},{"s","gravity"},{"n",2.5}},{"set",{"v",hit_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hit_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hit_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hit_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hit_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hit_side_obj_char},{"s","strike_inv"},{"b",true}},{"set",{"v",hit_side_obj_char},{"s","strike_inv_countdown"},{"n",30}},{"set",{"v",hit_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hit_side_obj_char},{"s","throw_inv_countdown"},{"n",30}},{"set",{"v",hit_side_obj_char},{"s","projectile_inv"},{"b",true}},{"set",{"v",hit_side_obj_char},{"s","projectile_inv_countdown"},{"n",30}},{"set",{"v",hit_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hit_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hit_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hit_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hit_side}}},{{"v",hit_side_obj_char}}},{"set",{"v",hit_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"v",pushbox}}}},{"set",{"v",hit_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",false}},{"set",{"v",hit_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hit_side_obj_char},{"s","hurtbox_table"},{"tbl",{}}},{"set",{"v",hit_side_obj_char},{"s","collision_ground_height_offset"},{"v",collision_ground_height_offset}},{"set",{"v",hit_side_obj_char},{"n",8},{"n",0}},{"set",{"v",hit_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"if",{"bin","~=",{"idx",{"v",hit_side_obj_char},{"s","height"}},{"s","air"}},{{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hit_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"n",1},{"n",1},{"n",0}}}},nil},{"if",{"bin","==",{"v",teching_or_teched},{"s","teching"}},{{"call",{"g","insert_VFX_game_scene_char_throw_tech"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"un","-",{"n",450}},{"un","-",{"n",900}},{"n",1},{"n",1.2},{"n",1.2},{"n",0}}}},{{"call",{"g","play_obj_audio"},{{"idx",{"g","audio_SFX_game_scene_common"},{"s","common_throw_tech"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"v",hit_side_obj_char},{"s","hit_throw_SFX"}}}},{"call",{"g","stop_obj_audio"},{{"idx",{"v",hit_side_obj_char},{"s","hit_whiff_SFX"}}}}}},{"call",{"v",update_1f_15f_air},{{"n",0}}}}
    res[3] = {{"set",{"v",hit_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_1f_15f_air},{{"n",3}}}}
    res[7] = {{"set",{"v",hit_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_1f_15f_air},{{"n",7}}}}
    res[24] = {{"set",{"v",hit_side_obj_char},{"n",8},{"n",3}}}
    res[25] = {{"set",{"v",hit_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hit_side}}},{{"v",hit_side_obj_char}}}}
    res[28] = {{"set",{"v",hit_side_obj_char},{"n",8},{"n",4}}}
    res[30] = {}
    return res
end
-- hurt_soft_knockdown_wallstick_air
    -- 需要修改的角色属性
        -- 打击方
            -- velocity
        -- 受击方
            -- sprite_sheet
            -- height
            -- hurt_state_target
            -- move_state
            -- startup_frame
            -- active_frame
            -- recovery_frame
            -- frame_adv
            -- self_knockdown_recovery_animation
            -- current_animation_length
            -- strike_inv
            -- strike_inv_countdown
            -- throw_inv
            -- throw_inv_countdown
            -- projectile_inv
            -- projectile_inv_countdown
            -- velocity
            -- gravity
            -- friction
            -- horizontal_velocity_correction
            -- gravity_correction
            -- pushbox
            -- hitbox_table
            -- hurtbox_table
            -- collision_ground_height_offset
            -- 8
            -- anchor_pos
            ------
function load_game_scene_anim_char_common_0_general_hurt_soft_knockdown_wallstick_air(obj_char)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_soft_knockdown_wallstick_air"
    local side = obj_char["player_side"]
    local pushbox_data = common_game_scene_get_pushbox(side)
    local hurtbox_data = common_game_scene_get_hurtbox(side)
    local anchor_data = common_game_scene_get_anchor(side)
    local VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(side)
    local stage_interactive_SFX_table = common_game_scene_get_SFX_stage_interactive(side)
    local sprite_sheet = "0_general_hurt_soft_knockdown_wallstick_air"
    res["prop_f"] = "f"
    res["anim_length"] = 60
    res[0] = {{"set",{"v",obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",obj_char},{"s","height"},{"s","wallstick"}},{"set",{"v",obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"v",obj_char},{"s","velocity"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}},{"set",{"v",obj_char},{"s","velocity_debug"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}},{"set",{"v",obj_char},{"s","velocity_cache"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}},{"set",{"v",obj_char},{"s","friction"},{"n",1}},{"set",{"v",obj_char},{"s","gravity"},{"n",0}},{"set",{"v",obj_char},{"s","self_knockdown_recovery_animation"},{"call",{"g","load_game_scene_anim_char_common_0_general_hurt_soft_recovery_wallstick_air"},{{"v",obj_char}}}},{"set",{"v",obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"set",{"v",obj_char},{"n",8},{"n",0}},{"set",{"v",obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","play_obj_audio"},{{"idx",{"v",stage_interactive_SFX_table},{"s","wall_wallstick"}}}}}
    res[1] = {{"set",{"v",obj_char},{"s","state_cache"},{"s","knockdown_recovery_wallstick"}}}
    res[55] = {{"set",{"v",obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",side}}},{{"v",obj_char}}}}
    res[60] = {}
    return res
end
-- hurt_hard_knockdown
    -- 需要修改的角色属性
        -- 打击方
            -- velocity
        -- 受击方
            -- sprite_sheet
            -- height
            -- hurt_state_target
            -- move_state
            -- startup_frame
            -- active_frame
            -- recovery_frame
            -- frame_adv
            -- current_animation_length
            -- strike_inv
            -- strike_inv_countdown
            -- throw_inv
            -- throw_inv_countdown
            -- projectile_inv
            -- projectile_inv_countdown
            -- velocity
            -- gravity
            -- friction
            -- horizontal_velocity_correction
            -- gravity_correction
            -- pushbox
            -- hitbox_table
            -- hurtbox_table
            -- collision_ground_height_offset
            -- 8
            -- anchor_pos
            ------
function load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_down(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_down"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    local hurt_side_stage_interactive_SFX_table = common_game_scene_get_SFX_stage_interactive(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 25
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_knockdown_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_land_blow"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"n",1},{"n",1},{"n",0}}},{"call",{"g","play_obj_audio"},{{"idx",{"v",hurt_side_stage_interactive_SFX_table},{"s","ground_hard_knockdown"}}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"s","height"},{"s","OTG"}},{"set",{"idx",{"v",hurt_side_obj_char},{"s","velocity"}},{"n",2},{"un","-",{"n",5.0}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[8] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[11] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}}}
    res[14] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}}}
    res[18] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",6}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}}}
    res[21] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}}}
    res[25] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_head_down(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_head_down"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    local hurt_side_stage_interactive_SFX_table = common_game_scene_get_SFX_stage_interactive(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 25
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_knockdown_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_land_blow"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"n",1},{"n",1},{"n",0}}},{"call",{"g","play_obj_audio"},{{"idx",{"v",hurt_side_stage_interactive_SFX_table},{"s","ground_hard_knockdown"}}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"s","height"},{"s","OTG"}},{"set",{"idx",{"v",hurt_side_obj_char},{"s","velocity"}},{"n",2},{"un","-",{"n",5.0}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[8] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[11] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}}}
    res[14] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}}}
    res[18] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",6}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}}}
    res[21] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}}}
    res[25] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_up"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    local hurt_side_stage_interactive_SFX_table = common_game_scene_get_SFX_stage_interactive(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 25
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_knockdown_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_land_blow"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"n",1},{"n",1},{"n",0}}},{"call",{"g","play_obj_audio"},{{"idx",{"v",hurt_side_stage_interactive_SFX_table},{"s","ground_hard_knockdown"}}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"s","height"},{"s","OTG"}},{"set",{"idx",{"v",hurt_side_obj_char},{"s","velocity"}},{"n",2},{"un","-",{"n",5.0}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[8] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[11] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}}}
    res[14] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}}}
    res[18] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",6}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}}}
    res[21] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}}}
    res[25] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_wallstick_ground(obj_char)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_wallstick_ground"
    local side = obj_char["player_side"]
    local pushbox_data = common_game_scene_get_pushbox(side)
    local hurtbox_data = common_game_scene_get_hurtbox(side)
    local anchor_data = common_game_scene_get_anchor(side)
    local VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(side)
    local stage_interactive_SFX_table = common_game_scene_get_SFX_stage_interactive(side)
    local sprite_sheet = "0_general_hurt_hard_knockdown_wallstick_ground"
    res["prop_f"] = "f"
    res["anim_length"] = 85
    for i = 60,69 do
        res[i] = {{"set",{"v",obj_char},{"s","y"},{"bin","+",{"un","-",{"n",210}},{"bin","*",{"bin","-",{"v",i},{"n",59}},{"n",10}}}}}
    end
    res[0] = {{"set",{"v",obj_char},{"s","y"},{"un","-",{"n",200}}},{"set",{"v",obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",obj_char},{"s","height"},{"s","wallstick"}},{"set",{"v",obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"v",obj_char},{"s","velocity"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}},{"set",{"v",obj_char},{"s","velocity_debug"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}},{"set",{"v",obj_char},{"s","velocity_cache"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}},{"set",{"v",obj_char},{"s","friction"},{"n",1}},{"set",{"v",obj_char},{"s","gravity"},{"n",0}},{"set",{"v",obj_char},{"s","self_knockdown_recovery_animation"},{"call",{"g","load_game_scene_anim_char_common_0_general_hurt_hard_recovery_wallstick_ground"},{{"v",obj_char}}}},{"set",{"v",obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",obj_char},{"n",8},{"n",0}},{"set",{"v",obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","play_obj_audio"},{{"idx",{"v",stage_interactive_SFX_table},{"s","wall_wallstick"}}}}}
    res[1] = {{"set",{"v",obj_char},{"s","state_cache"},{"s","knockdown_recovery_wallstick"}}}
    res[60] = {{"set",{"v",obj_char},{"s","y"},{"un","-",{"n",200}}},{"set",{"v",obj_char},{"n",8},{"n",1}}}
    res[65] = {{"set",{"v",obj_char},{"s","y"},{"un","-",{"n",150}}},{"set",{"v",obj_char},{"n",8},{"n",2}}}
    res[70] = {{"set",{"v",obj_char},{"s","y"},{"n",0}},{"set",{"v",obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",pushbox_data},{"v",sprite_sheet}},{"n",3}}}}},{"set",{"v",obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurtbox_data},{"v",sprite_sheet}},{"n",3}}}}},{"set",{"v",obj_char},{"n",8},{"n",3}},{"call",{"g","insert_VFX_game_scene_stage_smoke_land_blow"},{{"v",obj_char},{"idx",{"idx",{"idx",{"v",VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"idx",{"idx",{"idx",{"v",VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",2}},{"n",0.5},{"n",1},{"n",1},{"n",0}}},{"call",{"g","play_obj_audio"},{{"idx",{"v",stage_interactive_SFX_table},{"s","ground_hard_knockdown"}}}}}
    res[72] = {{"set",{"v",obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",pushbox_data},{"v",sprite_sheet}},{"n",4}}}}},{"set",{"v",obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurtbox_data},{"v",sprite_sheet}},{"n",4}}}}},{"set",{"v",obj_char},{"n",8},{"n",4}}}
    res[75] = {{"set",{"v",obj_char},{"n",8},{"n",5}}}
    res[85] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_wallbreak(hit_side_obj_char,hurt_side_obj_char)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_wallbreak"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local sprite_sheet = "0_general_hurt_hard_knockdown_up"
    res["prop_f"] = "f"
    res["anim_length"] = 7
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"s","OTG"}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"nil"}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"call",{"g","load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","0_general_hurt_hard_recovery_up"},{"s","OTG"},{"s","5_stand_idle"},{"nil"},{"nil"},{"nil"},{"nil"},{"nil"},{"nil"},{"nil"},{"nil"},{"nil"},{"nil"},{"fn",{}}}}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"s","knockdown_recovery"}}}
    res[7] = {}
    return res
end
-- recovery
    -- 需要修改的角色属性
        -- 打击方
            ------
        -- 受击方
            -- sprite_sheet
            -- height
            -- hurt_state_target
            -- move_state
            -- current_animation_length
            -- strike_inv
            -- strike_inv_countdown
            -- throw_inv
            -- throw_inv_countdown
            -- projectile_inv
            -- projectile_inv_countdown
            -- velocity
            -- gravity
            -- friction
            -- horizontal_velocity_correction
            -- gravity_correction
            -- damage_correction
            -- air_move
            -- pushbox
            -- hitbox_table
            -- hurtbox_table
            -- collision_ground_height_offset
            -- 8
            -- anchor_pos
            ------
function load_game_scene_anim_char_common_0_general_hurt_hard_recovery_down(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_hard_recovery_down"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 30
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","air_move"}},{"s","jump"}},{"n",1},{"idx",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","air_move"}},{"s","jump"}},{"n",2}}},{"set",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","air_move"}},{"s","air_dash"}},{"n",1},{"idx",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","air_move"}},{"s","air_dash"}},{"n",2}}},{"set",{"v",hurt_side_obj_char},{"s","velocity"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","friction"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","gravity"},{"n",2.5}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","horizontal_velocity_correction"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","gravity_correction"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","damage_correction"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[5] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[7] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[10] = {{"set",{"v",hurt_side_obj_char},{"s","height"},{"s","crouch"}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",4}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}}}
    res[15] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}}}
    res[20] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}}}
    res[24] = {{"set",{"v",hurt_side_obj_char},{"s","height"},{"s","stand"}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",7}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}}}
    res[25] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[27] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",8}}}
    res[30] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_hard_recovery_up"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 30
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","air_move"}},{"s","jump"}},{"n",1},{"idx",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","air_move"}},{"s","jump"}},{"n",2}}},{"set",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","air_move"}},{"s","air_dash"}},{"n",1},{"idx",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","air_move"}},{"s","air_dash"}},{"n",2}}},{"set",{"v",hurt_side_obj_char},{"s","velocity"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","friction"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","gravity"},{"n",2.5}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","horizontal_velocity_correction"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","gravity_correction"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","damage_correction"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[5] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[7] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[10] = {{"set",{"v",hurt_side_obj_char},{"s","height"},{"s","crouch"}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",4}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}}}
    res[15] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}}}
    res[20] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}}}
    res[24] = {{"set",{"v",hurt_side_obj_char},{"s","height"},{"s","stand"}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",7}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}}}
    res[25] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[27] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",8}}}
    res[30] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_hard_recovery_wallstick_ground(obj_char)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_hard_recovery_wallstick_ground"
    local side = obj_char["player_side"]
    local pushbox_data = common_game_scene_get_pushbox(side)
    local hurtbox_data = common_game_scene_get_hurtbox(side)
    local anchor_data = common_game_scene_get_anchor(side)
    local VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(side)
    local sprite_sheet = "0_general_hurt_hard_recovery_wallstick_ground"
    res["prop_f"] = "f"
    res["anim_length"] = 25
    res[0] = {{"set",{"v",obj_char},{"s","y"},{"n",0}},{"set",{"v",obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",obj_char},{"s","height"},{"s","OTG"}},{"set",{"v",obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"idx",{"idx",{"v",obj_char},{"s","air_move"}},{"s","jump"}},{"n",1},{"idx",{"idx",{"idx",{"v",obj_char},{"s","air_move"}},{"s","jump"}},{"n",2}}},{"set",{"idx",{"idx",{"v",obj_char},{"s","air_move"}},{"s","air_dash"}},{"n",1},{"idx",{"idx",{"idx",{"v",obj_char},{"s","air_move"}},{"s","air_dash"}},{"n",2}}},{"set",{"v",obj_char},{"s","velocity"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}},{"set",{"v",obj_char},{"s","friction"},{"n",1}},{"set",{"v",obj_char},{"s","gravity"},{"n",2.5}},{"set",{"v",obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",obj_char},{"s","horizontal_velocity_correction"},{"n",1}},{"set",{"v",obj_char},{"s","gravity_correction"},{"n",1}},{"set",{"v",obj_char},{"s","damage_correction"},{"n",1}},{"set",{"v",obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",obj_char},{"n",8},{"n",0}},{"set",{"v",obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",anchor_data},{"v",sprite_sheet}}}}}}
    res[1] = {{"set",{"v",obj_char},{"s","state_cache"},{"s","5_stand_idle"}}}
    res[4] = {{"set",{"v",obj_char},{"s","height"},{"s","crouch"}},{"set",{"v",obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",pushbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",obj_char},{"n",8},{"n",1}}}
    res[8] = {{"set",{"v",obj_char},{"s","height"},{"s","stand"}},{"set",{"v",obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",pushbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",obj_char},{"n",8},{"n",2}}}
    res[12] = {{"set",{"v",obj_char},{"n",8},{"n",3}}}
    res[15] = {{"set",{"v",obj_char},{"n",8},{"n",4}}}
    res[18] = {{"set",{"v",obj_char},{"n",8},{"n",5}}}
    res[20] = {{"set",{"v",obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",side}}},{{"v",obj_char}}}}
    res[21] = {{"set",{"v",obj_char},{"n",8},{"n",6}}}
    res[25] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_soft_recovery_ground"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local hurt_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(hurt_side)
    local hurt_side_stage_interactive_SFX_table = common_game_scene_get_SFX_stage_interactive(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 30
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","y"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"s","stand"}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","air_move"}},{"s","jump"}},{"n",1},{"idx",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","air_move"}},{"s","jump"}},{"n",2}}},{"set",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","air_move"}},{"s","air_dash"}},{"n",1},{"idx",{"idx",{"idx",{"v",hurt_side_obj_char},{"s","air_move"}},{"s","air_dash"}},{"n",2}}},{"set",{"v",hurt_side_obj_char},{"s","velocity"},{"tbl",{{"pos",{"bin","*",{"un","-",{"n",20.0}},{"idx",{"v",hurt_side_obj_char},{"n",5}}}},{"pos",{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","friction"},{"n",100}},{"set",{"v",hurt_side_obj_char},{"s","gravity"},{"n",2.5}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","horizontal_velocity_correction"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","gravity_correction"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","damage_correction"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","insert_VFX_game_scene_stage_smoke_horizontal_shot"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",0}},{"n",1}},{"idx",{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",0}},{"n",2}},{"n",0.5},{"un","-",{"n",1}},{"n",1},{"n",0}}},{"call",{"g","play_obj_audio"},{{"idx",{"v",hurt_side_stage_interactive_SFX_table},{"s","ground_soft_knockdown"}}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}}}
    res[2] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[5] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[13] = {{"set",{"v",hurt_side_obj_char},{"s","friction"},{"n",7}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}}}
    res[18] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"call",{"g","insert_VFX_game_scene_stage_smoke_land_blow"},{{"v",hurt_side_obj_char},{"idx",{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"n",1}},{"idx",{"idx",{"idx",{"idx",{"v",hurt_side_VFX_spawn_anchor_data},{"s","stage_VFX_spawn_anchor"}},{"v",sprite_sheet}},{"n",1}},{"n",2}},{"n",0.5},{"n",1},{"n",1},{"n",0}}}}
    res[24] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}}}
    res[25] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[28] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}}}
    res[30] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_soft_recovery_wallstick_air(obj_char)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_soft_recovery_wallstick_air"
    local side = obj_char["player_side"]
    local pushbox_data = common_game_scene_get_pushbox(side)
    local hurtbox_data = common_game_scene_get_hurtbox(side)
    local anchor_data = common_game_scene_get_anchor(side)
    local VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(side)
    local stage_interactive_SFX_table = common_game_scene_get_SFX_stage_interactive(side)
    local sprite_sheet = "0_general_hurt_soft_recovery_wallstick_air"
    res["prop_f"] = "f"
    res["anim_length"] = 10
    res[0] = {{"set",{"v",obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",obj_char},{"s","height"},{"s","air"}},{"set",{"v",obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",obj_char},{"s","move_state"},{"s","none"}},{"set",{"v",obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"idx",{"idx",{"v",obj_char},{"s","air_move"}},{"s","jump"}},{"n",1},{"idx",{"idx",{"idx",{"v",obj_char},{"s","air_move"}},{"s","jump"}},{"n",2}}},{"set",{"idx",{"idx",{"v",obj_char},{"s","air_move"}},{"s","air_dash"}},{"n",1},{"idx",{"idx",{"idx",{"v",obj_char},{"s","air_move"}},{"s","air_dash"}},{"n",2}}},{"set",{"v",obj_char},{"s","velocity"},{"tbl",{{"pos",{"n",0}},{"pos",{"un","-",{"n",25}}}}}},{"set",{"v",obj_char},{"s","friction"},{"n",4}},{"set",{"v",obj_char},{"s","gravity"},{"n",2.5}},{"if",{"bin","==",{"idx",{"v",obj_char},{"s","direction_input"}},{"n",9}},{{"set",{"idx",{"v",obj_char},{"s","velocity"}},{"n",1},{"bin","*",{"n",17.5},{"idx",{"v",obj_char},{"n",5}}}},{"set",{"idx",{"v",obj_char},{"s","velocity"}},{"n",2},{"un","-",{"n",45}}}},{"if",{"call",{"g","common_game_scene_check_forward_direction"},{{"v",obj_char}}},{{"set",{"idx",{"v",obj_char},{"s","velocity"}},{"n",1},{"bin","*",{"n",42.5},{"idx",{"v",obj_char},{"n",5}}}}},{"if",{"call",{"g","common_game_scene_check_jump_direction"},{{"v",obj_char}}},{{"set",{"idx",{"v",obj_char},{"s","velocity"}},{"n",2},{"un","-",{"n",62.5}}}},nil}}},{"set",{"v",obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",obj_char},{"s","wallhurt_wallstickable"},{"b",false}},{"set",{"v",obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",false}},{"set",{"v",obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",obj_char},{"s","horizontal_velocity_correction"},{"n",1}},{"set",{"v",obj_char},{"s","gravity_correction"},{"n",1}},{"set",{"v",obj_char},{"s","damage_correction"},{"n",1}},{"set",{"v",obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",obj_char},{"s","pushbox_opponent_collision_active"},{"b",false}},{"set",{"v",obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"set",{"v",obj_char},{"n",8},{"n",2}},{"set",{"v",obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",anchor_data},{"v",sprite_sheet}}}}},{"call",{"g","play_obj_audio"},{{"idx",{"v",stage_interactive_SFX_table},{"s","air_jump"}}}}}
    res[1] = {{"set",{"v",obj_char},{"s","state_cache"},{"s","7_8_9_jump_air"}}}
    res[4] = {{"set",{"v",obj_char},{"n",8},{"n",1}}}
    res[5] = {{"set",{"v",obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",side}}},{{"v",obj_char}}}}
    res[7] = {{"set",{"v",obj_char},{"n",8},{"n",0}}}
    res[10] = {}
    return res
end
-- hurt_launched
    -- 需要修改的角色属性
        -- 打击方
            -- velocity
        -- 受击方
            -- sprite_sheet
            -- height
            -- hurt_state_target
            -- move_state
            -- startup_frame
            -- active_frame
            -- recovery_frame
            -- frame_adv
            -- self_wallbounce_hurt_animation
            -- self_groundbounce_hurt_animation
            -- self_knockdown_animation
            -- self_knockdown_recovery_animation
            -- current_animation_length
            -- strike_inv
            -- strike_inv_countdown
            -- throw_inv
            -- throw_inv_countdown
            -- projectile_inv
            -- projectile_inv_countdown
            -- velocity
            -- gravity
            -- friction
            -- horizontal_velocity_correction
            -- gravity_correction
            -- pushbox
            -- hitbox_table
            -- hurtbox_table
            -- collision_ground_height_offset
            -- 8
            -- anchor_pos
            ------
function load_game_scene_anim_char_common_0_general_hurt_launched_float(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_launched_float"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local function common_land_function(i)
        -- state
        hurt_side_obj_char["f"] = i
        -- collide
        hurt_side_obj_char["pushbox"] = common_table_deepcopy(hurt_side_pushbox_data[sprite_sheet][i])
        hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][i])
        -- draw_correction
        hurt_side_obj_char[8] = i
    end
    local update_before_land_actions = {
        function()
            if hurt_side_obj_char["f"] < 8 then
                return
            else
                -- state
                hurt_side_obj_char["f"] = 1
                -- collide
                hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][1])
                -- draw_correction
                hurt_side_obj_char[8] = 1
            end
        end,
        function()
            if hurt_side_obj_char["f"] < 15 then
                return
            else
                -- state
                hurt_side_obj_char["f"] = 8
                -- collide
                hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][3])
                -- draw_correction
                hurt_side_obj_char[8] = 3
            end
        end,
        function()
            if hurt_side_obj_char["f"] < 22 then
                return
            else
                -- state
                hurt_side_obj_char["f"] = 15
                -- collide
                hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][5])
                -- draw_correction
                hurt_side_obj_char[8] = 5
            end
        end,
        function()
            if hurt_side_obj_char["f"] < 29 then
                return
            else
                -- state
                hurt_side_obj_char["f"] = 22
                -- collide
                hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][7])
                -- draw_correction
                hurt_side_obj_char[8] = 7
            end
        end,
        function()
            if hurt_side_obj_char["f"] < 36 then
                return
            else
                -- state
                hurt_side_obj_char["f"] = 29
                -- collide
                hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][9])
                -- draw_correction
                hurt_side_obj_char[8] = 9
            end
        end,
        function()
            if hurt_side_obj_char["f"] < 43 then
                return
            else
                -- state
                hurt_side_obj_char["f"] = 36
                -- collide
                hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][11])
                -- draw_correction
                hurt_side_obj_char[8] = 11
            end
        end,
        function()
            if hurt_side_obj_char["f"] >= 36 then
                return
            else
                -- state
                hurt_side_obj_char["f"] = 36
                -- collide
                hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][11])
                -- draw_correction
                hurt_side_obj_char[8] = 11
            end
        end
    }
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
    end
    local function update_before_last_loop()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
        update_before_land_actions[
            math.floor(
                (
                    hurt_side_obj_char["velocity"][2] + 
                    hurt_side_obj_char["gravity"]*hurt_side_obj_char["gravity_correction"] + 
                    60
                )
                /20
            ) + 1
        ]()
    end
    res["prop_f"] = "f"
    res["anim_length"] = 45
    for i = 0,44 do
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    for i = 0,37 do
        res[i] = {{"call",{"v",update_before_last_loop},{}}}
    end
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"b",false},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_wallbounce_hurt_animation"},{"v",self_wallbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_groundbounce_hurt_animation"},{"v",self_groundbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"v",self_knockdown_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"v",self_knockdown_recovery_animation}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",update_before_last_loop},{}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}},{"call",{"v",update_before_last_loop},{}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_last_loop},{}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_last_loop},{}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",3}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_last_loop},{}}}
    res[10] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",3}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_before_last_loop},{}}}
    res[13] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}},{"call",{"v",update_before_last_loop},{}}}
    res[16] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",10}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_before_last_loop},{}}}
    res[17] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",5}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"call",{"v",update_before_last_loop},{}}}
    res[20] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}},{"call",{"v",update_before_last_loop},{}}}
    res[23] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",17}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"call",{"v",update_before_last_loop},{}}}
    res[24] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",7}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}},{"call",{"v",update_before_last_loop},{}}}
    res[27] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",8}},{"call",{"v",update_before_last_loop},{}}}
    res[30] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",24}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}},{"call",{"v",update_before_last_loop},{}}}
    res[31] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",9}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",9}},{"call",{"v",update_before_last_loop},{}}}
    res[34] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",10}},{"call",{"v",update_before_last_loop},{}}}
    res[37] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",31}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",9}},{"call",{"v",update_before_last_loop},{}}}
    res[38] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",11}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",11}},{"call",{"v",update_before_land},{}}}
    res[41] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",12}},{"call",{"v",update_before_land},{}}}
    res[44] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",38}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",11}},{"call",{"v",update_before_land},{}}}
    res[45] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_launched_high(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_launched_high"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
    end
    res["prop_f"] = "f"
    res["anim_length"] = 34
    for i = 0,33 do
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"b",false},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_wallbounce_hurt_animation"},{"v",self_wallbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_groundbounce_hurt_animation"},{"v",self_groundbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"v",self_knockdown_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"v",self_knockdown_recovery_animation}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",update_before_land},{}},{"call",{"v",character_uncommon_init},{}}}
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
function load_game_scene_anim_char_common_0_general_hurt_launched_low(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_launched_low"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
    end
    res["prop_f"] = "f"
    res["anim_length"] = 19
    for i = 0,18 do
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"b",false},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_wallbounce_hurt_animation"},{"v",self_wallbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_groundbounce_hurt_animation"},{"v",self_groundbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"v",self_knockdown_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"v",self_knockdown_recovery_animation}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",update_before_land},{}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}},{"call",{"v",update_before_land},{}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_land},{}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_land},{}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_before_land},{}}}
    res[18] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",6}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_land},{}}}
    res[19] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_launched_mid_hori_heavy(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_launched_mid_hori_heavy"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
    end
    res["prop_f"] = "f"
    res["anim_length"] = 10
    for i = 0,9 do
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"b",false},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_wallbounce_hurt_animation"},{"v",self_wallbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_groundbounce_hurt_animation"},{"v",self_groundbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"v",self_knockdown_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"v",self_knockdown_recovery_animation}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}},{"call",{"v",update_before_land},{}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_land},{}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_land},{}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",3}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_land},{}}}
    res[10] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_launched_mid_up(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_launched_mid_up"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local function update_before_falling()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
        if hurt_side_obj_char["velocity"][2] > 0 then
            -- state
            hurt_side_obj_char["f"] = 9
            -- collide
            hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][3])
            -- draw_correction
            hurt_side_obj_char[8] = 3
        end
    end
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
    end
    res["prop_f"] = "f"
    res["anim_length"] = 25
    for i = 0,9 do
        res[i] = {{"call",{"v",update_before_falling},{}}}
    end
    for i = 10,24 do
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"b",false},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_wallbounce_hurt_animation"},{"v",self_wallbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_groundbounce_hurt_animation"},{"v",self_groundbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"v",self_knockdown_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"v",self_knockdown_recovery_animation}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",update_before_falling},{}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}},{"call",{"v",update_before_falling},{}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_falling},{}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_falling},{}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",3}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_falling},{}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",4}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}},{"call",{"v",update_before_land},{}}}
    res[15] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",5}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"call",{"v",update_before_land},{}}}
    res[18] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",6}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}},{"call",{"v",update_before_land},{}}}
    res[21] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",7}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}},{"call",{"v",update_before_land},{}}}
    res[24] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",18}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",6}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}},{"call",{"v",update_before_land},{}}}
    res[25] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_launched_rolling(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_launched_rolling"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
    end
    res["prop_f"] = "f"
    res["anim_length"] = 25
    for i = 0,24 do
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"b",false},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_wallbounce_hurt_animation"},{"v",self_wallbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_groundbounce_hurt_animation"},{"v",self_groundbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"v",self_knockdown_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"v",self_knockdown_recovery_animation}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",update_before_land},{}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}},{"call",{"v",update_before_land},{}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_land},{}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_land},{}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_before_land},{}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}},{"call",{"v",update_before_land},{}}}
    res[15] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"call",{"v",update_before_land},{}}}
    res[18] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}},{"call",{"v",update_before_land},{}}}
    res[21] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",7}},{"call",{"v",update_before_land},{}}}
    res[24] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_land},{}}}
    res[25] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_launched_rotate(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_launched_rotate"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
    end
    res["prop_f"] = "f"
    res["anim_length"] = 17
    for i = 0,16 do
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"b",false},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_wallbounce_hurt_animation"},{"v",self_wallbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_groundbounce_hurt_animation"},{"v",self_groundbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"v",self_knockdown_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"v",self_knockdown_recovery_animation}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",update_before_land},{}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}},{"call",{"v",update_before_land},{}}}
    res[4] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_land},{}}}
    res[8] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_land},{}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_before_land},{}}}
    res[16] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}},{"call",{"v",update_before_land},{}}}
    res[17] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_launched_wallbounce(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_launched_wallbounce"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
    end
    res["prop_f"] = "f"
    res["anim_length"] = 16
    for i = 0,15 do
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_wallbounce_hurt_animation"},{"v",self_wallbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_groundbounce_hurt_animation"},{"v",self_groundbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"v",self_knockdown_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"v",self_knockdown_recovery_animation}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",update_before_land},{}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}},{"call",{"v",update_before_land},{}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_land},{}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_land},{}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",3}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_before_land},{}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}},{"call",{"v",update_before_land},{}}}
    res[15] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",9}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_before_land},{}}}
    res[16] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_launched_groundbounce(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_launched_groundbounce"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
    end
    local function update_before_falling()
        update_before_land()
        if hurt_side_obj_char["velocity"][2] >= 0 then
            -- collide
            hurt_side_obj_char["hurtbox_table"] = common_table_deepcopy(hurt_side_hurtbox_data[sprite_sheet][2])
            -- draw_correction
            hurt_side_obj_char[8] = 2
        end
    end
    res["prop_f"] = "f"
    res["anim_length"] = 22
    for i = 0,21 do
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    for i = 0,6 do
        res[i] = {{"call",{"v",update_before_falling},{}}}
    end
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"idx",{"v",hurt_side_obj_char},{"s","velocity"}},{"n",1},{"bin","*",{"bin","*",{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_velocity_correction}},{"un","-",{"idx",{"v",hurt_side_obj_char},{"n",5}}}}},{"set",{"idx",{"v",hurt_side_obj_char},{"s","velocity"}},{"n",2},{"v",hurt_vertical_velocity}},{"set",{"v",hurt_side_obj_char},{"s","friction"},{"v",hurt_horizontal_friction}},{"set",{"v",hurt_side_obj_char},{"s","gravity"},{"bin","*",{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_wallbounce_hurt_animation"},{"v",self_wallbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_groundbounce_hurt_animation"},{"v",self_groundbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"v",self_knockdown_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"v",self_knockdown_recovery_animation}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",update_before_falling},{}},{"call",{"v",character_uncommon_init},{}}}
    res[1] = {{"set",{"v",hurt_side_obj_char},{"s","state_cache"},{"v",state_cache}},{"call",{"v",update_before_falling},{}}}
    res[3] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_before_falling},{}}}
    res[6] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",0}},{"call",{"v",update_before_falling},{}}}
    res[9] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",2}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_before_land},{}}}
    res[12] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",3}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_before_land},{}}}
    res[15] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",4}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}},{"call",{"v",update_before_land},{}}}
    res[18] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}},{"call",{"v",update_before_land},{}}}
    res[21] = {{"set",{"v",hurt_side_obj_char},{"s","f"},{"n",15}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}},{"call",{"v",update_before_land},{}}}
    res[22] = {}
    return res
end
function load_game_scene_anim_char_common_0_general_hurt_lanuched_throw_success_PRC(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_lanuched_throw_success_PRC"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    local function update_before_land()
        hurt_side_obj_char["throw_inv"] = true
        hurt_side_obj_char["throw_inv_countdown"] = 1
    end
    res["prop_f"] = "f"
    res["anim_length"] = 34
    for i = 0,33 do
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"b",false},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","self_wallbounce_hurt_animation"},{"v",self_wallbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_groundbounce_hurt_animation"},{"v",self_groundbounce_hurt_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_animation"},{"v",self_knockdown_animation}},{"set",{"v",hurt_side_obj_char},{"s","self_knockdown_recovery_animation"},{"v",self_knockdown_recovery_animation}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"n",1}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",update_before_land},{}},{"call",{"v",character_uncommon_init},{}}}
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
-- semi_launched
function load_game_scene_anim_char_common_0_general_hurt_semi_launched_mid(
    hit_side_obj_char,hurt_side_obj_char,sprite_sheet,height,state_cache,
    hurt_horizontal_velocity,hurt_horizontal_friction,hurt_horizontal_velocity_correction,
    hurt_vertical_velocity,hurt_vertical_gravity,hurt_vertical_gravity_correction,
    self_knockdown_animation,self_knockdown_recovery_animation,
    self_wallbounce_hurt_animation,self_groundbounce_hurt_animation,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_semi_launched_mid"
    local hurt_side = hurt_side_obj_char["player_side"]
    local hurt_side_pushbox_data = common_game_scene_get_pushbox(hurt_side)
    local hurt_side_hurtbox_data = common_game_scene_get_hurtbox(hurt_side)
    local hurt_side_anchor_data = common_game_scene_get_anchor(hurt_side)
    res["prop_f"] = "f"
    res["anim_length"] = 29
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","y"},{"un","-",{"n",265}}},{"set",{"v",hurt_side_obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"v",height}},{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",hurt_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",hurt_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"g","common_game_scene_char_apply_hurt_velocity"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"b",false},{"v",hurt_horizontal_velocity},{"v",hurt_horizontal_friction},{"v",hurt_horizontal_velocity_correction},{"v",hurt_vertical_velocity},{"v",hurt_vertical_gravity},{"v",hurt_vertical_gravity_correction},{"b",false}}},{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","hurt"},{"b",false}}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstick_on_side"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","throw_inv_countdown"},{"bin","+",{"idx",{"v",res},{"s","anim_length"}},{"n",5}}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",hurt_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"call",{"g","common_game_scene_hurt_animation_oscillator_obj_8"},{{"v",hurt_side_obj_char},{"n",0},{"n",1}}},{"set",{"v",hurt_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",hurt_side_anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",character_uncommon_init},{}}}
    res[4] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",1}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",1}}}
    res[8] = {{"set",{"v",hurt_side_obj_char},{"n",8},{"n",2}}}
    res[11] = {{"set",{"v",hurt_side_obj_char},{"s","y"},{"n",0}},{"set",{"v",hurt_side_obj_char},{"s","height"},{"s","stand"}},{"set",{"v",hurt_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_pushbox_data},{"v",sprite_sheet}},{"n",3}}}}},{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",3}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",3}}}
    res[14] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",4}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",4}}}
    res[18] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",5}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",5}}}
    res[20] = {{"set",{"v",hurt_side_obj_char},{"s","hurt_state_target"},{"s","idle"}}}
    res[21] = {{"set",{"v",hurt_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurt_side_hurtbox_data},{"v",sprite_sheet}},{"n",6}}}}},{"set",{"v",hurt_side_obj_char},{"n",8},{"n",6}}}
    res[24] = {{"set",{"v",hurt_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",hurt_side}}},{{"v",hurt_side_obj_char}}}}
    res[29] = {}
    return res
end
-- wallstick_lead_to_wallbreak
function load_game_scene_anim_char_common_0_general_hurt_wallbreak(
    hit_side_obj_char,hurt_side_obj_char,obj_projectile,adv
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_0_general_hurt_wallbreak"
    res["prop_f"] = "f"
    res["anim_length"] = 1
    res[0] = {{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallstickable"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_with_wallstick"},{"b",true}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreakable_without_wallstick"},{"b",false}},{"set",{"v",hurt_side_obj_char},{"s","wallhurt_wallbreak_adv"},{"v",adv}},{"if",{"un","not",{"v",obj_projectile}},{{"call",{"g","common_game_scene_char_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"s","hurt"},{"b",false}}}},{{"call",{"g","common_game_scene_projectile_apply_damage"},{{"v",hit_side_obj_char},{"v",hurt_side_obj_char},{"v",obj_projectile},{"s","hurt"},{"b",false}}}}}}
    res[1] = {}
    return res
end
-- active_FD_block
function load_game_scene_anim_char_common_active_FD_block(
    obj_char,sprite_sheet,height
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_active_FD_block"
    local side = obj_char["player_side"]
    local pushbox_data = common_game_scene_get_pushbox(side)
    local hurtbox_data = common_game_scene_get_hurtbox(side)
    local anchor_data = common_game_scene_get_anchor(side)
    local function update_heat_gauge()
        obj_char["heat_gauge"][1] = math.max(
            0.0,obj_char["heat_gauge"][1] - 0.5
        )
    end
    res["prop_f"] = "f"
    res["anim_length"] = 21
    res["block_type"] = "normal"
    res["loop_frame"] = 8
    for i = 0,20 do
        res[i] = {{"call",{"v",update_heat_gauge},{}}}
    end
    res[0] = {{"set",{"v",obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",obj_char},{"s","height"},{"v",height}},{"set",{"v",obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",obj_char},{"s","move_state"},{"s","none"}},{"set",{"v",obj_char},{"s","idle_cancel"},{"b",true}},{"if",{"bin","==",{"v",height},{"s","air"}},{{"set",{"v",obj_char},{"s","friction"},{"n",1}},{"set",{"v",obj_char},{"s","gravity"},{"n",2.75}}},{{"set",{"v",obj_char},{"s","friction"},{"n",7}},{"set",{"v",obj_char},{"s","gravity"},{"n",2.5}}}},{"set",{"v",obj_char},{"s","horizontal_velocity_correction"},{"n",1}},{"set",{"v",obj_char},{"s","gravity_correction"},{"n",1}},{"set",{"v",obj_char},{"s","damage_correction"},{"n",1}},{"set",{"v",obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",obj_char},{"s","collision_ground_height_offset"},{"lg","or",{"lg","and",{"bin","==",{"v",height},{"s","air"}},{"n",185}},{"n",0}}},{"set",{"v",obj_char},{"n",8},{"n",0}},{"set",{"v",obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",anchor_data},{"v",sprite_sheet}}}}},{"call",{"v",update_heat_gauge},{}}}
    res[4] = {{"set",{"v",obj_char},{"n",8},{"n",1}},{"call",{"v",update_heat_gauge},{}}}
    res[8] = {{"set",{"v",obj_char},{"n",8},{"n",2}},{"call",{"v",update_heat_gauge},{}}}
    res[12] = {{"set",{"v",obj_char},{"n",8},{"n",3}},{"call",{"v",update_heat_gauge},{}}}
    res[16] = {{"set",{"v",obj_char},{"n",8},{"n",4}},{"call",{"v",update_heat_gauge},{}}}
    res[20] = {{"set",{"v",obj_char},{"s","f"},{"n",8}},{"set",{"v",obj_char},{"n",8},{"n",2}},{"call",{"v",update_heat_gauge},{}}}
    res[21] = {}
    return res
end
-- active_FD_block_to_idle
function load_game_scene_anim_char_common_active_FD_block_to_idle(
    obj_char,sprite_sheet,height
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_active_FD_block_to_idle"
    local side = obj_char["player_side"]
    local pushbox_data = common_game_scene_get_pushbox(side)
    local hurtbox_data = common_game_scene_get_hurtbox(side)
    local anchor_data = common_game_scene_get_anchor(side)
    res["prop_f"] = "f"
    res["anim_length"] = 10
    res["block_type"] = "normal"
    res[0] = {{"set",{"v",obj_char},{"s","sprite_sheet"},{"v",sprite_sheet}},{"set",{"v",obj_char},{"s","height"},{"v",height}},{"set",{"v",obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",obj_char},{"s","move_state"},{"s","none"}},{"set",{"v",obj_char},{"s","idle_cancel"},{"b",true}},{"if",{"bin","==",{"v",height},{"s","air"}},{{"set",{"v",obj_char},{"s","friction"},{"n",1}},{"set",{"v",obj_char},{"s","gravity"},{"n",2.75}}},{{"set",{"v",obj_char},{"s","friction"},{"n",7}},{"set",{"v",obj_char},{"s","gravity"},{"n",2.5}}}},{"set",{"v",obj_char},{"s","horizontal_velocity_correction"},{"n",1}},{"set",{"v",obj_char},{"s","gravity_correction"},{"n",1}},{"set",{"v",obj_char},{"s","damage_correction"},{"n",1}},{"set",{"v",obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",pushbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",hurtbox_data},{"v",sprite_sheet}},{"n",0}}}}},{"set",{"v",obj_char},{"s","collision_ground_height_offset"},{"lg","or",{"lg","and",{"bin","==",{"v",height},{"s","air"}},{"n",185}},{"n",0}}},{"set",{"v",obj_char},{"n",8},{"n",2}},{"set",{"v",obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"v",anchor_data},{"v",sprite_sheet}}}}}}
    res[3] = {{"set",{"v",obj_char},{"n",8},{"n",1}}}
    res[6] = {{"set",{"v",obj_char},{"n",8},{"n",0}}}
    res[10] = {}
    return res
end
-- burst
function load_game_scene_anim_char_common_burst_burst(
    self_side_obj_char,opponent_side_obj_char,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_burst_burst"
    local obj_camera = obj_stage_game_scene_camera
    local self_side = self_side_obj_char["player_side"]
    local self_side_height = self_side_obj_char["height"]
    local self_side_pushbox_data = common_game_scene_get_pushbox(self_side)
    local self_side_hurtbox_data = common_game_scene_get_hurtbox(self_side)
    local self_side_anchor_data = common_game_scene_get_anchor(self_side)
    local self_side_VFX_spawn_anchor_data = common_game_scene_get_VFX_spawn_anchor(self_side)
    local self_side_move_SFX_table = common_game_scene_get_SFX_move(self_side)
    local self_side_stage_interactive_SFX_table = common_game_scene_get_SFX_stage_interactive(self_side)
    local function update_before_land()
        if collision_test_char_on_ground(self_side_obj_char) then
            -- state
            self_side_obj_char["sprite_sheet"] = "7_8_9_jump_air_to_stand_idle"
            self_side_obj_char["y"] = 0
            self_side_obj_char["f"] = 59
            self_side_obj_char["height"] = "stand"
            -- state_number
            self_side_obj_char["velocity"][2] = 0
            self_side_obj_char["friction"] = 1
            self_side_obj_char["gravity"] = 2.5
            -- input_sys_cache
            self_side_obj_char["input_sys_state"] = "save" -- none_save_load
            common_game_scene_get_input_sys_cache_init(self_side)(self_side_obj_char)
            -- collide
            self_side_obj_char["pushbox"] = common_table_deepcopy(self_side_pushbox_data["burst_overdrive_RC"]["burst_to_stand_idle"])
            self_side_obj_char["hurtbox_table"] = common_table_deepcopy(self_side_hurtbox_data["burst_overdrive_RC"]["burst_to_stand_idle"])
            self_side_obj_char["collision_ground_height_offset"] = 0
            -- draw_correction
            self_side_obj_char[8] = 0
            self_side_obj_char["anchor_pos"] = common_table_deepcopy(self_side_anchor_data["burst_overdrive_RC"]["burst_to_stand_idle"])
            -- insert_VFX
            insert_VFX_game_scene_stage_smoke_land_blow(
                self_side_obj_char,
                self_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"]["burst_to_stand_idle"][1],
                self_side_VFX_spawn_anchor_data["stage_VFX_spawn_anchor"]["burst_to_stand_idle"][2],
                0.5,1,1,0
            )
            -- play_SFX
            play_obj_audio(self_side_stage_interactive_SFX_table["ground_land"])
        end
    end
    res["prop_f"] = "f"
    res["anim_length"] = 70
    for i = 41,57 do
        res[i] = {{"call",{"v",update_before_land},{}}}
    end
    res[0] = {{"set",{"v",self_side_obj_char},{"s","y"},{"call",{"mem",{"g","math"},"min"},{{"idx",{"v",self_side_obj_char},{"s","y"}},{"un","-",{"n",150}}}}},{"set",{"v",self_side_obj_char},{"s","sprite_sheet"},{"s","burst_overdrive_RC_air"}},{"set",{"v",self_side_obj_char},{"s","height"},{"s","air"}},{"set",{"v",self_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",self_side_obj_char},{"s","move_state"},{"s","startup"}},{"set",{"v",self_side_obj_char},{"s","idle_cancel"},{"b",false}},{"if",{"bin","~=",{"v",self_side_height},{"s","air"}},{{"set",{"v",self_side_obj_char},{"s","velocity"},{"tbl",{{"pos",{"n",0}},{"pos",{"un","-",{"n",17.5}}}}}}},{{"set",{"v",self_side_obj_char},{"s","velocity"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}}}},{"set",{"v",self_side_obj_char},{"s","friction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","gravity"},{"n",0}},{"set",{"idx",{"v",self_side_obj_char},{"s","overdrive_gauge"}},{"n",1},{"n",0}},{"set",{"v",self_side_obj_char},{"s","strike_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","strike_inv_countdown"},{"n",40}},{"set",{"v",self_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","throw_inv_countdown"},{"n",40}},{"set",{"v",self_side_obj_char},{"s","projectile_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","projectile_inv_countdown"},{"n",40}},{"set",{"v",self_side_obj_char},{"s","horizontal_velocity_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","gravity_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","damage_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_pushbox_data},{"s","burst_overdrive_RC"}},{"s","air"}}}}},{"set",{"v",self_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",false}},{"set",{"v",self_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"set",{"v",self_side_obj_char},{"n",8},{"n",0}},{"set",{"v",self_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_anchor_data},{"s","burst_overdrive_RC"}},{"s","air"}}}}},{"call",{"v",character_uncommon_init},{{"v",self_side_obj_char}}}}
    res[2] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",1}}}
    res[4] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",2}}}
    res[6] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",3}}}
    res[8] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",4}}}
    res[10] = {{"set",{"v",self_side_obj_char},{"s","velocity"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",5}},{"setm",{{"idx",{"v",self_side_obj_char},{"s","camera_x_shake_anim"}},{"idx",{"v",self_side_obj_char},{"s","camera_y_shake_anim"}}},{{"call",{"g","common_game_scene_overdrive_load_camera_shake_anim"},{{"n",2.0}}}}},{"set",{"v",self_side_obj_char},{"s","camera_enclosing_anim"},{"call",{"g","common_game_scene_load_camera_enclose_anim_nil"},{}}},{"call",{"g","UNI_LIB.match.simulation.commands.cmd_camera"},{{"v",self_side_obj_char},{"b",true}}},{"call",{"g","insert_projectile_game_scene_char_common_burst_shockwave"},{{"v",self_side_obj_char},{"v",opponent_side_obj_char}}},{"set",{"v",self_side_obj_char},{"s","VFX_common_front_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"s","VFX_common_back_table"},{"tbl",{}}},{"call",{"g","insert_VFX_game_scene_char_burst_front"},{{"v",self_side_obj_char}}},{"call",{"g","insert_VFX_game_scene_char_burst_back"},{{"v",self_side_obj_char}}},{"call",{"g","play_obj_audio"},{{"idx",{"v",self_side_move_SFX_table},{"s","burst"}}}}}
    res[13] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",6}}}
    res[16] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",7}}}
    res[19] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",5}}}
    res[22] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",6}}}
    res[25] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",7}}}
    res[28] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",5}}}
    res[31] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",6}}}
    res[34] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",7}}}
    res[37] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",5}}}
    res[40] = {{"set",{"v",self_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",self_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",self_side_obj_char},{"s","gravity"},{"n",2.5}},{"set",{"v",self_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"s","air"}}}}},{"set",{"v",self_side_obj_char},{"s","collision_ground_height_offset"},{"n",185}},{"set",{"v",self_side_obj_char},{"n",8},{"n",8}},{"call",{"v",update_before_land},{}}}
    res[43] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",9}},{"call",{"v",update_before_land},{}}}
    res[45] = {{"set",{"v",self_side_obj_char},{"s","sprite_sheet"},{"s","8_jump"}},{"set",{"v",self_side_obj_char},{"s","pushbox"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_pushbox_data},{"s","burst_overdrive_RC"}},{"s","burst_to_8_jump"}}}}},{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"s","burst_to_8_jump"}}}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",6}},{"set",{"v",self_side_obj_char},{"s","anchor_pos"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_anchor_data},{"s","burst_overdrive_RC"}},{"s","burst_to_8_jump"}}}}},{"call",{"v",update_before_land},{}}}
    res[50] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",7}},{"call",{"v",update_before_land},{}}}
    res[54] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",8}},{"call",{"v",update_before_land},{}}}
    res[58] = {{"set",{"v",self_side_obj_char},{"s","f"},{"n",50}},{"set",{"v",self_side_obj_char},{"n",8},{"n",7}},{"call",{"v",update_before_land},{}}}
    res[59] = {}
    res[64] = {{"set",{"v",self_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",self_side_obj_char},{"s","move_state"},{"s","none"}},{"set",{"v",self_side_obj_char},{"s","idle_cancel"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","input_sys_state"},{"s","load"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_state_machine"},{{"v",self_side}}},{}},{"set",{"v",self_side_obj_char},{"n",8},{"n",1}}}
    res[70] = {}
    return res
end
-- burst_overdrive
    -- 需要修改的角色属性
        -- 我方
            -- sprite_sheet
            -- height
            -- hurt_state_target
            -- move_state
            -- startup_frame
            -- active_frame
            -- recovery_frame
            -- frame_adv
            -- current_animation_length
            -- strike_inv
            -- strike_inv_countdown
            -- throw_inv
            -- throw_inv_countdown
            -- projectile_inv
            -- projectile_inv_countdown
            -- velocity
            -- velocity_cache
            -- gravity
            -- friction
            -- horizontal_velocity_correction
            -- gravity_correction
            -- damage_correction
            -- overdrive_gauge
            -- game_speed
            -- game_speed_subframe
            -- game_speed_abnormal_realtime_countdown
            -- hit_hurt_blockstop_countdown
            -- pushbox
            -- hitbox_table
            -- hurtbox_table
            -- collision_ground_height_offset
            -- 8
            -- anchor_pos
        -- 对方
            -- game_speed
            -- game_speed_subframe
            -- game_speed_abnormal_realtime_countdown
function load_game_scene_anim_char_common_burst_overdrive(
    self_side_obj_char,opponent_side_obj_char,
    opponent_side_game_speed_force_0_countdown,
    overdrive_halved,
    character_uncommon_init
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_burst_overdrive"
    local obj_camera = obj_stage_game_scene_camera
    local self_side = self_side_obj_char["player_side"]
    local self_side_move_SFX_table = common_game_scene_get_SFX_move(self_side)
    local function update_move_overdrive_state()
        if opponent_side_obj_char["game_speed_force_0_countdown"] == 0 and self_side_obj_char["f"] >= 4 then
            self_side_obj_char["move_state"] = "recovery"
        end
        if self_side_obj_char["overdrive_gauge"][1] > 0 then
            self_side_obj_char["overdrive_gauge"][1] =
            self_side_obj_char["overdrive_gauge"][1] - 24
        elseif self_side_obj_char["overdrive_gauge"][1] < 0 then
            self_side_obj_char["overdrive_gauge"][1] = 0
        end
    end
    res["prop_f"] = "f"
    res["anim_length"] = 70
    for i = 0,69 do
        res[i] = {{"call",{"v",update_move_overdrive_state},{}}}
    end
    res[0] = {{"set",{"v",self_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",self_side_obj_char},{"s","move_state"},{"s","startup"}},{"set",{"v",self_side_obj_char},{"s","physics_lock"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","air_move"},{"tbl",{}}},{"set",{"idx",{"v",self_side_obj_char},{"s","air_move"}},{"s","jump"},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}}}}},{"set",{"idx",{"v",self_side_obj_char},{"s","air_move"}},{"s","air_dash"},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}}}}},{"set",{"v",self_side_obj_char},{"s","velocity_cache"},{"idx",{"v",self_side_obj_char},{"s","velocity"}}},{"set",{"v",self_side_obj_char},{"s","velocity"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",0}}}}},{"set",{"v",self_side_obj_char},{"s","friction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","gravity"},{"n",2.5}},{"set",{"idx",{"v",self_side_obj_char},{"s","overdrive_gauge"}},{"n",3},{"s","on"}},{"call",{"g","insert_VFX_game_scene_char_overdrive_brightness"},{{"v",self_side_obj_char}}},{"set",{"v",self_side_obj_char},{"s","strike_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","strike_inv_countdown"},{"n",70}},{"set",{"v",self_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","throw_inv_countdown"},{"n",70}},{"set",{"v",self_side_obj_char},{"s","projectile_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","projectile_inv_countdown"},{"n",70}},{"set",{"v",self_side_obj_char},{"s","horizontal_velocity_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","gravity_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","damage_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","recovery_frame"},{"n",0}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",self_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"n",69}}}}}},{"set",{"v",self_side_obj_char},{"s","hit_hurt_blockstop_countdown"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"s","collision_ground_height_offset"},{"n",0}},{"set",{"v",self_side_obj_char},{"n",8},{"n",0}},{"setm",{{"idx",{"v",self_side_obj_char},{"s","camera_x_shake_anim"}},{"idx",{"v",self_side_obj_char},{"s","camera_y_shake_anim"}}},{{"call",{"g","common_game_scene_overdrive_load_camera_shake_anim"},{{"n",2.0}}}}},{"set",{"v",self_side_obj_char},{"s","camera_enclosing_anim"},{"call",{"g","common_game_scene_load_camera_enclose_anim_nil"},{}}},{"call",{"g","UNI_LIB.match.simulation.commands.cmd_camera"},{{"v",self_side_obj_char},{"b",true}}},{"set",{"v",self_side_obj_char},{"s","VFX_common_front_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"s","VFX_common_back_table"},{"tbl",{}}},{"call",{"g","insert_VFX_game_scene_char_overdrive_badge"},{{"v",self_side_obj_char}}},{"call",{"g","insert_VFX_game_scene_char_overdrive_badge_partical"},{{"v",self_side_obj_char}}},{"call",{"g","insert_VFX_game_scene_char_overdrive_black_overlay"},{{"v",self_side_obj_char}}},{"call",{"g","play_obj_audio"},{{"idx",{"v",self_side_move_SFX_table},{"s","overdrive"}}}},{"call",{"v",update_move_overdrive_state},{}},{"call",{"v",character_uncommon_init},{{"v",self_side_obj_char}}}}
    res[2] = {{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",opponent_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"bin","-",{"v",opponent_side_game_speed_force_0_countdown},{"n",2}}},{"pos",{"nil"}}}}}},{"call",{"v",update_move_overdrive_state},{}}}
    res[4] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_move_overdrive_state},{}}}
    res[8] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",2}},{"call",{"v",update_move_overdrive_state},{}}}
    res[12] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_move_overdrive_state},{}}}
    res[28] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",4}},{"call",{"v",update_move_overdrive_state},{}}}
    res[30] = {{"call",{"g","insert_VFX_game_scene_char_overdrive_airflow"},{{"v",self_side_obj_char}}},{"call",{"v",update_move_overdrive_state},{}}}
    res[32] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",5}},{"call",{"v",update_move_overdrive_state},{}}}
    res[35] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",6}},{"call",{"v",update_move_overdrive_state},{}}}
    res[38] = {{"if",{"v",overdrive_halved},{{"if",{"bin",">",{"bin","/",{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",1}},{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",3}}},{"n",0.85}},{{"set",{"v",self_side_obj_char},{"s","overdrive_timer"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",2}},{"pos",{"n",0}},{"pos",{"n",0}}}}}},{"if",{"bin",">",{"bin","/",{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",1}},{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",3}}},{"n",0.60}},{{"set",{"v",self_side_obj_char},{"s","overdrive_timer"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",3}},{"pos",{"n",0}},{"pos",{"n",0}}}}}},{"if",{"bin",">",{"bin","/",{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",1}},{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",3}}},{"n",0.45}},{{"set",{"v",self_side_obj_char},{"s","overdrive_timer"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",4}},{"pos",{"n",0}},{"pos",{"n",0}}}}}},{"if",{"bin",">",{"bin","/",{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",1}},{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",3}}},{"n",0.35}},{{"set",{"v",self_side_obj_char},{"s","overdrive_timer"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",5}},{"pos",{"n",0}},{"pos",{"n",0}}}}}},{{"set",{"v",self_side_obj_char},{"s","overdrive_timer"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",6}},{"pos",{"n",0}},{"pos",{"n",0}}}}}}}}}}},{{"if",{"bin",">",{"bin","/",{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",1}},{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",3}}},{"n",0.85}},{{"set",{"v",self_side_obj_char},{"s","overdrive_timer"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",4}},{"pos",{"n",0}},{"pos",{"n",0}}}}}},{"if",{"bin",">",{"bin","/",{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",1}},{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",3}}},{"n",0.60}},{{"set",{"v",self_side_obj_char},{"s","overdrive_timer"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",6}},{"pos",{"n",0}},{"pos",{"n",0}}}}}},{"if",{"bin",">",{"bin","/",{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",1}},{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",3}}},{"n",0.45}},{{"set",{"v",self_side_obj_char},{"s","overdrive_timer"},{"tbl",{{"pos",{"n",0}},{"pos",{"n",8}},{"pos",{"n",0}},{"pos",{"n",0}}}}}},{"if",{"bin",">",{"bin","/",{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",1}},{"idx",{"idx",{"v",self_side_obj_char},{"s","health_gauge"}},{"n",3}}},{"n",0.35}},{{"set",{"v",self_side_obj_char},{"s","overdrive_timer"},{"tbl",{{"pos",{"n",1}},{"pos",{"n",0}},{"pos",{"n",0}},{"pos",{"n",0}}}}}},{{"set",{"v",self_side_obj_char},{"s","overdrive_timer"},{"tbl",{{"pos",{"n",1}},{"pos",{"n",2}},{"pos",{"n",0}},{"pos",{"n",0}}}}}}}}}}}},{"set",{"idx",{"v",self_side_obj_char},{"s","overdrive_gauge"}},{"n",3},{"s","on"}},{"call",{"g","insert_VFX_game_scene_char_overdrive_brightness"},{{"v",self_side_obj_char}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",7}},{"call",{"v",update_move_overdrive_state},{}}}
    res[41] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",5}},{"call",{"v",update_move_overdrive_state},{}}}
    res[44] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",6}},{"call",{"v",update_move_overdrive_state},{}}}
    res[47] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",7}},{"call",{"v",update_move_overdrive_state},{}}}
    res[50] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",5}},{"call",{"v",update_move_overdrive_state},{}}}
    res[53] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",6}},{"call",{"v",update_move_overdrive_state},{}}}
    res[56] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",7}},{"call",{"v",update_move_overdrive_state},{}}}
    res[60] = {{"set",{"v",self_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",self_side}}},{{"v",self_side_obj_char}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",8}},{"call",{"v",update_move_overdrive_state},{}}}
    res[65] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",9}},{"call",{"v",update_move_overdrive_state},{}}}
    res[70] = {}
    return res
end
-- RC
-- 需要修改的角色属性
    -- 我方
        -- sprite_sheet
        -- height
        -- hurt_state_target
        -- move_state
        -- startup_frame
        -- active_frame
        -- recovery_frame
        -- frame_adv
        -- current_animation_length
        -- strike_inv
        -- strike_inv_countdown
        -- throw_inv
        -- throw_inv_countdown
        -- projectile_inv
        -- projectile_inv_countdown
        -- velocity
        -- velocity_cache
        -- gravity
        -- friction
        -- horizontal_velocity_correction
        -- gravity_correction
        -- damage_correction
        -- overdrive_gauge
        -- game_speed
        -- game_speed_subframe
        -- game_speed_abnormal_realtime_countdown
        -- hit_hurt_blockstop_countdown
        -- pushbox
        -- hitbox_table
        -- hurtbox_table
        -- collision_ground_height_offset
        -- 8
        -- anchor_pos
    -- 对方
        -- game_speed
        -- game_speed_subframe
        -- game_speed_abnormal_realtime_countdown
function load_game_scene_anim_char_common_burst_RC_red(
    self_side_obj_char,opponent_side_obj_char,
    character_uncommon_update
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_burst_RC_red"
    local self_side = self_side_obj_char["player_side"]
    local self_side_height = self_side_obj_char["height"]
    local self_side_pushbox_data = common_game_scene_get_pushbox(self_side)
    local self_side_hurtbox_data = common_game_scene_get_hurtbox(self_side)
    local self_side_anchor_data = common_game_scene_get_anchor(self_side)
    local self_side_move_SFX_table = common_game_scene_get_SFX_move(self_side)
    local function update_heat_gauge_0_9f()
        local f = self_side_obj_char["f"]
        local heat_gauge_decrease = (79.5 - f)/10
        self_side_obj_char["heat_gauge"][1] = self_side_obj_char["heat_gauge"][1] - heat_gauge_decrease
    end
    local function update_heat_gauge_10_25f()
        local f = self_side_obj_char["f"]
        local heat_gauge_decrease = 3.02734375 - (f - 10)*0.1953125
        self_side_obj_char["heat_gauge"][1] = self_side_obj_char["heat_gauge"][1] - heat_gauge_decrease
    end
    local function update_state()
        -- move_state
        if opponent_side_obj_char["game_speed_force_0_countdown"] == 0 and self_side_obj_char["f"] >= 26 then
            self_side_obj_char["move_state"] = "recovery"
        end
        if self_side_height ~= self_side_obj_char["height"] then
            return
        end
        -- height
        if self_side_height ~= "air" and not collision_test_char_on_ground(self_side_obj_char) then
            self_side_obj_char["height"] = "air"
            self_side_obj_char["sprite_sheet"] = "burst_overdrive_RC_air"
            self_side_obj_char["pushbox"] = common_table_deepcopy(self_side_pushbox_data["burst_overdrive_RC"]["air"])
            self_side_obj_char["anchor_pos"] = common_table_deepcopy(self_side_anchor_data["burst_overdrive_RC"]["air"])
            self_side_obj_char["collision_ground_height_offset"] = 185
        elseif self_side_height == "air" and collision_test_char_on_ground(self_side_obj_char) then
            self_side_obj_char["y"] = 0
            self_side_obj_char["height"] = "stand"
            self_side_obj_char["sprite_sheet"] = "burst_RC_ground"
            self_side_obj_char["pushbox"] = common_table_deepcopy(self_side_pushbox_data["burst_overdrive_RC"]["stand"])
            self_side_obj_char["anchor_pos"] = common_table_deepcopy(self_side_anchor_data["burst_overdrive_RC"]["stand"])
            self_side_obj_char["collision_ground_height_offset"] = 0
        end
        character_uncommon_update(self_side_obj_char)
    end
    res["prop_f"] = "f"
    res["anim_length"] = 45
    for i = 26,44 do
        res[i] = {{"call",{"v",update_state},{}}}
    end
    for i = 5,9 do
        res[i] = {{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    end
    for i = 10,25 do
        res[i] = {{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_10_25f},{}}}
    end
    for i = 0,4 do
        res[i] = {{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    end
    res[0] = {{"set",{"v",self_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",self_side_obj_char},{"s","move_state"},{"s","startup"}},{"set",{"v",self_side_obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"v",self_side_obj_char},{"s","physics_lock"},{"b",false}},{"set",{"v",self_side_obj_char},{"s","air_move"},{"tbl",{}}},{"set",{"idx",{"v",self_side_obj_char},{"s","air_move"}},{"s","jump"},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}}}}},{"set",{"idx",{"v",self_side_obj_char},{"s","air_move"}},{"s","air_dash"},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}}}}},{"set",{"v",self_side_obj_char},{"s","friction"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","gravity"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","strike_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","strike_inv_countdown"},{"idx",{"v",res},{"s","anim_length"}}},{"set",{"v",self_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","throw_inv_countdown"},{"idx",{"v",res},{"s","anim_length"}}},{"set",{"v",self_side_obj_char},{"s","projectile_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","projectile_inv_countdown"},{"idx",{"v",res},{"s","anim_length"}}},{"set",{"v",self_side_obj_char},{"s","horizontal_velocity_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","gravity_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","damage_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",self_side}}},{{"v",self_side_obj_char}}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",self_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"n",44}}}}}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",opponent_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"n",44}},{"pos",{"nil"}}}}}},{"set",{"v",self_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",0}},{"set",{"v",self_side_obj_char},{"s","VFX_hit_front_table"},{"tbl",{}}},{"set",{"v",opponent_side_obj_char},{"s","VFX_hit_front_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"s","VFX_hit_back_table"},{"tbl",{}}},{"set",{"v",opponent_side_obj_char},{"s","VFX_hit_back_table"},{"tbl",{}}},{"call",{"g","insert_VFX_game_scene_char_RC_badge"},{{"v",self_side_obj_char},{"g","image_sprite_sheet_VFX_game_scene_RC_red_badge"},{"n",1},{"tbl",{{"pos",{"n",1.00}},{"pos",{"n",1.00}},{"pos",{"n",1.00}}}}}},{"call",{"g","insert_VFX_game_scene_char_RC_partical"},{{"v",self_side_obj_char},{"tbl",{{"pos",{"n",1.00}},{"pos",{"n",0.28}},{"pos",{"n",0.22}}}}}},{"call",{"g","insert_VFX_game_scene_char_RC_black_overlay"},{{"v",self_side_obj_char}}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    res[3] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    res[7] = {{"set",{"v",self_side_obj_char},{"s","idle_cancel"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","input_sys_state"},{"s","load"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_state_machine"},{{"v",self_side}}},{}},{"set",{"v",self_side_obj_char},{"n",8},{"n",2}},{"call",{"g","play_obj_audio"},{{"idx",{"v",self_side_move_SFX_table},{"s","red_RC_whiff"}}}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    res[13] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_10_25f},{}}}
    res[24] = {{"set",{"v",self_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_10_25f},{}}}
    res[26] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",4}},{"call",{"g","insert_projectile_game_scene_char_common_RC_shockwave_red"},{{"v",self_side_obj_char},{"v",opponent_side_obj_char}}},{"call",{"v",update_state},{}}}
    res[27] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",5}},{"call",{"g","insert_VFX_game_scene_char_RC_blast"},{{"v",self_side_obj_char},{"n",1},{"n",1},{"tbl",{{"pos",{"n",1.00}},{"pos",{"n",0.28}},{"pos",{"n",0.22}}}}}},{"call",{"g","insert_VFX_game_scene_char_RC_badge"},{{"v",self_side_obj_char},{"g","image_sprite_sheet_VFX_game_scene_RC_red_badge"},{"n",1.75},{"tbl",{{"pos",{"n",1.00}},{"pos",{"n",0.28}},{"pos",{"n",0.22}}}}}},{"call",{"v",update_state},{}}}
    res[31] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",6}},{"call",{"v",update_state},{}}}
    res[35] = {{"set",{"v",self_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",self_side}}},{{"v",self_side_obj_char}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",7}},{"call",{"v",update_state},{}}}
    res[39] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",8}},{"call",{"v",update_state},{}}}
    res[42] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",9}},{"call",{"v",update_state},{}}}
    res[45] = {}
    return res
end
function load_game_scene_anim_char_common_burst_RC_blue(
    self_side_obj_char,opponent_side_obj_char,
    character_uncommon_update
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_burst_RC_blue"
    local obj_camera = obj_stage_game_scene_camera
    local self_side = self_side_obj_char["player_side"]
    local self_side_height = self_side_obj_char["height"]
    local self_side_pushbox_data = common_game_scene_get_pushbox(self_side)
    local self_side_hurtbox_data = common_game_scene_get_hurtbox(self_side)
    local self_side_anchor_data = common_game_scene_get_anchor(self_side)
    local self_side_move_SFX_table = common_game_scene_get_SFX_move(self_side)
    local function update_heat_gauge_0_9f()
        local f = self_side_obj_char["f"]
        local heat_gauge_decrease = (79.5 - f)/10
        self_side_obj_char["heat_gauge"][1] = self_side_obj_char["heat_gauge"][1] - heat_gauge_decrease
    end
    local function update_heat_gauge_10_25f()
        local f = self_side_obj_char["f"]
        local heat_gauge_decrease = 3.02734375 - (f - 10)*0.1953125
        self_side_obj_char["heat_gauge"][1] = self_side_obj_char["heat_gauge"][1] - heat_gauge_decrease
    end
    local function update_state()
        -- move_state
        if opponent_side_obj_char["game_speed_force_0_countdown"] == 0 and self_side_obj_char["f"] >= 26 then
            self_side_obj_char["move_state"] = "recovery"
        end
        if self_side_height ~= self_side_obj_char["height"] then
            return
        end
        -- height
        if self_side_height ~= "air" and not collision_test_char_on_ground(self_side_obj_char) then
            self_side_obj_char["height"] = "air"
            self_side_obj_char["sprite_sheet"] = "burst_overdrive_RC_air"
            self_side_obj_char["pushbox"] = common_table_deepcopy(self_side_pushbox_data["burst_overdrive_RC"]["air"])
            self_side_obj_char["anchor_pos"] = common_table_deepcopy(self_side_anchor_data["burst_overdrive_RC"]["air"])
            self_side_obj_char["collision_ground_height_offset"] = 185
        elseif self_side_height == "air" and collision_test_char_on_ground(self_side_obj_char) then
            self_side_obj_char["y"] = 0
            self_side_obj_char["height"] = "stand"
            self_side_obj_char["sprite_sheet"] = "burst_RC_ground"
            self_side_obj_char["pushbox"] = common_table_deepcopy(self_side_pushbox_data["burst_overdrive_RC"]["stand"])
            self_side_obj_char["anchor_pos"] = common_table_deepcopy(self_side_anchor_data["burst_overdrive_RC"]["stand"])
            self_side_obj_char["collision_ground_height_offset"] = 0
        end
        character_uncommon_update(self_side_obj_char)
    end
    res["prop_f"] = "f"
    res["anim_length"] = 45
    for i = 26,44 do
        res[i] = {{"call",{"v",update_state},{}}}
    end
    for i = 5,9 do
        res[i] = {{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    end
    for i = 10,25 do
        res[i] = {{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_10_25f},{}}}
    end
    for i = 0,4 do
        res[i] = {{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"idx",{"v",self_side_obj_char},{"s","height"}}}}}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    end
    res[0] = {{"set",{"v",self_side_obj_char},{"s","hurt_state_target"},{"s","counter"}},{"set",{"v",self_side_obj_char},{"s","move_state"},{"s","startup"}},{"set",{"v",self_side_obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"v",self_side_obj_char},{"s","physics_lock"},{"b",false}},{"set",{"v",self_side_obj_char},{"s","air_move"},{"tbl",{}}},{"set",{"idx",{"v",self_side_obj_char},{"s","air_move"}},{"s","jump"},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}}}}},{"set",{"idx",{"v",self_side_obj_char},{"s","air_move"}},{"s","air_dash"},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}}}}},{"set",{"v",self_side_obj_char},{"s","friction"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","gravity"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",self_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","throw_inv_countdown"},{"n",5}},{"set",{"v",self_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",self_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","horizontal_velocity_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","gravity_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","damage_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",self_side}}},{{"v",self_side_obj_char}}},{"set",{"v",self_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"idx",{"v",self_side_obj_char},{"s","height"}}}}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",0}},{"setm",{{"idx",{"v",self_side_obj_char},{"s","camera_x_shake_anim"}},{"idx",{"v",self_side_obj_char},{"s","camera_y_shake_anim"}}},{{"call",{"g","common_game_scene_overdrive_load_camera_shake_anim"},{{"n",0.0}}}}},{"set",{"v",self_side_obj_char},{"s","camera_enclosing_anim"},{"call",{"g","common_game_scene_load_camera_enclose_anim_nil"},{}}},{"call",{"g","UNI_LIB.match.simulation.commands.cmd_camera"},{{"v",self_side_obj_char},{"b",true}}},{"set",{"v",self_side_obj_char},{"s","VFX_hit_front_table"},{"tbl",{}}},{"set",{"v",opponent_side_obj_char},{"s","VFX_hit_front_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"s","VFX_hit_back_table"},{"tbl",{}}},{"set",{"v",opponent_side_obj_char},{"s","VFX_hit_back_table"},{"tbl",{}}},{"call",{"g","insert_VFX_game_scene_char_RC_badge"},{{"v",self_side_obj_char},{"g","image_sprite_sheet_VFX_game_scene_RC_blue_badge"},{"n",1},{"tbl",{{"pos",{"n",1.00}},{"pos",{"n",1.00}},{"pos",{"n",1.00}}}}}},{"call",{"g","insert_VFX_game_scene_char_RC_partical"},{{"v",self_side_obj_char},{"tbl",{{"pos",{"n",0.35}},{"pos",{"n",0.65}},{"pos",{"n",1.00}}}}}},{"call",{"g","insert_VFX_game_scene_char_RC_black_overlay"},{{"v",self_side_obj_char}}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    res[3] = {{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"idx",{"v",self_side_obj_char},{"s","height"}}}}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    res[5] = {{"set",{"v",self_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",self_side_obj_char},{"s","strike_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","strike_inv_countdown"},{"n",40}},{"set",{"v",self_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","throw_inv_countdown"},{"n",40}},{"set",{"v",self_side_obj_char},{"s","projectile_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","projectile_inv_countdown"},{"n",40}},{"set",{"v",self_side_obj_char},{"s","input_sys_state"},{"s","load"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_state_machine"},{{"v",self_side}}},{}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",self_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"n",39}}}}}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",opponent_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"n",39}},{"pos",{"nil"}}}}}},{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"tbl",{}}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    res[7] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",2}},{"call",{"g","play_obj_audio"},{{"idx",{"v",self_side_move_SFX_table},{"s","blue_RC"}}}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    res[9] = {{"set",{"v",self_side_obj_char},{"s","idle_cancel"},{"b",true}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    res[13] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_10_25f},{}}}
    res[25] = {{"set",{"v",self_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_10_25f},{}}}
    res[26] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",4}},{"call",{"g","insert_projectile_game_scene_char_common_RC_shockwave_blue"},{{"v",self_side_obj_char},{"v",opponent_side_obj_char}}},{"call",{"v",update_state},{}}}
    res[27] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",5}},{"call",{"g","insert_VFX_game_scene_char_RC_blast"},{{"v",self_side_obj_char},{"n",1},{"n",1},{"tbl",{{"pos",{"n",0.35}},{"pos",{"n",0.65}},{"pos",{"n",1.00}}}}}},{"call",{"g","insert_VFX_game_scene_char_RC_badge"},{{"v",self_side_obj_char},{"g","image_sprite_sheet_VFX_game_scene_RC_blue_badge"},{"n",1.75},{"tbl",{{"pos",{"n",0.64}},{"pos",{"n",0.81}},{"pos",{"n",1.00}}}}}},{"call",{"v",update_state},{}}}
    res[31] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",6}},{"call",{"v",update_state},{}}}
    res[35] = {{"set",{"v",self_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",self_side}}},{{"v",self_side_obj_char}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",7}},{"call",{"v",update_state},{}}}
    res[39] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",8}},{"call",{"v",update_state},{}}}
    res[42] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",9}},{"call",{"v",update_state},{}}}
    res[45] = {}
    return res
end
function load_game_scene_anim_char_common_burst_RC_purple(
    self_side_obj_char,opponent_side_obj_char,
    character_uncommon_update
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_burst_RC_purple"
    local obj_camera = obj_stage_game_scene_camera
    local self_side = self_side_obj_char["player_side"]
    local self_side_height = self_side_obj_char["height"]
    local self_side_pushbox_data = common_game_scene_get_pushbox(self_side)
    local self_side_hurtbox_data = common_game_scene_get_hurtbox(self_side)
    local self_side_anchor_data = common_game_scene_get_anchor(self_side)
    local self_side_move_SFX_table = common_game_scene_get_SFX_move(self_side)
    local function update_heat_gauge_0_9f()
        local f = self_side_obj_char["f"]
        local heat_gauge_decrease = (79.5 - f)/10
        self_side_obj_char["heat_gauge"][1] = self_side_obj_char["heat_gauge"][1] - heat_gauge_decrease
    end
    local function update_heat_gauge_10_25f()
        local f = self_side_obj_char["f"]
        local heat_gauge_decrease = 3.02734375 - (f - 10)*0.1953125
        self_side_obj_char["heat_gauge"][1] = self_side_obj_char["heat_gauge"][1] - heat_gauge_decrease
    end
    local function update_state()
        -- move_state
        if opponent_side_obj_char["game_speed_force_0_countdown"] == 0 and self_side_obj_char["f"] >= 26 then
            self_side_obj_char["move_state"] = "recovery"
        end
        if self_side_height ~= self_side_obj_char["height"] then
            return
        end
        -- height
        if self_side_height ~= "air" and not collision_test_char_on_ground(self_side_obj_char) then
            self_side_obj_char["height"] = "air"
            self_side_obj_char["sprite_sheet"] = "burst_overdrive_RC_air"
            self_side_obj_char["pushbox"] = common_table_deepcopy(self_side_pushbox_data["burst_overdrive_RC"]["air"])
            self_side_obj_char["anchor_pos"] = common_table_deepcopy(self_side_anchor_data["burst_overdrive_RC"]["air"])
            self_side_obj_char["collision_ground_height_offset"] = 185
        elseif self_side_height == "air" and collision_test_char_on_ground(self_side_obj_char) then
            self_side_obj_char["y"] = 0
            self_side_obj_char["height"] = "stand"
            self_side_obj_char["sprite_sheet"] = "burst_RC_ground"
            self_side_obj_char["pushbox"] = common_table_deepcopy(self_side_pushbox_data["burst_overdrive_RC"]["stand"])
            self_side_obj_char["anchor_pos"] = common_table_deepcopy(self_side_anchor_data["burst_overdrive_RC"]["stand"])
            self_side_obj_char["collision_ground_height_offset"] = 0
        end
        character_uncommon_update(self_side_obj_char)
    end
    res["prop_f"] = "f"
    res["anim_length"] = 45
    for i = 26,44 do
        res[i] = {{"call",{"v",update_state},{}}}
    end
    for i = 5,9 do
        res[i] = {{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    end
    for i = 10,25 do
        res[i] = {{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_10_25f},{}}}
    end
    for i = 0,4 do
        res[i] = {{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"idx",{"v",self_side_obj_char},{"s","height"}}}}}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    end
    res[0] = {{"set",{"v",self_side_obj_char},{"s","hurt_state_target"},{"s","unblock"}},{"set",{"v",self_side_obj_char},{"s","move_state"},{"s","startup"}},{"set",{"v",self_side_obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"v",self_side_obj_char},{"s","physics_lock"},{"b",false}},{"set",{"v",self_side_obj_char},{"s","air_move"},{"tbl",{}}},{"set",{"idx",{"v",self_side_obj_char},{"s","air_move"}},{"s","jump"},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}}}}},{"set",{"idx",{"v",self_side_obj_char},{"s","air_move"}},{"s","air_dash"},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}}}}},{"set",{"v",self_side_obj_char},{"s","friction"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","gravity"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","strike_inv"},{"b",false}},{"set",{"v",self_side_obj_char},{"s","strike_inv_countdown"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","throw_inv_countdown"},{"n",5}},{"set",{"v",self_side_obj_char},{"s","projectile_inv"},{"b",false}},{"set",{"v",self_side_obj_char},{"s","projectile_inv_countdown"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","horizontal_velocity_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","gravity_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","damage_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",self_side}}},{{"v",self_side_obj_char}}},{"set",{"v",self_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",0}},{"setm",{{"idx",{"v",self_side_obj_char},{"s","camera_x_shake_anim"}},{"idx",{"v",self_side_obj_char},{"s","camera_y_shake_anim"}}},{{"call",{"g","common_game_scene_overdrive_load_camera_shake_anim"},{{"n",0.0}}}}},{"set",{"v",self_side_obj_char},{"s","camera_enclosing_anim"},{"call",{"g","common_game_scene_load_camera_enclose_anim_nil"},{}}},{"call",{"g","UNI_LIB.match.simulation.commands.cmd_camera"},{{"v",self_side_obj_char},{"b",true}}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    res[3] = {{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"idx",{"v",self_side_obj_char},{"s","height"}}}}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    res[5] = {{"set",{"v",self_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",self_side_obj_char},{"s","strike_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","strike_inv_countdown"},{"n",40}},{"set",{"v",self_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","throw_inv_countdown"},{"n",40}},{"set",{"v",self_side_obj_char},{"s","projectile_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","projectile_inv_countdown"},{"n",40}},{"set",{"v",self_side_obj_char},{"s","input_sys_state"},{"s","load"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_state_machine"},{{"v",self_side}}},{}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",self_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"n",39}}}}}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",opponent_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"n",39}},{"pos",{"nil"}}}}}},{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"tbl",{}}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    res[7] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",2}},{"set",{"v",self_side_obj_char},{"s","VFX_hit_front_table"},{"tbl",{}}},{"set",{"v",opponent_side_obj_char},{"s","VFX_hit_front_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"s","VFX_hit_back_table"},{"tbl",{}}},{"set",{"v",opponent_side_obj_char},{"s","VFX_hit_back_table"},{"tbl",{}}},{"call",{"g","insert_VFX_game_scene_char_RC_badge"},{{"v",self_side_obj_char},{"g","image_sprite_sheet_VFX_game_scene_RC_purple_badge"},{"n",1},{"tbl",{{"pos",{"n",1.00}},{"pos",{"n",1.00}},{"pos",{"n",1.00}}}}}},{"call",{"g","insert_VFX_game_scene_char_RC_partical"},{{"v",self_side_obj_char},{"tbl",{{"pos",{"n",0.78}},{"pos",{"n",0.40}},{"pos",{"n",1.00}}}}}},{"call",{"g","insert_VFX_game_scene_char_RC_black_overlay"},{{"v",self_side_obj_char}}},{"call",{"g","play_obj_audio"},{{"idx",{"v",self_side_move_SFX_table},{"s","purple_RC"}}}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    res[10] = {{"set",{"v",self_side_obj_char},{"s","idle_cancel"},{"b",true}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_10_25f},{}}}
    res[13] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_10_25f},{}}}
    res[24] = {{"set",{"v",self_side_obj_char},{"s","idle_cancel"},{"b",false}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_10_25f},{}}}
    res[26] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",4}},{"call",{"g","insert_projectile_game_scene_char_common_RC_shockwave_purple"},{{"v",self_side_obj_char},{"v",opponent_side_obj_char}}},{"call",{"v",update_state},{}}}
    res[27] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",5}},{"call",{"g","insert_VFX_game_scene_char_RC_blast"},{{"v",self_side_obj_char},{"n",1},{"n",1},{"tbl",{{"pos",{"n",0.78}},{"pos",{"n",0.40}},{"pos",{"n",1.00}}}}}},{"call",{"g","insert_VFX_game_scene_char_RC_badge"},{{"v",self_side_obj_char},{"g","image_sprite_sheet_VFX_game_scene_RC_purple_badge"},{"n",1.75},{"tbl",{{"pos",{"n",0.88}},{"pos",{"n",0.67}},{"pos",{"n",1.00}}}}}},{"call",{"v",update_state},{}}}
    res[31] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",6}},{"call",{"v",update_state},{}}}
    res[35] = {{"set",{"v",self_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",self_side}}},{{"v",self_side_obj_char}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",7}},{"call",{"v",update_state},{}}}
    res[39] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",8}},{"call",{"v",update_state},{}}}
    res[42] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",9}},{"call",{"v",update_state},{}}}
    res[45] = {}
    return res
end
function load_game_scene_anim_char_common_burst_RC_yellow(
    self_side_obj_char,opponent_side_obj_char,
    character_uncommon_update
)
    local res = {}
    res["anim_HASH_ID"] = "load_game_scene_anim_char_common_burst_RC_yellow"
    local self_side = self_side_obj_char["player_side"]
    local self_side_height = self_side_obj_char["height"]
    local self_side_pushbox_data = common_game_scene_get_pushbox(self_side)
    local self_side_hurtbox_data = common_game_scene_get_hurtbox(self_side)
    local self_side_anchor_data = common_game_scene_get_anchor(self_side)
    local self_side_move_SFX_table = common_game_scene_get_SFX_move(self_side)
    local function update_heat_gauge_0_9f()
        local f = self_side_obj_char["f"]
        local heat_gauge_decrease = (79.5 - f)/10
        self_side_obj_char["heat_gauge"][1] = self_side_obj_char["heat_gauge"][1] - heat_gauge_decrease
    end
    local function update_heat_gauge_10_25f()
        local f = self_side_obj_char["f"]
        local heat_gauge_decrease = 3.02734375 - (f - 10)*0.1953125
        self_side_obj_char["heat_gauge"][1] = self_side_obj_char["heat_gauge"][1] - heat_gauge_decrease
    end
    local function update_state()
        -- move_state
        if opponent_side_obj_char["game_speed_force_0_countdown"] == 0 and self_side_obj_char["f"] >= 26 then
            self_side_obj_char["move_state"] = "recovery"
        end
        if self_side_height ~= self_side_obj_char["height"] then
            return
        end
        -- height
        if self_side_height ~= "air" and not collision_test_char_on_ground(self_side_obj_char) then
            self_side_obj_char["height"] = "air"
            self_side_obj_char["sprite_sheet"] = "burst_overdrive_RC_air"
            self_side_obj_char["pushbox"] = common_table_deepcopy(self_side_pushbox_data["burst_overdrive_RC"]["air"])
            self_side_obj_char["anchor_pos"] = common_table_deepcopy(self_side_anchor_data["burst_overdrive_RC"]["air"])
            self_side_obj_char["collision_ground_height_offset"] = 185
        elseif self_side_height == "air" and collision_test_char_on_ground(self_side_obj_char) then
            self_side_obj_char["y"] = 0
            self_side_obj_char["height"] = "stand"
            self_side_obj_char["sprite_sheet"] = "burst_RC_ground"
            self_side_obj_char["pushbox"] = common_table_deepcopy(self_side_pushbox_data["burst_overdrive_RC"]["stand"])
            self_side_obj_char["anchor_pos"] = common_table_deepcopy(self_side_anchor_data["burst_overdrive_RC"]["stand"])
            self_side_obj_char["collision_ground_height_offset"] = 0
        end
        character_uncommon_update(self_side_obj_char)
    end
    res["prop_f"] = "f"
    res["anim_length"] = 75
    for i = 26,75 do
        res[i] = {{"call",{"v",update_state},{}}}
    end
    for i = 5,9 do
        res[i] = {{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    end
    for i = 10,25 do
        res[i] = {{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_10_25f},{}}}
    end
    for i = 0,4 do
        res[i] = {{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    end
    res[0] = {{"set",{"v",self_side_obj_char},{"s","hurt_state_target"},{"s","idle"}},{"set",{"v",self_side_obj_char},{"s","move_state"},{"s","startup"}},{"set",{"v",self_side_obj_char},{"s","idle_cancel"},{"b",false}},{"set",{"v",self_side_obj_char},{"s","physics_lock"},{"b",false}},{"set",{"v",self_side_obj_char},{"s","air_move"},{"tbl",{}}},{"set",{"idx",{"v",self_side_obj_char},{"s","air_move"}},{"s","jump"},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}}}}},{"set",{"idx",{"v",self_side_obj_char},{"s","air_move"}},{"s","air_dash"},{"tbl",{{"pos",{"n",1}},{"pos",{"n",1}}}}},{"set",{"v",self_side_obj_char},{"s","friction"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","gravity"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","strike_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","strike_inv_countdown"},{"n",42}},{"set",{"v",self_side_obj_char},{"s","throw_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","throw_inv_countdown"},{"n",42}},{"set",{"v",self_side_obj_char},{"s","projectile_inv"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","projectile_inv_countdown"},{"n",42}},{"set",{"v",self_side_obj_char},{"s","horizontal_velocity_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","gravity_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","damage_correction"},{"n",1}},{"set",{"v",self_side_obj_char},{"s","startup_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","active_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","recovery_frame"},{"n",0}},{"set",{"v",self_side_obj_char},{"s","input_sys_state"},{"s","none"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",self_side}}},{{"v",self_side_obj_char}}},{"set",{"v",self_side_obj_char},{"s","pushbox_opponent_collision_active"},{"b",true}},{"set",{"v",self_side_obj_char},{"s","hitbox_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",0}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    res[3] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",1}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    res[7] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",2}},{"set",{"v",self_side_obj_char},{"s","VFX_hit_front_table"},{"tbl",{}}},{"set",{"v",opponent_side_obj_char},{"s","VFX_hit_front_table"},{"tbl",{}}},{"set",{"v",self_side_obj_char},{"s","VFX_hit_back_table"},{"tbl",{}}},{"set",{"v",opponent_side_obj_char},{"s","VFX_hit_back_table"},{"tbl",{}}},{"call",{"g","insert_VFX_game_scene_char_RC_badge"},{{"v",self_side_obj_char},{"g","image_sprite_sheet_VFX_game_scene_RC_yellow_badge"},{"n",1},{"tbl",{{"pos",{"n",1.00}},{"pos",{"n",1.00}},{"pos",{"n",1.00}}}}}},{"call",{"g","insert_VFX_game_scene_char_RC_partical"},{{"v",self_side_obj_char},{"tbl",{{"pos",{"n",1.00}},{"pos",{"n",0.88}},{"pos",{"n",0.30}}}}}},{"call",{"g","insert_VFX_game_scene_char_RC_black_overlay"},{{"v",self_side_obj_char}}},{"call",{"g","play_obj_audio"},{{"idx",{"v",self_side_move_SFX_table},{"s","yellow_RC_whiff"}}}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_0_9f},{}}}
    res[13] = {{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",self_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"n",28}}}}}},{"call",{"g","common_game_scene_game_speed_load_application"},{{"v",opponent_side_obj_char},{"tbl",{{"pos",{"n",1}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"nil"}},{"pos",{"n",28}},{"pos",{"nil"}}}}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",3}},{"call",{"v",update_state},{}},{"call",{"v",update_heat_gauge_10_25f},{}}}
    res[26] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",4}},{"call",{"g","insert_projectile_game_scene_char_common_RC_shockwave_yellow"},{{"v",self_side_obj_char},{"v",opponent_side_obj_char}}},{"call",{"v",update_state},{}}}
    res[27] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",5}},{"call",{"g","insert_VFX_game_scene_char_RC_blast"},{{"v",self_side_obj_char},{"n",1},{"n",1},{"tbl",{{"pos",{"n",1.00}},{"pos",{"n",0.88}},{"pos",{"n",0.30}}}}}},{"call",{"g","insert_VFX_game_scene_char_RC_badge"},{{"v",self_side_obj_char},{"g","image_sprite_sheet_VFX_game_scene_RC_yellow_badge"},{"n",1.75},{"tbl",{{"pos",{"n",1.00}},{"pos",{"n",0.93}},{"pos",{"n",0.62}}}}}},{"call",{"v",update_state},{}}}
    res[31] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",6}},{"call",{"v",update_state},{}}}
    res[35] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",7}},{"call",{"v",update_state},{}}}
    res[39] = {{"set",{"v",self_side_obj_char},{"n",8},{"n",5}},{"call",{"v",update_state},{}}}
    res[42] = {{"set",{"v",self_side_obj_char},{"s","hurt_state_target"},{"s","counter"}},{"set",{"v",self_side_obj_char},{"s","move_state"},{"s","recovery"}},{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"idx",{"v",self_side_obj_char},{"s","height"}}}}}},{"call",{"v",update_state},{}}}
    res[43] = {{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"idx",{"v",self_side_obj_char},{"s","height"}}}}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",6}},{"call",{"v",update_state},{}}}
    res[47] = {{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"idx",{"v",self_side_obj_char},{"s","height"}}}}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",7}},{"call",{"v",update_state},{}}}
    res[51] = {{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"idx",{"v",self_side_obj_char},{"s","height"}}}}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",5}},{"call",{"v",update_state},{}}}
    res[55] = {{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"idx",{"v",self_side_obj_char},{"s","height"}}}}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",6}},{"call",{"v",update_state},{}}}
    res[59] = {{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"idx",{"v",self_side_obj_char},{"s","height"}}}}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",7}},{"call",{"v",update_state},{}}}
    res[63] = {{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"idx",{"v",self_side_obj_char},{"s","height"}}}}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",5}},{"call",{"v",update_state},{}}}
    res[65] = {{"set",{"v",self_side_obj_char},{"s","input_sys_state"},{"s","save"}},{"call",{"call",{"g","common_game_scene_get_input_sys_cache_init"},{{"v",self_side}}},{{"v",self_side_obj_char}}},{"call",{"v",update_state},{}}}
    res[67] = {{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"idx",{"v",self_side_obj_char},{"s","height"}}}}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",6}},{"call",{"v",update_state},{}}}
    res[69] = {{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"idx",{"v",self_side_obj_char},{"s","height"}}}}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",8}},{"call",{"v",update_state},{}}}
    res[72] = {{"set",{"v",self_side_obj_char},{"s","hurtbox_table"},{"call",{"g","common_table_deepcopy"},{{"idx",{"idx",{"v",self_side_hurtbox_data},{"s","burst_overdrive_RC"}},{"idx",{"v",self_side_obj_char},{"s","height"}}}}}},{"set",{"v",self_side_obj_char},{"n",8},{"n",9}},{"call",{"v",update_state},{}}}
    res[75] = {}
    return res
end