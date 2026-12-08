-- 纯数据投影: 快照 / 恢复 / 哈希
local M = {}
-- 规则:
--   number/string/boolean            -> 纯数据, 深拷贝
--   纯表(无函数/无 userdata/无元表)  -> 深拷贝
--   行为引用(动画表/回调/音效句柄)   -> 按引用存(不可序列化, 但内存快照可以)
--   VFX 容器                         -> 不进判定快照
--   投物容器                         -> 由 session 单独处理(按引用 + 字段快照)
--   应用队列(装闭包)                 -> 浅拷贝数组(元素按引用)
local state_bit = require("bit")
local HASH_SEED = 2166136261
local NETWORK_CONTAINER_KEYS = {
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
local NETWORK_REF_LIST_KEYS = {
    -- 应用队列现在是纯数据命令(见 network/commands.lua), 不再按引用数组处理
}
local NETWORK_HASH_IGNORE = {
    -- 目前只是测试阶段之后要改 要从根据双方角色从文件获取 获取哪个字段不用参与修正
    -- 纯视觉字段: 只影响绘制, 不参与判定, 不进 hash(否则两边绘制参数不同会误报 desync)
    shot_sys_oroboros_aim_r = true, -- oroboros 旋转角度
    shot_sys_reticle = true,        -- 准星随机初始位置
    basic_prop_cache = true,        -- 绘制用的插值坐标缓存(非判定状态)
    -- oroboros 链条锚点: 由准星(随机初始位置)算出的绘制坐标
    shot_sys_oroboros_front = true,
    shot_sys_oroboros_mid = true,
    shot_sys_oroboros_back = true,
    -- 动画引用表(名字不以 _animation 结尾, 之前没被 behavior 规则排除)
    shot_sys_oroboros_animation_table = true,
    shot_sys_reticle_animation_table = true,
    -- VFX 生成位置(视觉), 由 VFX 随机/位置推导, 不参与判定
    hit_VFX_dynamic_spawn_pos = true,
}
-- 设计约束: 角色/舞台字段不允许直接引用 *_data_* 全局表(box 类字段在赋值端已经复制)
-- 这里只在开发期断言一次; 运行期恢复一律原地写, 不再逐表检查
function M.assert_no_shared_data()
    local data = setmetatable({},{__mode = "k"})
    local function rec(t,depth)
        if type(t) ~= "table" or depth > 6 or data[t] then
            return
        end
        data[t] = true
        for _,v in pairs(t) do
            if type(v) == "table" then
                rec(v,depth + 1)
            end
        end
    end
    for name,value in pairs(_G) do
        if type(name) == "string" and type(value) == "table"
        and name:find("_data_",1,true) then
            rec(value,0)
        end
    end
    local bad = 0
    for i = 1,#UNILIB._global.NETWORK.root_object_names do
        local root = UNILIB._global.NETWORK.root_object_names[i]
        local obj = _G[root]
        if obj ~= nil then
            for k,v in pairs(obj) do
                if type(v) == "table" and data[v]
                and not UNI_LIB.session.state.key_is_behavior(k)
                and not UNI_LIB.session.state.key_is_container(k) then
                    bad = bad + 1
                    print(string.format("[network] shared data alias: %s.%s", root, tostring(k)))
                end
            end
        end
    end
    return bad
end

function M.key_is_container(k)
    return type(k) == "string" and NETWORK_CONTAINER_KEYS[k] == true
end
function M.key_is_ref_list(k)
    return type(k) == "string" and NETWORK_REF_LIST_KEYS[k] == true
end
function M.key_is_behavior(k)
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
function M.table_is_pure(v,depth)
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
            if not UNI_LIB.session.state.table_is_pure(x,depth + 1) then
                return false
            end
        else
            return false
        end
    end
    return true
end
-- 单个对象 -> 快照表
function M.snapshot_obj(obj)
    local snap = {}
    for k,v in pairs(obj) do
        local t = type(v)
        if t == "number" or t == "string" or t == "boolean" then
            snap[k] = v
        elseif t == "function" then
            -- 招式会往角色身上挂函数(命中特效插入函数等), 回滚必须能把它们也恢复,
            -- 否则会残留上一招的特效/动作
            snap[k] = v
        elseif t == "table" then
            if UNI_LIB.session.state.key_is_container(k) then
                -- 容器单独处理
            elseif UNI_LIB.session.state.key_is_ref_list(k) then
                local list = {}
                for i = 1,#v do
                    list[i] = v[i]
                end
                snap[k] = list
            elseif UNI_LIB.session.state.key_is_behavior(k) then
                snap[k] = v
            elseif UNI_LIB.session.state.table_is_pure(v) then
                snap[k] = common_table_deepcopy(v)
            else
                snap[k] = v
            end
        end
    end
    return snap
end
-- 纯表原地恢复: 保留子表身份, 不把快照里的表直接挂到活对象上
-- (否则下一帧仿真会写坏快照)
function M.restore_pure_table(dst,src)
    for k,v in pairs(src) do
        if type(v) == "table" then
            if type(dst[k]) == "table"
            and getmetatable(dst[k]) == nil
            and UNI_LIB.session.state.table_is_pure(v)
            then
                UNI_LIB.session.state.restore_pure_table(dst[k],v)
            else
                dst[k] = common_table_deepcopy(v)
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
function M.restore_pure_in_place(dst,src)
    for k,v in pairs(src) do
        if type(v) == "table" then
            local dv = dst[k]
            if type(dv) == "table"
            and getmetatable(dv) == nil
            then
                UNI_LIB.session.state.restore_pure_in_place(dv,v)
            else
                dst[k] = common_table_deepcopy(v)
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
function M.restore_obj(obj,snap)
    for k,v in pairs(snap) do
        local restore_in_place = type(v) == "table"
            and UNI_LIB.session.state.table_is_pure(v)
            and not UNI_LIB.session.state.key_is_behavior(k)
            and not UNI_LIB.session.state.key_is_ref_list(k)
        if restore_in_place then
            local dst = obj[k]
            if type(dst) == "table" and getmetatable(dst) == nil then
                -- 原地恢复: 动画表/子对象被多处引用时, 身份必须保持不变
                UNI_LIB.session.state.restore_pure_in_place(dst,v)
            else
                obj[k] = common_table_deepcopy(v)
            end
        elseif type(v) == "table" and UNI_LIB.session.state.key_is_ref_list(k) then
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
        if snap[k] == nil and not UNI_LIB.session.state.key_is_container(k) then
            local t = type(v)
            if t == "number" or t == "string" or t == "boolean" then
                obj[k] = nil
            elseif t == "table" then
                if UNI_LIB.session.state.key_is_ref_list(k) or UNI_LIB.session.state.key_is_behavior(k) then
                    obj[k] = nil
                elseif UNI_LIB.session.state.table_is_pure(v) then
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
function M.hash_mix(h,v)
    v = state_bit.tobit(v)
    h = state_bit.bxor(h,v)
    h = state_bit.tobit(state_bit.lshift(h,5) + state_bit.rshift(h,2) + h)
    return h
end
function M.hash_string(h,text)
    for i = 1,#text do
        h = UNI_LIB.session.state.hash_mix(h,text:byte(i))
    end
    return h
end
function M.hash_number(h,v)
    -- 强制 32 位整数: 浮点累加会因 pairs 顺序产生不同结果
    local n = math.floor(v*4096 + 0.5) % 4294967296
    return UNI_LIB.session.state.hash_mix(h,state_bit.tobit(n))
end
function M.hash_value(h,value)
    local t = type(value)
    if t == "number" then
        return UNI_LIB.session.state.hash_number(h,value)
    elseif t == "string" then
        return UNI_LIB.session.state.hash_string(h,value)
    elseif t == "boolean" then
        return UNI_LIB.session.state.hash_mix(h,value and 1 or 2)
    end
    return UNI_LIB.session.state.hash_mix(h,3)
end
function M.hash_key(h,k)
    if type(k) == "number" then
        return UNI_LIB.session.state.hash_number(h,k)
    end
    return UNI_LIB.session.state.hash_string(h,tostring(k))
end
function M.hash_table(hash,t,depth)
    depth = depth or 0
    if depth > 6 then
        return hash
    end
    local acc = 0
    for k,v in pairs(t) do
        local pair_hash = HASH_SEED
        pair_hash = UNI_LIB.session.state.hash_key(pair_hash,k)
        if type(v) == "table" then
            if UNI_LIB.session.state.table_is_pure(v) then
                pair_hash = UNI_LIB.session.state.hash_table(pair_hash,v,depth + 1)
            else
                pair_hash = nil -- 对象引用不进 hash
            end
        else
            pair_hash = UNI_LIB.session.state.hash_value(pair_hash,v)
        end
        if pair_hash ~= nil then
            acc = state_bit.tobit(acc + pair_hash)
        end
    end
    return state_bit.tobit(hash + acc)
end
-- 单个 key/value 的 pair hash(排查用: 定位到底是哪个字段导致 hash 不同)
function M.hash_pair(k,v)
    local include = true
    if NETWORK_HASH_IGNORE[k] ~= nil then
        include = false
    end
    if UNI_LIB.session.state.key_is_container(k) or UNI_LIB.session.state.key_is_behavior(k)
    or UNI_LIB.session.state.key_is_ref_list(k) then
        include = false
    end
    if type(k) == "number" and k ~= 5 and k ~= 6 then
        include = false
    end
    if not include then
        return nil
    end
    local h = HASH_SEED
    h = UNI_LIB.session.state.hash_key(h,k)
    if type(v) == "table" then
        if not UNI_LIB.session.state.table_is_pure(v) then
            return nil
        end
        h = UNI_LIB.session.state.hash_table(h,v,0)
    else
        h = UNI_LIB.session.state.hash_value(h,v)
    end
    return h
end
function M.hash_obj(obj)
    local acc = 0
    for k,v in pairs(obj) do
        local include = true
        if NETWORK_HASH_IGNORE[k] then
            include = false
        end
        if UNI_LIB.session.state.key_is_container(k) or UNI_LIB.session.state.key_is_behavior(k) or UNI_LIB.session.state.key_is_ref_list(k) then
            include = false
        end
        -- 顶层数字键 [1..8] 是 x/y/z/opacity/sx/sy/r/f: 只有 5(朝向) 和 6(y 缩放)
        -- 参与碰撞, 其余都是画坐标, 不进判定 hash
        -- [5] 朝向 / [6] y 缩放 参与碰撞; [8] 是动画帧号, 会驱动状态, 也必须进 hash
        if type(k) == "number" and k ~= 5 and k ~= 6 and k ~= 8 then
            include = false
        end
        if include then
            local pair_hash = HASH_SEED
            pair_hash = UNI_LIB.session.state.hash_key(pair_hash,k)
            if type(v) == "table" then
                if UNI_LIB.session.state.table_is_pure(v) then
                    pair_hash = UNI_LIB.session.state.hash_table(pair_hash,v,0)
                else
                    pair_hash = nil -- 对象引用不进 hash
                end
            else
                pair_hash = UNI_LIB.session.state.hash_value(pair_hash,v)
            end
            if pair_hash ~= nil then
                acc = state_bit.tobit(acc + pair_hash)
            end
        end
    end
    return state_bit.tobit(acc)
end
function M.hash_projectile(obj)
    return UNI_LIB.session.state.hash_obj(obj)
end
-- 组件注册
UNI_LIB = UNI_LIB or {}
UNI_LIB.session = UNI_LIB.session or {}
UNI_LIB.session.state = M
return M