-- 视觉测试: 自动打几下 + 截图, 用来确认 VFX 出现位置和是否残留
-- 触发: NETWORK_VFX_TEST=1, 进训练场景主循环后接管 update
NETWORK_VFX_TEST = NETWORK_VFX_TEST or {}
local test_network_vfxtes_boot
local test_network_vfxtes_should_takeover
local test_network_vfxtes_dump
local test_network_vfxtes_shot
local test_network_vfxtes_mem_test
local test_network_vfxtes_update
function test_network_vfxtes_boot()
    NETWORK_VFX_TEST.active = false
    NETWORK_VFX_TEST.frame = 0
    NETWORK_VFX_TEST.shots = 0
    NETWORK_VFX_TEST.dir = love.filesystem.getSaveDirectory()
    print("[vfx test] save dir: " .. tostring(NETWORK_VFX_TEST.dir))
    DEV_DEBUG_TRAINNING_TOGGLE = false
    UNILIB._global.NETWORK.input_frozen = true
    UNILIB._global.SIMULATION.local_side = "L"
    UNILIB._global.NETWORK.online = false
    if not UNILIB._global.NETWORK.enabled then
        UNI_LIB.match.enable(false)
    end
    for frame = 0,600 do
        UNI_LIB.match.simulation.input.set("L",frame,0)
        UNI_LIB.match.simulation.input.set("R",frame,0)
    end
end
function test_network_vfxtes_should_takeover()
    if not NETWORK_VFX_TEST or not NETWORK_VFX_TEST.dir then
        return false
    end
    if current_update_block ~= update_game_scene_main then
        return false
    end
    return SCENE_TIMER >= 20
