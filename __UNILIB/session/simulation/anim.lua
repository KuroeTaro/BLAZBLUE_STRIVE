-- 动画帧事件执行器
-- 编译后 res[frame] 是纯数据 op 列表(配方见 tools 侧的动画编译器), 这里解释执行。
-- op 格式:
--   {"set",base,key,value}   {"setm",{{lhs},..},{rhs,..}}   {"local",name[,value]}
--   {"setlv",name,value}     {"if",cond,thenOps[,elseOps]}  call 表达式本身
-- 表达式:
--   {"n",num} {"s",str} {"b",bool} {"nil"} {"v",value}(创建时捕获)
--   {"g",name}(运行时全局) {"lv",name}(帧内局部) {"mem",base,key} {"idx",base,idx}
--   {"call",fn,{args}} {"un",op,e} {"bin",op,a,b} {"lg",op,a,b} {"tbl",{field,..}}
local anim_current_locals = nil
local anim_self = nil
local anim_boxes = nil
local simulation_game_scene_anim_locals_begin
local simulation_game_scene_anim_locals_end
local simulation_game_scene_boxes_of
local simulation_game_scene_behavior_fn
local simulation_game_scene_anim_fn
local simulation_game_scene_anim_run
local function anim_eval(e)
    local tag = e[1]
    if tag == "n" or tag == "s" or tag == "b" or tag == "v" then
        return e[2]
    elseif tag == "g" then
        return _G[e[2]]
    elseif tag == "lv" then
        local locals = anim_current_locals
        if locals then
            return locals[e[2]]
        end
        return nil
    elseif tag == "mem" then
        return anim_eval(e[2])[e[3]]
    elseif tag == "idx" then
        local base = anim_eval(e[2])
        local key = anim_eval(e[3])
        return base[key]
    elseif tag == "nil" then
        return nil
    elseif tag == "self" then
        return anim_self
    elseif tag == "bx" then
        if anim_boxes ~= nil then
            return anim_boxes[e[2]]
        end
        return nil
    elseif tag == "fn" then
        -- 内联函数参数: 每次求值建一个 thunk, 不写回 op 表
        -- (写回去会让动画表混进函数, 破坏纯数据/快照)
        return simulation_game_scene_anim_fn(e[2])
    elseif tag == "mcall" then
        local base = anim_eval(e[2])
        local fn = base[e[3]]
        local args = e[4]
        local count = #args
        if count == 0 then
            return fn(base)
        end
        local values = {}
        for i = 1,count do
            values[i] = anim_eval(args[i])
        end
        return fn(base,unpack(values,1,count))
    elseif tag == "call" then
        local fn = anim_eval(e[2])
        local args = e[3]
        local count = #args
        if count == 0 then
            return fn()
        end
        local values = {}
        for i = 1,count do
            values[i] = anim_eval(args[i])
        end
        return fn(unpack(values,1,count))
    elseif tag == "un" then
        local op = e[2]
        if op == "-" then
            return -anim_eval(e[3])
        elseif op == "not" then
            return not anim_eval(e[3])
        end
        return #anim_eval(e[3])
    elseif tag == "bin" then
        local op = e[2]
        if op == ".." then
            return anim_eval(e[3]) .. anim_eval(e[4])
        elseif op == "==" then
            return anim_eval(e[3]) == anim_eval(e[4])
        elseif op == "~=" then
            return anim_eval(e[3]) ~= anim_eval(e[4])
        elseif op == "<" then
            return anim_eval(e[3]) < anim_eval(e[4])
        elseif op == "<=" then
            return anim_eval(e[3]) <= anim_eval(e[4])
        elseif op == ">" then
            return anim_eval(e[3]) > anim_eval(e[4])
        elseif op == ">=" then
            return anim_eval(e[3]) >= anim_eval(e[4])
        end
        local a = anim_eval(e[3])
        local b = anim_eval(e[4])
        if op == "+" then
            return a + b
        elseif op == "-" then
            return a - b
        elseif op == "*" then
            return a * b
        elseif op == "/" then
            return a / b
        elseif op == "%" then
            return a % b
        end
        return a ^ b
    elseif tag == "lg" then
        local a = anim_eval(e[3])
        if e[2] == "and" then
            if not a then
                return a
            end
        else
            if a then
                return a
            end
        end
        return anim_eval(e[4])
    elseif tag == "tbl" then
        local fields = e[2]
        local res = {}
        local pos = 0
        for i = 1,#fields do
            local field = fields[i]
            if field[1] == "pos" then
                pos = pos + 1
                res[pos] = anim_eval(field[2])
            else
                res[anim_eval(field[2])] = anim_eval(field[3])
            end
        end
        return res
    end
    error("network_anim: bad op tag " .. tostring(tag))
