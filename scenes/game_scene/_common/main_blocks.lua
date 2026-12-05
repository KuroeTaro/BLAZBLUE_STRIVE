-- GAME_MODE 只使用 _scene_config 里的全局常量 GAME_MODE_*, 这里不再定义同义局部变量
-- 开发期: 断线超时后进占位场景(占位场景只有 DEV_MODE 能进, 正式版停在断连提示,
-- 等新的 start_scene 做好后再接正式流程)
function DEV_enter_placeholder_scene()
    if load_placeholder_scene_prep == nil then
        require("scenes/placeholder_scene/load_function")
    end
    print("[net] 断线超时, 进入 placeholder_scene")
    load_placeholder_scene_prep()
    load_scene_prep_routine()
end
-- side_update
local function update_game_scene_match_black_solid_pause_offline()
    SCENE_TIMER = SCENE_TIMER + 1
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    -- 状态出口
    if SCENE_TIMER >= 5 then
        SCENE_TIMER = 0
        init_point_linear_anim_with(
            obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0
        )
        if not TRAINING_MODE_CONFIG["announcer"] then
            GAME_SCENE_STATE = "black_solid_ease_in"
            current_update_block = update_game_scene_round_black_solid_ease_in
            common_game_scene_HUD_toggle_dynamic(1)
        else
            GAME_SCENE_STATE = "annoucer_ease_in"
            current_update_block = update_game_scene_round_annoucer_ease_in
            common_game_scene_HUD_toggle_ease_in(1)
            play_obj_audio(audio_SFX_game_scene_common["annoucer_ease_in"])
        end
    end
end
local function update_game_scene_match_black_solid_pause_online()
    SCENE_TIMER = SCENE_TIMER + 1
    update_game_scene_HUD_log_network(obj_HUD_game_scene_log)
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    -- 黑屏期间只收包/推进握手, 不推进仿真
    network_poll()
    if not NETWORK.net:started(love.timer.getTime()) then
        return
    end
    if SCENE_TIMER >= 5 then
        SCENE_TIMER = 0
        init_point_linear_anim_with(
            obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0
        )
        if not TRAINING_MODE_CONFIG["announcer"] then
            GAME_SCENE_STATE = "black_solid_ease_in"
            current_update_block = update_game_scene_round_black_solid_ease_in
            common_game_scene_HUD_toggle_dynamic(1)
        else
            GAME_SCENE_STATE = "annoucer_ease_in"
            current_update_block = update_game_scene_round_annoucer_ease_in
            common_game_scene_HUD_toggle_ease_in(1)
            play_obj_audio(audio_SFX_game_scene_common["annoucer_ease_in"])
        end
    end
end
function update_game_scene_match_black_solid_pause()
    local switch = {
        [GAME_MODE_OFFLINE_TRAINING] = update_game_scene_match_black_solid_pause_offline,
        [GAME_MODE_OFFLINE_MATCH] = update_game_scene_match_black_solid_pause_offline,
        [GAME_MODE_ONLINE_MATCH] = update_game_scene_match_black_solid_pause_online,
        [GAME_MODE_ONLINE_TRAINING] = update_game_scene_match_black_solid_pause_online,
        [GAME_MODE_REPLAY] = update_game_scene_match_black_solid_pause_offline,
        [GAME_MODE_DEV_CASE] = update_game_scene_match_black_solid_pause_offline,
    }
    local fn = switch[GAME_MODE]
    if fn == nil then
        -- 缺省不兜底: 没定义的 GAME_MODE 直接报错, 暴露调用位置
        error("update_game_scene_match_black_solid_pause: 未定义的 GAME_MODE=" .. tostring(GAME_MODE))
    end
    fn()
end
function update_game_scene_match_animation_ease_in()
    if game_mode_is_online() then
        update_game_scene_match_animation_ease_in_online()
    else
        update_game_scene_match_animation_ease_in_offline()
    end
