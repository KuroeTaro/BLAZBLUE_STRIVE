-- game_scene 诊断: 逐帧追踪 / 快照转储 / desync 定位
-- 全部代码只在 dev 模式或排障时启用, 不参与正常对局逻辑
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

-- 快照 -> 文本行(带类型/键类型标记, %.17g)
local function dump_value(lines,prefix,v,depth)
    local t = type(v)
    if t == "number" then
        lines[#lines + 1] = prefix .. "=(n)" .. string.format("%.17g", v)
    elseif t == "string" then
        lines[#lines + 1] = prefix .. "=(s)" .. tostring(v)
    elseif t == "boolean" then
        lines[#lines + 1] = prefix .. "=(b)" .. tostring(v)
    elseif t == "table" and depth <= 8
    and (depth == 0 or network_table_is_pure(v)) then
        for k,x in pairs(v) do
            local kt = (type(k) == "number") and "k" or "s"
            dump_value(lines,prefix .. "." .. kt .. tostring(k),x,depth + 1)
        end
    end
end

local function snapshot_lines(world)
    local lines = {}
    for i,name in ipairs(NETWORK.root_object_names) do
        dump_value(lines,name,world.objs[i] or {},0)
    end
    for name,value in pairs(world.scalars) do
        lines[#lines + 1] = name .. "=" .. tostring(value)
    end
    for _,side in ipairs({"L","R"}) do
        local list = world.proj[side] or {}
        for i,item in ipairs(list) do
            dump_value(lines,"proj." .. side .. "." .. i,item,0)
        end
    end
    lines[#lines + 1] = "rng.sim=" .. tostring(world.rng.sim)
    lines[#lines + 1] = "rng.fx=" .. tostring(world.rng.fx)
    lines[#lines + 1] = "side_rng.L=" .. tostring(world.side_rng.L and world.side_rng.L.s)
    lines[#lines + 1] = "side_rng.R=" .. tostring(world.side_rng.R and world.side_rng.R.s)
    table.sort(lines)
    return lines
end

local function dump_snapshot(frame,side)
    local world = NETWORK.snapshot[frame]
    if world == nil then
        return false
    end
    local lines = snapshot_lines(world)
    for i,name in ipairs(NETWORK.root_object_names) do
        lines[#lines + 1] = string.format("HASHROOT.%s=%d", name,
            network_hash_obj(world.objs[i] or {}))
        if O.pairhash then
            for k,v in pairs(world.objs[i] or {}) do
                local ph = network_hash_pair(k,v)
                if ph ~= nil then
                    lines[#lines + 1] = string.format("PAIR.%s.%s=%d", name,
                        tostring(k), ph)
                end
            end
        end
    end
    lines[#lines + 1] = "HASHWORLD=" .. tostring(network_hash_snapshot(world))
    table.sort(lines)
    love.filesystem.write("snap_" .. frame .. "_" .. side .. ".txt",table.concat(lines,"\n"))
    print(string.format("[net] snapshot dump frame=%d side=%s lines=%d",frame,side,#lines))
    return true
end

local function state_dump(frame,side)
    local lines = {}
    for i = 1,#NETWORK.root_object_names do
        local name = NETWORK.root_object_names[i]
        local obj = _G[name]
        if obj ~= nil then
            dump_value(lines,name,obj,0)
        end
    end
    for i = 1,#NETWORK.root_scalar_names do
        local nm = NETWORK.root_scalar_names[i]
        lines[#lines + 1] = nm .. "=" .. tostring(_G[nm])
    end
    for _,sd in ipairs({"L","R"}) do
        local char = network_side_char(sd)
        for _,tn in ipairs(NETWORK_PROJECTILE_TABLES) do
            for pi = 1,#char[tn] do
                dump_value(lines,sd .. "." .. tn .. "." .. pi,char[tn][pi],0)
            end
        end
    end
    for f = frame - 6,frame + 6 do
        lines[#lines + 1] = string.format("input.L.%d=%s",f,tostring(NETWORK.input["L"][f]))
        lines[#lines + 1] = string.format("input.R.%d=%s",f,tostring(NETWORK.input["R"][f]))
        if NETWORK.net ~= nil then
            lines[#lines + 1] = string.format("used.%d=%s",f,tostring(NETWORK.net.used[f]))
            lines[#lines + 1] = string.format("remote.%d=%s",f,tostring(NETWORK.net.remote_inputs[f]))
        end
    end
    lines[#lines + 1] = "hold.L=" .. tostring(NETWORK.input_hold["L"])
    lines[#lines + 1] = "hold.R=" .. tostring(NETWORK.input_hold["R"])
    lines[#lines + 1] = "rng=" .. tostring(NETWORK.sim_rng.s)
    table.sort(lines)
    love.filesystem.write("state_" .. side .. ".txt",table.concat(lines,"\n"))
    print(string.format("[net] state dump frame=%d side=%s lines=%d",frame,side,#lines))
end

local function hash_roots_live()
    local res = {}
    for i = 1,#NETWORK.root_object_names do
        local name = NETWORK.root_object_names[i]
        local obj = _G[name]
        if obj ~= nil then
            res[name] = network_hash_obj(obj)
        end
    end
    for i = 1,#NETWORK.root_scalar_names do
        local name = NETWORK.root_scalar_names[i]
        local v = _G[name]
        if type(v) == "number" then
            res[name] = v
        end
    end
    if NETWORK.sim_rng ~= nil then
        res["sim_rng"] = NETWORK.sim_rng.s
    end
    for _,side in ipairs({"L","R"}) do
        local char = network_side_char(side)
        for _,table_name in ipairs(NETWORK_PROJECTILE_TABLES) do
            local list = char[table_name] or {}
            for j = 1,#list do
                res[side .. "." .. table_name .. "[" .. j .. "]"] =
                    network_hash_projectile(list[j])
            end
        end
    end
    return res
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

-- 快照生成之前的转储钩子(rootframe / statedump / snapdump / chardump / stdbg / animdbg)
function before_snapshot(frame)
    if O.snapdump_frame ~= nil
    and frame == O.snapdump_frame + (NETWORK.max_snapshot or 10) - 1
    and NETWORK.snap_dumped ~= true then
        NETWORK.snap_dumped = dump_snapshot(O.snapdump_frame, NETWORK_OPTIONS.side)
    end
    if O.statedump_frame ~= nil and frame == O.statedump_frame
    and (NETWORK.net == nil or (NETWORK.net.confirmed or 0) >= frame) then
        state_dump(frame, NETWORK_OPTIONS.side)
    end
    if O.rootframe ~= nil and frame == O.rootframe then
        NETWORK.root_at = network_hash_roots()
        NETWORK.dbg_at = {rng = tonumber(NETWORK.sim_rng.s), proj = {}, scalar = {}}
        for _,side in ipairs({"L","R"}) do
            local char = network_side_char(side)
            for _,tn in ipairs(NETWORK_PROJECTILE_TABLES) do
                for pi = 1,#char[tn] do
                    NETWORK.dbg_at.proj[#NETWORK.dbg_at.proj + 1] =
                        string.format("%s.%s.%d=%08X", side, tn, pi,
                            network_hash_projectile(char[tn][pi]) % 4294967296)
                end
            end
        end
        for si = 1,#NETWORK.root_scalar_names do
            local nm = NETWORK.root_scalar_names[si]
            NETWORK.dbg_at.scalar[nm] = _G[nm]
        end
    end
    if O.stdbg and (frame == 300 or frame == 600 or frame == 900) then
        print(string.format("[stdbg] f=%d L=%s R=%s", frame,
            tostring(network_input_state_pack(INPUT_SYS_CURRENT_COMMAND_STATE["L"])),
            tostring(network_input_state_pack(INPUT_SYS_CURRENT_COMMAND_STATE["R"]))))
    end
    if O.animdbg then
        NETWORK.anim_stuck = NETWORK.anim_stuck or {}
        for _,side in ipairs({"L","R"}) do
            local c = network_side_char(side)
            if c ~= nil then
                local state = tostring(c["state"])
                local anim0 = c["character_animation"]
                local is_frame_anim = anim0 ~= nil and anim0[1] ~= nil
                local is_move = (state:find("walk") ~= nil) or (state:find("dash") ~= nil)
                if is_move and is_frame_anim and c[8] == 0 then
                    NETWORK.anim_stuck[side] = (NETWORK.anim_stuck[side] or 0) + 1
                    if NETWORK.anim_stuck[side] == 20 then
                        local anim = c["character_animation"]
                        print(string.format(
                            "[animdbg] side=%s state=%s f=%d stuck=%d [8]=%s FCT8=%s len=%s anim=%s resim=%s LCT1=%s",
                            side, state, frame, NETWORK.anim_stuck[side], tostring(c[8]),
                            tostring(c["FCT"] and c["FCT"][8]),
                            tostring(anim and anim["anim_length"]),
                            tostring(anim), tostring(NETWORK.resimulating),
                            tostring(type(c["LCT"]) == "table" and
                                (c["LCT"][1] .. "," .. c["LCT"][2] .. "," .. c["LCT"][3] .. "," .. c["LCT"][4]))))
                        print(string.format(
                            "[animdbg2] side=%s LCD=%s,%s,%s,%s gs=%s sub=%s lock=%s stop=%s",
                            side,
                            tostring(type(c["LCD"]) == "table" and c["LCD"][1]),
                            tostring(type(c["LCD"]) == "table" and c["LCD"][2]),
                            tostring(type(c["LCD"]) == "table" and c["LCD"][3]),
                            tostring(type(c["LCD"]) == "table" and c["LCD"][4]),
                            tostring(c["game_speed"]),
                            tostring(c["game_speed_subframe"]),
                            tostring(c["physics_lock"]),
                            tostring(c["hit_hurt_blockstop_countdown"])))
                    end
                else
                    NETWORK.anim_stuck[side] = 0
                end
            end
        end
    end
    if O.chardump_frame ~= nil
    and frame == O.chardump_frame + (NETWORK.max_snapshot or 10) then
        local world = NETWORK.snapshot[O.chardump_frame]
        if world ~= nil then
            local out = {}
            local index = {}
            for i,name in ipairs(NETWORK.root_object_names) do
                index[name] = i
            end
            for _,side in ipairs({"L","R"}) do
                local root_name = (side == "L") and "obj_char_game_scene_char_LP"
                    or "obj_char_game_scene_char_RP"
                local snap = world.objs[index[root_name] or 0]
                if snap ~= nil then
                    for k,v in pairs(snap) do
                        local t = type(v)
                        if t == "number" or t == "string" or t == "boolean" then
                            out[#out + 1] = string.format("%s.%s=%s", side,
                                tostring(k), tostring(v))
                        elseif t == "table" and network_table_is_pure(v) then
                            for k2,v2 in pairs(v) do
                                local t2 = type(v2)
                                if t2 == "number" or t2 == "string" or t2 == "boolean" then
                                    out[#out + 1] = string.format("%s.%s.%s=%s", side,
                                        tostring(k), tostring(k2), tostring(v2))
                                end
                            end
                        end
                    end
                end
            end
            table.sort(out)
            love.filesystem.write("chardump_" .. O.chardump_frame .. "_" ..
                (NETWORK_OPTIONS.side or "?") .. ".txt", table.concat(out,"\n"))
        end
    end
end
-- 每 60 帧的快照转储(rootdump / snap_autodump)
function dev_gc_per60(f)
    local world = NETWORK.snapshot[f]
    if world == nil then
        return
    end
    if O.rootdump then
        local out = {}
        for i,name in ipairs(NETWORK.root_object_names) do
            out[#out + 1] = string.format("%s=%08X", name,
                network_hash_obj(world.objs[i] or {}) % 4294967296)
        end
        for _,side in ipairs({"L","R"}) do
            local list = world.proj[side] or {}
            for i,item in ipairs(list) do
                out[#out + 1] = string.format("proj.%s.%d=%08X", side, i,
                    network_hash_projectile(item) % 4294967296)
            end
        end
        for name,value in pairs(world.scalars) do
            if type(value) == "number" then
                out[#out + 1] = string.format("%s=%.0f", name, value)
            end
        end
        out[#out + 1] = "rng.sim=" .. tostring(world.rng.sim)
        table.sort(out)
        love.filesystem.write("roots_" .. f .. "_" ..
            tostring(NETWORK_OPTIONS.side or "?") .. ".txt", table.concat(out,"\n"))
    end
    if O.snap_autodump then
        local lines = snapshot_lines(world)
        love.filesystem.write("snapf_" .. f .. "_" ..
            tostring(NETWORK_OPTIONS.side or "?") .. ".txt", table.concat(lines,"\n"))
    end
end

-- 每帧 GC 前的转储(逐帧 hash / 指定区间快照 / 最终输入)
function dev_gc(f)
    if NETWORK.snapshot[f] == nil then
        return
    end
    if O.framehash then
        NETWORK.framehash = NETWORK.framehash or {}
        NETWORK.framehash[#NETWORK.framehash + 1] = string.format("%d %d", f,
            math.floor(network_hash_snapshot(NETWORK.snapshot[f])) % 4294967296)
        if #NETWORK.framehash % 200 == 0 then
            love.filesystem.write("framehash_" ..
                tostring(NETWORK_OPTIONS.side or "?") .. ".txt",
                table.concat(NETWORK.framehash,"\n"))
        end
    end
    if O.snapdump_from ~= nil and O.snapdump_to ~= nil
    and f >= O.snapdump_from and f <= O.snapdump_to then
        dump_snapshot(f, NETWORK_OPTIONS.side)
    end
    if O.snapdump_ranges ~= nil then
        for _,r in ipairs(O.snapdump_ranges) do
            if f >= r[1] and f <= r[2] then
                dump_snapshot(f, NETWORK_OPTIONS.side)
                break
            end
        end
    end
    if os.getenv("NETPLAY_USEDLOG") == "1" and NETWORK.used_log ~= nil then
        local lines = {}
        for _,rec in pairs(NETWORK.used_log) do
            lines[#lines + 1] = string.format("%s:%d %s %s",
                rec.side, rec.f, tostring(rec.first), tostring(rec.last))
        end
        table.sort(lines)
        love.filesystem.write("used_" ..
            tostring(NETWORK_OPTIONS.side or "?") .. ".txt", table.concat(lines,"\n"))
    end
    if O.inputdump then
        NETWORK.input_final = NETWORK.input_final or {}
        NETWORK.input_final[#NETWORK.input_final + 1] = string.format("%d %s %s", f,
            tostring(NETWORK.input["L"][f]), tostring(NETWORK.input["R"][f]))
        love.filesystem.write("inputsf_" ..
            tostring(NETWORK_OPTIONS.side or "?") .. ".txt",
            table.concat(NETWORK.input_final,"\n"))
    end
end

-- desync 确认时: 落盘该帧的 root hash 与输入信息
function on_desync(f)
    local lines = {
        string.format("f=%d", f),
        "inpL=" .. tostring(NETWORK.input["L"][f]),
        "inpR=" .. tostring(NETWORK.input["R"][f]),
        "usedR=" .. tostring(NETWORK.net.used and NETWORK.net.used[f]),
        "remR=" .. tostring(NETWORK.net.remote_inputs and NETWORK.net.remote_inputs[f]),
        "remStateR=" .. tostring(NETWORK.net.remote_states and NETWORK.net.remote_states[f]),
        "confirmed=" .. tostring(NETWORK.confirmed_frame),
        "toofar=" .. tostring(NETWORK.rollback_too_far or 0),
        "rbfail=" .. tostring(NETWORK.rollback_fail or 0),
    }
    love.filesystem.write("desyncinput_" .. f .. "_" ..
        tostring(NETWORK_OPTIONS.side or "?") .. ".txt", table.concat(lines,"\n"))
    local rh = NETWORK.root_hash[f]
    if rh ~= nil then
        local out = {}
        for k,v in pairs(rh) do
            out[#out + 1] = tostring(k) .. "=" .. tostring(v)
        end
        table.sort(out)
        love.filesystem.write("roothash_" .. f .. "_" ..
            tostring(NETWORK_OPTIONS.side or "?") .. ".txt", table.concat(out,"\n"))
    end
end

-- 回滚日志
function rb_req(frame, input, target)
    if not (O.rblog or O.rbreq) then return end
    local rb = input
    local line = string.format("[rb] req cur=%d input=%s target=%s",
        frame, tostring(input), tostring(target))
    if rb ~= nil then
        line = line .. string.format(" inpL=%s inpR=%s remR=%s",
            tostring(NETWORK.input["L"][rb]),
            tostring(NETWORK.input["R"][rb]),
            tostring(NETWORK.net and NETWORK.net.remote_inputs[rb]))
    end
    print(line)
end
function rb_restore(target)
    if not (O.rblog or O.rbreq) then return end
    local lp = network_side_char("L")
    local rp = network_side_char("R")
    print(string.format("[rb] restore target=%d yL=%.2f yR=%.2f", target, lp[2], rp[2]))
end
function rb_resim(from,to)
    if not (O.rblog or O.rbreq) then return end
    print(string.format("[rb] resim from=%d to=%d", from, to))
end
function rb_step(frame, bx, bl, br)
    if not O.rblog then return end
    local lp = network_side_char("L")
    local rp = network_side_char("R")
    print(string.format("[rb] step f=%d xL %.2f->%.2f yL %.2f->%.2f yR %.2f->%.2f ystr=%.2f sf=%s/%s gs=%s/%s run=%s/%s",
        frame, bx, lp["x"], bl, lp[2], br, rp[2], lp["y"],
        tostring(lp["game_speed_subframe"]), tostring(rp["game_speed_subframe"]),
        tostring(common_game_scene_get_character_effective_game_speed(lp)),
        tostring(common_game_scene_get_character_effective_game_speed(rp)),
        tostring(common_game_scene_character_run_at_this_frame(lp)),
        tostring(common_game_scene_character_run_at_this_frame(rp))))
end

-- rootframe 对比结果打印(等快照 GC 后再打, 避免被重算影响)
function after_rootframe(frame)
    if NETWORK.root_at == nil or NETWORK.root_at_printed == true then
        return
    end
    if O.rootframe == nil then
        return
    end
    if frame < O.rootframe + (NETWORK.max_snapshot or 120) + 1 then
        return
    end
    NETWORK.root_at_printed = true
    for name, h in pairs(NETWORK.root_at) do
        print(string.format("[root] %s %08X", name, h % 4294967296))
    end
    local dbg = NETWORK.dbg_at
    if dbg ~= nil then
        print(string.format("[dbg] rng=%s", tostring(dbg.rng)))
        for _,line in ipairs(dbg.proj) do
            print("[dbg] proj " .. line)
        end
        for nm,val in pairs(dbg.scalar) do
            print("[dbg] scalar " .. nm .. " " .. tostring(val))
        end
    end
end


-- 逐帧 per-root hash 单行记录(定位偶发分叉用)
function dev_rootline(f)
    local world = NETWORK.snapshot[f]
    if world == nil then
        return
    end
    NETWORK.rootline = NETWORK.rootline or {}
    if #NETWORK.rootline == 0 then
        local head = {"frame"}
        for i,name in ipairs(NETWORK.root_object_names) do
            head[#head + 1] = name
        end
        for i,name in ipairs(NETWORK.root_scalar_names) do
            head[#head + 1] = name
        end
        head[#head + 1] = "proj"
        head[#head + 1] = "rng"
        NETWORK.rootline[1] = table.concat(head, " ")
    end
    local vals = {tostring(f)}
    for i,name in ipairs(NETWORK.root_object_names) do
        vals[#vals + 1] = tostring(network_hash_obj(world.objs[i] or {}))
    end
    for i,name in ipairs(NETWORK.root_scalar_names) do
        vals[#vals + 1] = tostring(world.scalars[name])
    end
    local ph = 0
    for _,side in ipairs({"L","R"}) do
        local list = world.proj[side] or {}
        for j = 1,#list do
            ph = (ph + network_hash_projectile(list[j])) % 4294967296
        end
    end
    vals[#vals + 1] = tostring(ph)
    vals[#vals + 1] = tostring(world.rng.sim)
    NETWORK.rootline[#NETWORK.rootline + 1] = table.concat(vals, " ")
    if #NETWORK.rootline % 200 == 0 then
        love.filesystem.write("rootline_" ..
            tostring(NETWORK_OPTIONS.side or "?") .. ".txt",
            table.concat(NETWORK.rootline, "\n"))
    end
end

return {
    dev_after_step = dev_after_step,
    dev_gc_per60 = dev_gc_per60,
    dev_gc = dev_gc,
    before_snapshot = before_snapshot,
    on_desync = on_desync,
    hash_roots_live = hash_roots_live,
    rb_req = rb_req,
    rb_restore = rb_restore,
    rb_resim = rb_resim,
    rb_step = rb_step,
    after_rootframe = after_rootframe,
    rootline = dev_rootline,
}