end
local function anim_assign(lhs,value)
    local tag = lhs[1]
    if tag == "idx" then
        local base = anim_eval(lhs[2])
        base[anim_eval(lhs[3])] = value
    elseif tag == "mem" then
        local base = anim_eval(lhs[2])
        base[lhs[3]] = value
    elseif tag == "bx" then
        if anim_boxes ~= nil then
            anim_boxes[lhs[2]] = value
        end
    elseif tag == "id" then
        _G[lhs[2]] = value
    else
        anim_current_locals[lhs[2]] = value
    end
end
local function anim_run_ops(ops)
    if anim_current_locals == nil then
        anim_current_locals = {}
    end
    for i = 1,#ops do
        local op = ops[i]
        local tag = op[1]
        if tag == "set" then
            local base = anim_eval(op[2])
            local key = anim_eval(op[3])
            base[key] = anim_eval(op[4])
        elseif tag == "call" or tag == "mcall" then
            anim_eval(op)
        elseif tag == "local" then
            if op[3] ~= nil then
                anim_current_locals[op[2]] = anim_eval(op[3])
            else
                anim_current_locals[op[2]] = nil
            end
        elseif tag == "setlv" then
            anim_current_locals[op[2]] = anim_eval(op[3])
        elseif tag == "setid" then
            _G[op[2]] = anim_eval(op[3])
        elseif tag == "setbx" then
            if anim_boxes ~= nil then
                anim_boxes[op[2]] = anim_eval(op[3])
            end
        elseif tag == "if" then
            if anim_eval(op[2]) then
                if simulation_game_scene_anim_run(op[3]) then
                    return true
                end
            elseif op[4] ~= nil then
                local else_branch = op[4]
                if else_branch[1] == "if" then
                    -- elseif: 分支本身还是一个 if op
                    else_branch = { else_branch }
                end
                if simulation_game_scene_anim_run(else_branch) then
                    return true
                end
            end
        elseif tag == "ret" then
            return true
        elseif tag == "setm" then
            local lhss = op[2]
            local rhss = op[3]
            local values = {}
            local count = #rhss
            if count == 1 then
                values = { anim_eval(rhss[1]) }
            elseif count > 1 then
                for j = 1,count - 1 do
                    values[j] = anim_eval(rhss[j])
                end
                local tail = { anim_eval(rhss[count]) }
                for j = 1,#tail do
                    values[count - 1 + j] = tail[j]
                end
            end
            for j = 1,#lhss do
                anim_assign(lhss[j],values[j])
            end
        else
            error("simulation_game_scene_anim_run: unknown op tag " .. tostring(tag))
        end
    end
    return false
end
-- 动画机中的递进工具 开始和结束
function simulation_game_scene_anim_locals_begin()
    local prev = anim_current_locals
    anim_current_locals = {}
    return prev
end
function simulation_game_scene_anim_locals_end(prev)
    anim_current_locals = prev
end
-- 内联函数参数(function() ... end)会被编译成 op 列表 + 这个 thunk
-- 行为外置: 绑定对象后的 op 执行器(VFX/projectile 的 update 等)
-- 共享 upvalue 盒: 同一个 creator 里创建的方法共用一张表
function simulation_game_scene_boxes_of(obj,defaults)
    local boxes = obj["__boxes"]
    if boxes == nil then
        boxes = {}
        for name,value in pairs(defaults) do
            boxes[name] = value
        end
        obj["__boxes"] = boxes
    end
    return boxes
end
function simulation_game_scene_behavior_fn(ops,self_obj,boxes)
    return function()
        local prev_self = anim_self
        local prev_locals = anim_current_locals
        local prev_boxes = anim_boxes
        anim_self = self_obj
        anim_boxes = boxes
        anim_current_locals = {}
        simulation_game_scene_anim_run(ops)
        anim_current_locals = prev_locals
        anim_self = prev_self
        anim_boxes = prev_boxes
    end
end
function simulation_game_scene_anim_fn(ops)
    local fn = function()
        local prev = anim_current_locals
        anim_current_locals = {}
        simulation_game_scene_anim_run(ops)
        anim_current_locals = prev
    end
    return fn
end
function simulation_game_scene_anim_run(ops)
    if ops == nil then
        return false
    end
    local own_boxes = ops["__boxes"]
    if own_boxes == nil then
        return anim_run_ops(ops)
    end
    local prev_boxes = anim_boxes
    anim_boxes = own_boxes
    local result = anim_run_ops(ops)
    anim_boxes = prev_boxes
    return result
end

local A = {
    locals_begin = simulation_game_scene_anim_locals_begin,
    locals_end = simulation_game_scene_anim_locals_end,
    fn = simulation_game_scene_anim_fn,
    run = simulation_game_scene_anim_run,
    anim_fn = simulation_game_scene_anim_fn,
    anim_run = simulation_game_scene_anim_run,
    behavior_fn = simulation_game_scene_behavior_fn,
    boxes_of = simulation_game_scene_boxes_of,
}

return A