end
function test_network_vfxtes_dump(tag)
    for _,side in ipairs({"L","R"}) do
        local counts = {}
        for _,tn in ipairs(UNILIB._global.MATCH.NETWORK_VFX_TABLES) do
            counts[#counts + 1] = tn .. "=" .. #UNI_LIB.match.side_char(side)[tn]
        end
        print("[vfx count] " .. tag .. " " .. side .. " " .. table.concat(counts, " "))
        local ch = UNI_LIB.match.side_char(side)
        print(string.format("[hp] %s %s hp=%.2f/%0.2f state=%s hitfn=%s",
            tag, side, ch["health_gauge"][1], ch["health_gauge"][2], tostring(ch["state"]),
            tostring(ch["hit_VFX_insert_function"] ~= nil)))
        local char = UNI_LIB.match.side_char(side)
        for _,tn in ipairs(UNILIB._global.MATCH.NETWORK_VFX_TABLES) do
            for i = 1,#char[tn] do
                local o = char[tn][i]
                print(string.format("[vfx dump] %s %s %s i=%d life=%s f8=%s x=%.1f y=%.1f a=%.2f",
                    tag,side,tn,i,tostring(o["life"]),tostring(o[8]),
                    tonumber(o[1]) or 0,tonumber(o[2]) or 0,tonumber(o[4]) or 0))
            end
        end
    end
    for name,obj in pairs(obj_stage_game_scene_main or {}) do
        if type(name) == "string" and name:find("VFX",1,true) then
            print("[vfx dump] stage " .. name)
        end
    end
end
function test_network_vfxtes_shot(name,frame)
    test_network_vfxtes_dump(name)
    local file = "vfx_" .. name .. ".png"
    love.graphics.captureScreenshot(file)
    NETWORK_VFX_TEST.shots = NETWORK_VFX_TEST.shots + 1
    print(string.format("[vfx test] frame=%d shot=%s vfx=%d",
        frame,file,UNI_LIB.match.count_vfx()))
end
function test_network_vfxtes_mem_test()
    local char = obj_char_game_scene_char_LP
    collectgarbage("collect")
    local h0 = collectgarbage("count")
    local t0 = love.timer.getTime()
    for _ = 1,100 do
        load_game_scene_anim_char_TRM_5P(char)
    end
    local t1 = love.timer.getTime()
    local h1 = collectgarbage("count")
    print(string.format("[mem] anim 5P x100: alloc=%.1fKB total (%.2fKB/call) time=%.3fms/call",
        h1 - h0, (h1 - h0) / 100, (t1 - t0) * 10))
    collectgarbage("collect")
    local h2 = collectgarbage("count")
    local t2 = love.timer.getTime()
    for _ = 1,100 do
        insert_VFX_game_scene_char_burst_front(char)
    end
    local t3 = love.timer.getTime()
    local h3 = collectgarbage("count")
    print(string.format("[mem] VFX burst x100: alloc=%.1fKB total (%.2fKB/call) time=%.3fms/call",
        h3 - h2, (h3 - h2) / 100, (t3 - t2) * 10))
    char["VFX_common_front_table"] = {}
    collectgarbage("collect")
    print(string.format("[mem] heap after tests=%.1fMB", collectgarbage("count") / 1024))
end
function test_network_vfxtes_update()
    local st = NETWORK_VFX_TEST
    st.frame = st.frame + 1
    local f = st.frame
    -- 先站稳
    if f == 1 and os.getenv("NETWORK_MEM_TEST") == "1" then
        test_network_vfxtes_mem_test()
    end
    if f == 1 then
        obj_char_game_scene_char_LP["x"] = 60
        obj_char_game_scene_char_RP["x"] = 220
    end
    if f == 30 then
        test_network_vfxtes_shot("idle",f)
    end
    -- 5P: 两边同时出招(测互相命中)
    if f >= 40 and f <= 44 then
        UNI_LIB.match.simulation.input.set("L",UNILIB._global.SIMULATION.frame + 1,16)
        UNI_LIB.match.simulation.input.set("R",UNILIB._global.SIMULATION.frame + 1,16)
    end
    -- 5S / 5H
    if f >= 70 and f <= 74 then
        UNI_LIB.match.simulation.input.set("L",UNILIB._global.SIMULATION.frame + 1,32)
    end
    if f >= 100 and f <= 104 then
        UNI_LIB.match.simulation.input.set("L",UNILIB._global.SIMULATION.frame + 1,128)
    end
    local prof_enabled = os.getenv("NETWORK_PROFILE") == "1"
    local t0 = prof_enabled and love.timer.getTime() or 0
    local kb0 = prof_enabled and collectgarbage("count") or 0
    update_game_scene_network()
    if prof_enabled then
        local dt = (love.timer.getTime() - t0) * 1000
        local dkb = collectgarbage("count") - kb0
        UNILIB._global.NETWORK.prof_t = (UNILIB._global.NETWORK.prof_t or 0) + dt
        UNILIB._global.NETWORK.prof_kb = (UNILIB._global.NETWORK.prof_kb or 0) + dkb
        if f % 60 == 0 then
            print(string.format("[prof] f=%d adv=%.2fms pres=%.2fms alloc=%.1fKB/frame heap=%.1fMB",
                f, UNILIB._global.NETWORK.prof_t / 60, (UNILIB._global.NETWORK.prof_p or 0) / 60, UNILIB._global.NETWORK.prof_kb / 60,
                collectgarbage("count") / 1024))
            UNILIB._global.NETWORK.prof_p = 0
            UNILIB._global.NETWORK.prof_t = 0
            UNILIB._global.NETWORK.prof_kb = 0
        end
    end
    local tp0 = prof_enabled and love.timer.getTime() or 0
    if update_game_scene_presentation ~= nil then
        update_game_scene_presentation()
    end
    if prof_enabled then
        UNILIB._global.NETWORK.prof_p = (UNILIB._global.NETWORK.prof_p or 0) + (love.timer.getTime() - tp0) * 1000
    end
    if f == 46 then
        test_network_vfxtes_shot("hit",f)
    end
    if f == 120 then
        test_network_vfxtes_shot("after_hit",f)
    end
    if f == 200 then
        test_network_vfxtes_shot("after_all",f)
    end
    if f >= (tonumber(os.getenv("NETWORK_VFX_FRAMES") or "") or 200) then
        print("[vfx test] done, shots=" .. tostring(st.shots))
        love.event.quit(0)
    end
end
return {
    boot = test_network_vfxtes_boot,
    should_takeover = test_network_vfxtes_should_takeover,
    update = test_network_vfxtes_update,
}