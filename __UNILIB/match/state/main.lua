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
                and not UNI_LIB.match.state.key_is_behavior(k)
                and not UNI_LIB.match.state.key_is_container(k) then
                    bad = bad + 1
                    print(string.format("[network] shared data alias: %s.%s", root, tostring(k)))
                end
            end
        end
    end
    return bad
end

function M.key_is_container(k)
    return type(k) == "string" and UNILIB._global.MATCH.NETWORK_CONTAINER_KEYS[k] == true
end
function M.key_is_ref_list(k)
    return type(k) == "string" and UNILIB._global.MATCH.NETWORK_REF_LIST_KEYS[k] == true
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
            if not UNI_LIB.match.state.table_is_pure(x,depth + 1) then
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
            if UNI_LIB.match.state.key_is_container(k) then
                -- 容器单独处理
            elseif UNI_LIB.match.state.key_is_ref_list(k) then
                local list = {}
                for i = 1,#v do
                    list[i] = v[i]
                end
                snap[k] = list
            elseif UNI_LIB.match.state.key_is_behavior(k) then
                snap[k] = v
            elseif UNI_LIB.match.state.table_is_pure(v) then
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
            and UNI_LIB.match.state.table_is_pure(v)
            then
                UNI_LIB.match.state.restore_pure_table(dst[k],v)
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
                UNI_LIB.match.state.restore_pure_in_place(dv,v)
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
            and UNI_LIB.match.state.table_is_pure(v)
            and not UNI_LIB.match.state.key_is_behavior(k)
            and not UNI_LIB.match.state.key_is_ref_list(k)
        if restore_in_place then
            local dst = obj[k]
            if type(dst) == "table" and getmetatable(dst) == nil then
                -- 原地恢复: 动画表/子对象被多处引用时, 身份必须保持不变
                UNI_LIB.match.state.restore_pure_in_place(dst,v)
            else
                obj[k] = common_table_deepcopy(v)
            end
        elseif type(v) == "table" and UNI_LIB.match.state.key_is_ref_list(k) then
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
        if snap[k] == nil and not UNI_LIB.match.state.key_is_container(k) then
            local t = type(v)
            if t == "number" or t == "string" or t == "boolean" then
                obj[k] = nil
            elseif t == "table" then
                if UNI_LIB.match.state.key_is_ref_list(k) or UNI_LIB.match.state.key_is_behavior(k) then
                    obj[k] = nil
                elseif UNI_LIB.match.state.table_is_pure(v) then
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
        h = UNI_LIB.match.state.hash_mix(h,text:byte(i))
    end
    return h
end
function M.hash_number(h,v)
    -- 强制 32 位整数: 浮点累加会因 pairs 顺序产生不同结果
    local n = math.floor(v*4096 + 0.5) % 4294967296
    return UNI_LIB.match.state.hash_mix(h,state_bit.tobit(n))
end
function M.hash_value(h,value)
    local t = type(value)
    if t == "number" then
        return UNI_LIB.match.state.hash_number(h,value)
    elseif t == "string" then
        return UNI_LIB.match.state.hash_string(h,value)
    elseif t == "boolean" then
        return UNI_LIB.match.state.hash_mix(h,value and 1 or 2)
    end
    return UNI_LIB.match.state.hash_mix(h,3)
end
function M.hash_key(h,k)
    if type(k) == "number" then
        return UNI_LIB.match.state.hash_number(h,k)
    end
    return UNI_LIB.match.state.hash_string(h,tostring(k))
end
function M.hash_table(hash,t,depth)
    depth = depth or 0
    if depth > 6 then
        return hash
    end
    local acc = 0
    for k,v in pairs(t) do
        local pair_hash = HASH_SEED
        pair_hash = UNI_LIB.match.state.hash_key(pair_hash,k)
        if type(v) == "table" then
            if UNI_LIB.match.state.table_is_pure(v) then
                pair_hash = UNI_LIB.match.state.hash_table(pair_hash,v,depth + 1)
            else
                pair_hash = nil -- 对象引用不进 hash
            end
        else
            pair_hash = UNI_LIB.match.state.hash_value(pair_hash,v)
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
    if UNILIB._global.MATCH.NETWORK_HASH_IGNORE[k] ~= nil then
        include = false
    end
    if UNI_LIB.match.state.key_is_container(k) or UNI_LIB.match.state.key_is_behavior(k)
    or UNI_LIB.match.state.key_is_ref_list(k) then
        include = false
    end
    if type(k) == "number" and k ~= 5 and k ~= 6 then
        include = false
    end
    if not include then
        return nil
    end
    local h = HASH_SEED
    h = UNI_LIB.match.state.hash_key(h,k)
    if type(v) == "table" then
        if not UNI_LIB.match.state.table_is_pure(v) then
            return nil
        end
        h = UNI_LIB.match.state.hash_table(h,v,0)
    else
        h = UNI_LIB.match.state.hash_value(h,v)
    end
    return h
