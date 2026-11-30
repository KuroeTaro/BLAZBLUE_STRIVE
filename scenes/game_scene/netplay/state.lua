-- 纯数据投影: 快照 / 恢复 / 哈希
-- 规则:
--   number/string/boolean            -> 纯数据, 深拷贝
--   纯表(无函数/无 userdata/无元表)  -> 深拷贝
--   行为引用(动画表/回调/音效句柄)   -> 按引用存(不可序列化, 但内存快照可以)
--   VFX 容器                         -> 不进判定快照
--   投物容器                         -> 由 session 单独处理(按引用 + 字段快照)
--   应用队列(装闭包)                 -> 浅拷贝数组(元素按引用)
local state_bit = require("bit")

-- 全局只读配置表(hurtbox/pushbox/anchor/...): 绝不能被"原地恢复"写坏
NETPLAY_READONLY = setmetatable({},{__mode = "k"})
function netplay_mark_readonly(t,depth)
    depth = depth or 0
    if type(t) ~= "table" or depth > 5 or NETPLAY_READONLY[t] then
        return
    end
    NETPLAY_READONLY[t] = true
    for _,v in pairs(t) do
        if type(v) == "table" then
            netplay_mark_readonly(v,depth + 1)
        end
    end
end
function netplay_mark_readonly_tables()
    for name,value in pairs(_G) do
        if type(name) == "string" and type(value) == "table"
        and name:find("_data_",1,true)
        then
            netplay_mark_readonly(value,0)
        end
    end
end
NETPLAY_CONTAINER_KEYS = {
    projectile_front_table = true,
    projectile_back_table = true,
    projectile_burst_RC_table = true,
    VFX_HUD_table = true,
    VFX_status_front_table = true,
    VFX_status_back_table = true,
    VFX_common_front_table = true,
    VFX_common_back_table = true,
    VFX_hit_front_table = true,
    VFX_hit_back_table = true,
    VFX_black_overlay_table = true
}
NETPLAY_REF_LIST_KEYS = {
    camera_active_application_table = true,
    wallstick_char_obj_active_application_table = true,
    wallstick_stage_obj_active_application_table = true,
    wallbreak_active_application_table = true
}
function netplay_key_is_container(k)
    return type(k) == "string" and NETPLAY_CONTAINER_KEYS[k] == true
end
function netplay_key_is_ref_list(k)
    return type(k) == "string" and NETPLAY_REF_LIST_KEYS[k] == true
end
function netplay_key_is_behavior(k)
    if type(k) ~= "string" then
        return false
    end
    if k:match("_function$") or k:match("_animation$") or k:match("_SFX$") then
        return true
    end
    if k == "audio" or k == "sprite_batch" or k == "state_machine" or k == "texture" then
        return true
    end
    return false
end
function netplay_table_is_pure(v,depth)
    depth = depth or 0
    if depth > 6 then
        return false
    end
    if getmetatable(v) ~= nil then
        return false
    end
    local n = 0
    for k,x in pairs(v) do
        n = n + 1
        if n > 512 then
            return false
        end
        local tk = type(k)
        if tk ~= "number" and tk ~= "string" then
            return false
        end
        local tx = type(x)
        if tx == "number" or tx == "string" or tx == "boolean" then
        elseif tx == "table" then
            if not netplay_table_is_pure(x,depth + 1) then
                return false
            end
        else
            return false
        end
    end
    return true
end
function netplay_deepcopy(v)
    if type(v) ~= "table" then
        return v
    end
    local res = {}
    for k,x in pairs(v) do
        res[k] = netplay_deepcopy(x)
    end
    return res
end
-- 单个对象 -> 快照表
function netplay_snapshot_obj(obj)
    local snap = {}
    for k,v in pairs(obj) do
        local t = type(v)
        if t == "number" or t == "string" or t == "boolean" then
            snap[k] = v
        elseif t == "table" then
            if netplay_key_is_container(k) then
                -- 容器单独处理
            elseif netplay_key_is_ref_list(k) then
                local list = {}
                for i = 1,#v do
                    list[i] = v[i]
                end
                snap[k] = list
            elseif netplay_key_is_behavior(k) then
                snap[k] = v
            elseif netplay_table_is_pure(v) then
                snap[k] = netplay_deepcopy(v)
            else
                snap[k] = v
            end
        end
    end
    return snap
end
-- 纯表原地恢复: 保留子表身份, 不把快照里的表直接挂到活对象上
-- (否则下一帧仿真会写坏快照)
function netplay_restore_pure_table(dst,src)
    for k,v in pairs(src) do
        if type(v) == "table" then
            if type(dst[k]) == "table"
            and getmetatable(dst[k]) == nil
            and netplay_table_is_pure(v)
            then
                netplay_restore_pure_table(dst[k],v)
            else
                dst[k] = netplay_deepcopy(v)
            end
        else
            dst[k] = v
        end
    end
    for k in pairs(dst) do
        if src[k] == nil then
            dst[k] = nil
        end
    end
