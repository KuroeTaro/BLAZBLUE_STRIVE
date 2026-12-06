-- 应用队列命令(替代闭包队列, 让队列本身是可快照的纯数据)
-- 队列里的每一项是 {kind = "...", ...}; 执行入口 simulation_game_scene_command_execute
local simulation_game_scene_command_execute
local simulation_game_scene_cmd_camera
local simulation_game_scene_cmd_wallstick_camera
local simulation_game_scene_cmd_wallstick_visual
local simulation_game_scene_cmd_wallstick_enter
local simulation_game_scene_cmd_wallbreak
local function command_side_char(side)
    if side == "L" then
        return obj_char_game_scene_char_LP
    end
    return obj_char_game_scene_char_RP
end
function simulation_game_scene_command_execute(cmd)
    if type(cmd) == "function" then
        cmd()
        return
    end
    if type(cmd) ~= "table" then
        return
    end
    local kind = cmd.kind
    if kind == "camera" then
        local camera = obj_stage_game_scene_camera
        if cmd.x ~= nil then
            anim_stage_point_linear_game_scene_camera_shake_x = cmd.x
            init_point_linear_anim_without(camera,cmd.x)
        end
        if cmd.y ~= nil then
            anim_stage_point_linear_game_scene_camera_shake_y = cmd.y
            init_point_linear_anim_without(camera,cmd.y)
        end
        if cmd.enclosing ~= nil then
            anim_stage_point_linear_game_scene_camera_enclosing = cmd.enclosing
            init_point_linear_anim_without(camera,cmd.enclosing)
        end
        if cmd.offset ~= nil then
            camera["enclose_position_offset"] = cmd.offset
        end
        camera["state"] = "active"
    elseif kind == "wallstick_camera" then
        local camera = obj_stage_game_scene_camera
        anim_stage_point_linear_game_scene_camera_shake_x,
        anim_stage_point_linear_game_scene_camera_shake_y
        = common_game_scene_wallstick_load_camera_shake_anim(cmd.multiplier)
        init_point_linear_anim_without(
            camera,anim_stage_point_linear_game_scene_camera_shake_x
        )
        init_point_linear_anim_without(
            camera,anim_stage_point_linear_game_scene_camera_shake_y
        )
        camera["state"] = "active"
    elseif kind == "wallstick_visual" then
        local wallstick = obj_stage_game_scene_wallstick
        wallstick[4] = 1
        wallstick["sprite_sheet"] = cmd.sprite_sheet
        wallstick["pause_countdown"] = cmd.pause
        init_frame_anim_with(
            wallstick,anim_state_frame_game_scene_wallstick_ease_in
        )
        wallstick["state"] = "ease_in"
    elseif kind == "wallstick_enter" then
        local obj_char_a = command_side_char(cmd.side)
        local obj_char_b = command_side_char((cmd.side == "L") and "R" or "L")
        local collision_side = cmd.collision_side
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
        else
            obj_char_a["character_animation"] =
            load_game_scene_anim_char_common_0_general_hurt_hard_knockdown_wallstick_ground(obj_char_a)
        end
        init_character_anim_with(
            obj_char_a,obj_char_a["character_animation"]
        )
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
    elseif kind == "wallbreak" then
        local hit_side_obj_char = command_side_char(cmd.hit_side)
        local hurt_side_obj_char = command_side_char(cmd.hurt_side)
        common_game_scene_apply_wallbreak_damage(hurt_side_obj_char)
        load_game_scene_stage_apply_wallbreak_start_init(
            hit_side_obj_char,hurt_side_obj_char
        )
    end
end
-- 压入相机命令(从角色/投物上取已经算好的 point_linear 动画)
function simulation_game_scene_cmd_camera(source,with_enclose)
    local x = source["camera_x_shake_anim"]
    local y = source["camera_y_shake_anim"]
    if type(x) ~= "table" or x["prop"] == nil
    or type(y) ~= "table" or y["prop"] == nil then
        -- 防御: 没有有效抖动动画时用空动画, 避免相机 state=active 却拿到 {}
        x,y = common_game_scene_nil_load_camear_shake_anim()
    end
    local cmd = {
        kind = "camera",
        x = x,
        y = y
    }
    if with_enclose then
        local enclosing = source["camera_enclosing_anim"]
        if type(enclosing) == "table" and enclosing["prop"] ~= nil then
            cmd.enclosing = enclosing
            cmd.offset = source["enclose_position_offset"]
        end
    end
    table.insert(
        obj_stage_game_scene_main["camera_active_application_table"],cmd
    )
end
function simulation_game_scene_cmd_wallstick_camera(multiplier)
    table.insert(
        obj_stage_game_scene_main["camera_active_application_table"],
        {kind = "wallstick_camera",multiplier = multiplier}
    )
end
function simulation_game_scene_cmd_wallstick_visual(sprite_sheet,pause)
    table.insert(
        obj_stage_game_scene_main["wallstick_stage_obj_active_application_table"],
        {kind = "wallstick_visual",sprite_sheet = sprite_sheet,pause = pause}
    )
end
function simulation_game_scene_cmd_wallstick_enter(side,collision_side)
    table.insert(
        obj_stage_game_scene_main["wallstick_char_obj_active_application_table"],
        {kind = "wallstick_enter",side = side,collision_side = collision_side}
    )
end
function simulation_game_scene_cmd_wallbreak(hit_side,hurt_side,wallbreak_side)
    table.insert(
        obj_stage_game_scene_main["wallbreak_active_application_table"],
        {kind = "wallbreak",hit_side = hit_side,hurt_side = hurt_side,
            wallbreak_side = wallbreak_side}
    )
end

local C = {
    command_execute = simulation_game_scene_command_execute,
    cmd_camera = simulation_game_scene_cmd_camera,
    cmd_wallstick_camera = simulation_game_scene_cmd_wallstick_camera,
    cmd_wallstick_visual = simulation_game_scene_cmd_wallstick_visual,
    cmd_wallstick_enter = simulation_game_scene_cmd_wallstick_enter,
    cmd_wallbreak = simulation_game_scene_cmd_wallbreak,
}

return C

