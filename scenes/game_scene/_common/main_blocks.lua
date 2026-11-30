-- training
function update_game_scene_training_before_ease_in()
    SCENE_TIMER = SCENE_TIMER + 1
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    -- 状态出口
    if SCENE_TIMER >= 5 then
        SCENE_TIMER = 0
        init_point_linear_anim_with(
            obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_solid_ease_out_opacity_1_0
        )
        if not TRAINING_MODE_CONFIG["announcer"] then
            current_update_block = update_game_scene_training_black_solid_ease_in
            common_game_scene_HUD_toggle_dynamic(1)
        else
            current_update_block = update_game_scene_training_annoucer_ease_in
            common_game_scene_HUD_toggle_ease_in(1)
            play_obj_audio(audio_SFX_game_scene_common["annoucer_ease_in"])
        end
    end
end
function update_game_scene_training_black_solid_ease_in()
    SCENE_TIMER = SCENE_TIMER + 1
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    update_game_scene_char()
    point_linear_animator(
        obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_solid_ease_out_opacity_1_0
    )
    -- 状态出口
    if SCENE_TIMER >= 5
    and get_point_linear_anim_end_state(
        obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_solid_ease_out_opacity_1_0
    )
    then
        SCENE_TIMER = 0
        current_update_block = update_game_scene_training_main
        obj_char_game_scene_char_LP["state"] = "5_stand_idle"
        obj_char_game_scene_char_RP["state"] = "5_stand_idle"
    end