end
-- 纯表原地恢复: 保留子表身份, 不破坏多引用(动画表被多处引用)
function netplay_restore_pure_in_place(dst,src)
    for k,v in pairs(src) do
        if type(v) == "table" then
            local dv = dst[k]
            if type(dv) == "table" and not NETPLAY_READONLY[dv]
            and getmetatable(dv) == nil
            then
                netplay_restore_pure_in_place(dv,v)
            else
                dst[k] = netplay_deepcopy(v)
            end
        else
            dst[k] = v
        end
    end
    for k in pairs(dst) do
        if src[k] == nil then
            dst[k] = nil
        end
    end
end
-- 快照 -> 原地恢复(保持对象身份, 闭包捕获的 self 不会失效)
function netplay_restore_obj(obj,snap)
    for k,v in pairs(snap) do
        local restore_in_place = type(v) == "table"
            and netplay_table_is_pure(v)
            and not netplay_key_is_behavior(k)
            and not netplay_key_is_ref_list(k)
        if restore_in_place then
            local dst = obj[k]
            if type(dst) == "table" and not NETPLAY_READONLY[dst]
            and getmetatable(dst) == nil
            then
                -- 原地恢复: 动画表/子对象被多处引用时, 身份必须保持不变
                netplay_restore_pure_in_place(dst,v)
            else
                -- 只读配置别名: 换成副本, 避免写坏全局数据
                obj[k] = netplay_deepcopy(v)
            end
        elseif type(v) == "table" and netplay_key_is_ref_list(k) then
            local list = {}
            for i = 1,#v do
                list[i] = v[i]
            end
            obj[k] = list
        else
            obj[k] = v
        end
    end
    for k,v in pairs(obj) do
        if snap[k] == nil and not netplay_key_is_container(k) then
            local t = type(v)
            if t == "number" or t == "string" or t == "boolean" then
                obj[k] = nil
            elseif t == "table" then
                if netplay_key_is_ref_list(k) or netplay_key_is_behavior(k) then
                    obj[k] = nil
                elseif netplay_table_is_pure(v) then
                    obj[k] = nil
                else
                    -- 残留的对象引用(例如回滚前是 wallbreak, 现在不是)
                    obj[k] = nil
                end
            end
        end
    end
end
-- hash: 与 pairs 遍历顺序无关(对每一对 key/value 单独算, 再累加)
-- 否则深拷贝出来的表内部 hash 顺序变了, 同样的内容会算出不同的值
local HASH_SEED = 2166136261
function netplay_hash_mix(h,v)
    v = state_bit.tobit(v)
    h = state_bit.bxor(h,v)
    h = state_bit.tobit(state_bit.lshift(h,5) + state_bit.rshift(h,2) + h)
    return h
end
function netplay_hash_string(h,text)
    for i = 1,#text do
        h = netplay_hash_mix(h,text:byte(i))
    end
    return h
end
function netplay_hash_number(h,v)
    local n = math.floor(v*4096 + 0.5)
    n = n % 4294967296
    return netplay_hash_mix(h,n)
end
function netplay_hash_value(h,value)
    local t = type(value)
    if t == "number" then
        return netplay_hash_number(h,value)
    elseif t == "string" then
        return netplay_hash_string(h,value)
    elseif t == "boolean" then
        return netplay_hash_mix(h,value and 1 or 2)
    end
    return netplay_hash_mix(h,3)
end
function netplay_hash_key(h,k)
    if type(k) == "number" then
        return netplay_hash_number(h,k)
    end
    return netplay_hash_string(h,tostring(k))
end
function netplay_hash_table(hash,t,depth)
    depth = depth or 0
    if depth > 6 then
        return hash
    end
    local acc = 0
    for k,v in pairs(t) do
        local pair_hash = HASH_SEED
        pair_hash = netplay_hash_key(pair_hash,k)
        if type(v) == "table" then
            if netplay_table_is_pure(v) then
                pair_hash = netplay_hash_table(pair_hash,v,depth + 1)
            else
                pair_hash = nil -- 对象引用不进 hash
            end
        else
            pair_hash = netplay_hash_value(pair_hash,v)
        end
        if pair_hash ~= nil then
            acc = (acc + pair_hash) % 4294967296
        end
    end
    return state_bit.tobit(hash + acc)
end
function netplay_hash_obj(obj)
    local acc = 0
    for k,v in pairs(obj) do
        local include = true
        if netplay_key_is_container(k) or netplay_key_is_behavior(k) or netplay_key_is_ref_list(k) then
            include = false
        end
        -- 顶层数字键 [1..8] 是 x/y/z/opacity/sx/sy/r/f: 只有 5(朝向) 和 6(y 缩放)
        -- 参与碰撞, 其余都是画坐标, 不进判定 hash
        if type(k) == "number" and k ~= 5 and k ~= 6 then
            include = false
        end
        if include then
            local pair_hash = HASH_SEED
            pair_hash = netplay_hash_key(pair_hash,k)
            if type(v) == "table" then
                if netplay_table_is_pure(v) then
                    pair_hash = netplay_hash_table(pair_hash,v,0)
                else
                    pair_hash = nil -- 对象引用不进 hash
                end
            else
                pair_hash = netplay_hash_value(pair_hash,v)
            end
            if pair_hash ~= nil then
                acc = (acc + pair_hash) % 4294967296
            end
        end
    end
    return state_bit.tobit(acc)
end
function netplay_hash_projectile(obj)
    return netplay_hash_obj(obj)
end