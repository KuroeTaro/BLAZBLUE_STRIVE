-- game_scene 诊断: 逐帧追踪(y 落地 / 输入日志 / 回滚日志)
-- 这些代码只在 dev 模式或排障时启用, 不参与正常对局逻辑
require("scenes.game_scene.dev.options")
local O = GAME_SCENE_DEV_OPTIONS

local function yline(c, side)
    local prev = NETWORK.ytrace_prev_y and NETWORK.ytrace_prev_y[side]
    local marker = ""
    if c[2] == 0 and prev ~= nil and prev ~= 0 then
        marker = "|LAND"
    end
    local anim = c["character_animation"]
    local lct = c["LCT"]
    local lcd = c["LCD"]
    return string.format("%s|%s|%s|%s|%s|FCT=%s|LCT=%s,%s,%s,%s|LCD=%s,%s,%s,%s|len=%s|spr=%s%s",
        tostring(c[2]), tostring(c["state"]), tostring(c[8]),
        tostring(c["velocity"] and c["velocity"][2]),
        tostring(c["collision_ground_height_offset"]),
        tostring(c["FCT"] and c["FCT"][8]),
        tostring(lct and lct[1]), tostring(lct and lct[2]),
        tostring(lct and lct[3]), tostring(lct and lct[4]),
        tostring(lcd and lcd[1]), tostring(lcd and lcd[2]),
        tostring(lcd and lcd[3]), tostring(lcd and lcd[4]),
        tostring(anim and anim["anim_length"]),
        tostring(c["sprite_sheet"]),
        marker)
end

-- 每帧仿真结束后调用(NETWORK.resimulating 为 true 时不记)
function dev_after_step(frame)
    if O.rblog then
        local lp = network_side_char("L")
        print(string.format("[rb] normal f=%d x=%.2f y=%.2f ystr=%.2f sf=%s gs=%s run=%s",
            frame, lp[1], lp[2], lp["y"], tostring(lp["game_speed_subframe"]),
            tostring(common_game_scene_get_character_effective_game_speed(lp)),
            tostring(common_game_scene_character_run_at_this_frame(lp))))
    end
    if O.ytrace and not NETWORK.resimulating
    and frame >= 1 and frame <= 1400 then
        NETWORK.ytrace = NETWORK.ytrace or {}
        local lp = network_side_char("L")
        local rp = network_side_char("R")
        NETWORK.ytrace_prev_y = NETWORK.ytrace_prev_y or {}
        local line = string.format("%d L=%s R=%s",
            frame, yline(lp, "L"), yline(rp, "R"))
        local marks = GAME_SCENE_YTRACE_MARKS or {}
        local function m(name)
            local t = marks[name]
            if t == nil then
                return "-"
            end
            return string.format("%s,%s", tostring(t[1]), tostring(t[2]))
        end
        line = line .. string.format(" A=%s G=%s E=%s", m("char"), m("grav"), m("end"))
        NETWORK.ytrace_prev_y["L"] = lp[2]
        NETWORK.ytrace_prev_y["R"] = rp[2]
        NETWORK.ytrace[#NETWORK.ytrace + 1] = line
        if frame == 1400 then
            love.filesystem.write("ytrace_" .. (NETWORK_OPTIONS.side or "?") .. ".txt",
                table.concat(NETWORK.ytrace, "\n"))
        end
    end
    if O.inputlog and frame >= O.inputlog_from and frame <= O.inputlog_to then
        print(string.format("[in] f=%d L=%s R=%s confirmed=%s cmdR_right=%s cmdR_left=%s",
            frame, tostring(NETWORK.input["L"][frame]),
            tostring(NETWORK.input["R"][frame]),
            tostring(NETWORK.net and NETWORK.net.confirmed),
            tostring(INPUT_SYS_CURRENT_COMMAND_STATE["R"]["right"]),
            tostring(INPUT_SYS_CURRENT_COMMAND_STATE["R"]["left"])))
    end
end
