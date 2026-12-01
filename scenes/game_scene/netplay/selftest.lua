-- 回滚自检: 同步跑一段仿真, 回滚后重算, 比较逐帧 hash / VFX 数 / 音效数
-- 触发: 环境变量 NETPLAY_SELFTEST=1, 进入 game_scene 训练模式后自动运行并退出
function netplay_selftest_boot()
    netplay_enable(false)
    -- 自检会做 60 帧深回滚, 用更大的窗口
    NETPLAY.max_snapshot = 200
    NETPLAY.input_delay = 0
    NETPLAY.selftest = {started = false,done = false,report = {},fail_count = 0}
    NETPLAY.input_frozen = true
    NETPLAY.local_side = "L"
    NETPLAY.online = false
    DEBUG_TRAINNING_TOGGLE = false
    for frame = 0,1200 do
        netplay_input_set("L",frame,0)
        netplay_input_set("R",frame,0)
    end
    print("[netplay selftest] boot ok, roots=" .. tostring(#NETPLAY.root_obj_names))
end
function netplay_selftest_should_takeover()
    if not NETPLAY or not NETPLAY.selftest then
        return false
    end
    if NETPLAY.selftest.done then
        return true
    end
    if not NETPLAY.ready then
        return false
    end
    if current_update_block ~= update_game_scene_training_main then
        return false
    end
    if SCENE_TIMER < 20 then
        return false
    end
    return true
end
function netplay_selftest_log(line)
    local st = NETPLAY.selftest
    st.report[#st.report + 1] = line
    print("[netplay selftest] " .. line)
end
function netplay_selftest_hash_text(h)
    return string.format("%08X",(h or 0) % 4294967296)
end
function netplay_selftest_diff_roots(saved)
    local now = netplay_hash_roots()
    local count = 0
    for name,value in pairs(now) do
        if saved[name] ~= value then
            count = count + 1
            if count <= 8 then
                netplay_selftest_log("  diff root " .. name .. " " ..
                    netplay_selftest_hash_text(saved[name]) .. " -> " ..
                    netplay_selftest_hash_text(value))
            end
        end
    end
    netplay_selftest_log("  diff root count=" .. count)
end
function netplay_selftest_run()
    local pass = 0
    local fail = 0
    local function check(name,ok,detail)
        if ok then
            pass = pass + 1
            netplay_selftest_log("PASS " .. name .. (detail and ("  " .. detail) or ""))
        else
            fail = fail + 1
            netplay_selftest_log("FAIL " .. name .. (detail and ("  " .. detail) or ""))
        end
    end
    -- 0) input_sys_state 快照/恢复往返测试(验证回滚能恢复状态机)
    do
        local st = INPUT_SYS_CURRENT_COMMAND_STATE
        local orig = st["L"]["left"]
        local snap = netplay_snapshot_obj(st)
        st["L"]["left"] = "Holding"
        netplay_restore_obj(st,snap)
        check("input_sys_state restore",st["L"]["left"] == orig,
            "left=" .. tostring(st["L"]["left"]))
    end
    -- 0) 让场面跑稳
    for _ = 1,40 do
        netplay_advance()
    end
    local base = NETPLAY.frame
    local base_hash = NETPLAY.hash[base]
    local base_roots = netplay_hash_roots()
    check("settle",base > 30,string.format(
        "frame=%d state=%s hash=%s roots=%d",
        base,obj_stage_game_scene_main["state"],
        netplay_selftest_hash_text(base_hash),#NETPLAY.root_obj_names
    ))
    -- 1) 20 帧, 第 4 帧把 wallbreak 命令压进队列(第 5 帧生效)
    local hashes = {}
    local sfx_counts = {}
    local vfx_counts = {}
    local trigger = base + 4
    for _ = 1,20 do
        local frame = NETPLAY.frame + 1
        if frame == trigger then
            common_game_scene_apply_wallbreak(
                obj_char_game_scene_char_LP,obj_char_game_scene_char_RP,1
            )
        end
        netplay_advance()
        hashes[frame] = NETPLAY.hash[frame]
        sfx_counts[frame] = NETPLAY.last_event_count or 0
        vfx_counts[frame] = netplay_count_vfx()
    end
    local last = NETPLAY.frame
    local sfx_after_A = NETPLAY.sfx_play_count
    check("wallbreak triggered",obj_stage_game_scene_main["state"] == "wallbreak",
        string.format("frame=%d state=%s",last,obj_stage_game_scene_main["state"]))
    -- 2) wallbreak 中途恢复 + 重算
    local mid = base + 8
    netplay_restore_frame(mid)
    local mid_hash = netplay_hash_world()
    check("restore fidelity @mid",mid_hash == hashes[mid],string.format(
        "frame=%d got %s want %s",mid,
        netplay_selftest_hash_text(mid_hash),netplay_selftest_hash_text(hashes[mid])
    ))
    netplay_resim_frames(mid,last)
    local same_mid = true
    local mid_bad = nil
    for frame = mid + 1,last do
        if NETPLAY.hash[frame] ~= hashes[frame] then
            same_mid = false
            if not mid_bad then
                mid_bad = string.format("frame %d got %s want %s",frame,
                    netplay_selftest_hash_text(NETPLAY.hash[frame]),
                    netplay_selftest_hash_text(hashes[frame]))
            end
        end
    end
    check("resim mid-wallbreak",same_mid,mid_bad or string.format("%d frames",last - mid))
    -- 3) 回到 wallbreak 之前
    netplay_restore_frame(base)
    local restored = netplay_hash_world()
    check("restore fidelity @base",restored == base_hash,string.format(
        "got %s want %s",netplay_selftest_hash_text(restored),
        netplay_selftest_hash_text(base_hash)
    ))
    if restored ~= base_hash then
        netplay_selftest_diff_roots(base_roots)
    end
    check("wallbreak undone",obj_stage_game_scene_main["state"] == "main",
        string.format("state=%s",obj_stage_game_scene_main["state"]))
    -- 4) 从墙破已生效的帧重算
    netplay_restore_frame(base + 4)
    netplay_resim_frames(base + 4,last)
    local same_all = true
    local all_bad = nil
    local same_count = true
    for frame = base + 5,last do
        if NETPLAY.hash[frame] ~= hashes[frame] then
            same_all = false
            if not all_bad then
                all_bad = string.format("frame %d got %s want %s",frame,
                    netplay_selftest_hash_text(NETPLAY.hash[frame]),
                    netplay_selftest_hash_text(hashes[frame]))
            end
        end
        if (NETPLAY.last_event_count or 0) ~= sfx_counts[frame]
        or netplay_count_vfx() ~= vfx_counts[frame] then
            same_count = false
        end
    end
    -- 4b) 从 base 重算(没有触发): wallbreak 必须完全消失
    netplay_restore_frame(base)
    netplay_resim_frames(base,last)
    local undone_ok = obj_stage_game_scene_main["state"] == "main"
    local diverged = NETPLAY.hash[base + 5] ~= hashes[base + 5]
    check("wallbreak not resimulated",undone_ok and diverged,
        string.format("state=%s hash_changed=%s",obj_stage_game_scene_main["state"],tostring(diverged)))
    check("replay determinism",same_all,all_bad or string.format("%d frames",last - base))
    check("replay vfx/sfx count",same_count,"per-frame match")
    check("no duplicate audio",NETPLAY.sfx_play_count == sfx_after_A,
        string.format("after rollback %d -> %d",sfx_after_A,NETPLAY.sfx_play_count))
    -- 5) 战斗: 近身 5P 命中
    for _ = 1,10 do
        netplay_advance()
    end
    obj_char_game_scene_char_LP["x"] = 60
    obj_char_game_scene_char_RP["x"] = 220
    obj_char_game_scene_char_LP["velocity"] = {0,0}
    obj_char_game_scene_char_RP["velocity"] = {0,0}
    netplay_advance()
    local hashes2 = {}
    local vfx2 = {}
    local max_vfx = 0
    for _ = 1,24 do
        local frame = NETPLAY.frame + 1
        netplay_input_set("L",frame,16) -- P
        netplay_input_set("R",frame,0)
        netplay_advance()
        hashes2[frame] = NETPLAY.hash[frame]
        vfx2[frame] = netplay_count_vfx()
        if vfx2[frame] > max_vfx then
            max_vfx = vfx2[frame]
        end
    end
    local last2 = NETPLAY.frame
    check("combat produced vfx",max_vfx > 0,string.format("max_vfx=%d",max_vfx))
    local roll2 = last2 - 10
    netplay_restore_frame(roll2)
    check("combat restore fidelity",netplay_hash_world() == hashes2[roll2],string.format(
        "frame=%d got %s want %s",roll2,
        netplay_selftest_hash_text(netplay_hash_world()),
        netplay_selftest_hash_text(hashes2[roll2])
    ))
    netplay_resim_frames(roll2,last2)
    local same2 = true
    local bad2 = nil
    for frame = roll2 + 1,last2 do
        if NETPLAY.hash[frame] ~= hashes2[frame] then
            same2 = false
            if not bad2 then
                bad2 = string.format("frame %d got %s want %s",frame,
                    netplay_selftest_hash_text(NETPLAY.hash[frame]),
                    netplay_selftest_hash_text(hashes2[frame]))
            end
        end
    end
    check("combat rollback resim",same2,bad2 or string.format("%d frames",last2 - roll2))
    check("vfx count after rollback",netplay_count_vfx() == vfx2[last2],string.format(
        "now=%d want=%d",netplay_count_vfx(),vfx2[last2]
    ))
    -- 5b) overdrive 亮度 VFX: 进 OD 变亮, 退出后恢复且 VFX 自己删除
    for _ = 1,10 do
        netplay_advance()
    end
    local od_char = obj_char_game_scene_char_LP
    local od_const = od_char["brightness_const"]
    local od_vfx_base = netplay_count_vfx()
    insert_VFX_game_scene_char_overdrive_brightness(od_char)
    for _ = 1,60 do
        od_char["overdrive_gauge"][3] = "on"
        od_char["overdrive_timer"] = {0,9,5,9}
        netplay_advance()
    end
    local od_on = od_char["brightness"]
    check("overdrive brightness up", od_on ~= od_const,
        string.format("const=%.3f on=%.3f", od_const, od_on))
    for _ = 1,240 do
        od_char["overdrive_gauge"][3] = "off"
        netplay_advance()
    end
    local od_off = od_char["brightness"]
    check("overdrive brightness restored", math.abs(od_off - od_const) < 1e-6,
        string.format("const=%.3f off=%.3f", od_const, od_off))
    -- 6) 招式冒烟: 逐个按键轮换 120 帧, 再回滚 60 帧重算
    for _ = 1,10 do
        netplay_advance()
    end
    local base3 = NETPLAY.frame
    local script = {16,32,64,128,272,512,8192,4096,20,22,18,17}
    local hashes3 = {}
    for i = 1,120 do
        local frame = NETPLAY.frame + 1
        local slot = (math.floor((i - 1)/6) % #script) + 1
        local phase_in_slot = (i - 1) % 6
        local bits = 0
        if phase_in_slot < 3 then
            bits = script[slot]
        end
        netplay_input_set("L",frame,bits)
        netplay_input_set("R",frame,0)
        netplay_advance()
        hashes3[frame] = NETPLAY.hash[frame]
    end
    local last3 = NETPLAY.frame
    local roll3 = base3 + 60
    netplay_restore_frame(roll3)
    netplay_resim_frames(roll3,last3)
    local same3 = true
    local bad3 = nil
    for frame = roll3 + 1,last3 do
        if NETPLAY.hash[frame] ~= hashes3[frame] then
            same3 = false
            if not bad3 then
                bad3 = string.format("frame %d got %s want %s",frame,
                    netplay_selftest_hash_text(NETPLAY.hash[frame]),
                    netplay_selftest_hash_text(hashes3[frame]))
            end
        end
    end
    check("moves smoke 120f",last3 - base3 == 120,string.format("%d frames",last3 - base3))
    check("moves rollback resim",same3,bad3 or string.format("%d frames",last3 - roll3))
    local audit = netplay_audit_world()
    netplay_selftest_log(string.format(
        "audit: func_refs=%d userdata=%d object_refs=%d anim_refs=%d vfx=%d proj=%d",
        audit.function_refs,audit.userdata_refs,audit.object_refs,
        audit.animation_refs,audit.vfx_objects,audit.projectile_objects
    ))
    netplay_selftest_log(string.format(
        "rollbacks=%d resim_frames=%d roots=%d vfx=%d sfx_played=%d",
        NETPLAY.rollback_count,NETPLAY.resim_frame_count,
        #NETPLAY.root_obj_names,netplay_count_vfx(),NETPLAY.sfx_play_count
    ))
    netplay_selftest_log(string.format("RESULT pass=%d fail=%d",pass,fail))
    NETPLAY.selftest.fail_count = fail
    if fail > 0 then
        print("[netplay selftest] FAILED")
    else
        print("[netplay selftest] ALL PASS")
    end
end
function netplay_selftest_update()
    local st = NETPLAY.selftest
    if st.done then
        love.event.quit((st.fail_count and st.fail_count > 0) and 1 or 0)
        return
    end
    st.started = true
    local ok,err = xpcall(netplay_selftest_run,debug.traceback)
    if not ok then
        print("[netplay selftest] ERROR " .. tostring(err))
        st.fail_count = 1
    end
    st.done = true
    love.event.quit((st.fail_count and st.fail_count > 0) and 1 or 0)
end