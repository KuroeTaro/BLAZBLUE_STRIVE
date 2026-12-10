-- overdrive 测试: 让角色使用一次 burst_overdrive 动画
local NETWORK_OVERDRIVE_TEST
local boot
local should_takeover
local update
function boot()
    NETWORK_OVERDRIVE_TEST.frame = 0
    NETWORK_OVERDRIVE_TEST.dir = love.filesystem.getSaveDirectory()
    print("[overdrive test] save dir: " .. tostring(NETWORK_OVERDRIVE_TEST.dir))
    UNILIB._global.NETWORK.input_frozen = true
    UNILIB._global.SIMULATION.local_side = "L"
    UNILIB._global.NETWORK.online = false
    if UNILIB._global.init_simulation ~= nil then UNILIB._global.init_simulation() end
    for frame = 0,600 do
        UNILIB.match.simulation.input.set("L",frame,0)
        UNILIB.match.simulation.input.set("R",frame,0)
    end
end
NETWORK_OVERDRIVE_TEST = {}
function should_takeover()
    if not NETWORK_OVERDRIVE_TEST.dir then return false end
    if obj_char_game_scene_char_LP == nil then return false end
    if current_update_block ~= update_game_scene_main then return false end
    return SCENE_TIMER >= 20
end
function update()
    local st = NETWORK_OVERDRIVE_TEST
    st.frame = st.frame + 1
    local f = st.frame
    local L = obj_char_game_scene_char_LP
    local R = obj_char_game_scene_char_RP
    if f == 1 then
        L["x"] = 60
        R["x"] = 220
        L["overdrive_gauge"][3] = "on"
        L["height"] = "stand"
        L["sprite_sheet"] = "burst_overdrive_ground"
        L["anchor_pos"] = {300,615}
        L["pushbox"] = {0,-185,120,370}
        local anim = load_game_scene_anim_char_common_burst_overdrive(
            L,R,70-13,false,
            character_function_game_scene_TRM_overdrive_state_character_uncommon_init
        )
        st.anim = anim
        L["character_animation"] = anim
        init_character_anim_with(L,anim)
        L["state"] = "burst_overdrive"
        print("[overdrive test] started")
    end
    if update_game_scene_core ~= nil then update_game_scene_core() end
    if st.anim ~= nil and L["character_animation"] ~= st.anim then
        L["character_animation"] = st.anim
        init_character_anim_with(L,st.anim)
        L["state"] = "burst_overdrive"
    end
    update_game_scene_presentation()
    if f == 40 then
        print("[overdrive test] state=" .. tostring(L["state"]) .. " f=" .. tostring(L["f"]))
        love.graphics.captureScreenshot("overdrive_test.png")
    end
    if f >= 40 then
        print("[overdrive test] done")
        love.event.quit(0)
    end
end
return {
    boot = boot,
    should_takeover = should_takeover,
    update = update,
}