end
function M.hash_obj(obj)
    local acc = 0
    for k,v in pairs(obj) do
        local include = true
        if UNILIB._global.MATCH.NETWORK_HASH_IGNORE[k] then
            include = false
        end
        if UNI_LIB.match.state.key_is_container(k) or UNI_LIB.match.state.key_is_behavior(k) or UNI_LIB.match.state.key_is_ref_list(k) then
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
            pair_hash = UNI_LIB.match.state.hash_key(pair_hash,k)
            if type(v) == "table" then
                if UNI_LIB.match.state.table_is_pure(v) then
                    pair_hash = UNI_LIB.match.state.hash_table(pair_hash,v,0)
                else
                    pair_hash = nil -- 对象引用不进 hash
                end
            else
                pair_hash = UNI_LIB.match.state.hash_value(pair_hash,v)
            end
            if pair_hash ~= nil then
                acc = state_bit.tobit(acc + pair_hash)
            end
        end
    end
    return state_bit.tobit(acc)
end
function M.hash_projectile(obj)
    return UNI_LIB.match.state.hash_obj(obj)
end
-- ===== 图快照: 身份保持的统一同步 =====
-- 旧规则(按 key 名 / 是否纯表 决定 深拷贝 or 存引用)的问题:
--   同一张表"纯不纯"会随内容变化(动画槽位表装进带闭包的动画就从深拷贝变成存引用);
--   存引用时快照和活对象共用一张表, 之后被原地改写, 快照也跟着变;
--   深拷贝时快照里的子表换了身份, 动画 op 里 {"v",obj} 捕获的还是旧身份;
--   子对象被整表替换(obj[k] = {...})后, 恢复写进新表, 动画还在写旧表.
-- 图快照只有一条规则: 从根出发, 每张可达的可变表各自浅拷贝一份, 以"表身份"为键;
-- 恢复时把每张表原地还原成当时的内容. "谁指向谁"和"每张表里是什么"同时回到那一帧,
-- 动画捕获的对象 / 槽位里装的是哪个动画 / 闭包捕获的 self 天然一致, 不再需要逐字段写规则.
-- 不进图(只按引用保存, 不还原内容):
--   冻结表: 创建后不再修改的数据. 动画表在 init_*_anim_* 时自动冻结(见 match/main.lua)
--   不透明表: 运行框架自身的表(_G / UNILIB._global ...), 由 mark_opaque 登记
--   有元表的表
--   behavior key(audio / sprite_batch / state_machine / texture / *_SFX / *_animation / *_function)
--   NETWORK_GRAPH_OPAQUE_KEYS 里登记的 key
-- 约束:
--   冻结表冻结后不能再改
--   闭包的可变状态必须放在可达的表里(例如 __boxes), 不能放在 upvalue
local graph_frozen = setmetatable({},{__mode = "k"})
local graph_opaque = setmetatable({},{__mode = "k"})
function M.freeze(t)
    if type(t) == "table" then
        graph_frozen[t] = true
    end
    return t
end
function M.is_frozen(t)
    return graph_frozen[t] == true
end
function M.mark_opaque(t)
    if type(t) == "table" then
        graph_opaque[t] = true
    end
    return t
end
local function graph_key_is_opaque(k)
    if type(k) ~= "string" then
        return false
    end
    local opaque_keys = UNILIB._global.MATCH.NETWORK_GRAPH_OPAQUE_KEYS
    if opaque_keys ~= nil and opaque_keys[k] then
        return true
    end
    return UNI_LIB.match.state.key_is_behavior(k)
end
local function graph_skip(k,v)
    if graph_frozen[v] or graph_opaque[v] then
        return true
    end
    if getmetatable(v) ~= nil then
        return true
    end
    return graph_key_is_opaque(k)
