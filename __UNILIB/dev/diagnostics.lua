-- game_scene 诊断(保留的常用工具): 快照/hash 对比、输入日志
-- 一次性排查工具(ytrace/回滚日志/自检对比/命令日志等)已清理
local O = require("__UNILIB.dev.options")
local before_snapshot
local desync_lines
local dump_snapshot
local dump_value
local gc
local gc_per60
local hash_roots_live
local materialize
local snapshot_lines
local state_dump
local world_obj
-- 快照生成前: 指定帧快照/状态转储 + 角色字段快照
function before_snapshot(frame)
    if O.snapdump_frame ~= nil
    and frame == O.snapdump_frame + UNILIB._global.NETWORK.max_snapshot - 1
    and UNILIB._global.NETWORK.snap_dumped ~= true then
        UNILIB._global.NETWORK.snap_dumped = dump_snapshot(O.snapdump_frame, UNILIB._global.MATCH.NETWORK_OPTIONS.side)
    end
    if O.statedump_frame ~= nil and frame == O.statedump_frame
    and (UNILIB._global.NETWORK.net == nil or UNILIB._global.NETWORK.net.confirmed >= frame) then
        state_dump(frame, UNILIB._global.MATCH.NETWORK_OPTIONS.side)
    end
    if O.chardump_frame ~= nil
    and frame == O.chardump_frame + UNILIB._global.NETWORK.max_snapshot then
        local world = UNILIB._global.NETWORK.snapshot[O.chardump_frame]
        if world ~= nil then
            local out = {}
            local index = {}
            for i,name in ipairs(UNILIB._global.NETWORK.root_object_names) do
                index[name] = i
            end
            for _,side in ipairs({"L","R"}) do
                local root_name = (side == "L") and "obj_char_game_scene_char_LP"
                    or "obj_char_game_scene_char_RP"
                local snap = world_obj(world,index[root_name] or 0)
                if snap ~= nil then
                    for k,v in pairs(snap) do
                        local t = type(v)
                        if t == "number" or t == "string" or t == "boolean" then
                            out[#out + 1] = string.format("%s.%s=%s", side,
                                tostring(k), tostring(v))
                        elseif t == "table" and UNILIB.match.state.table_is_pure(v) then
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
                UNILIB._global.MATCH.NETWORK_OPTIONS.side .. ".txt", table.concat(out,"\n"))
        end
    end
