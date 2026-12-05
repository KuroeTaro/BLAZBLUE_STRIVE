-- game_scene 诊断(保留的常用工具): 快照/hash 对比、输入日志
-- 一次性排查工具(ytrace/回滚日志/自检对比/命令日志等)已清理
require("scenes.game_scene.dev.options")
local O = GAME_SCENE_DEV_OPTIONS

local function dump_value(lines,prefix,v,depth)
    local t = type(v)
    if t == "number" then
        lines[#lines + 1] = prefix .. "=(n)" .. string.format("%.17g", v)
    elseif t == "string" then
        lines[#lines + 1] = prefix .. "=(s)" .. tostring(v)
    elseif t == "boolean" then
        lines[#lines + 1] = prefix .. "=(b)" .. tostring(v)
    elseif t == "table" and depth <= 8
    and (depth == 0 or UNI_LIB.state.table_is_pure(v)) then
        for k,x in pairs(v) do
            local kt = (type(k) == "number") and "k" or "s"
            dump_value(lines,prefix .. "." .. kt .. tostring(k),x,depth + 1)
        end
    end
end

local function snapshot_lines(world)
    local lines = {}
    for i,name in ipairs(UNI_LIB.network.root_object_names) do
        dump_value(lines,name,world.objs[i] or {},0)
    end
    for i = 1,#UNI_LIB.network.root_scalar_names do
        local name = UNI_LIB.network.root_scalar_names[i]
        lines[#lines + 1] = name .. "=" .. tostring(world.scalars[name])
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
    local world = UNI_LIB.network.snapshot[frame]
    if world == nil then
        return false
    end
    local lines = snapshot_lines(world)
    for i,name in ipairs(UNI_LIB.network.root_object_names) do
        lines[#lines + 1] = string.format("HASHROOT.%s=%d", name,
            UNI_LIB.state.hash_obj(world.objs[i] or {}))
        if O.pairhash then
            for k,v in pairs(world.objs[i] or {}) do
                local ph = UNI_LIB.state.hash_pair(k,v)
                if ph ~= nil then
                    lines[#lines + 1] = string.format("PAIR.%s.%s=%d", name,
                        tostring(k), ph)
                end
            end
        end
    end
    lines[#lines + 1] = "HASHWORLD=" .. tostring(UNI_LIB.session.hash_snapshot(world))
    table.sort(lines)
    love.filesystem.write("snap_" .. frame .. "_" .. side .. ".txt",table.concat(lines,"\n"))
    print(string.format("[net] snapshot dump frame=%d side=%s lines=%d",frame,side,#lines))
    return true
end

local function state_dump(frame,side)
    local lines = {}
    for i = 1,#UNI_LIB.network.root_object_names do
        local name = UNI_LIB.network.root_object_names[i]
        local obj = _G[name]
        if obj ~= nil then
            dump_value(lines,name,obj,0)
        end
    end
    for i = 1,#UNI_LIB.network.root_scalar_names do
        local nm = UNI_LIB.network.root_scalar_names[i]
        lines[#lines + 1] = nm .. "=" .. tostring(_G[nm])
    end
    for _,sd in ipairs({"L","R"}) do
        local char = UNI_LIB.session.side_char(sd)
        for _,tn in ipairs(NETWORK_PROJECTILE_TABLES) do
            for pi = 1,#char[tn] do
                dump_value(lines,sd .. "." .. tn .. "." .. pi,char[tn][pi],0)
            end
        end
    end
    for f = frame - 6,frame + 6 do
        lines[#lines + 1] = string.format("input.L.%d=%s",f,tostring(UNI_LIB.simulation.input["L"][f]))
        lines[#lines + 1] = string.format("input.R.%d=%s",f,tostring(UNI_LIB.simulation.input["R"][f]))
        if UNI_LIB.network.net ~= nil then
            lines[#lines + 1] = string.format("used.%d=%s",f,tostring(UNI_LIB.network.net.used[f]))
            lines[#lines + 1] = string.format("remote.%d=%s",f,tostring(UNI_LIB.network.net.remote_inputs[f]))
        end
    end
    lines[#lines + 1] = "rng=" .. tostring(UNI_LIB.simulation.sim_rng.s)
    table.sort(lines)
    love.filesystem.write("state_" .. side .. ".txt",table.concat(lines,"\n"))
    print(string.format("[net] state dump frame=%d side=%s lines=%d",frame,side,#lines))
end

local function hash_roots_live()
    local res = {}
    for i = 1,#UNI_LIB.network.root_object_names do
        local name = UNI_LIB.network.root_object_names[i]
        local obj = _G[name]
        if obj ~= nil then
            res[name] = UNI_LIB.state.hash_obj(obj)
        end
    end
    for i = 1,#UNI_LIB.network.root_scalar_names do
        local name = UNI_LIB.network.root_scalar_names[i]
        local v = _G[name]
        if type(v) == "number" then
            res[name] = v
        end
    end
    if UNI_LIB.simulation.sim_rng ~= nil then
        res["sim_rng"] = UNI_LIB.simulation.sim_rng.s
    end
    for _,side in ipairs({"L","R"}) do
        local char = UNI_LIB.session.side_char(side)
        for _,table_name in ipairs(NETWORK_PROJECTILE_TABLES) do
            local list = char[table_name] or {}
            for j = 1,#list do
                res[side .. "." .. table_name .. "[" .. j .. "]"] =
                    UNI_LIB.state.hash_projectile(list[j])
            end
        end
    end
    return res
end

-- 每帧仿真结束后: 输入日志(受 NETWORK_UDP_INPUTLOG + 区间控制)
function DEV_after_step(frame)
    if O.inputlog and frame >= O.inputlog_from and frame <= O.inputlog_to then
        print(string.format("[in] f=%d L=%s R=%s confirmed=%s cmdR_right=%s cmdR_left=%s",
            frame, tostring(UNI_LIB.simulation.input["L"][frame]),
            tostring(UNI_LIB.simulation.input["R"][frame]),
            tostring(UNI_LIB.network.net and UNI_LIB.network.net.confirmed),
            tostring(INPUT_SYS_CURRENT_COMMAND_STATE["R"]["right"]),
            tostring(INPUT_SYS_CURRENT_COMMAND_STATE["R"]["left"])))
    end
end

-- 快照生成前: 指定帧快照/状态转储 + 角色字段快照
function DEV_before_snapshot(frame)
    if O.snapdump_frame ~= nil
    and frame == O.snapdump_frame + (UNI_LIB.network.max_snapshot or 10) - 1
    and UNI_LIB.network.snap_dumped ~= true then
        UNI_LIB.network.snap_dumped = dump_snapshot(O.snapdump_frame, NETWORK_OPTIONS.side)
    end
    if O.statedump_frame ~= nil and frame == O.statedump_frame
    and (UNI_LIB.network.net == nil or (UNI_LIB.network.net.confirmed or 0) >= frame) then
        state_dump(frame, NETWORK_OPTIONS.side)
    end
    if O.chardump_frame ~= nil
    and frame == O.chardump_frame + (UNI_LIB.network.max_snapshot or 10) then
        local world = UNI_LIB.network.snapshot[O.chardump_frame]
        if world ~= nil then
            local out = {}
            local index = {}
            for i,name in ipairs(UNI_LIB.network.root_object_names) do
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
                        elseif t == "table" and UNI_LIB.state.table_is_pure(v) then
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

-- 每 60 帧: rootdump / snap_autodump
function DEV_gc_per60(f)
    local world = UNI_LIB.network.snapshot[f]
    if world == nil then
        return
    end
    if O.rootdump then
        local out = {}
        for i,name in ipairs(UNI_LIB.network.root_object_names) do
            out[#out + 1] = string.format("%s=%08X", name,
                UNI_LIB.state.hash_obj(world.objs[i] or {}) % 4294967296)
        end
        for _,side in ipairs({"L","R"}) do
            local list = world.proj[side] or {}
            for i,item in ipairs(list) do
                out[#out + 1] = string.format("proj.%s.%d=%08X", side, i,
                    UNI_LIB.state.hash_projectile(item) % 4294967296)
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

-- 每帧 GC 前: 逐帧 hash / 指定区间快照 / 最终输入
function DEV_gc(f)
    if UNI_LIB.network.snapshot[f] == nil then
        return
    end
    if O.framehash then
        UNI_LIB.network.framehash = UNI_LIB.network.framehash or {}
        UNI_LIB.network.framehash[#UNI_LIB.network.framehash + 1] = string.format("%d %d", f,
            math.floor(UNI_LIB.session.hash_snapshot(UNI_LIB.network.snapshot[f])) % 4294967296)
        if #UNI_LIB.network.framehash % 200 == 0 then
            love.filesystem.write("framehash_" ..
                tostring(NETWORK_OPTIONS.side or "?") .. ".txt",
                table.concat(UNI_LIB.network.framehash,"\n"))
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
    if O.inputdump then
        UNI_LIB.network.input_final = UNI_LIB.network.input_final or {}
        UNI_LIB.network.input_final[#UNI_LIB.network.input_final + 1] = string.format("%d %s %s", f,
            tostring(UNI_LIB.simulation.input["L"][f]), tostring(UNI_LIB.simulation.input["R"][f]))
        love.filesystem.write("inputsf_" ..
            tostring(NETWORK_OPTIONS.side or "?") .. ".txt",
            table.concat(UNI_LIB.network.input_final,"\n"))
    end
end

-- desync 确认时: 落盘该帧 root hash 与输入信息
function DEV_on_desync(f)
    local lines = {
        string.format("f=%d", f),
        "inpL=" .. tostring(UNI_LIB.simulation.input["L"][f]),
        "inpR=" .. tostring(UNI_LIB.simulation.input["R"][f]),
        "usedR=" .. tostring(UNI_LIB.network.net.used and UNI_LIB.network.net.used[f]),
        "remR=" .. tostring(UNI_LIB.network.net.remote_inputs and UNI_LIB.network.net.remote_inputs[f]),
        "confirmed=" .. tostring(UNI_LIB.network.confirmed_frame),
        "toofar=" .. tostring(UNI_LIB.network.rollback_too_far or 0),
        "rbfail=" .. tostring(UNI_LIB.network.rollback_fail or 0),
    }
    love.filesystem.write("desyncinput_" .. f .. "_" ..
        tostring(NETWORK_OPTIONS.side or "?") .. ".txt", table.concat(lines,"\n"))
    local rh = UNI_LIB.network.root_hash[f]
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

return {
    dev_after_step = DEV_after_step,
    dev_before_snapshot = DEV_before_snapshot,
    dev_gc_per60 = DEV_gc_per60,
    dev_gc = DEV_gc,
    dev_on_desync = DEV_on_desync,
    hash_roots_live = hash_roots_live,
}