end
-- 抓取: 返回 index[表] = 该表的浅拷贝
function M.graph_capture(roots)
    local index = {}
    local stack = {}
    local n = 0
    for i = 1,#roots do
        local r = roots[i]
        if type(r) == "table" and index[r] == nil then
            index[r] = false
            n = n + 1
            stack[n] = r
        end
    end
    while n > 0 do
        local t = stack[n]
        stack[n] = nil
        n = n - 1
        local copy = {}
        for k,v in next,t do
            copy[k] = v
            if type(v) == "table" and index[v] == nil and not graph_skip(k,v) then
                index[v] = false
                n = n + 1
                stack[n] = v
            end
        end
        index[t] = copy
    end
    return index
end
-- 恢复: 每张表原地还原(表身份不变, 新建的表自然变成垃圾)
function M.graph_restore(index)
    for t,copy in next,index do
        if copy then
            for k in next,t do
                if copy[k] == nil then
                    rawset(t,k,nil)
                end
            end
            for k,v in next,copy do
                if rawget(t,k) ~= v then
                    rawset(t,k,v)
                end
            end
        end
    end
end
-- 只读视图: 把某个根在快照里的内容展开成深拷贝(诊断/旧代码读 world.objs[i] 用)
function M.graph_materialize(index,t,memo)
    if type(t) ~= "table" then
        return t
    end
    local copy = index[t]
    if not copy then
        return t
    end
    memo = memo or {}
    if memo[t] ~= nil then
        return memo[t]
    end
    local res = {}
    memo[t] = res
    for k,v in next,copy do
        res[k] = UNI_LIB.match.state.graph_materialize(index,v,memo)
    end
    return res
end
function M.graph_count(index)
    local tables,fields = 0,0
    for _,copy in next,index do
        if copy then
            tables = tables + 1
            for _ in next,copy do
                fields = fields + 1
            end
        end
    end
    return tables,fields