end
function update_game_scene_match_animation_ease_in_offline()
end
function update_game_scene_match_animation_ease_out()
    if game_mode_is_online() then
        update_game_scene_match_animation_ease_out_online()
    else
        update_game_scene_match_animation_ease_out_offline()
    end
end
function update_game_scene_match_animation_ease_out_offline()
end
function update_game_scene_match_animation_ease_in_online()
end
function update_game_scene_match_animation_ease_out_online()
end
function update_game_scene_match_animation_ease_in_online()
end
function update_game_scene_match_animation_ease_out()
end
function update_game_scene_round_black_solid_ease_in()
    if game_mode_is_online() then
        update_game_scene_round_black_solid_ease_in_online()
    else
        update_game_scene_round_black_solid_ease_in_offline()
    end
end
function update_game_scene_round_black_solid_ease_in_offline()
    SCENE_TIMER = SCENE_TIMER + 1
    update_game_scene_HUD_log_network(obj_HUD_game_scene_log)
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    update_game_scene_char()
    point_linear_animator(
        obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0
    )
    -- 状态出口
    if SCENE_TIMER >= 5
    and get_point_linear_anim_end_state(
        obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0
    )
    then
        SCENE_TIMER = 0
        GAME_SCENE_STATE = "main"
        reset_game_scene_HUD_log_connected()
        current_update_block = update_game_scene_main
        obj_char_game_scene_char_LP["state"] = "5_stand_idle"
        obj_char_game_scene_char_RP["state"] = "5_stand_idle"
    end
end
function update_game_scene_round_black_solid_ease_in_online()
    SCENE_TIMER = SCENE_TIMER + 1
    update_game_scene_HUD_log_network(obj_HUD_game_scene_log)
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    update_game_scene_char()
    point_linear_animator(
        obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0
    )
    -- 状态出口
    if SCENE_TIMER >= 5
    and get_point_linear_anim_end_state(
        obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0
    )
    then
        SCENE_TIMER = 0
        GAME_SCENE_STATE = "main"
        reset_game_scene_HUD_log_connected()
        current_update_block = update_game_scene_main
        obj_char_game_scene_char_LP["state"] = "5_stand_idle"
        obj_char_game_scene_char_RP["state"] = "5_stand_idle"
    end
end
function update_game_scene_round_black_solid_ease_out()
    if game_mode_is_online() then
        update_game_scene_round_black_solid_ease_out_online()
    else
        update_game_scene_round_black_solid_ease_out_offline()
    end
end
function update_game_scene_round_black_solid_ease_out_offline()
end
function update_game_scene_round_annoucer_ease_in()
    if game_mode_is_online() then
        update_game_scene_round_annoucer_ease_in_online()
    else
        update_game_scene_round_annoucer_ease_in_offline()
    end