end
function dump_snapshot(frame,side)
    local world = UNILIB._global.NETWORK.snapshot[frame]
    if world == nil then
        return false
    end
    local lines = snapshot_lines(world)
    for i,name in ipairs(UNILIB._global.NETWORK.root_object_names) do
        lines[#lines + 1] = string.format("HASHROOT.%s=%d", name,
            UNILIB.match.state.hash_obj(world_obj(world,i) or {}))
        if O.pairhash then
            for k,v in pairs(world_obj(world,i) or {}) do
                local ph = UNILIB.match.state.hash_pair(k,v)
                if ph ~= nil then
                    lines[#lines + 1] = string.format("PAIR.%s.%s=%d", name,
                        tostring(k), ph)
                end
            end
        end
    end
    lines[#lines + 1] = "HASHWORLD=" .. tostring(UNILIB.match.hash_snapshot(world))
    table.sort(lines)
    love.filesystem.write("snap_" .. frame .. "_" .. side .. ".txt",table.concat(lines,"\n"))
    print(string.format("[net] snapshot dump frame=%d side=%s lines=%d",frame,side,#lines))
    return true
end
function dump_value(lines,prefix,v,depth)
    local t = type(v)
    if t == "number" then
        lines[#lines + 1] = prefix .. "=(n)" .. string.format("%.17g", v)
    elseif t == "string" then
        lines[#lines + 1] = prefix .. "=(s)" .. tostring(v)
    elseif t == "boolean" then
        lines[#lines + 1] = prefix .. "=(b)" .. tostring(v)
    elseif t == "table" and depth <= 8
    and (depth == 0 or UNILIB.match.state.table_is_pure(v)) then
        for k,x in pairs(v) do
            local kt = (type(k) == "number") and "k" or "s"
            dump_value(lines,prefix .. "." .. kt .. tostring(k),x,depth + 1)
        end
    end
end
-- 每帧 GC 前: 逐帧 hash / 指定区间快照 / 最终输入
function gc(f)
    if UNILIB._global.NETWORK.snapshot[f] == nil then
        return
    end
    if O.framehash then
        UNILIB._global.NETWORK.framehash = UNILIB._global.NETWORK.framehash or {}
        UNILIB._global.NETWORK.framehash[#UNILIB._global.NETWORK.framehash + 1] = string.format("%d %d", f,
            math.floor(UNILIB.match.hash_snapshot(UNILIB._global.NETWORK.snapshot[f])) % 4294967296)
        if #UNILIB._global.NETWORK.framehash % 200 == 0 then
            love.filesystem.write("framehash_" ..
                UNILIB._global.MATCH.NETWORK_OPTIONS.side .. ".txt",
                table.concat(UNILIB._global.NETWORK.framehash,"\n"))
        end
    end
    if O.snapdump_from ~= nil and O.snapdump_to ~= nil
    and f >= O.snapdump_from and f <= O.snapdump_to then
        dump_snapshot(f, UNILIB._global.MATCH.NETWORK_OPTIONS.side)
    end
    if O.snapdump_ranges ~= nil then
        for _,r in ipairs(O.snapdump_ranges) do
            if f >= r[1] and f <= r[2] then
                dump_snapshot(f, UNILIB._global.MATCH.NETWORK_OPTIONS.side)
                break
            end
        end
    end
    if O.inputdump then
        UNILIB._global.NETWORK.input_final = UNILIB._global.NETWORK.input_final or {}
        UNILIB._global.NETWORK.input_final[#UNILIB._global.NETWORK.input_final + 1] = string.format("%d %s %s", f,
            tostring(UNILIB._global.SIMULATION.input["L"][f]), tostring(UNILIB._global.SIMULATION.input["R"][f]))
        love.filesystem.write("inputsf_" ..
            UNILIB._global.MATCH.NETWORK_OPTIONS.side .. ".txt",
            table.concat(UNILIB._global.NETWORK.input_final,"\n"))
    end
end
-- 每 60 帧: rootdump / snap_autodump
function gc_per60(f)
    local world = UNILIB._global.NETWORK.snapshot[f]
    if world == nil then
        return
    end
    if O.rootdump then
        local out = {}
        for i,name in ipairs(UNILIB._global.NETWORK.root_object_names) do
            out[#out + 1] = string.format("%s=%08X", name,
                UNILIB.match.state.hash_obj(world_obj(world,i) or {}) % 4294967296)
        end
        table.sort(out)
        love.filesystem.write("roots_" .. f .. "_" ..
            UNILIB._global.MATCH.NETWORK_OPTIONS.side .. ".txt", table.concat(out,"\n"))
    end
    if O.snap_autodump then
        local lines = snapshot_lines(world)
        love.filesystem.write("snapf_" .. f .. "_" ..
            UNILIB._global.MATCH.NETWORK_OPTIONS.side .. ".txt", table.concat(lines,"\n"))
    end
end
function hash_roots_live()
    local res = {}
    for i = 1,#UNILIB._global.NETWORK.root_object_names do
        local name = UNILIB._global.NETWORK.root_object_names[i]
        local obj = _G[name]
        if obj ~= nil then
            res[name] = UNILIB.match.state.hash_obj(obj)
        end
    end
    for i = 1,#UNILIB._global.NETWORK.root_scalar_names do
        local name = UNILIB._global.NETWORK.root_scalar_names[i]
        local v = _G[name]
        if type(v) == "number" then
            res[name] = v
        end
    end
    for _,side in ipairs({"L","R"}) do
        local char = UNILIB.match.side_char(side)
        for _,table_name in ipairs(UNILIB._global.MATCH.NETWORK_PROJECTILE_TABLES) do
            local list = char[table_name] or {}
            for j = 1,#list do
                res[side .. "." .. table_name .. "[" .. j .. "]"] =
                    UNILIB.match.state.hash_projectile(list[j])
            end
        end
    end
    return res
end
-- desync 报告(match/main.lua 的 network_write_desync_report)里追加的开发者明细:
--   分叉帧的输入 / 远端输入 / 实际用过的输入, 和该帧每个根的实时 hash(每 60 帧记一次, 见 root_hash)
function desync_lines(f,lines)
    local net = UNILIB._global.NETWORK.net
    lines[#lines + 1] = "== dev input"
    lines[#lines + 1] = "inpL=" .. tostring(UNILIB._global.SIMULATION.input["L"][f])
    lines[#lines + 1] = "inpR=" .. tostring(UNILIB._global.SIMULATION.input["R"][f])
    lines[#lines + 1] = "usedR=" .. tostring(net.used[f])
    lines[#lines + 1] = "remR=" .. tostring(net.remote_inputs[f])
    local rh = UNILIB._global.NETWORK.root_hash[f]
    if rh ~= nil then
        local out = {}
        for k,v in pairs(rh) do
            out[#out + 1] = tostring(k) .. "=" .. tostring(v)
        end
        table.sort(out)
        lines[#lines + 1] = "== dev roothash"
        for i = 1,#out do
            lines[#lines + 1] = out[i]
        end
    end
end
-- 把快照图里某张表展开成只读深拷贝(恢复不走这里, 只给诊断看; 原来在 state/main.lua 的 graph_materialize)
function materialize(index,t,memo)
    if type(t) ~= "table" then
        return t
    end
    local copy = index[t]
    if not copy then
        return t
    end
    if memo[t] ~= nil then
        return memo[t]
    end
    local res = {}
    memo[t] = res
    for k,v in next,copy do
        res[k] = materialize(index,v,memo)
    end
    return res
end
function snapshot_lines(world)
    local lines = {}
    for i,name in ipairs(UNILIB._global.NETWORK.root_object_names) do
        dump_value(lines,name,world_obj(world,i) or {},0)
    end
    for i = 1,#UNILIB._global.NETWORK.root_scalar_names do
        local name = UNILIB._global.NETWORK.root_scalar_names[i]
        lines[#lines + 1] = name .. "=" .. tostring(world.scalars[name])
    end
    -- side_rng.L / R 是 {RNG 名 = 状态}(见 match/main.lua 的 network_snapshot_side_rng)
    for _,side in ipairs({"L","R"}) do
        for name,state in pairs(world.side_rng[side]) do
            lines[#lines + 1] = "side_rng." .. side .. "." .. tostring(name) .. "=" .. tostring(state)
        end
    end
    table.sort(lines)
    return lines
end
function state_dump(frame,side)
    local lines = {}
    for i = 1,#UNILIB._global.NETWORK.root_object_names do
        local name = UNILIB._global.NETWORK.root_object_names[i]
        local obj = _G[name]
        if obj ~= nil then
            dump_value(lines,name,obj,0)
        end
    end
    for i = 1,#UNILIB._global.NETWORK.root_scalar_names do
        local nm = UNILIB._global.NETWORK.root_scalar_names[i]
        lines[#lines + 1] = nm .. "=" .. tostring(_G[nm])
    end
    for _,sd in ipairs({"L","R"}) do
        local char = UNILIB.match.side_char(sd)
        for _,tn in ipairs(UNILIB._global.MATCH.NETWORK_PROJECTILE_TABLES) do
            for pi = 1,#char[tn] do
                dump_value(lines,sd .. "." .. tn .. "." .. pi,char[tn][pi],0)
            end
        end
    end
    for f = frame - 6,frame + 6 do
        lines[#lines + 1] = string.format("input.L.%d=%s",f,tostring(UNILIB._global.SIMULATION.input["L"][f]))
        lines[#lines + 1] = string.format("input.R.%d=%s",f,tostring(UNILIB._global.SIMULATION.input["R"][f]))
        if UNILIB._global.NETWORK.net ~= nil then
            lines[#lines + 1] = string.format("used.%d=%s",f,tostring(UNILIB._global.NETWORK.net.used[f]))
            lines[#lines + 1] = string.format("remote.%d=%s",f,tostring(UNILIB._global.NETWORK.net.remote_inputs[f]))
        end
    end
    table.sort(lines)
    love.filesystem.write("state_" .. side .. ".txt",table.concat(lines,"\n"))
    print(string.format("[net] state dump frame=%d side=%s lines=%d",frame,side,#lines))
end
-- 快照里第 i 个根的只读视图(按需展开, 同一份快照只展开一次); 只算了 hash 没抓图的快照返回 nil
function world_obj(world,i)
    local ref = world.root_refs[i]
    if ref == nil or world.graph == nil then
        return nil
    end
    world.views = world.views or {}
    local view = world.views[i]
    if view == nil then
        view = materialize(world.graph,ref,{})
        world.views[i] = view
    end
    return view
end
return {
    before_snapshot = before_snapshot,
    desync_lines = desync_lines,
    gc = gc,
    gc_per60 = gc_per60,
    hash_roots_live = hash_roots_live,
}