end
function update_game_scene_training_annoucer_ease_in()
    SCENE_TIMER = SCENE_TIMER + 1
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    update_game_scene_char()
    if SCENE_TIMER <= 5 then
        point_linear_animator(
            obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_solid_ease_out_opacity_1_0
        )
        state_machine_UI_game_scene_HUD_ACT_common(obj_annoucer_game_scene_act_common,105)
    elseif SCENE_TIMER <= 30 then
        state_machine_UI_game_scene_HUD_ACT_common(obj_annoucer_game_scene_act_common,105)
    elseif SCENE_TIMER < 105 then
        state_machine_UI_game_scene_HUD_ACT_common(obj_annoucer_game_scene_act_common,105)
        state_machine_UI_game_scene_HUD_ACT_common(obj_annoucer_game_scene_act_num,75)
    elseif SCENE_TIMER == 105 then
        obj_annoucer_game_scene_act_common[4] = 0
        obj_annoucer_game_scene_act_num[4] = 0
        obj_HUD_game_scene_timer[4] = 0
        init_point_linear_anim_with(
            obj_HUD_game_scene_timer,anim_UI_point_linear_game_scene_timer_ease_in_opacity_0_1
        )
    elseif SCENE_TIMER <= 115 then
        -- do_nothing
    elseif SCENE_TIMER < 135 then
        state_machine_UI_game_scene_HUD_ACT_common(obj_HUD_game_scene_ease_in,50)
        point_linear_animator(
            obj_HUD_game_scene_timer,anim_UI_point_linear_game_scene_timer_ease_in_opacity_0_1
        )
    elseif SCENE_TIMER == 160 then
        -- input_sys_save
        obj_char_game_scene_char_LP["input_sys_state"] = "save" -- none_save_load
        init_input_sys_cache_LP(obj_char_game_scene_char_LP)
        obj_char_game_scene_char_RP["input_sys_state"] = "save" -- none_save_load
        init_input_sys_cache_RP(obj_char_game_scene_char_RP)
        obj_char_game_scene_char_LP["input_sys_state_negative_edge"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_negative_edge_init("L")(obj_char_game_scene_char_LP)
        obj_char_game_scene_char_RP["input_sys_state_negative_edge"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_negative_edge_init("R")(obj_char_game_scene_char_RP)
        state_machine_char_game_scene_char_LP_input_sys_cache()
        state_machine_char_game_scene_char_RP_input_sys_cache()
        state_machine_char_game_scene_char_LP_input_sys_cache_negative_edge()
        state_machine_char_game_scene_char_RP_input_sys_cache_negative_edge()
    elseif SCENE_TIMER < 165 then
        state_machine_UI_game_scene_HUD_ACT_common(obj_HUD_game_scene_ease_in,50)
        state_machine_UI_game_scene_HUD_ACT_common(obj_annoucer_game_scene_lets_dance,40)
        state_machine_char_game_scene_char_LP_input_sys_cache()
        state_machine_char_game_scene_char_RP_input_sys_cache()
        state_machine_char_game_scene_char_LP_input_sys_cache_negative_edge()
        state_machine_char_game_scene_char_RP_input_sys_cache_negative_edge()
    elseif SCENE_TIMER == 165 then
        state_machine_UI_game_scene_HUD_ACT_common(obj_annoucer_game_scene_lets_dance,40)
        state_machine_char_game_scene_char_LP_input_sys_cache()
        state_machine_char_game_scene_char_RP_input_sys_cache()
        state_machine_char_game_scene_char_LP_input_sys_cache_negative_edge()
        state_machine_char_game_scene_char_RP_input_sys_cache_negative_edge()
    elseif SCENE_TIMER < 175 then
        state_machine_UI_game_scene_HUD_ACT_common(obj_annoucer_game_scene_lets_dance,40)
        state_machine_char_game_scene_char_LP_input_sys_cache()
        state_machine_char_game_scene_char_RP_input_sys_cache()
        state_machine_char_game_scene_char_LP_input_sys_cache_negative_edge()
        state_machine_char_game_scene_char_RP_input_sys_cache_negative_edge()
    elseif SCENE_TIMER == 175 then
        obj_annoucer_game_scene_lets_dance[4] = 0
        state_machine_char_game_scene_char_LP_input_sys_cache()
        state_machine_char_game_scene_char_RP_input_sys_cache()
        state_machine_char_game_scene_char_LP_input_sys_cache_negative_edge()
        state_machine_char_game_scene_char_RP_input_sys_cache_negative_edge()
    elseif SCENE_TIMER < 180 then
        state_machine_char_game_scene_char_LP_input_sys_cache()
        state_machine_char_game_scene_char_RP_input_sys_cache()
        state_machine_char_game_scene_char_LP_input_sys_cache_negative_edge()
        state_machine_char_game_scene_char_RP_input_sys_cache_negative_edge()
    elseif SCENE_TIMER == 180 then
        SCENE_TIMER = 0
        -- 改变char_LP RP的状态到可运行
        current_update_block = update_game_scene_training_main
        obj_char_game_scene_char_LP["state"] = "5_stand_idle"
        obj_char_game_scene_char_RP["state"] = "5_stand_idle"
        obj_char_game_scene_char_LP["input_sys_state"] = "load" -- none_save_load
        obj_char_game_scene_char_RP["input_sys_state"] = "load" -- none_save_load
        obj_char_game_scene_char_LP["input_sys_state_negative_edge"] = "load" -- none_save_load
        obj_char_game_scene_char_RP["input_sys_state_negative_edge"] = "load" -- none_save_load
        update_game_scene_training_main()
        -- HUD
        common_game_scene_HUD_toggle_dynamic(1)
        common_game_scene_HUD_toggle_ease_in(0)
        common_game_scene_HUD_timer_reset()
        obj_HUD_game_scene_timer["state"] = "off"
    end
end
function update_game_scene_training_main()
    -- 获得输入 更新角色 状态 速度 和 碰撞盒
    -- 更新VFX
    -- loop * COLLIDE_TICK
        -- 角色更新位置 1/COLLIDE_TICK
        -- 飞行道具更新位置 1/COLLIDE_TICK
        -- 检测pushbox 更新Y位置
        -- 检测pushbox 更新X位置 static_relocate_x
        -- 检测pushbox 更新X位置 dynamic_relocate_x
        -- 检测打击受击盒
            -- 如果命中 更新角色 状态 速度 和 碰撞盒 跳出loop
    -- 检测pushbox 更新Y位置
    -- 检测pushbox 更新X位置 static_relocate_x
    -- 检测pushbox 更新X位置 dynamic_relocate_x
    -- 删除已经命中的飞行道具
        -- 取整角色位置
    -- 取整飞行道具位置
    -- 更新HUD
    -- 更新场景
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    SCENE_TIMER = SCENE_TIMER + 1
    local char_LP = obj_char_game_scene_char_LP
    local char_RP = obj_char_game_scene_char_RP
    -- debug_delete_after
    if DEBUG_TRAINNING_SPAWN_STATE == "Pressing" and DEBUG_TRAINNING_TOGGLE then
        SCENE_TIMER = 5
        common_game_scene_init_chars_trainning()
        current_update_block = update_game_scene_training_before_ease_in
        return
    end
    -- 获得输入 更新角色 状态 速度 和 碰撞盒
    -- 会被game_speed限制
    state_machine_char_game_scene_char_LP_input_sys_cache()
    state_machine_char_game_scene_char_RP_input_sys_cache()
    state_machine_char_game_scene_char_LP_input_sys_cache_negative_edge()
    state_machine_char_game_scene_char_RP_input_sys_cache_negative_edge()
    common_game_scene_update_input_sys_direction(char_LP,char_RP)
    common_game_scene_update_input_sys_direction(char_RP,char_LP)
    -- debug_delete_after
    if DEBUG_TRAINNING_TOGGLE then
        INPUT_SYS_CURRENT_COMMAND_STATE["R"]["left"] = "Released"
        INPUT_SYS_CURRENT_COMMAND_STATE["R"]["right"] = "Released"
        INPUT_SYS_CURRENT_COMMAND_STATE["R"]["up"] = "Released"
        INPUT_SYS_CURRENT_COMMAND_STATE["R"]["down"] = "Released"
        if DEBUG_TRAINNING_HEIGHT == 2 then
            INPUT_SYS_CURRENT_COMMAND_STATE["R"]["down"] = "Holding"
        elseif DEBUG_TRAINNING_HEIGHT == 8 then
            INPUT_SYS_CURRENT_COMMAND_STATE["R"]["up"] = "Holding"
        end
        obj_char_game_scene_char_RP["direction_input"] = DEBUG_TRAINNING_HEIGHT
        if obj_char_game_scene_char_RP["state"] == "wallstick" or
        obj_char_game_scene_char_RP["state"] == "knockdown" then
            obj_char_game_scene_char_RP["direction_input"] = DEBUG_TRAINNING_WALLSTICK_SOFT_RECOVER_POS
        end
    end
    -- game_speed_countdown
    -- countdown -> game_speed_application(last_frame) -> actual_use(apply_on_character_update_and_objects_intercation)
    common_update_game_scene_char_game_speed_abnormal_realtime_countdown(char_LP)
    common_update_game_scene_char_game_speed_abnormal_realtime_countdown(char_RP)
    common_game_scene_game_speed_apply_application()
    -- 更新角色
    -- -> uncommon_countdown -> uncommon_state_application(current_frame_by_character_update) -> actual_use(apply_on_objects_intercation)
    update_game_scene_char()
    -- debug_delete_after
    if DEBUG_TRAINNING_TOGGLE then
        if DEBUG_TRAINNING_BLOCK ~= 0 and obj_char_game_scene_char_RP["hurt_state_target"] == "idle" then
            if DEBUG_TRAINNING_HEIGHT == 2 then
                obj_char_game_scene_char_RP["direction_input"] = 1
            elseif DEBUG_TRAINNING_HEIGHT == 5 then
                obj_char_game_scene_char_RP["direction_input"] = 4
            elseif DEBUG_TRAINNING_HEIGHT == 8 then
                obj_char_game_scene_char_RP["direction_input"] = 4
            end
            if DEBUG_TRAINNING_BLOCK == 2 then
                INPUT_SYS_CURRENT_COMMAND_STATE["R"]["correction_left"] = "Holding"
                INPUT_SYS_CURRENT_COMMAND_STATE["R"]["correction_right"] = "Holding"
            end
        end
        if DEBUG_TRAINNING_COUNTER and obj_char_game_scene_char_RP["hurt_state_target"] ~= "unblock" then
            obj_char_game_scene_char_RP["hurt_state_target"] = "counter"
        end
    end
    local char_LP_velocity = char_LP["velocity"]
    local char_RP_velocity = char_RP["velocity"]
    local char_LP_final_game_speed = common_game_scene_get_character_effective_game_speed(char_LP)
    local char_RP_final_game_speed = common_game_scene_get_character_effective_game_speed(char_RP)
    -- 进行push box hit box hurt box的检测
    for i = 1,COLLIDE_TICK do
        -- 更新角色和飞行道具位置
        if char_LP["game_speed_force_0_countdown"] == 0 and not char_LP["physics_lock"] then
            -- 角色更新位置 1/COLLIDE_TICK
            char_LP["x"] = char_LP["x"] + char_LP_velocity[1]/(COLLIDE_TICK*char_LP_final_game_speed)
            char_LP["y"] = char_LP["y"] + char_LP_velocity[2]/(COLLIDE_TICK*char_LP_final_game_speed)
            -- RC更新位置 1/COLLIDE_TICK
            for i = 1,#char_LP["projectile_burst_RC_table"] do
                local current_projectile = char_LP["projectile_burst_RC_table"][i]
                current_projectile["x"] =
                current_projectile["x"] + current_projectile["velocity"][1]/(COLLIDE_TICK*char_LP_final_game_speed)
                current_projectile["y"] =
                current_projectile["y"] + current_projectile["velocity"][2]/(COLLIDE_TICK*char_LP_final_game_speed)
            end
            -- 飞行道具更新位置 1/COLLIDE_TICK
            for i = 1,#char_LP["projectile_front_table"] do
                local current_projectile = char_LP["projectile_front_table"][i]
                current_projectile["x"] =
                current_projectile["x"] + current_projectile["velocity"][1]/(COLLIDE_TICK*char_LP_final_game_speed)
                current_projectile["y"] =
                current_projectile["y"] + current_projectile["velocity"][2]/(COLLIDE_TICK*char_LP_final_game_speed)
            end
            for i = 1,#char_LP["projectile_back_table"] do
                local current_projectile = char_LP["projectile_back_table"][i]
                current_projectile["x"] =
                current_projectile["x"] + current_projectile["velocity"][1]/(COLLIDE_TICK*char_LP_final_game_speed)
                current_projectile["y"] =
                current_projectile["y"] + current_projectile["velocity"][2]/(COLLIDE_TICK*char_LP_final_game_speed)
            end
        end
        if char_RP["game_speed_force_0_countdown"] == 0 and not char_RP["physics_lock"] then
            -- 角色更新位置 1/COLLIDE_TICK
            char_RP["x"] = char_RP["x"] + char_RP_velocity[1]/(COLLIDE_TICK*char_RP_final_game_speed)
            char_RP["y"] = char_RP["y"] + char_RP_velocity[2]/(COLLIDE_TICK*char_RP_final_game_speed)
            -- RC更新位置 1/COLLIDE_TICK
            for i = 1,#char_RP["projectile_burst_RC_table"] do
                local current_projectile = char_RP["projectile_burst_RC_table"][i]
                current_projectile["x"] =
                current_projectile["x"] + current_projectile["velocity"][1]/(COLLIDE_TICK*char_RP_final_game_speed)
                current_projectile["y"] =
                current_projectile["y"] + current_projectile["velocity"][2]/(COLLIDE_TICK*char_RP_final_game_speed)
            end
            -- 飞行道具更新位置 1/COLLIDE_TICK
            for i = 1,#char_RP["projectile_front_table"] do
                local current_projectile = char_RP["projectile_front_table"][i]
                current_projectile["x"] =
                current_projectile["x"] + current_projectile["velocity"][1]/(COLLIDE_TICK*char_RP_final_game_speed)
                current_projectile["y"] =
                current_projectile["y"] + current_projectile["velocity"][2]/(COLLIDE_TICK*char_RP_final_game_speed)
            end
            for i = 1,#char_RP["projectile_back_table"] do
                local current_projectile = char_RP["projectile_back_table"][i]
                current_projectile["x"] =
                current_projectile["x"] + current_projectile["velocity"][1]/(COLLIDE_TICK*char_RP_final_game_speed)
                current_projectile["y"] =
                current_projectile["y"] + current_projectile["velocity"][2]/(COLLIDE_TICK*char_RP_final_game_speed)
            end
        end
        -- 检测pushbox 更新Y位置
        collision_pushbox_relocate_y(char_LP)
        collision_pushbox_relocate_y(char_RP)
        -- 检测pushbox 更新X位置 static_relocate_x
        collision_pushbox_stage_relocate_x(char_LP)
        collision_pushbox_stage_relocate_x(char_RP)
        collision_pushbox_state_relocate_in_character_x(char_LP,char_RP,obj_stage_game_scene_mid_collision_anchor)
        -- 检测pushbox 更新X位置 dynamic_relocate_x
        collision_pushbox_dynamic_normal_aabb_relocate_x(char_LP,char_RP)
        -- 更新飞行道具sub_frame位置
        for i = #char_LP["projectile_front_table"],1,-1 do -- 反向遍历，便于删除元素
            local current_projectile = char_LP["projectile_front_table"][i]
            current_projectile["update_sub_frame"]()
        end
        for i = #char_LP["projectile_back_table"],1,-1 do -- 反向遍历，便于删除元素
            local current_projectile = char_LP["projectile_back_table"][i]
            current_projectile["update_sub_frame"]()
        end
        for i = #char_RP["projectile_front_table"],1,-1 do -- 反向遍历，便于删除元素
            local current_projectile = char_RP["projectile_front_table"][i]
            current_projectile["update_sub_frame"]()
        end
        for i = #char_RP["projectile_back_table"],1,-1 do -- 反向遍历，便于删除元素
            local current_projectile = char_RP["projectile_back_table"][i]
            current_projectile["update_sub_frame"]()
        end
        -- enemy_interact_function
            -- strike_clash
            -- projectile_and_projectile_interaction
            -- interaction_with_enemy
        -- friendly_interact_function
            -- interaction_with_friendly
        -- 检测飞行道具人物交互
        for i = 1,#char_LP["projectile_burst_RC_table"] do
            local current_projectile = char_LP["projectile_burst_RC_table"][i]
            current_projectile["enemy_interact_function"]()
        end
        for i = 1,#char_RP["projectile_burst_RC_table"] do
            local current_projectile = char_RP["projectile_burst_RC_table"][i]
            current_projectile["enemy_interact_function"]()
        end
        -- projectile_interaction
        common_game_scene_projectile_pair_interact(
            {char_LP["projectile_front_table"],char_LP["projectile_back_table"]},
            {char_RP["projectile_front_table"],char_RP["projectile_back_table"]},
            common_update_game_scene_projetile_clash
        )
        common_game_scene_projectile_table_apply(
            {char_LP["projectile_front_table"],char_LP["projectile_back_table"]},
            function(current_projectile)
                if current_projectile["enemy_interact_function"] then
                    current_projectile["enemy_interact_function"]()
                end
            end
        )
        common_game_scene_projectile_table_apply(
            {char_RP["projectile_front_table"],char_RP["projectile_back_table"]},
            function(current_projectile)
                if current_projectile["enemy_interact_function"] then
                    current_projectile["enemy_interact_function"]()
                end
            end
        )
        common_game_scene_projectile_table_apply(
            {char_LP["projectile_front_table"],char_LP["projectile_back_table"]},
            function(current_projectile)
                if current_projectile["friendly_interact_function"] then
                    current_projectile["friendly_interact_function"]()
                end
            end
        )
        common_game_scene_projectile_table_apply(
            {char_RP["projectile_front_table"],char_RP["projectile_back_table"]},
            function(current_projectile)
                if current_projectile["friendly_interact_function"] then
                    current_projectile["friendly_interact_function"]()
                end
            end
        )
        -- 打击受击检测
        -- 检测投受击盒交互
        local LP_hurt_throw_accur = collision_throw_hit_confirm_test(char_RP,char_LP) -- (obj_hit,obj_hurt)
        local RP_hurt_throw_accur = collision_throw_hit_confirm_test(char_LP,char_RP)
        -- 检测打击受击盒交互
        if LP_hurt_throw_accur and not RP_hurt_throw_accur then
            char_RP["hit_function"](char_RP,char_LP) -- RP更新主动攻击状态
            char_RP["hurt_function"](char_RP,char_LP) -- RP更新被攻击状态
        end
        if RP_hurt_throw_accur and not LP_hurt_throw_accur then
            char_LP["hit_function"](char_LP,char_RP) -- LP更新主动攻击状态
            char_LP["hurt_function"](char_LP,char_RP) -- LP更新被攻击状态
        end
        if LP_hurt_throw_accur and RP_hurt_throw_accur then
            common_update_game_scene_char_throw_clash()
        end
        -- debug_delete_after
        if (DEBUG_TRAINNING_THROW_CLASH and DEBUG_TRAINNING_TOGGLE) then
            if (char_LP["state"] == "throw_testing" and char_RP["state"] == "throw_tested") then
                char_LP["state"] = "throw_teched"
                char_LP["physics_lock"] = false
                char_LP["character_animation"] = load_game_scene_anim_char_common_0_Launcher_throw_tech(
                    char_LP,char_RP,"teched"
                )
                init_character_anim_with(
                    char_LP,char_LP["character_animation"]
                )
                char_RP["state"] = "throw_teching"
                char_RP["physics_lock"] = false
                char_RP["character_animation"] = load_game_scene_anim_char_common_0_Launcher_throw_tech(
                    char_RP,char_LP,"teching"
                )
                init_character_anim_with(
                    char_RP,char_RP["character_animation"]
                )
            elseif (char_RP["state"] == "throw_testing" and char_LP["state"] == "throw_tested") then
                char_RP["state"] = "throw_teched"
                char_RP["physics_lock"] = false
                char_RP["character_animation"] = load_game_scene_anim_char_common_0_Launcher_throw_tech(
                    char_RP,char_LP,"teched"
                )
                init_character_anim_with(
                    char_RP,char_RP["character_animation"]
                )
                char_LP["state"] = "throw_teching"
                char_LP["physics_lock"] = false
                char_LP["character_animation"] = load_game_scene_anim_char_common_0_Launcher_throw_tech(
                    char_LP,char_RP,"teching"
                )
                init_character_anim_with(
                    char_LP,char_LP["character_animation"]
                )
            end
        end
        -- 保留双康后的LP_hurt_strike_accur RP_hurt_strike_accur
        local LP_hurt_strike_accur = collision_strike_hit_confirm_test(char_RP,char_LP) -- (obj_hit,obj_hurt)
        local RP_hurt_strike_accur = collision_strike_hit_confirm_test(char_LP,char_RP)
        -- 检测打击受击盒交互
        if LP_hurt_strike_accur then
            char_RP["hit_function"](char_RP,char_LP) -- RP更新主动攻击状态
        end
        if RP_hurt_strike_accur then
            char_LP["hit_function"](char_LP,char_RP) -- LP更新主动攻击状态
        end
        if LP_hurt_strike_accur then
            char_RP["hurt_function"](char_RP,char_LP) -- RP更新被攻击状态
        end
        if RP_hurt_strike_accur then
            char_LP["hurt_function"](char_LP,char_RP) -- LP更新被攻击状态
        end
        -- 检测双康
        if LP_hurt_strike_accur and RP_hurt_strike_accur then
            local obj_camera = obj_stage_game_scene_camera
            char_LP["hit_hurt_blockstop_countdown"] = 0
            char_RP["hit_hurt_blockstop_countdown"] = 0
            char_LP["hit_hurt_block_slowdown_countdown"] = 0
            char_RP["hit_hurt_block_slowdown_countdown"] = 0
            common_game_scene_game_speed_load_application(
                char_LP,{1,1,1,0,0,0}
            )
            common_game_scene_game_speed_load_application(
                char_RP,{1,1,1,0,0,0}
            )
            obj_camera["state"] = "main"
            obj_camera["enclose_percentage"] = 0.0
            obj_camera["enclose_position_offset"] = {0,0,0}
        end
        -- 检测相杀
        if collision_strike_hitbox_clash_test() then
            common_update_game_scene_char_strike_clash()
        end
        -- 检测pushbox 更新Y位置
        collision_pushbox_relocate_y(char_LP)
        collision_pushbox_relocate_y(char_RP)
        -- 检测pushbox 更新X位置 static_relocate_x
        collision_pushbox_stage_relocate_x(char_LP)
        collision_pushbox_stage_relocate_x(char_RP)
        collision_pushbox_state_relocate_in_character_x(char_LP,char_RP,obj_stage_game_scene_mid_collision_anchor)
        -- 检测pushbox 更新X位置 dynamic_relocate_x
        collision_pushbox_dynamic_normal_aabb_relocate_x(char_LP,char_RP)
    end
    -- 检测pushbox 更新Y位置
    collision_pushbox_relocate_y(char_LP)
    collision_pushbox_relocate_y(char_RP)
    -- 检测pushbox 更新X位置 static_relocate_x
    collision_pushbox_stage_relocate_x(char_LP)
    collision_pushbox_stage_relocate_x(char_RP)
    collision_pushbox_state_relocate_in_character_x(char_LP,char_RP,obj_stage_game_scene_mid_collision_anchor)
    -- 检测pushbox 更新X位置 dynamic_relocate_x
    collision_pushbox_dynamic_normal_aabb_relocate_x(char_LP,char_RP)
    -- 更新阻力
    update_game_scene_friction()
    -- 更新角色重力方向速度
    update_game_scene_gravity()
    -- 更新sub_frame
    update_game_scene_game_speed_sub_frame()
    -- 更新上墙
    update_game_scene_test_and_apply_wallstick()
    -- 更新application_table
    update_game_scene_application_table()
    -- 更新场景
    update_game_scene_stage()
    -- 更新HUD
    update_game_scene_HUD()
    -- 更新角色DEBUG信息
    update_character_frame_adv_info_init(obj_char_game_scene_char_LP,obj_char_game_scene_char_RP)
    update_character_frame_adv_info_init(obj_char_game_scene_char_RP,obj_char_game_scene_char_LP)
    update_character_frame_info(obj_char_game_scene_char_LP,obj_char_game_scene_char_RP)
    update_character_frame_info(obj_char_game_scene_char_RP,obj_char_game_scene_char_LP)
    if obj_stage_game_scene_main["state"] == "wallbreak" then
        current_update_block = update_game_scene_training_wallbreak
    end
end
function update_game_scene_training_wallbreak()
    local obj_stage_main = obj_stage_game_scene_main
    -- movie_cover_loop
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    SCENE_TIMER = SCENE_TIMER + 1
    if DEBUG_TRAINNING_SPAWN_STATE == "Pressing" and DEBUG_TRAINNING_TOGGLE then
        SCENE_TIMER = 5
        common_game_scene_init_chars_trainning()
        current_update_block = update_game_scene_training_before_ease_in
        return
    end
    -- character
    -- update_game_scene_char_LP_projectile()
    -- update_game_scene_char_LP_VFX()
    -- update_game_scene_char_RP_projectile()
    -- update_game_scene_char_RP_VFX()
    -- stage
    update_game_scene_stage_wallbreak()
    -- 场景出口
    if get_stage_anim_end_state(
        obj_stage_main,anim_stage_game_scene_wallbreak_main
    ) then
        load_game_scene_stage_apply_wallbreak_end_init(
            obj_stage_main["wallbreak_hit_side_obj_char"],
            obj_stage_main["wallbreak_hurt_side_obj_char"]
        )
        current_update_block = update_game_scene_training_main
    end
end
-- local_match
function update_game_scene_local_match_before_ease_in()
    update_game_scene_char_LP()
    update_game_scene_char_RP()
end
-- online_match
function update_game_scene_online_match_synchronizing()
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    if not NETWORK_INITED then
        init_rollback_netcode()
        NETWORK_INITED = true
    end
    -- 握手/失步重连阶段:只收发,不跑游戏模拟
    rollback_receive_remote_inputs()
    rollback_send_handshake()
    local obj = obj_HUD_game_scene_rollback_data_synchronizing
    local switch =
    {
        ["default"] = function()
            -- 刚被切入这个update_block(第一次开局,或者main里检测到失步跳回来的)
            init_point_linear_anim_with(
                obj,anim_UI_point_linear_game_scene_rollback_sync_ease_in_opacity_0_1
            )
            obj["state"] = "ease_in"
        end,
        ["ease_in"] = function()
            point_linear_animator(
                obj,anim_UI_point_linear_game_scene_rollback_sync_ease_in_opacity_0_1
            )
            if get_point_linear_anim_end_state(
                obj,anim_UI_point_linear_game_scene_rollback_sync_ease_in_opacity_0_1
            ) then
                obj["state"] = "holding"
            end
        end,
        ["holding"] = function()
            -- 开局第一次用NETWORK_HANDSHAKE_RECEIVED判断链路是否已通,中途失步重连后(已经
            -- NETWORK_MATCH_STARTED)才改用真实帧号的rollback_is_synchronizing(),避免死锁
            if rollback_sync_ready() then
                init_point_linear_anim_with(
                    obj,anim_UI_point_linear_game_scene_rollback_sync_ease_out_opacity_1_0
                )
                obj["state"] = "ease_out"
            end
        end,
        ["ease_out"] = function()
            point_linear_animator(
                obj,anim_UI_point_linear_game_scene_rollback_sync_ease_out_opacity_1_0
            )
            if get_point_linear_anim_end_state(
                obj,anim_UI_point_linear_game_scene_rollback_sync_ease_out_opacity_1_0
            ) then
                obj["state"] = "default"
                if NETWORK_MATCH_STARTED then
                    -- 对局中途失步,追上后回到战斗
                    current_update_block = update_game_scene_online_match_main
                else
                    -- 开局握手完成,第一次进入正式对局流程
                    -- 关卡/角色初始化:双方各自在这个逻辑上完全相同的时刻调用同一个确定性函数,
                    -- 把状态拉回到完全一致的标准开局起点(不依赖char_select->load_scene这段
                    -- 各走各的真实时钟的异步过程留下的状态),详见common_game_scene_init_chars_match
                    common_game_scene_init_chars_match()
                    if rollback_debug_log_open then
                        rollback_debug_log_open()
                    end
                    if rollback_netlog_open then
                        rollback_netlog_open()
                    end
                    NETWORK_MATCH_STARTED = true
                    SCENE_TIMER = 0
                    ROLLBACK_CURRENT_FRAME = 0
                    current_update_block = update_game_scene_online_match_before_ease_in
                end
            end
        end
    }
    switch[obj["state"]]()
end
function update_game_scene_online_match_before_ease_in()
    if not update_game_scene_rollback_online_match_advance_intro_frame() then
        return
    end
    SCENE_TIMER = SCENE_TIMER + 1
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    -- 状态出口
    if SCENE_TIMER >= 5 then
        SCENE_TIMER = 0
        init_point_linear_anim_with(
            obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_solid_ease_out_opacity_1_0
        )
        if not TRAINING_MODE_CONFIG["announcer"] then
            current_update_block = update_game_scene_online_match_black_solid_ease_in
            common_game_scene_HUD_toggle_dynamic(1)
        else
            current_update_block = update_game_scene_online_match_annoucer_ease_in
            common_game_scene_HUD_toggle_ease_in(1)
            play_obj_audio(audio_SFX_game_scene_common["annoucer_ease_in"])
        end
    end
end
function update_game_scene_online_match_black_solid_ease_in()
    if not update_game_scene_rollback_online_match_advance_intro_frame() then
        return
    end
    SCENE_TIMER = SCENE_TIMER + 1
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    update_game_scene_char()
    point_linear_animator(
        obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_solid_ease_out_opacity_1_0
    )
    -- 状态出口
    if SCENE_TIMER >= 5
    and get_point_linear_anim_end_state(
        obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_solid_ease_out_opacity_1_0
    )
    then
        SCENE_TIMER = 0
        current_update_block = update_game_scene_online_match_main
        obj_char_game_scene_char_LP["state"] = "5_stand_idle"
        obj_char_game_scene_char_RP["state"] = "5_stand_idle"
    end
end
function update_game_scene_online_match_annoucer_ease_in()
    if not update_game_scene_rollback_online_match_advance_intro_frame() then
        return
    end
    SCENE_TIMER = SCENE_TIMER + 1
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    update_game_scene_char()
    if SCENE_TIMER <= 5 then
        point_linear_animator(
            obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_solid_ease_out_opacity_1_0
        )
        state_machine_UI_game_scene_HUD_ACT_common(obj_annoucer_game_scene_act_common,105)
    elseif SCENE_TIMER <= 30 then
        state_machine_UI_game_scene_HUD_ACT_common(obj_annoucer_game_scene_act_common,105)
    elseif SCENE_TIMER < 105 then
        state_machine_UI_game_scene_HUD_ACT_common(obj_annoucer_game_scene_act_common,105)
        state_machine_UI_game_scene_HUD_ACT_common(obj_annoucer_game_scene_act_num,75)
    elseif SCENE_TIMER == 105 then
        obj_annoucer_game_scene_act_common[4] = 0
        obj_annoucer_game_scene_act_num[4] = 0
        obj_HUD_game_scene_timer[4] = 0
        init_point_linear_anim_with(
            obj_HUD_game_scene_timer,anim_UI_point_linear_game_scene_timer_ease_in_opacity_0_1
        )
    elseif SCENE_TIMER <= 115 then
        -- do_nothing
    elseif SCENE_TIMER < 135 then
        state_machine_UI_game_scene_HUD_ACT_common(obj_HUD_game_scene_ease_in,50)
        point_linear_animator(
            obj_HUD_game_scene_timer,anim_UI_point_linear_game_scene_timer_ease_in_opacity_0_1
        )
    elseif SCENE_TIMER == 160 then
        -- input_sys_save
        obj_char_game_scene_char_LP["input_sys_state"] = "save" -- none_save_load
        init_input_sys_cache_LP(obj_char_game_scene_char_LP)
        obj_char_game_scene_char_RP["input_sys_state"] = "save" -- none_save_load
        init_input_sys_cache_RP(obj_char_game_scene_char_RP)
        obj_char_game_scene_char_LP["input_sys_state_negative_edge"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_negative_edge_init("L")(obj_char_game_scene_char_LP)
        obj_char_game_scene_char_RP["input_sys_state_negative_edge"] = "save" -- none_save_load
        common_game_scene_get_input_sys_cache_negative_edge_init("R")(obj_char_game_scene_char_RP)
        state_machine_char_game_scene_char_LP_input_sys_cache()
        state_machine_char_game_scene_char_RP_input_sys_cache()
        state_machine_char_game_scene_char_LP_input_sys_cache_negative_edge()
        state_machine_char_game_scene_char_RP_input_sys_cache_negative_edge()
    elseif SCENE_TIMER < 165 then
        state_machine_UI_game_scene_HUD_ACT_common(obj_HUD_game_scene_ease_in,50)
        state_machine_UI_game_scene_HUD_ACT_common(obj_annoucer_game_scene_lets_dance,40)
        state_machine_char_game_scene_char_LP_input_sys_cache()
        state_machine_char_game_scene_char_RP_input_sys_cache()
        state_machine_char_game_scene_char_LP_input_sys_cache_negative_edge()
        state_machine_char_game_scene_char_RP_input_sys_cache_negative_edge()
    elseif SCENE_TIMER == 165 then
        state_machine_UI_game_scene_HUD_ACT_common(obj_annoucer_game_scene_lets_dance,40)
        state_machine_char_game_scene_char_LP_input_sys_cache()
        state_machine_char_game_scene_char_RP_input_sys_cache()
        state_machine_char_game_scene_char_LP_input_sys_cache_negative_edge()
        state_machine_char_game_scene_char_RP_input_sys_cache_negative_edge()
    elseif SCENE_TIMER < 175 then
        state_machine_UI_game_scene_HUD_ACT_common(obj_annoucer_game_scene_lets_dance,40)
        state_machine_char_game_scene_char_LP_input_sys_cache()
        state_machine_char_game_scene_char_RP_input_sys_cache()
        state_machine_char_game_scene_char_LP_input_sys_cache_negative_edge()
        state_machine_char_game_scene_char_RP_input_sys_cache_negative_edge()
    elseif SCENE_TIMER == 175 then
        obj_annoucer_game_scene_lets_dance[4] = 0
        state_machine_char_game_scene_char_LP_input_sys_cache()
        state_machine_char_game_scene_char_RP_input_sys_cache()
        state_machine_char_game_scene_char_LP_input_sys_cache_negative_edge()
        state_machine_char_game_scene_char_RP_input_sys_cache_negative_edge()
    elseif SCENE_TIMER < 180 then
        state_machine_char_game_scene_char_LP_input_sys_cache()
        state_machine_char_game_scene_char_RP_input_sys_cache()
        state_machine_char_game_scene_char_LP_input_sys_cache_negative_edge()
        state_machine_char_game_scene_char_RP_input_sys_cache_negative_edge()
    elseif SCENE_TIMER == 180 then
        SCENE_TIMER = 0
        -- 改变char_LP RP的状态到可运行
        current_update_block = update_game_scene_online_match_main
        obj_char_game_scene_char_LP["state"] = "5_stand_idle"
        obj_char_game_scene_char_RP["state"] = "5_stand_idle"
        obj_char_game_scene_char_LP["input_sys_state"] = "load" -- none_save_load
        obj_char_game_scene_char_RP["input_sys_state"] = "load" -- none_save_load
        obj_char_game_scene_char_LP["input_sys_state_negative_edge"] = "load" -- none_save_load
        obj_char_game_scene_char_RP["input_sys_state_negative_edge"] = "load" -- none_save_load
        update_game_scene_online_match_main()
        -- HUD
        common_game_scene_HUD_toggle_dynamic(1)
        common_game_scene_HUD_toggle_ease_in(0)
        common_game_scene_HUD_timer_reset()
        obj_HUD_game_scene_timer["state"] = "off"
    end
end
function update_game_scene_online_match_main()
    rollback_receive_remote_inputs()
    local frame = ROLLBACK_CURRENT_FRAME
    local is_sync = rollback_is_synchronizing()
    -- 网络层诊断(见rollback_netlog.lua,由NETWORK_DIAGNOSTIC_LOG_ENABLED开关控制):
    -- 记录这一真实tick是不是在原地卡住等同步,配合confirm/resync记录,排查"连续多帧
    -- 完全分叉、没有任何回滚纠正介入"这类异常到底是netcode层没触发纠正,还是游戏
    -- 逻辑层本身就算出了不同结果
    if rollback_netlog_tick then rollback_netlog_tick(frame,is_sync) end
    if is_sync then
        -- 卡住期间每个真实帧都重新调用一次rollback_record_local_input,
        -- 它内部会从input delay队列读取,不会丢失卡住期间瞬间按下又松开的操作
        -- (见rollback_netcode.lua里的详细注释)
        local local_packed = rollback_record_local_input(frame)
        rollback_send_local_input(frame,local_packed)
        rollback_apply_remote_input_for_frame(frame)
        update_game_scene_rollback_online_match_stall_hud_show()
        return
    end
    update_game_scene_rollback_online_match_stall_hud_hide_if_needed()
    rollback_snapshot_state(frame)
    local local_packed = rollback_record_local_input(frame)
    rollback_send_local_input(frame,local_packed)
    rollback_apply_remote_input_for_frame(frame)
    update_game_scene_rollback_online_match_main_core(frame)
    -- 调试记录(见rollback_debug_log.lua):这一帧刚结算完的状态先记一份(后面如果
    -- 触发回滚,下面的rollback_step_and_resync重算时会覆盖掉这个记录)
    if rollback_debug_log_capture then rollback_debug_log_capture(frame) end
    -- 检查刚刚收到的对面"真实"输入里有没有和之前预测不一致的帧,
    -- 有的话就回滚到那一帧重新模拟到现在
    rollback_step_and_resync(frame,update_game_scene_rollback_online_match_main_core)
    rollback_trim_history(frame - ROLLBACK_MAX_PREDICTION_FRAMES)
    -- 把越过回滚阈值、确定不会再被改动的帧落盘(和上面trim用的是同一个阈值)
    if rollback_debug_log_flush_up_to then
        rollback_debug_log_flush_up_to(frame - ROLLBACK_MAX_PREDICTION_FRAMES)
    end
    ROLLBACK_CURRENT_FRAME = frame + 1
end
function update_game_scene_online_match_wallbreak()
    -- 虽然函数名带"intro",但这个场景没有命中判定/快照,复用同一套"收发+预测,
    -- 不推进就stall"逻辑是对的——道理和intro阶段完全一样,同样需要节流防止帧号错位。
    if not update_game_scene_rollback_online_match_advance_intro_frame() then
        return
    end
    local obj_stage_main = obj_stage_game_scene_main
    -- movie_cover_loop
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    SCENE_TIMER = SCENE_TIMER + 1
    -- character
    -- update_game_scene_char_LP_projectile()
    -- update_game_scene_char_LP_VFX()
    -- update_game_scene_char_RP_projectile()
    -- update_game_scene_char_RP_VFX()
    -- stage
    update_game_scene_stage_wallbreak()
    -- 场景出口
    if get_stage_anim_end_state(
        obj_stage_main,anim_stage_game_scene_wallbreak_main
    ) then
        load_game_scene_stage_apply_wallbreak_end_init(
            obj_stage_main["wallbreak_hit_side_obj_char"],
            obj_stage_main["wallbreak_hurt_side_obj_char"]
        )
        current_update_block = update_game_scene_online_match_main
    end
end
-- sub_function
function update_game_scene_char()
    local char_LP = obj_char_game_scene_char_LP
    local char_RP = obj_char_game_scene_char_RP
    -- 计算摩擦力时再将game_speed_subframe初始化
    local game_speed_cache_LP = common_game_scene_get_character_effective_game_speed(char_LP)
    local game_speed_cache_RP = common_game_scene_get_character_effective_game_speed(char_RP)
    local LP_run_at_this_frame = common_game_scene_character_run_at_this_frame(char_LP)
    local RP_run_at_this_frame = common_game_scene_character_run_at_this_frame(char_RP)
    if game_speed_cache_LP ~= 0 then
        update_game_scene_char_LP()
    end
    if LP_run_at_this_frame then
        update_game_scene_char_LP_projectile()
        update_game_scene_char_LP_VFX()
        update_game_scene_char_LP_black_overlay()
    end
    if game_speed_cache_RP ~= 0 then
        update_game_scene_char_RP()
    end
    if RP_run_at_this_frame then
        update_game_scene_char_RP_projectile()
        update_game_scene_char_RP_VFX()
        update_game_scene_char_RP_black_overlay()
    end
    -- attachment 用于某些需要根据角色本身本帧数据来更新的部分
    if game_speed_cache_LP ~= 0 then
        update_game_scene_char_LP_attachment()
    end
    if game_speed_cache_RP ~= 0 then
        update_game_scene_char_RP_attachment()
    end
    local game_speed_force_0_countdown_LP = char_LP["game_speed_force_0_countdown"]
    local game_speed_force_0_countdown_RP = char_RP["game_speed_force_0_countdown"]
    if char_LP["game_speed_force_0_countdown"] > 0 and char_RP["game_speed_force_0_countdown"] > 0 then
        if game_speed_force_0_countdown_LP > game_speed_force_0_countdown_RP then
            char_LP["game_speed_force_0_countdown"] =
            game_speed_force_0_countdown_LP - game_speed_force_0_countdown_RP
            char_RP["game_speed_force_0_countdown"] = 0
        elseif game_speed_force_0_countdown_RP > game_speed_force_0_countdown_LP then
            char_RP["game_speed_force_0_countdown"] =
            game_speed_force_0_countdown_RP - game_speed_force_0_countdown_LP
            char_LP["game_speed_force_0_countdown"] = 0
        else
            char_LP["game_speed_force_0_countdown"] = 0
            char_RP["game_speed_force_0_countdown"] = 0
        end
    end
end
function update_game_scene_friction()
    local char_LP = obj_char_game_scene_char_LP
    local char_RP = obj_char_game_scene_char_RP
    local LP_run_at_this_frame = common_game_scene_character_run_at_this_frame(char_LP)
    local RP_run_at_this_frame = common_game_scene_character_run_at_this_frame(char_RP)
    char_LP["velocity_debug"][1] = char_LP["velocity"][1]
    char_LP["velocity_debug"][2] = char_LP["velocity"][2]
    if char_LP["height"] ~= "air" and LP_run_at_this_frame and not char_LP["physics_lock"] then
        if char_LP["friction"] == 0 then
            char_LP["velocity"][1] = char_LP["velocity"][1]
        else
            char_LP["velocity"][1] = char_LP["velocity"][1] - (char_LP["velocity"][1]/char_LP["friction"])
        end
        if math.abs(char_LP["velocity"][1]) < 0.001 then
            char_LP["velocity"][1] = 0
        end
    end
    for i = 1,#char_LP["projectile_front_table"] do
        local current_projectile = char_LP["projectile_front_table"][i]
        if current_projectile["friction_update_function"] then
            current_projectile["friction_update_function"]()
        end
    end
    for i = 1,#char_LP["projectile_back_table"] do
        local current_projectile = char_LP["projectile_back_table"][i]
        if current_projectile["friction_update_function"] then
            current_projectile["friction_update_function"]()
        end
    end
    char_RP["velocity_debug"][1] = char_RP["velocity"][1]
    char_RP["velocity_debug"][2] = char_RP["velocity"][2]
    if char_RP["height"] ~= "air" and RP_run_at_this_frame and not char_RP["physics_lock"] then
        if char_RP["friction"] == 0 then
            char_RP["velocity"][1] = char_RP["velocity"][1]
        else
            char_RP["velocity"][1] = char_RP["velocity"][1] - (char_RP["velocity"][1]/char_RP["friction"])
        end
        if math.abs(char_RP["velocity"][1]) < 0.001 then
            char_RP["velocity"][1] = 0
        end
    end
    for i = 1,#char_RP["projectile_front_table"] do
        local current_projectile = char_RP["projectile_front_table"][i]
        if current_projectile["friction_update_function"] then
            current_projectile["friction_update_function"]()
        end
    end
    for i = 1,#char_RP["projectile_back_table"] do
        local current_projectile = char_RP["projectile_back_table"][i]
        if current_projectile["friction_update_function"] then
            current_projectile["friction_update_function"]()
        end
    end
end
function update_game_scene_gravity()
    local char_LP = obj_char_game_scene_char_LP
    local char_RP = obj_char_game_scene_char_RP
    local LP_run_at_this_frame = common_game_scene_character_run_at_this_frame(char_LP)
    local RP_run_at_this_frame = common_game_scene_character_run_at_this_frame(char_RP)
    if char_LP["y"] == 0 then
        char_LP["velocity"][2] = math.min(char_LP["velocity"][2],0)
    elseif char_LP["y"] > 0 then
        char_LP["y"] = 0
        char_LP["velocity"][2] = 0
        char_LP["gravity_correction"] = 1
    elseif LP_run_at_this_frame and not char_LP["physics_lock"] then
        char_LP["velocity"][2] = char_LP["velocity"][2] + char_LP["gravity"]
    end
    for i = 1,#char_LP["projectile_front_table"] do
        local current_projectile = char_LP["projectile_front_table"][i]
        if current_projectile["gravity_update_function"] then
            current_projectile["gravity_update_function"]()
        end
    end
    for i = 1,#char_LP["projectile_back_table"] do
        local current_projectile = char_LP["projectile_back_table"][i]
        if current_projectile["gravity_update_function"] then
            current_projectile["gravity_update_function"]()
        end
    end
    if char_RP["y"] == 0 then
        char_RP["velocity"][2] = math.min(char_RP["velocity"][2],0)
    elseif char_RP["y"] > 0 then
        char_RP["y"] = 0
        char_RP["velocity"][2] = 0
        char_RP["gravity_correction"] = 1
    elseif RP_run_at_this_frame and not char_RP["physics_lock"] then
        char_RP["velocity"][2] = char_RP["velocity"][2] + char_RP["gravity"]
    end
    for i = 1,#char_RP["projectile_front_table"] do
        local current_projectile = char_RP["projectile_front_table"][i]
        if current_projectile["gravity_update_function"] then
            current_projectile["gravity_update_function"]()
        end
    end
    for i = 1,#char_RP["projectile_back_table"] do
        local current_projectile = char_RP["projectile_back_table"][i]
        if current_projectile["gravity_update_function"] then
            current_projectile["gravity_update_function"]()
        end
    end
end
function update_game_scene_application_table()
    -- application_table
    update_game_scene_application_table_validation()
    update_game_scene_camera_application_table()
    update_game_scene_wallstick_stage_obj_application_table()
    update_game_scene_wallstick_char_obj_application_table()
    update_game_scene_wallbreak_application_table()
end
function update_game_scene_application_table_validation()
    local obj_stage_main = obj_stage_game_scene_main
    local char_LP = obj_char_game_scene_char_LP
    local char_RP = obj_char_game_scene_char_RP
    if #obj_stage_main["wallstick_stage_obj_active_application_table"] > 1
    or #obj_stage_main["wallstick_char_obj_active_application_table"] > 1
    or (#obj_stage_main["wallstick_stage_obj_active_application_table"] > 0 and
    (char_LP["wallhurt_wallstick_on_side"] ~= 0 or
    char_RP["wallhurt_wallstick_on_side"] ~= 0))
    or (#obj_stage_main["wallstick_char_obj_active_application_table"] > 0 and
    (char_LP["state"] == "wallbreak_hurt" or
    char_RP["state"] == "wallbreak_hurt"))
    then
        print("Did you code a guarantee projectile that active after the owner was hurt?")
        print(
            "or you made a extremely fucking wired hurt animation that could cause both characters to be in wallstick state at the same frame?"
        )
        print(
            "These texts only show when you have a sync wallstick or wallbreak process that cause more than 1 wallstick or wallbreak effect at the same frame."
        )
        print(
            "You could do that but I won't code a wallstick with it since this would cause a sync wallstick or wallbreak."
        )
        print("That is a issue even arcsys deal it shity.")
        print("I would just ban the wallbreak/wallstick process with it. BTW I don't like guarantee projectile either")
        print("if you want do make the sync wallstick and wallbreak effect,this is a place to mod it.WALL#00000000")
    end
end
function update_game_scene_wallbreak_application_table()
    local obj_stage_main = obj_stage_game_scene_main
    if #obj_stage_main["wallbreak_active_application_table"] == 0 then
        return
    end
    if #obj_stage_main["wallbreak_active_application_table"] == 1 then
        obj_stage_main["wallbreak_active_application_table"][1]()
        obj_stage_main["wallbreak_active_application_table"] = {}
    elseif #obj_stage_main["wallbreak_active_application_table"] > 1 then
        obj_stage_main["wallbreak_active_application_table"] = {}
        print("if you want do make the sync wallstick and wallbreak effect,this is a place to mod it.WALL#00000001")
    end
end
function update_game_scene_wallstick_stage_obj_application_table()
    local obj_stage_main = obj_stage_game_scene_main
    local char_LP = obj_char_game_scene_char_LP
    local char_RP = obj_char_game_scene_char_RP
    if #obj_stage_main["wallstick_stage_obj_active_application_table"] == 0 then
        return
    end
    if #obj_stage_main["wallstick_stage_obj_active_application_table"] == 1 then
        if obj_stage_main["state"] == "wallbreak" then
            print("if you want do make the sync wallstick and wallbreak effect,this is a place to mod it.WALL#00000002")
            return
        end
        obj_stage_main["wallstick_stage_obj_active_application_table"][1]()
        obj_stage_main["wallstick_stage_obj_active_application_table"] = {}
    elseif #obj_stage_main["wallstick_stage_obj_active_application_table"] > 1 then
        obj_stage_main["wallstick_stage_obj_active_application_table"] = {}
        print("if you want do make the sync wallstick and wallbreak effect,this is a place to mod it.WALL#00000003")
    end
end
function update_game_scene_wallstick_char_obj_application_table()
    local obj_stage_main = obj_stage_game_scene_main
    local char_LP = obj_char_game_scene_char_LP
    local char_RP = obj_char_game_scene_char_RP
    if #obj_stage_main["wallstick_char_obj_active_application_table"] == 0 then
        char_LP["collision_move_available_cache"] = char_LP["collision_move_available"]
        char_RP["collision_move_available_cache"] = char_RP["collision_move_available"]
        return
    end
    if #obj_stage_main["wallstick_char_obj_active_application_table"] == 1 then
        if obj_stage_main["state"] == "wallbreak" then
            print("if you want do make the sync wallstick and wallbreak effect,this is a place to mod it.WALL#00000004")
            return
        end
        char_LP["collision_move_available_cache"] = char_LP["collision_move_available"]
        char_RP["collision_move_available_cache"] = char_RP["collision_move_available"]
        obj_stage_main["wallstick_char_obj_active_application_table"][1]()
        obj_stage_main["wallstick_char_obj_active_application_table"] = {}
    elseif #obj_stage_main["wallstick_char_obj_active_application_table"] > 1 then
        obj_stage_main["wallstick_char_obj_active_application_table"] = {}
        print("if you want do make the sync wallstick and wallbreak effect,this is a place to mod it.WALL#00000005")
    end
end
function update_game_scene_camera_application_table()
    local obj_stage_main = obj_stage_game_scene_main
    local obj_camera = obj_stage_game_scene_camera
    if #obj_stage_main["camera_active_application_table"] == 0 then
        return
    end
    if #obj_stage_main["camera_active_application_table"] == 1 then
        obj_stage_main["camera_active_application_table"][1]()
        obj_stage_main["camera_active_application_table"] = {}
    elseif #obj_stage_main["camera_active_application_table"] > 1 then
        -- 更新状态
        obj_stage_main["camera_active_application_table"] = {}
    end
end
function update_game_scene_test_and_apply_wallstick()
    local obj_camera = obj_stage_game_scene_camera
    local char_LP = obj_char_game_scene_char_LP
    local char_RP = obj_char_game_scene_char_RP
    update_game_scene_test_and_apply_wallstick_sub(char_LP,char_RP)
    update_game_scene_test_and_apply_wallstick_sub(char_RP,char_LP)
end
function update_game_scene_test_and_apply_wallstick_sub(obj_char_a,obj_char_b)
    local obj_stage_main = obj_stage_game_scene_main
    local obj_camera = obj_stage_game_scene_camera
    local obj_wallstick = obj_stage_game_scene_wallstick
    local wallstick_spwan_anchor_pos = common_game_scene_get_VFX_spawn_anchor(
        obj_char_a["player_side"]
    )["wallstick_spawn_anchor_pos"]
    local collision_side = 0
    local collision_side_cache = 0
    if obj_char_a["state"] ~= "hurt" and obj_char_a["state"] ~= "hurtstop" then
        return
    end
    if obj_char_a["wallhurt_wallstick_on_side"] ~= 0 then
        return
    end
    if obj_char_a["collision_move_available"][1] == 0 then
        collision_side = -1
    elseif obj_char_a["collision_move_available"][2] == 0 then
        collision_side = 1
    else
        return
    end
    if obj_char_a["collision_move_available_cache"][1] == 0 then
        collision_side_cache = -1
    elseif obj_char_a["collision_move_available_cache"][2] == 0 then
        collision_side_cache = 1
    end
    obj_wallstick[1] = math.abs(obj_wallstick[1])*collision_side
    obj_wallstick[5] = -collision_side*1.625
    -- wallstick_visual_effect
    if collision_side ~= 0 and collision_side ~= collision_side_cache then
        -- wallstick_stage_obj
        obj_wallstick[2] = obj_char_a["y"] - wallstick_spwan_anchor_pos[obj_char_a["height"]]
        -- wallstick
        if obj_char_a["wallhurt_wallstickable"] and collision_side ~= 0
        and obj_char_a["wallstick_gauge"][1] >= obj_char_a["wallstick_gauge"][2]
        then
            -- camera_shake
            obj_stage_main["camera_active_application_table"] = {}
            table.insert(
                obj_stage_main["camera_active_application_table"],
                function()
                    anim_stage_point_linear_game_scene_camera_shake_x,
                    anim_stage_point_linear_game_scene_camera_shake_y
                    = common_game_scene_wallstick_load_camera_shake_anim(0.9)
                    init_point_linear_anim_without(
                        obj_camera,anim_stage_point_linear_game_scene_camera_shake_x
                    )
                    init_point_linear_anim_without(
                        obj_camera,anim_stage_point_linear_game_scene_camera_shake_y
                    )
                    obj_camera["state"] = "active"
                end
            )
            -- onwall_hit_effect_stage_obj (确认进入wallstick状态)
            table.insert(
                obj_stage_main["wallstick_stage_obj_active_application_table"],
                function()
                    obj_wallstick[4] = 1
                    obj_wallstick["sprite_sheet"] = 1
                    obj_wallstick["pause_countdown"] = 60
                    init_frame_anim_with(
                        obj_wallstick,anim_state_frame_game_scene_wallstick_ease_in
                    )
                    obj_wallstick["state"] = "ease_in"
                end
            )
        -- not_engage_wallstick_but_shows_onwall_hit_effect_stage_obj
        else
            table.insert(
                obj_stage_main["wallstick_stage_obj_active_application_table"],
                function()
                    obj_wallstick[4] = 1
                    obj_wallstick["sprite_sheet"] = 0
                    obj_wallstick["pause_countdown"] = 0
                    init_frame_anim_with(
                        obj_wallstick,anim_state_frame_game_scene_wallstick_ease_in
                    )
                    obj_wallstick["state"] = "ease_in"
                end
            )
        end
    end
    -- wallstick_state_change
    if obj_char_a["wallhurt_wallstickable"] and collision_side ~= 0
    and obj_char_a["wallstick_gauge"][1] >= obj_char_a["wallstick_gauge"][2]
    then
        table.insert(
            obj_stage_main["wallstick_char_obj_active_application_table"],
            function()
                -- init_wallsitck
                obj_char_a[5] = -collision_side
                obj_char_a["state_cache"] = "wallstick"
                obj_char_a["state"] = "hurtstop"
                obj_char_a["wallhurt_wallstick_on_side"] = collision_side
                obj_char_a["physics_lock"] = true
                -- init_animation
                if obj_char_a["height"] == "air" then
                    obj_char_a["character_animation"] =
                    load_game_scene_anim_char_common_0_general_hurt_soft_knockdown_wallstick_air(obj_char_a)
                    init_character_anim_with(
                        obj_char_a,obj_char_a["character_animation"]
                    )
                else
                    obj_char_a["character_animation"] =
                    load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_wallstick_ground(obj_char_a)
                    init_character_anim_with(
                        obj_char_a,obj_char_a["character_animation"]
                    )
                end
                -- hitstop
                if obj_char_b["state"] ~= "hitstop" then
                    obj_char_b["state_cache"] = obj_char_b["state"]
                    obj_char_b["state"] = "hitstop"
                    obj_char_b["physics_lock"] = true
                end
                -- hit_hurt_blockstop_countdown
                obj_char_a["hit_hurt_blockstop_countdown"] = 30
                obj_char_a["last_hitstop_frame"] = 0
                obj_char_b["hit_hurt_blockstop_countdown"] = 30
                obj_char_b["last_hitstop_frame"] = 0
            end
        )
    end
end
function update_game_scene_game_speed_sub_frame()
    local char_LP = obj_char_game_scene_char_LP
    local char_RP = obj_char_game_scene_char_RP
    if char_LP["game_speed_force_0_countdown"] < 1
    and char_LP["game_speed_force_1_countdown"] < 1
    and char_LP["game_speed_subframe"] > char_LP["game_speed"]
    then
        char_LP["game_speed_subframe"] = 1
    end
    if char_RP["game_speed_force_0_countdown"] < 1
    and char_RP["game_speed_force_1_countdown"] < 1
    and char_RP["game_speed_subframe"] > char_RP["game_speed"]
    then
        char_RP["game_speed_subframe"] = 1
    end
end
function update_game_scene_HUD()
    local char_LP = obj_char_game_scene_char_LP
    local char_RP = obj_char_game_scene_char_RP
    -- round_timer
    update_game_scene_HUD_timer(obj_HUD_game_scene_timer)
    -- win_marks
    update_game_scene_HUD_win_marks(obj_HUD_game_scene_win_marks_LP)
    update_game_scene_HUD_win_marks(obj_HUD_game_scene_win_marks_RP)
    -- match_point
    update_game_scene_HUD_match_point(obj_HUD_game_scene_match_point_LP)
    update_game_scene_HUD_match_point(obj_HUD_game_scene_match_point_RP)
    -- positive_bonus
    update_game_scene_HUD_positive_bonus_text(obj_char_game_scene_char_LP,obj_HUD_game_scene_positive_bonus_text_LP)
    update_game_scene_HUD_positive_bonus_text(obj_char_game_scene_char_RP,obj_HUD_game_scene_positive_bonus_text_RP)
    -- overdrive
    update_game_scene_HUD_overdrive_text(obj_char_game_scene_char_LP,obj_HUD_game_scene_overdrive_text_LP)
    update_game_scene_HUD_overdrive_text(obj_char_game_scene_char_RP,obj_HUD_game_scene_overdrive_text_RP)
    update_game_scene_HUD_overdrive_timer(obj_char_game_scene_char_LP,obj_HUD_game_scene_overdrive_timer_LP)
    update_game_scene_HUD_overdrive_timer(obj_char_game_scene_char_RP,obj_HUD_game_scene_overdrive_timer_RP)
    update_game_scene_HUD_overdrive_brightness(obj_char_game_scene_char_LP)
    update_game_scene_HUD_overdrive_brightness(obj_char_game_scene_char_RP)
end
function update_game_scene_HUD_timer(timer_obj)
    local switch = {
        ["off"] = function()
        end,
        ["on"] = function()
            ROUND_TIMER[4] = ROUND_TIMER[4] - 1
            if ROUND_TIMER[4] < 0 then
                ROUND_TIMER[4] = 9
                ROUND_TIMER[3] = ROUND_TIMER[3] - 1
                if ROUND_TIMER[3] < 0 then
                    ROUND_TIMER[3] = 5
                    if ROUND_TIMER[2] > 0 then
                        ROUND_TIMER[2] = ROUND_TIMER[2] - 1
                    elseif ROUND_TIMER[1] > 0 then
                        ROUND_TIMER[1] = ROUND_TIMER[1] - 1
                        ROUND_TIMER[2] = 9
                    else
                        ROUND_TIMER[1] = 0
                        ROUND_TIMER[2] = 0
                        ROUND_TIMER[3] = 0
                        ROUND_TIMER[4] = 0
                    end
                end
            end
        end
    }
    local this_function = switch[timer_obj["state"]]
    if this_function then this_function() end
end
function update_game_scene_HUD_win_marks(win_marks_obj)
    local switch = {
        ["add_one"] = function()
            local side = win_marks_obj["side"]
            local target = win_marks_obj["target"]
            WIN_MARK[side] = math.min(WIN_MARK[side] + 0.05,target)
            if WIN_MARK[side] >= target then
                win_marks_obj["target"] = nil
                win_marks_obj["state"] = "off"
            end
        end,
        ["off"] = function()
        end
    }
    local this_function = switch[win_marks_obj["state"]]
    if this_function then this_function() end
end
function update_game_scene_HUD_match_point(match_point_obj)
    local side = match_point_obj["side"]
    local match_point_requirement = ROUND_FT - 1
    local anim = anim_UI_point_linear_game_scene_timer_ease_in_opacity_0_1
    local switch = {
        ["stop"] = function()
            -- if WIN_MARK[side] >= match_point_requirement then
            --     MATCH_POINT[side] = 1
            --     match_point_obj["state"] = "toggle"
            --     match_point_obj[4] = 0
            --     init_point_linear_anim_with(match_point_obj,anim)
            -- end
        end,
        ["toggle"] = function()
            point_linear_animator(match_point_obj,anim)
            if get_point_linear_anim_end_state(match_point_obj,anim) then
                match_point_obj["state"] = "stop"
                match_point_obj[4] = 1
            end
        end
    }
    local this_function = switch[match_point_obj["state"]]
    if this_function then this_function() end
end
function update_game_scene_HUD_positive_bonus_text(obj_char,text_obj)
    local anim_ease_in = anim_UI_point_linear_game_scene_timer_ease_in_opacity_0_1
    local anim_ease_out = anim_UI_point_linear_game_scene_timer_ease_out_opacity_1_0
    local positive_bonus = obj_char["positive_bonus"]
    local switch = {
        ["off"] = function()
            if positive_bonus then
                text_obj["state"] = "ease_in"
                init_point_linear_anim_with(text_obj,anim_ease_in)
            end
        end,
        ["ease_in"] = function()
            point_linear_animator(text_obj,anim_ease_in)
            if get_point_linear_anim_end_state(text_obj,anim_ease_in) then
                text_obj["state"] = "ready"
            end
        end,
        ["ready"] = function()
            if not positive_bonus then
                text_obj["state"] = "ease_out"
                init_point_linear_anim_with(text_obj,anim_ease_out)
            end
        end,
        ["ease_out"] = function()
            point_linear_animator(text_obj,anim_ease_out)
            if get_point_linear_anim_end_state(text_obj,anim_ease_out) then
                text_obj["state"] = "off"
            end
        end
    }
    local this_function = switch[text_obj["state"]]
    if this_function then this_function() end
end
function update_game_scene_HUD_overdrive_text(obj_char,text_obj)
    local anim_ease_in = anim_UI_point_linear_game_scene_timer_ease_in_opacity_0_1
    local anim_ease_out = anim_UI_point_linear_game_scene_timer_ease_out_opacity_1_0
    local overdrive_ready = obj_char["overdrive_gauge"][1] >= obj_char["overdrive_gauge"][2]
    local switch = {
        ["off"] = function()
            if overdrive_ready then
                text_obj["state"] = "ease_in"
                init_point_linear_anim_with(text_obj,anim_ease_in)
            end
        end,
        ["ease_in"] = function()
            point_linear_animator(text_obj,anim_ease_in)
            if get_point_linear_anim_end_state(text_obj,anim_ease_in) then
                text_obj["state"] = "ready"
            end
        end,
        ["ready"] = function()
            if not overdrive_ready then
                text_obj["state"] = "ease_out"
                init_point_linear_anim_with(text_obj,anim_ease_out)
            end
        end,
        ["ease_out"] = function()
            point_linear_animator(text_obj,anim_ease_out)
            if get_point_linear_anim_end_state(text_obj,anim_ease_out) then
                text_obj["state"] = "off"
            end
        end
    }
    local this_function = switch[text_obj["state"]]
    if this_function then this_function() end
end
function update_game_scene_HUD_overdrive_timer(obj_char,timer_obj)
    local overdrive_on = obj_char["overdrive_gauge"][3] == "on"
    local anim_ease_in = anim_UI_point_linear_game_scene_timer_ease_in_opacity_0_1
    local anim_ease_out = anim_UI_point_linear_game_scene_timer_ease_out_opacity_1_0
    local switch = {
        ["default"] = function()
            if overdrive_on then
                timer_obj["state"] = "ease_in"
                init_point_linear_anim_with(timer_obj,anim_ease_in)
            end
        end,
        ["ease_in"] = function()
            point_linear_animator(timer_obj,anim_ease_in)
            if get_point_linear_anim_end_state(timer_obj,anim_ease_in) then
                timer_obj["state"] = "active"
            elseif not overdrive_on then
                timer_obj["state"] = "ease_out"
                init_point_linear_anim_with(timer_obj,anim_ease_out)
            end
        end,
        ["active"] = function()
            if not overdrive_on then
                timer_obj["state"] = "ease_out"
                init_point_linear_anim_with(timer_obj,anim_ease_out)
            end
        end,
        ["ease_out"] = function()
            point_linear_animator(timer_obj,anim_ease_out)
            if get_point_linear_anim_end_state(timer_obj,anim_ease_out) then
                timer_obj["state"] = "default"
            elseif overdrive_on then
                timer_obj["state"] = "ease_in"
                init_point_linear_anim_with(timer_obj,anim_ease_in)
            end
        end
    }
    local this_function = switch[timer_obj["state"]]
    if this_function then this_function() end
end
function update_game_scene_HUD_overdrive_brightness(obj_char)
    local overdrive_on = obj_char["overdrive_gauge"][3] == "on"
    local anim_ease_in = anim_char_point_linear_game_scene_overdrive_brightness_ease_in
    local anim_ease_out = anim_char_point_linear_game_scene_overdrive_brightness_ease_out
    if obj_char["overdrive_brightness_state"] == nil then
        obj_char["overdrive_brightness_state"] = "default"
    end
    local switch = {
        ["default"] = function()
            if overdrive_on then
                obj_char["overdrive_brightness_state"] = "ease_in"
                obj_char["brightness"] = obj_char["brightness_const"]
                init_point_linear_anim_with(obj_char,anim_ease_in)
            end
        end,
        ["ease_in"] = function()
            point_linear_animator(obj_char,anim_ease_in)
            if get_point_linear_anim_end_state(obj_char,anim_ease_in) then
                obj_char["overdrive_brightness_state"] = "active"
                obj_char["brightness"] = obj_char["brightness_overdrive_const"]
            elseif not overdrive_on then
                obj_char["overdrive_brightness_state"] = "ease_out"
                obj_char["brightness"] = obj_char["brightness_overdrive_const"]
                init_point_linear_anim_with(obj_char,anim_ease_out)
            end
        end,
        ["active"] = function()
            if not overdrive_on then
                obj_char["overdrive_brightness_state"] = "ease_out"
                obj_char["brightness"] = obj_char["brightness_overdrive_const"]
                init_point_linear_anim_with(obj_char,anim_ease_out)
            end
        end,
        ["ease_out"] = function()
            point_linear_animator(obj_char,anim_ease_out)
            if get_point_linear_anim_end_state(obj_char,anim_ease_out) then
                obj_char["overdrive_brightness_state"] = "default"
                obj_char["brightness"] = obj_char["brightness_const"]
            elseif overdrive_on then
                obj_char["overdrive_brightness_state"] = "ease_in"
                obj_char["brightness"] = obj_char["brightness_const"]
                init_point_linear_anim_with(obj_char,anim_ease_in)
            end
        end
    }
    local this_function = switch[obj_char["overdrive_brightness_state"]]
    if this_function then this_function() end
end
-- rollback
-- 输入通过 rollback_netcode.lua 收发,预测/回滚算法见该文件注释。
-- before_ease_in/black_solid_ease_in/annoucer_ease_in/wallbreak这几段过场
-- 没有命中判定,只保持帧号和输入序列连续(不打快照,不做回滚);
-- 真正会修正错误预测、触发重新模拟的回滚只发生在 update_game_scene_rollback_online_match_main_core 里,
-- 由 update_game_scene_online_match_main 驱动。
-- 过场阶段用:收发+预测这一帧的对面输入,不打快照(过场没有命中判定,不需要回滚)
-- 联机对局"卡住等同步"的屏幕提示:淡入/保持,给intro阶段和main()共用,
-- 避免好几个update_block各自重复一遍HUD状态机代码。
function update_game_scene_rollback_online_match_stall_hud_show()
    local obj_sync_hud = obj_HUD_game_scene_rollback_data_synchronizing
    local function begin_stalling()
        init_point_linear_anim_with(
            obj_sync_hud,anim_UI_point_linear_game_scene_rollback_sync_ease_in_opacity_0_1
        )
        obj_sync_hud["state"] = "stalling"
    end
    local switch =
    {
        ["default"] = begin_stalling,
        ["ease_in"] = begin_stalling,
        ["holding"] = begin_stalling,
        ["ease_out"] = begin_stalling,
        ["stalling"] = function()
            point_linear_animator(
                obj_sync_hud,anim_UI_point_linear_game_scene_rollback_sync_ease_in_opacity_0_1
            )
        end,
    }
    switch[obj_sync_hud["state"]]()
end
-- 卡住结束后让提示ease_out,给intro阶段和main()共用
function update_game_scene_rollback_online_match_stall_hud_hide_if_needed()
    local obj_sync_hud = obj_HUD_game_scene_rollback_data_synchronizing
    local switch =
    {
        ["stalling"] = function()
            init_point_linear_anim_with(
                obj_sync_hud,anim_UI_point_linear_game_scene_rollback_sync_ease_out_opacity_1_0
            )
            obj_sync_hud["state"] = "ease_out"
        end,
        ["ease_out"] = function()
            point_linear_animator(
                obj_sync_hud,anim_UI_point_linear_game_scene_rollback_sync_ease_out_opacity_1_0
            )
            if get_point_linear_anim_end_state(
                obj_sync_hud,anim_UI_point_linear_game_scene_rollback_sync_ease_out_opacity_1_0
            ) then
                obj_sync_hud["state"] = "default"
            end
        end,
    }
    -- 其余状态(default/ease_in/holding)下本来就什么都不做是预期行为,这里保留安全判断
    local this_function = switch[obj_sync_hud["state"]]
    if this_function then this_function() end
end
-- 过场阶段用:收发+预测这一帧的对面输入,不打快照(过场没有命中判定,不需要回滚)。
-- 返回true表示这一帧正常推进(调用方应该照常跑剩下的过场逻辑,并让SCENE_TIMER+1);
-- 返回false表示预测窗口追不上,这一帧原地卡住(调用方应该直接return,
-- 跳过SCENE_TIMER自增和所有过场视觉/角色更新)。
--
-- 这是修复"双方异世界"问题的关键一环:之前这个函数完全没有节流,两边各自按自己的
-- 真实时钟推进intro阶段的帧号,只要其中一边实际的love.update()调用节奏比另一边快
-- (哪怕只快一点点,比如掉帧、vsync差异、系统调度抖动累积),intro结束、进入正式
-- 对局(main)时两边的ROLLBACK_CURRENT_FRAME就已经不对齐了——这个偏移量会一直带
-- 到对局里,导致"标着同一个帧号的两份记录"其实对应着双方完全不同的真实模拟时刻,
-- 也就是"双方异世界"(实测日志里frame=10时两边角色的动画计数器f已经差了25,
-- 正是这个偏移造成的)。现在intro阶段也套用和main()完全一样的节流规则
-- (rollback_is_synchronizing()),确保从握手完成那一刻起,两边的帧号就严格锁在
-- 同一个预测窗口内,不会在intro期间偷偷跑出偏移。
function update_game_scene_rollback_online_match_advance_intro_frame()
    rollback_receive_remote_inputs()
    local frame = ROLLBACK_CURRENT_FRAME
    if rollback_is_synchronizing() then
        -- 卡住期间每个真实帧都重新记录一次,内部会从input delay队列读取,
        -- 不会丢失卡住期间瞬间按下又松开的操作
        local local_packed = rollback_record_local_input(frame)
        rollback_send_local_input(frame,local_packed)
        rollback_apply_remote_input_for_frame(frame)
        update_game_scene_rollback_online_match_stall_hud_show()
        return false
    end
    update_game_scene_rollback_online_match_stall_hud_hide_if_needed()
    local local_packed = rollback_record_local_input(frame)
    rollback_send_local_input(frame,local_packed)
    rollback_apply_remote_input_for_frame(frame)
    -- 过场阶段从来不会被回滚重算(没有snapshot/restore),所以这里不用担心历史状态
    -- 还原的问题,只是单纯顺着每一帧各自的数据往前跑一次边缘检测——但仍然需要显式调用,
    -- 否则会继续吃之前input_sys.lua里"按真实帧算、比这一帧的网络数据晚了一拍"那个bug
    -- (过场阶段同样读取INPUT_SYS_CURRENT_COMMAND_STATE,比如annoucer_ease_in里
    -- 保存输入缓存的那几步)
    rollback_input_sys_drive_frame(frame)
    ROLLBACK_CURRENT_FRAME = frame + 1
    return true
end
-- online_match的确定性模拟核心,正常推进和回滚重新模拟都调用这一个函数。
-- 和training_main几乎一致,只是去掉了"训练模式假人"相关的DEBUG_TRAINNING_*覆盖逻辑
-- (在线对战双方都是真实玩家输入,不应该被这些调试开关影响),
-- 并且把SCENE_TIMER/场景遮罩循环这类纯表现、与命中判定无关的状态在重新模拟时跳过,
-- 避免回滚时被多算。
function update_game_scene_rollback_online_match_main_core(frame)
    -- 获得输入 更新角色 状态 速度 和 碰撞盒
    -- 更新VFX
    -- loop * COLLIDE_TICK
        -- 角色更新位置 1/COLLIDE_TICK
        -- 飞行道具更新位置 1/COLLIDE_TICK
        -- 检测pushbox 更新Y位置
        -- 检测pushbox 更新X位置 static_relocate_x
        -- 检测pushbox 更新X位置 dynamic_relocate_x
        -- 检测打击受击盒
            -- 如果命中 更新角色 状态 速度 和 碰撞盒 跳出loop
    -- 检测pushbox 更新Y位置
    -- 检测pushbox 更新X位置 static_relocate_x
    -- 检测pushbox 更新X位置 dynamic_relocate_x
    -- 删除已经命中的飞行道具
        -- 取整角色位置
    -- 取整飞行道具位置
    -- 更新HUD
    -- 更新场景
    if not ROLLBACK_RESIMULATING then
        state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
        SCENE_TIMER = SCENE_TIMER + 1
    end
    -- 按"这一帧"专属的数据跑一次边缘检测(是否刚按下/正在按住/刚松开),不管这是第一次
    -- 正常推进还是回滚之后第N次重新模拟这一帧,结果都只取决于frame自己的数据和
    -- rollback_snapshot_state/rollback_restore_state保存/还原的历史状态,详见
    -- rollback_netcode.lua里rollback_input_sys_drive_frame的注释
    rollback_input_sys_drive_frame(frame)
    local char_LP = obj_char_game_scene_char_LP
    local char_RP = obj_char_game_scene_char_RP
    -- 获得输入 更新角色 状态 速度 和 碰撞盒
    -- 会被game_speed限制
    state_machine_char_game_scene_char_LP_input_sys_cache()
    state_machine_char_game_scene_char_RP_input_sys_cache()
    state_machine_char_game_scene_char_LP_input_sys_cache_negative_edge()
    state_machine_char_game_scene_char_RP_input_sys_cache_negative_edge()
    common_game_scene_update_input_sys_direction(char_LP,char_RP)
    common_game_scene_update_input_sys_direction(char_RP,char_LP)
    -- game_speed_countdown
    -- countdown -> game_speed_application(last_frame) -> actual_use(apply_on_character_update_and_objects_intercation)
    common_update_game_scene_char_game_speed_abnormal_realtime_countdown(char_LP)
    common_update_game_scene_char_game_speed_abnormal_realtime_countdown(char_RP)
    common_game_scene_game_speed_apply_application()
    -- 更新角色
    -- -> uncommon_countdown -> uncommon_state_application(current_frame_by_character_update) -> actual_use(apply_on_objects_intercation)
    update_game_scene_char()
    local char_LP_velocity = char_LP["velocity"]
    local char_RP_velocity = char_RP["velocity"]
    local char_LP_final_game_speed = common_game_scene_get_character_effective_game_speed(char_LP)
    local char_RP_final_game_speed = common_game_scene_get_character_effective_game_speed(char_RP)
    -- 进行push box hit box hurt box的检测
    for i = 1,COLLIDE_TICK do
        -- 更新角色和飞行道具位置
        if char_LP["game_speed_force_0_countdown"] == 0 and not char_LP["physics_lock"] then
            -- 角色更新位置 1/COLLIDE_TICK
            char_LP["x"] = char_LP["x"] + char_LP_velocity[1]/(COLLIDE_TICK*char_LP_final_game_speed)
            char_LP["y"] = char_LP["y"] + char_LP_velocity[2]/(COLLIDE_TICK*char_LP_final_game_speed)
            -- RC更新位置 1/COLLIDE_TICK
            for i = 1,#char_LP["projectile_burst_RC_table"] do
                local current_projectile = char_LP["projectile_burst_RC_table"][i]
                current_projectile["x"] =
                current_projectile["x"] + current_projectile["velocity"][1]/(COLLIDE_TICK*char_LP_final_game_speed)
                current_projectile["y"] =
                current_projectile["y"] + current_projectile["velocity"][2]/(COLLIDE_TICK*char_LP_final_game_speed)
            end
            -- 飞行道具更新位置 1/COLLIDE_TICK
            for i = 1,#char_LP["projectile_front_table"] do
                local current_projectile = char_LP["projectile_front_table"][i]
                current_projectile["x"] =
                current_projectile["x"] + current_projectile["velocity"][1]/(COLLIDE_TICK*char_LP_final_game_speed)
                current_projectile["y"] =
                current_projectile["y"] + current_projectile["velocity"][2]/(COLLIDE_TICK*char_LP_final_game_speed)
            end
            for i = 1,#char_LP["projectile_back_table"] do
                local current_projectile = char_LP["projectile_back_table"][i]
                current_projectile["x"] =
                current_projectile["x"] + current_projectile["velocity"][1]/(COLLIDE_TICK*char_LP_final_game_speed)
                current_projectile["y"] =
                current_projectile["y"] + current_projectile["velocity"][2]/(COLLIDE_TICK*char_LP_final_game_speed)
            end
        end
        if char_RP["game_speed_force_0_countdown"] == 0 and not char_RP["physics_lock"] then
            -- 角色更新位置 1/COLLIDE_TICK
            char_RP["x"] = char_RP["x"] + char_RP_velocity[1]/(COLLIDE_TICK*char_RP_final_game_speed)
            char_RP["y"] = char_RP["y"] + char_RP_velocity[2]/(COLLIDE_TICK*char_RP_final_game_speed)
            -- RC更新位置 1/COLLIDE_TICK
            for i = 1,#char_RP["projectile_burst_RC_table"] do
                local current_projectile = char_RP["projectile_burst_RC_table"][i]
                current_projectile["x"] =
                current_projectile["x"] + current_projectile["velocity"][1]/(COLLIDE_TICK*char_RP_final_game_speed)
                current_projectile["y"] =
                current_projectile["y"] + current_projectile["velocity"][2]/(COLLIDE_TICK*char_RP_final_game_speed)
            end
            -- 飞行道具更新位置 1/COLLIDE_TICK
            for i = 1,#char_RP["projectile_front_table"] do
                local current_projectile = char_RP["projectile_front_table"][i]
                current_projectile["x"] =
                current_projectile["x"] + current_projectile["velocity"][1]/(COLLIDE_TICK*char_RP_final_game_speed)
                current_projectile["y"] =
                current_projectile["y"] + current_projectile["velocity"][2]/(COLLIDE_TICK*char_RP_final_game_speed)
            end
            for i = 1,#char_RP["projectile_back_table"] do
                local current_projectile = char_RP["projectile_back_table"][i]
                current_projectile["x"] =
                current_projectile["x"] + current_projectile["velocity"][1]/(COLLIDE_TICK*char_RP_final_game_speed)
                current_projectile["y"] =
                current_projectile["y"] + current_projectile["velocity"][2]/(COLLIDE_TICK*char_RP_final_game_speed)
            end
        end
        -- 检测pushbox 更新Y位置
        collision_pushbox_relocate_y(char_LP)
        collision_pushbox_relocate_y(char_RP)
        -- 检测pushbox 更新X位置 static_relocate_x
        collision_pushbox_stage_relocate_x(char_LP)
        collision_pushbox_stage_relocate_x(char_RP)
        collision_pushbox_state_relocate_in_character_x(char_LP,char_RP,obj_stage_game_scene_mid_collision_anchor)
        -- 检测pushbox 更新X位置 dynamic_relocate_x
        collision_pushbox_dynamic_normal_aabb_relocate_x(char_LP,char_RP)
        -- 更新飞行道具sub_frame位置
        for i = #char_LP["projectile_front_table"],1,-1 do -- 反向遍历，便于删除元素
            local current_projectile = char_LP["projectile_front_table"][i]
            current_projectile["update_sub_frame"]()
        end
        for i = #char_LP["projectile_back_table"],1,-1 do -- 反向遍历，便于删除元素
            local current_projectile = char_LP["projectile_back_table"][i]
            current_projectile["update_sub_frame"]()
        end
        for i = #char_RP["projectile_front_table"],1,-1 do -- 反向遍历，便于删除元素
            local current_projectile = char_RP["projectile_front_table"][i]
            current_projectile["update_sub_frame"]()
        end
        for i = #char_RP["projectile_back_table"],1,-1 do -- 反向遍历，便于删除元素
            local current_projectile = char_RP["projectile_back_table"][i]
            current_projectile["update_sub_frame"]()
        end
        -- enemy_interact_function
            -- strike_clash
            -- projectile_and_projectile_interaction
            -- interaction_with_enemy
        -- friendly_interact_function
            -- interaction_with_friendly
        -- 检测飞行道具人物交互
        for i = 1,#char_LP["projectile_burst_RC_table"] do
            local current_projectile = char_LP["projectile_burst_RC_table"][i]
            current_projectile["enemy_interact_function"]()
        end
        for i = 1,#char_RP["projectile_burst_RC_table"] do
            local current_projectile = char_RP["projectile_burst_RC_table"][i]
            current_projectile["enemy_interact_function"]()
        end
        -- projectile_interaction
        common_game_scene_projectile_pair_interact(
            {char_LP["projectile_front_table"],char_LP["projectile_back_table"]},
            {char_RP["projectile_front_table"],char_RP["projectile_back_table"]},
            common_update_game_scene_projetile_clash
        )
        common_game_scene_projectile_table_apply(
            {char_LP["projectile_front_table"],char_LP["projectile_back_table"]},
            function(current_projectile)
                if current_projectile["enemy_interact_function"] then
                    current_projectile["enemy_interact_function"]()
                end
            end
        )
        common_game_scene_projectile_table_apply(
            {char_RP["projectile_front_table"],char_RP["projectile_back_table"]},
            function(current_projectile)
                if current_projectile["enemy_interact_function"] then
                    current_projectile["enemy_interact_function"]()
                end
            end
        )
        common_game_scene_projectile_table_apply(
            {char_LP["projectile_front_table"],char_LP["projectile_back_table"]},
            function(current_projectile)
                if current_projectile["friendly_interact_function"] then
                    current_projectile["friendly_interact_function"]()
                end
            end
        )
        common_game_scene_projectile_table_apply(
            {char_RP["projectile_front_table"],char_RP["projectile_back_table"]},
            function(current_projectile)
                if current_projectile["friendly_interact_function"] then
                    current_projectile["friendly_interact_function"]()
                end
            end
        )
        -- 打击受击检测
        -- 检测投受击盒交互
        local LP_hurt_throw_accur = collision_throw_hit_confirm_test(char_RP,char_LP) -- (obj_hit,obj_hurt)
        local RP_hurt_throw_accur = collision_throw_hit_confirm_test(char_LP,char_RP)
        -- 检测打击受击盒交互
        if LP_hurt_throw_accur and not RP_hurt_throw_accur then
            char_RP["hit_function"](char_RP,char_LP) -- RP更新主动攻击状态
            char_RP["hurt_function"](char_RP,char_LP) -- RP更新被攻击状态
        end
        if RP_hurt_throw_accur and not LP_hurt_throw_accur then
            char_LP["hit_function"](char_LP,char_RP) -- LP更新主动攻击状态
            char_LP["hurt_function"](char_LP,char_RP) -- LP更新被攻击状态
        end
        if LP_hurt_throw_accur and RP_hurt_throw_accur then
            common_update_game_scene_char_throw_clash()
        end
        -- 保留双康后的LP_hurt_strike_accur RP_hurt_strike_accur
        local LP_hurt_strike_accur = collision_strike_hit_confirm_test(char_RP,char_LP) -- (obj_hit,obj_hurt)
        local RP_hurt_strike_accur = collision_strike_hit_confirm_test(char_LP,char_RP)
        -- 检测打击受击盒交互
        if LP_hurt_strike_accur then
            char_RP["hit_function"](char_RP,char_LP) -- RP更新主动攻击状态
        end
        if RP_hurt_strike_accur then
            char_LP["hit_function"](char_LP,char_RP) -- LP更新主动攻击状态
        end
        if LP_hurt_strike_accur then
            char_RP["hurt_function"](char_RP,char_LP) -- RP更新被攻击状态
        end
        if RP_hurt_strike_accur then
            char_LP["hurt_function"](char_LP,char_RP) -- LP更新被攻击状态
        end
        -- 检测双康
        if LP_hurt_strike_accur and RP_hurt_strike_accur then
            local obj_camera = obj_stage_game_scene_camera
            char_LP["hit_hurt_blockstop_countdown"] = 0
            char_RP["hit_hurt_blockstop_countdown"] = 0
            char_LP["hit_hurt_block_slowdown_countdown"] = 0
            char_RP["hit_hurt_block_slowdown_countdown"] = 0
            common_game_scene_game_speed_load_application(
                char_LP,{1,1,1,0,0,0}
            )
            common_game_scene_game_speed_load_application(
                char_RP,{1,1,1,0,0,0}
            )
            obj_camera["state"] = "main"
            obj_camera["enclose_percentage"] = 0.0
            obj_camera["enclose_position_offset"] = {0,0,0}
        end
        -- 检测相杀
        if collision_strike_hitbox_clash_test() then
            common_update_game_scene_char_strike_clash()
        end
        -- 检测pushbox 更新Y位置
        collision_pushbox_relocate_y(char_LP)
        collision_pushbox_relocate_y(char_RP)
        -- 检测pushbox 更新X位置 static_relocate_x
        collision_pushbox_stage_relocate_x(char_LP)
        collision_pushbox_stage_relocate_x(char_RP)
        collision_pushbox_state_relocate_in_character_x(char_LP,char_RP,obj_stage_game_scene_mid_collision_anchor)
        -- 检测pushbox 更新X位置 dynamic_relocate_x
        collision_pushbox_dynamic_normal_aabb_relocate_x(char_LP,char_RP)
    end
    -- 检测pushbox 更新Y位置
    collision_pushbox_relocate_y(char_LP)
    collision_pushbox_relocate_y(char_RP)
    -- 检测pushbox 更新X位置 static_relocate_x
    collision_pushbox_stage_relocate_x(char_LP)
    collision_pushbox_stage_relocate_x(char_RP)
    collision_pushbox_state_relocate_in_character_x(char_LP,char_RP,obj_stage_game_scene_mid_collision_anchor)
    -- 检测pushbox 更新X位置 dynamic_relocate_x
    collision_pushbox_dynamic_normal_aabb_relocate_x(char_LP,char_RP)
    -- 更新阻力
    update_game_scene_friction()
    -- 更新角色重力方向速度
    update_game_scene_gravity()
    -- 更新sub_frame
    update_game_scene_game_speed_sub_frame()
    -- 更新上墙
    update_game_scene_test_and_apply_wallstick()
    -- 更新application_table
    update_game_scene_application_table()
    -- 更新场景
    update_game_scene_stage()
    -- 更新HUD
    update_game_scene_HUD()
    -- 更新角色DEBUG信息
    update_character_frame_adv_info_init(obj_char_game_scene_char_LP,obj_char_game_scene_char_RP)
    update_character_frame_adv_info_init(obj_char_game_scene_char_RP,obj_char_game_scene_char_LP)
    update_character_frame_info(obj_char_game_scene_char_LP,obj_char_game_scene_char_RP)
    update_character_frame_info(obj_char_game_scene_char_RP,obj_char_game_scene_char_LP)
    if obj_stage_game_scene_main["state"] == "wallbreak" then
        current_update_block = update_game_scene_online_match_wallbreak
    end
end