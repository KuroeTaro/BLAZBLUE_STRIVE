-- 回滚状态: 图快照 / 恢复 / 判定哈希
-- 快照规则见下方"图快照"一节: 每张可达可变表按身份浅拷贝, 恢复时原地还原
-- 判定哈希(hash_obj)只看纯数据字段, 和快照规则无关
local state_bit = require("bit")
local freeze
local graph_capture
local graph_count
local graph_digest_diff
local graph_digest_root_set
local graph_digest_roots
local graph_digest_scalar
local graph_digest_sig_memo
local graph_digest_value
local graph_frozen
local graph_frozen_signature
local graph_key_digest
local graph_key_is_opaque
local graph_materialize
local graph_opaque
local graph_profile
local graph_restore
local graph_skip
local hash_key
local hash_mix
local hash_number
local hash_obj
local hash_pair
local hash_projectile
local HASH_SEED
local hash_string
local hash_table
local hash_value
local key_is_behavior
local key_is_container
local mark_opaque
local table_is_pure
function freeze(t)
    if type(t) == "table" then
        graph_frozen[t] = true
    end
    return t
end
-- 抓取: 返回 index[表] = 该表的浅拷贝
function graph_capture(roots)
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
function graph_count(index)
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
function graph_digest_diff(a,b)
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
-- 校验摘要时的上下文(每次 graph_digest_roots 重建):
--   root_set : 根对象. 递归中遇到别的根对象只比身份, 内容由它自己那一行负责
--   sig_memo : 本次调用内的冻结表签名缓存
graph_digest_root_set = nil
-- 返回 { ["根.key"] = h, ["根.key.子key"] = h }; 容器(投物/VFX 列表)再展开一层到 根.key.i.字段
function graph_digest_roots(names,ignore)
    local res = {}
    local roots = {}
    local container_ignore = UNILIB._global.MATCH.NETWORK_VERIFY_CONTAINER_IGNORE
    graph_digest_root_set = {}
    graph_digest_sig_memo = {}
    for i = 1,#names do
        local obj = _G[names[i]]
        if type(obj) == "table" then
            graph_digest_root_set[obj] = true
            roots[#roots + 1] = obj
        end
    end
    local function plain(v)
        return type(v) == "table" and not graph_frozen[v] and not graph_opaque[v]
            and getmetatable(v) == nil and not graph_digest_root_set[v]
    end
    -- 数字键 [1..8] 是绘制缓存(x/y/z/opacity/朝向/y缩放/旋转/帧号), 不参与判定校验
    local function is_draw_index(k)
        return type(k) == "number" and k >= 1 and k <= 8
    end
    local function root_has_draw_cache(name)
        return name:sub(1,9) == "obj_char_"
    end
    for i = 1,#names do
        local name = names[i]
        local obj = _G[name]
        if type(obj) == "table" then
            for k,v in next,obj do
                if not (ignore ~= nil and type(k) == "string" and ignore[k])
                and not (root_has_draw_cache(name) and is_draw_index(k)) then
                    local label = name .. "." .. tostring(k)
                    if plain(v) then
                        res[label] = 31
                        local container = key_is_container(k)
                        for k2,x in next,v do
                            local label2 = label .. "." .. tostring(k2)
                            if container and plain(x) then
                                res[label2] = 37
                                for k3,y in next,x do
                                    if not (ignore ~= nil and type(k3) == "string" and ignore[k3])
                                    and not is_draw_index(k3)
                                    and not (container_ignore ~= nil and container_ignore[k3]) then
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
    graph_digest_sig_memo = nil
    return res
end
-- 开发期校验用的全量摘要: 覆盖所有字段(包括不进判定 hash 的视觉字段);
-- 但 graph_digest_roots 对角色根和投物/VFX 容器对象跳过数字键 [1..8](纯绘制缓存)
--   数值按 %.17g 精确比较; 函数不比较(闭包每次重建身份都会变)
--   冻结表(动画)比较结构签名: 帧号和非函数值
function graph_digest_scalar(v)
    local t = type(v)
    if t == "number" then
        return hash_string(HASH_SEED,string.format("%.17g",v))
    elseif t == "string" then
        return hash_string(HASH_SEED,"s" .. v)
    elseif t == "boolean" then
        return v and 11 or 13
    elseif t == "nil" then
        return 17
    elseif t == "function" then
        return 19
    end
    return hash_string(HASH_SEED,tostring(v))
end
graph_digest_sig_memo = nil
function graph_digest_value(v,depth,path)
    if type(v) ~= "table" then
        return graph_digest_scalar(v)
    end
    if graph_frozen[v] then
        return graph_frozen_signature(v,0)
    end
    if graph_opaque[v] or getmetatable(v) ~= nil then
        return hash_string(HASH_SEED,tostring(v))
    end
    if graph_digest_root_set ~= nil and graph_digest_root_set[v] then
        return hash_string(HASH_SEED,"root:" .. tostring(v))
    end
    if depth > 12 or path[v] then
        return 23
    end
    path[v] = true
    local acc = 0
    for k,x in next,v do
        acc = state_bit.tobit(acc + hash_mix(graph_key_digest(k),graph_digest_value(x,depth + 1,path)))
    end
    path[v] = nil
    return acc
end
-- ===== 图快照: 身份保持的统一同步 =====
-- 图快照只有一条规则: 从根出发, 每张可达的可变表各自浅拷贝一份, 以"表身份"为键;
-- 恢复时把每张表原地还原成当时的内容. "谁指向谁"和"每张表里是什么"同时回到那一帧,
-- 闭包捕获的对象 / 槽位里装的是哪个动画 天然一致, 不需要逐字段写规则.
-- 不进图(只按引用保存, 不还原内容):
--   冻结表: 创建后不再修改的数据. 动画表在 init_*_anim_* 时自动冻结(见 match/main.lua)
--   不透明表: 运行框架自身的表(_G / UNILIB._global ...), 由 mark_opaque 登记
--   有元表的表
--   behavior key(audio / sprite_batch / state_machine / texture / *_SFX / *_animation / *_function)
--   NETWORK_GRAPH_OPAQUE_KEYS 里登记的 key
-- 约束:
--   冻结表冻结后不能再改
--   闭包(动画帧 / VFX / 投物的 update)里不要给外层 local 重新赋值: upvalue 不在任何表里, 不会被回滚
graph_frozen = setmetatable({},{__mode = "k"})
function graph_frozen_signature(t,depth)
    if depth == 0 and graph_digest_sig_memo ~= nil and graph_digest_sig_memo[t] ~= nil then
        return graph_digest_sig_memo[t]
    end
    if depth > 32 then
        return 29
    end
    local acc = 0
    for k,x in next,t do
        local hv
        if type(x) == "table" then
            hv = graph_frozen_signature(x,depth + 1)
        else
            hv = graph_digest_scalar(x)
        end
        acc = state_bit.tobit(acc + hash_mix(graph_key_digest(k),hv))
    end
    if depth == 0 and graph_digest_sig_memo ~= nil then
        graph_digest_sig_memo[t] = acc
    end
    return acc
end
function graph_key_digest(k)
    return hash_string(HASH_SEED,type(k) .. ":" .. tostring(k))
end
function graph_key_is_opaque(k)
    if type(k) ~= "string" then
        return false
    end
    local opaque_keys = UNILIB._global.MATCH.NETWORK_GRAPH_OPAQUE_KEYS
    if opaque_keys ~= nil and opaque_keys[k] then
        return true
    end
    return key_is_behavior(k)
end
-- 只读视图: 把某个根在快照里的内容展开成深拷贝(诊断/旧代码读 world.objs[i] 用)
function graph_materialize(index,t,memo)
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
        res[k] = graph_materialize(index,v,memo)
    end
    return res
end
graph_opaque = setmetatable({},{__mode = "k"})
-- 开发期: 按 根.key 统计图快照里各子树的体量(决定要不要登记 NETWORK_GRAPH_OPAQUE_KEYS)
function graph_profile(names)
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
-- 恢复: 每张表原地还原(表身份不变, 新建的表自然变成垃圾)
function graph_restore(index)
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
function graph_skip(k,v)
    if graph_frozen[v] or graph_opaque[v] then
        return true
    end
    if getmetatable(v) ~= nil then
        return true
    end
    return graph_key_is_opaque(k)
end
function hash_key(h,k)
    if type(k) == "number" then
        return hash_number(h,k)
    end
    return hash_string(h,tostring(k))
end
-- hash: 与 pairs 遍历顺序无关(对每一对 key/value 单独算, 再累加)
-- 否则深拷贝出来的表内部 hash 顺序变了, 同样的内容会算出不同的值
function hash_mix(h,v)
    v = state_bit.tobit(v)
    h = state_bit.bxor(h,v)
    h = state_bit.tobit(state_bit.lshift(h,5) + state_bit.rshift(h,2) + h)
    return h
end
function hash_number(h,v)
    -- 强制 32 位整数: 浮点累加会因 pairs 顺序产生不同结果
    local n = math.floor(v*4096 + 0.5) % 4294967296
    return hash_mix(h,state_bit.tobit(n))
end
function hash_obj(obj)
    local acc = 0
    for k,v in pairs(obj) do
        local include = true
        if UNILIB._global.MATCH.NETWORK_HASH_IGNORE[k] then
            include = false
        end
        if key_is_container(k) or key_is_behavior(k) then
            include = false
        end
        -- 顶层数字键 [1..8] 是绘制缓存(x/y/z/opacity/sx/sy/r/f), 一律不进判定 hash;
        -- 逻辑字段(朝向/y缩放/逻辑帧号等)统一用字符串键, 由上面的遍历覆盖
        if type(k) == "number" then
            include = false
        end
        if include then
            local pair_hash = HASH_SEED
            pair_hash = hash_key(pair_hash,k)
            if type(v) == "table" then
                if table_is_pure(v) then
                    pair_hash = hash_table(pair_hash,v,0)
                else
                    pair_hash = nil -- 对象引用不进 hash
                end
            else
                pair_hash = hash_value(pair_hash,v)
            end
            if pair_hash ~= nil then
                acc = state_bit.tobit(acc + pair_hash)
            end
        end
    end
    return state_bit.tobit(acc)
end
-- 单个 key/value 的 pair hash(排查用: 定位到底是哪个字段导致 hash 不同)
function hash_pair(k,v)
    local include = true
    if UNILIB._global.MATCH.NETWORK_HASH_IGNORE[k] ~= nil then
        include = false
    end
    if key_is_container(k) or key_is_behavior(k)
    then
        include = false
    end
    if type(k) == "number" then
        include = false
    end
    if not include then
        return nil
    end
    local h = HASH_SEED
    h = hash_key(h,k)
    if type(v) == "table" then
        if not table_is_pure(v) then
            return nil
        end
        h = hash_table(h,v,0)
    else
        h = hash_value(h,v)
    end
    return h
end
function hash_projectile(obj)
    return hash_obj(obj)
end
HASH_SEED = 2166136261
function hash_string(h,text)
    for i = 1,#text do
        h = hash_mix(h,text:byte(i))
    end
    return h
end
function hash_table(hash,t,depth)
    depth = depth or 0
    if depth > 6 then
        return hash
    end
    local acc = 0
    for k,v in pairs(t) do
        local pair_hash = HASH_SEED
        pair_hash = hash_key(pair_hash,k)
        if type(v) == "table" then
            if table_is_pure(v) then
                pair_hash = hash_table(pair_hash,v,depth + 1)
            else
                pair_hash = nil -- 对象引用不进 hash
            end
        else
            pair_hash = hash_value(pair_hash,v)
        end
        if pair_hash ~= nil then
            acc = state_bit.tobit(acc + pair_hash)
        end
    end
    return state_bit.tobit(hash + acc)
end
function hash_value(h,value)
    local t = type(value)
    if t == "number" then
        return hash_number(h,value)
    elseif t == "string" then
        return hash_string(h,value)
    elseif t == "boolean" then
        return hash_mix(h,value and 1 or 2)
    end
    return hash_mix(h,3)
end
function key_is_behavior(k)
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
function key_is_container(k)
    return type(k) == "string" and UNILIB._global.MATCH.NETWORK_CONTAINER_KEYS[k] == true
end
function mark_opaque(t)
    if type(t) == "table" then
        graph_opaque[t] = true
    end
    return t
end
function table_is_pure(v,depth)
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
            if not table_is_pure(x,depth + 1) then
                return false
            end
        else
            return false
        end
    end
    return true
end
return {
    freeze = freeze,
    graph_capture = graph_capture,
    graph_count = graph_count,
    graph_digest_diff = graph_digest_diff,
    graph_digest_roots = graph_digest_roots,
    graph_materialize = graph_materialize,
    graph_profile = graph_profile,
    graph_restore = graph_restore,
    hash_mix = hash_mix,
    hash_number = hash_number,
    hash_obj = hash_obj,
    hash_pair = hash_pair,
    hash_projectile = hash_projectile,
    mark_opaque = mark_opaque,
    table_is_pure = table_is_pure,
}