end
-- 开发期: 按 根.key 统计图快照里各子树的体量(决定要不要登记 NETWORK_GRAPH_OPAQUE_KEYS)
function M.graph_profile(names)
    local seen = {}
    local rows = {}
    for i = 1,#names do
        local obj = _G[names[i]]
        if type(obj) == "table" then
            seen[obj] = true
        end
    end
    for i = 1,#names do
        local name = names[i]
        local obj = _G[name]
        if type(obj) == "table" then
            local keys = {}
            for k in next,obj do
                keys[#keys + 1] = k
            end
            table.sort(keys,function(a,b) return tostring(a) < tostring(b) end)
            for _,k in ipairs(keys) do
                local v = obj[k]
                if type(v) == "table" and not seen[v] and not graph_skip(k,v) then
                    local tables,fields = 0,0
                    local stack = {v}
                    seen[v] = true
                    while #stack > 0 do
                        local t = table.remove(stack)
                        tables = tables + 1
                        for k2,x in next,t do
                            fields = fields + 1
                            if type(x) == "table" and not seen[x] and not graph_skip(k2,x) then
                                seen[x] = true
                                stack[#stack + 1] = x
                            end
                        end
                    end
                    rows[#rows + 1] = {name .. "." .. tostring(k),tables,fields}
                end
            end
        end
    end
    table.sort(rows,function(a,b) return a[3] > b[3] end)
    return rows
end
-- 开发期校验用的全量摘要: 覆盖所有字段(包括不进判定 hash 的视觉字段)
--   数值按 %.17g 精确比较; 函数不比较(闭包每次重建身份都会变)
--   冻结表比较结构签名, 其中 {"v",obj} 捕获的对象按身份比较(能抓出"动画写旧表"这类错位)
local function graph_digest_scalar(v)
    local t = type(v)
    if t == "number" then
        return M.hash_string(HASH_SEED,string.format("%.17g",v))
    elseif t == "string" then
        return M.hash_string(HASH_SEED,"s" .. v)
    elseif t == "boolean" then
        return v and 11 or 13
    elseif t == "nil" then
        return 17
    elseif t == "function" then
        return 19
    end
    return M.hash_string(HASH_SEED,tostring(v))
end
local function graph_key_digest(k)
    return M.hash_string(HASH_SEED,type(k) .. ":" .. tostring(k))
end
-- 校验摘要时的上下文(每次 graph_digest_roots 重建):
--   root_set : 根对象. 递归中遇到别的根对象只比身份, 内容由它自己那一行负责
--   reach    : 当前从根可达的可变表. 冻结动画里 {"v",x} 捕获的 x 若可达 -> 比身份(抓"动画写旧表");
--              不可达(创建动画时的临时局部表) -> 比内容(每次重建身份都会变, 比身份是误报)
--   sig_memo : 本次调用内的冻结表签名缓存
local graph_digest_root_set = nil
local graph_digest_reach = nil
local graph_digest_sig_memo = nil
local graph_digest_value
local function graph_frozen_signature(t,depth)
    if depth == 0 and graph_digest_sig_memo ~= nil and graph_digest_sig_memo[t] ~= nil then
        return graph_digest_sig_memo[t]
    end
    if depth > 32 then
        return 29
    end
    local is_capture = t[1] == "v"
    local acc = 0
    for k,x in next,t do
        local hv
        if type(x) == "table" then
            if is_capture and k == 2 and not graph_frozen[x] then
                if (graph_digest_reach ~= nil and graph_digest_reach[x] ~= nil)
                or (graph_digest_root_set ~= nil and graph_digest_root_set[x]) then
                    hv = M.hash_string(HASH_SEED,"ref:" .. tostring(x))
                else
                    hv = graph_digest_value(x,6,{})
                end
            else
                hv = graph_frozen_signature(x,depth + 1)
            end
        else
            hv = graph_digest_scalar(x)
        end
        acc = state_bit.tobit(acc + M.hash_mix(graph_key_digest(k),hv))
    end
    if depth == 0 and graph_digest_sig_memo ~= nil then
        graph_digest_sig_memo[t] = acc
    end
    return acc
end
function graph_digest_value(v,depth,path)
    if type(v) ~= "table" then
        return graph_digest_scalar(v)
    end
    if graph_frozen[v] then
        return graph_frozen_signature(v,0)
    end
    if graph_opaque[v] or getmetatable(v) ~= nil then
        return M.hash_string(HASH_SEED,tostring(v))
    end
    if graph_digest_root_set ~= nil and graph_digest_root_set[v] then
        return M.hash_string(HASH_SEED,"root:" .. tostring(v))
    end
    if depth > 12 or path[v] then
        return 23
    end
    path[v] = true
    local acc = 0
    for k,x in next,v do
        acc = state_bit.tobit(acc + M.hash_mix(graph_key_digest(k),graph_digest_value(x,depth + 1,path)))
    end
    path[v] = nil
    return acc
end
-- 返回 { ["根.key"] = h, ["根.key.子key"] = h }; 容器(投物/VFX 列表)再展开一层到 根.key.i.字段
function M.graph_digest_roots(names,ignore)
    local res = {}
    local roots = {}
    graph_digest_root_set = {}
    graph_digest_sig_memo = {}
    for i = 1,#names do
        local obj = _G[names[i]]
        if type(obj) == "table" then
            graph_digest_root_set[obj] = true
            roots[#roots + 1] = obj
        end
    end
    graph_digest_reach = M.graph_capture(roots)
    local function plain(v)
        return type(v) == "table" and not graph_frozen[v] and not graph_opaque[v]
            and getmetatable(v) == nil and not graph_digest_root_set[v]
    end
    for i = 1,#names do
        local name = names[i]
        local obj = _G[name]
        if type(obj) == "table" then
            for k,v in next,obj do
                if not (ignore ~= nil and type(k) == "string" and ignore[k]) then
                    local label = name .. "." .. tostring(k)
                    if plain(v) then
                        res[label] = 31
                        local container = M.key_is_container(k)
                        for k2,x in next,v do
                            local label2 = label .. "." .. tostring(k2)
                            if container and plain(x) then
                                res[label2] = 37
                                for k3,y in next,x do
                                    if not (ignore ~= nil and type(k3) == "string" and ignore[k3]) then
                                        res[label2 .. "." .. tostring(k3)] =
                                            graph_digest_value(y,3,{[obj] = true,[v] = true,[x] = true})
                                    end
                                end
                            else
                                res[label2] = graph_digest_value(x,2,{[obj] = true,[v] = true})
                            end
                        end
                    else
                        res[label] = graph_digest_value(v,1,{[obj] = true})
                    end
                end
            end
        end
    end
    graph_digest_root_set = nil
    graph_digest_reach = nil
    graph_digest_sig_memo = nil
    return res
end
function M.graph_digest_diff(a,b)
    local res = {}
    for k,v in next,a do
        if b[k] ~= v then
            res[#res + 1] = k
        end
    end
    for k in next,b do
        if a[k] == nil then
            res[#res + 1] = k
        end
    end
    table.sort(res)
    return res
end
-- 组件注册
UNI_LIB = UNI_LIB or {}
UNI_LIB.match = UNI_LIB.match or {}
UNI_LIB.match.state = M
return M