end
function update_game_scene_round_annoucer_ease_in_offline()
    SCENE_TIMER = SCENE_TIMER + 1
    update_game_scene_HUD_log_network(obj_HUD_game_scene_log)
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    update_game_scene_char()
    if SCENE_TIMER <= 5 then
        point_linear_animator(
            obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0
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
        GAME_SCENE_STATE = "main"
        -- 改变char_LP RP的状态到可运行
        reset_game_scene_HUD_log_connected()
        current_update_block = update_game_scene_main
        obj_char_game_scene_char_LP["state"] = "5_stand_idle"
        obj_char_game_scene_char_RP["state"] = "5_stand_idle"
        obj_char_game_scene_char_LP["input_sys_state"] = "load" -- none_save_load
        obj_char_game_scene_char_RP["input_sys_state"] = "load" -- none_save_load
        obj_char_game_scene_char_LP["input_sys_state_negative_edge"] = "load" -- none_save_load
        obj_char_game_scene_char_RP["input_sys_state_negative_edge"] = "load" -- none_save_load
        update_game_scene_main()
        -- HUD
        common_game_scene_HUD_toggle_dynamic(1)
        common_game_scene_HUD_toggle_ease_in(0)
        common_game_scene_HUD_timer_reset()
        obj_HUD_game_scene_timer["state"] = "off"
    end
end
function update_game_scene_round_annoucer_ease_in_online()
    SCENE_TIMER = SCENE_TIMER + 1
    update_game_scene_HUD_log_network(obj_HUD_game_scene_log)
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    update_game_scene_char()
    if SCENE_TIMER <= 5 then
        point_linear_animator(
            obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0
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
        GAME_SCENE_STATE = "main"
        -- 改变char_LP RP的状态到可运行
        reset_game_scene_HUD_log_connected()
        current_update_block = update_game_scene_main
        obj_char_game_scene_char_LP["state"] = "5_stand_idle"
        obj_char_game_scene_char_RP["state"] = "5_stand_idle"
        obj_char_game_scene_char_LP["input_sys_state"] = "load" -- none_save_load
        obj_char_game_scene_char_RP["input_sys_state"] = "load" -- none_save_load
        obj_char_game_scene_char_LP["input_sys_state_negative_edge"] = "load" -- none_save_load
        obj_char_game_scene_char_RP["input_sys_state_negative_edge"] = "load" -- none_save_load
        update_game_scene_main()
        -- HUD
        common_game_scene_HUD_toggle_dynamic(1)
        common_game_scene_HUD_toggle_ease_in(0)
        common_game_scene_HUD_timer_reset()
        obj_HUD_game_scene_timer["state"] = "off"
    end
end
function update_game_scene_round_black_solid_ease_out_online()
end
function update_game_scene_round_annoucer_ease_in()
    SCENE_TIMER = SCENE_TIMER + 1
    update_game_scene_HUD_log_network(obj_HUD_game_scene_log)
    state_machine_UI_game_scene_movie_cover_loop(obj_UI_game_scene_movie_cover)
    update_game_scene_char()
    if SCENE_TIMER <= 5 then
        point_linear_animator(
            obj_UI_game_scene_black_solid,anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0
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
        GAME_SCENE_STATE = "main"
        -- 改变char_LP RP的状态到可运行
        reset_game_scene_HUD_log_connected()
        current_update_block = update_game_scene_main
        obj_char_game_scene_char_LP["state"] = "5_stand_idle"
        obj_char_game_scene_char_RP["state"] = "5_stand_idle"
        obj_char_game_scene_char_LP["input_sys_state"] = "load" -- none_save_load
        obj_char_game_scene_char_RP["input_sys_state"] = "load" -- none_save_load
        obj_char_game_scene_char_LP["input_sys_state_negative_edge"] = "load" -- none_save_load
        obj_char_game_scene_char_RP["input_sys_state_negative_edge"] = "load" -- none_save_load
        update_game_scene_main()
        -- HUD
        common_game_scene_HUD_toggle_dynamic(1)
        common_game_scene_HUD_toggle_ease_in(0)
        common_game_scene_HUD_timer_reset()
        obj_HUD_game_scene_timer["state"] = "off"
    end
end
function update_game_scene_round_annoucer_ease_out()
    if game_mode_is_online() then
        update_game_scene_round_annoucer_ease_out_online()
    else
        update_game_scene_round_annoucer_ease_out_offline()
    end
end
function update_game_scene_round_annoucer_ease_out_offline()
end
-- main_update
local function update_game_scene_main_offline()
    update_game_scene_core()
    update_game_scene_presentation()
end
function update_game_scene_round_annoucer_ease_out_online()
end
-- main_update
local function update_game_scene_main_offline()
    update_game_scene_core()
    update_game_scene_presentation()
end
local function update_game_scene_main_online()
    network_update()
    update_game_scene_presentation()
    -- 超时断连: "已断连"提示显示满 NETWORK_LINK_TIMEOUT_HOLD 后, 开发者模式下自动离开场景
    if DEV_MODE and NETWORK_LINK ~= nil and NETWORK_LINK.state == "timeout"
    and NETWORK_LINK.timeout_at ~= nil
    and not NETWORK_LINK.leaving
    and (love.timer.getTime() - NETWORK_LINK.timeout_at) >= NETWORK_LINK_TIMEOUT_HOLD then
        NETWORK_LINK.leaving = true
        DEV_enter_placeholder_scene()
    end
end
local function update_game_scene_main_replay()
    -- 回放: 按帧喂入录制的输入后推进仿真(阶段9实现)
    update_game_scene_core()
    update_game_scene_presentation()
end
function update_game_scene_main()
    local switch = {
        [GAME_MODE_OFFLINE_TRAINING] = update_game_scene_main_offline,
        [GAME_MODE_OFFLINE_MATCH] = update_game_scene_main_offline,
        [GAME_MODE_ONLINE_MATCH] = update_game_scene_main_online,
        [GAME_MODE_ONLINE_TRAINING] = update_game_scene_main_online,
        [GAME_MODE_REPLAY] = update_game_scene_main_replay,
        [GAME_MODE_DEV_CASE] = update_game_scene_main_offline,
    }
    local fn = switch[GAME_MODE]
    if fn == nil then
        error("update_game_scene_main: 未定义的 GAME_MODE=" .. tostring(GAME_MODE))
    end
    fn()
end
function update_game_scene_core()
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
    -- wallbreak 是仿真的一个相位, 不再切换 update_block(否则回滚无法撤销)
    if obj_stage_game_scene_main["state"] == "wallbreak" then
        update_game_scene_wallbreak()
        return
    end
    local char_LP = obj_char_game_scene_char_LP
    local char_RP = obj_char_game_scene_char_RP
    -- 训练模式功能 用来设置开局位置的快捷按钮
    if game_mode_is_training() and DEV_DEBUG_TRAINNING_SPAWN_STATE == "Pressing"
    and DEV_DEBUG_TRAINNING_TOGGLE then
        SCENE_TIMER = 5
        common_game_scene_init_chars_trainning()
        current_update_block = update_game_scene_match_black_solid_pause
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
    -- 开发者训练模式功能 设置防御和受身
    if game_mode_dev_training_active() and DEV_DEBUG_TRAINNING_TOGGLE then
        INPUT_SYS_CURRENT_COMMAND_STATE["R"]["left"] = "Released"
        INPUT_SYS_CURRENT_COMMAND_STATE["R"]["right"] = "Released"
        INPUT_SYS_CURRENT_COMMAND_STATE["R"]["up"] = "Released"
        INPUT_SYS_CURRENT_COMMAND_STATE["R"]["down"] = "Released"
        if DEV_DEBUG_TRAINNING_HEIGHT == 2 then
            INPUT_SYS_CURRENT_COMMAND_STATE["R"]["down"] = "Holding"
        elseif DEV_DEBUG_TRAINNING_HEIGHT == 8 then
            INPUT_SYS_CURRENT_COMMAND_STATE["R"]["up"] = "Holding"
        end
        obj_char_game_scene_char_RP["direction_input"] = DEV_DEBUG_TRAINNING_HEIGHT
        if obj_char_game_scene_char_RP["state"] == "wallstick" or
        obj_char_game_scene_char_RP["state"] == "knockdown" then
            obj_char_game_scene_char_RP["direction_input"] = DEV_DEBUG_TRAINNING_WALLSTICK_SOFT_RECOVER_POS
        end
    end
    -- game_speed_countdown
    -- countdown -> game_speed_application(last_frame) -> actual_use(apply_on_character_update_and_objects_intercation)
    common_game_scene_update_char_game_speed_abnormal_realtime_countdown(char_LP)
    common_game_scene_update_char_game_speed_abnormal_realtime_countdown(char_RP)
    common_game_scene_game_speed_apply_application()
    -- 更新角色
    -- -> uncommon_countdown -> uncommon_state_application(current_frame_by_character_update) -> actual_use(apply_on_objects_intercation)
    update_game_scene_char()
    -- 开发者训练模式功能 设置防御
    if game_mode_dev_training_active() and DEV_DEBUG_TRAINNING_TOGGLE then
        if DEV_DEBUG_TRAINNING_BLOCK ~= 0 and obj_char_game_scene_char_RP["hurt_state_target"] == "idle" then
            if DEV_DEBUG_TRAINNING_HEIGHT == 2 then
                obj_char_game_scene_char_RP["direction_input"] = 1
            elseif DEV_DEBUG_TRAINNING_HEIGHT == 5 then
                obj_char_game_scene_char_RP["direction_input"] = 4
            elseif DEV_DEBUG_TRAINNING_HEIGHT == 8 then
                obj_char_game_scene_char_RP["direction_input"] = 4
            end
            if DEV_DEBUG_TRAINNING_BLOCK == 2 then
                INPUT_SYS_CURRENT_COMMAND_STATE["R"]["correction_left"] = "Holding"
                INPUT_SYS_CURRENT_COMMAND_STATE["R"]["correction_right"] = "Holding"
            end
        end
        if DEV_DEBUG_TRAINNING_COUNTER and obj_char_game_scene_char_RP["hurt_state_target"] ~= "unblock" then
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
        -- 开发者训练模式功能 拆投
        if (game_mode_dev_training_active() and DEV_DEBUG_TRAINNING_THROW_CLASH
        and DEV_DEBUG_TRAINNING_TOGGLE) then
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
    -- HUD 是表现层, 在 update_game_scene_presentation 里更新(不参与回滚)
    -- 更新角色DEBUG信息(只在开发者模式; 两端构建相同 => 推进一致, 不影响回滚)
    if DEV_MODE then
        DEV_debug_game_scene_dev_frame_update(obj_char_game_scene_char_LP,obj_char_game_scene_char_RP)
    end
end
function update_game_scene_wallbreak()
    local obj_stage_main = obj_stage_game_scene_main
    if game_mode_dev_training_active()
    and DEV_DEBUG_TRAINNING_SPAWN_STATE == "Pressing"
    and DEV_DEBUG_TRAINNING_TOGGLE then
        SCENE_TIMER = 5
        common_game_scene_init_chars_trainning()
        current_update_block = update_game_scene_match_black_solid_pause
        return
    end
    update_game_scene_stage_wallbreak()
    if get_stage_anim_end_state(
        obj_stage_main,anim_stage_game_scene_wallbreak_main
    ) then
        common_game_scene_apply_positive_bonus(
            obj_stage_main["wallbreak_hit_side_obj_char"]
        )
        load_game_scene_stage_apply_wallbreak_end_init(
            obj_stage_main["wallbreak_hit_side_obj_char"],
            obj_stage_main["wallbreak_hurt_side_obj_char"]
        )
    end
end
function update_game_scene_presentation_offline()
    update_game_scene_HUD()
end
function update_game_scene_presentation_online()
    -- 表现层不允许消耗判定随机流
    local prev_mode = NETWORK.rng_mode
    NETWORK.rng_mode = "fx"
    update_game_scene_HUD()
    NETWORK.rng_mode = prev_mode
end
function update_game_scene_presentation()
    if game_mode_is_online() then
        update_game_scene_presentation_online()
    else
        update_game_scene_presentation_offline()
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
        network_command_execute(obj_stage_main["wallbreak_active_application_table"][1])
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
        network_command_execute(obj_stage_main["wallstick_stage_obj_active_application_table"][1])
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
        network_command_execute(obj_stage_main["wallstick_char_obj_active_application_table"][1])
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
        network_command_execute(obj_stage_main["camera_active_application_table"][1])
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
            network_cmd_wallstick_camera(0.9)
            -- onwall_hit_effect_stage_obj (确认进入wallstick状态)
            network_cmd_wallstick_visual(1,60)
        -- not_engage_wallstick_but_shows_onwall_hit_effect_stage_obj
        else
            network_cmd_wallstick_visual(0,0)
        end
    end
    -- wallstick_state_change
    if obj_char_a["wallhurt_wallstickable"] and collision_side ~= 0
    and obj_char_a["wallstick_gauge"][1] >= obj_char_a["wallstick_gauge"][2]
    then
        network_cmd_wallstick_enter(obj_char_a["player_side"],collision_side)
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
    -- 亮度由 overdrive_brightness VFX 在仿真里更新(不再在这里写角色字段)
    update_game_scene_HUD_overdrive_timer(obj_char_game_scene_char_LP,obj_HUD_game_scene_overdrive_timer_LP)
    update_game_scene_HUD_overdrive_timer(obj_char_game_scene_char_RP,obj_HUD_game_scene_overdrive_timer_RP)
    -- 联机状态 HUD
    update_game_scene_HUD_log_network(obj_HUD_game_scene_log)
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
function update_game_scene_HUD_log_network(obj)
    if not game_mode_is_online() then
        return
    end
    -- 目标: 只在 main 显示; connected 隐藏, reconnecting/重同步显示 0, timeout 显示 1
    local target = "connected"
    local link = NETWORK_LINK
    if current_update_block == update_game_scene_main and link ~= nil then
        if link.state == "timeout" then
            target = "disconnected"
        elseif link.state ~= "connected" then
            target = "connecting"
        end
    end
    local anim_in = anim_UI_point_linear_game_scene_common_ease_in_opacity_0_1
    local anim_out = anim_UI_point_linear_game_scene_common_ease_out_opacity_1_0
    local want_sprite = 0
    if target == "disconnected" then
        want_sprite = 1
    end
    local state = obj["state"]
    if state == "off" then
        obj["animating"] = false
        if target ~= "connected" then
            obj[8] = want_sprite
            init_point_linear_anim_with(obj,anim_in)
            obj["state"] = "ease_in"
            obj["animating"] = true
        end
        return
    end
    if state == "ease_in" then
        point_linear_animator(obj,anim_in)
        if get_point_linear_anim_end_state(obj,anim_in) then
            obj[4] = 1
            obj["animating"] = false
            if target == "connected" or (target == "disconnected" and obj[8] ~= 1)
            or (target == "connecting" and obj[8] ~= 0) then
                init_point_linear_anim_with(obj,anim_out)
                obj["state"] = "ease_out"
                obj["animating"] = true
            else
                obj["state"] = "on"
            end
        end
        return
    end
    if state == "on" then
        obj["animating"] = false
        if target == "connected" or (target == "disconnected" and obj[8] ~= 1)
        or (target == "connecting" and obj[8] ~= 0) then
            init_point_linear_anim_with(obj,anim_out)
            obj["state"] = "ease_out"
            obj["animating"] = true
        end
        return
    end
    if state == "ease_out" then
        point_linear_animator(obj,anim_out)
        if get_point_linear_anim_end_state(obj,anim_out) then
            obj[4] = 0
            obj["animating"] = false
            obj["state"] = "off"
            if target ~= "connected" then
                obj[8] = want_sprite
                init_point_linear_anim_with(obj,anim_in)
                obj["state"] = "ease_in"
                obj["animating"] = true
            end
        end
    end
end
-- 每次 round 切入 main 之前调用: 强制回到 connected(隐藏)
function reset_game_scene_HUD_log_connected()
    local obj = obj_HUD_game_scene_log
    if obj == nil then
        return
    end
    obj[4] = 0
    obj[8] = 0
    obj["state"] = "off"
    obj["animating"] = false
    obj["LCT"][4] = -1
    obj["LCD"][4] = 0
end
