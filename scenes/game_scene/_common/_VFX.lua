-- [[自动生成, 请勿手改]]
-- 人类可读源: scenes/game_scene/_source/_common/_VFX.lua
-- 源指纹: f8322903ced7
-- 重新生成: node tools/simulation/build_game_scene_ops.js
-- burst
function insert_VFX_game_scene_char_burst_front(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local x_offset = 1050
    local y_offset = 1435
    obj_VFX["life"] = 10
    obj_VFX[1] = obj_char["x"] - obj_char[5]*x_offset
    obj_VFX[2] = obj_char["y"] - obj_char[6]*y_offset
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0.5
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    -- 线性帧动画:第 i 帧在 i*2 处出现
    obj_VFX["frame_animation"] = {}
    for i = 0,9 do
        obj_VFX["frame_animation"][i] = i
    end
    obj_VFX["frame_animation"]["prop"] = 8
    obj_VFX["frame_animation"]["length"] = 10
    obj_VFX["frame_animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["frame_animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","frame_animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    -- 每帧跟随角色刷新位置
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","-",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"v",x_offset}}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"v",y_offset}}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_burst_front"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_burst_back(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local x_offset = 540
    local y_offset = 0
    if obj_char["height"] == "air" then
        y_offset = 690
    else
        y_offset = 820
    end
    obj_VFX["life"] = 32
    obj_VFX[1] = obj_char["x"] - obj_char[5]*x_offset
    obj_VFX[2] = obj_char["y"] - obj_char[6]*y_offset
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    -- 线性帧动画:第 i 帧在 i*2 处出现
    obj_VFX["frame_animation"] = {}
    for i = 0,14 do
        obj_VFX["frame_animation"][i*2+1] = i
    end
    obj_VFX["frame_animation"]["prop"] = 8
    obj_VFX["frame_animation"]["length"] = 32
    obj_VFX["frame_animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["frame_animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","frame_animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    -- 每帧跟随角色刷新位置
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",obj_char},{"s","height"}},{"s","air"}},{{"setbx","y_offset",{"n",690}}},{{"setbx","y_offset",{"n",820}}}},{"set",{"self"},{"n",1},{"bin","-",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"v",x_offset}}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"bx","y_offset"}}}}},obj_VFX,UNI_LIB.session.simulation.anim.boxes_of(obj_VFX,{y_offset=y_offset}))
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_burst_back"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}}},obj_VFX)
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
-- overdrive
function insert_VFX_game_scene_char_overdrive_badge(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local image = common_game_scene_get_overdrive_badge_image_table(obj_char["player_side"])
    local anim = OVERDRIVE_BADGE_ANIM
    if obj_char["height"] == "air" then
        obj_VFX["y_offset"] = 715
    else
        obj_VFX["y_offset"] = 845
    end
    obj_VFX["life"] = 70
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX["scale_anim"] = 1
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"]["scale_anim"] = 0
    obj_VFX["LCD"]["scale_anim"] = 0
    init_point_linear_anim_without(obj_VFX,anim.scale)
    init_point_linear_anim_without(obj_VFX,anim.alpha)
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","point_linear_animator"},{{"self"},{"mem",{"v",anim},"scale"}}},{"call",{"g","point_linear_animator"},{{"self"},{"mem",{"v",anim},"alpha"}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}},{"if",{"bin","~=",{"idx",{"v",obj_char},{"s","state"}},{"s","burst_overdrive"}},{{"set",{"self"},{"s","life"},{"n",0}}},nil}},obj_VFX)
    -- 只在第一次绘制时同步一次位置:徽章固定在 OD 起手的世界坐标上,
    -- 之后的镜头推拉由 draw_3d_point_to_2D 每帧重新投影
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"idx",{"v",obj_char},{"s","x"}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"bin","-",{"idx",{"self"},{"s","y_offset"}},{"n",500}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"local","opacity",{"idx",{"self"},{"n",4}}},{"if",{"bin","<=",{"lv","opacity"},{"n",0}},{{"ret"}},nil},{"local","projection",{"bin","/",{"call",{"g","draw_resolution_correction"},{{"n",800}}},{"bin","-",{"idx",{"self"},{"n",3}},{"idx",{"v",obj_camera},{"n",3}}}}},{"local","coords",{"call",{"g","draw_3d_point_to_2D"},{{"v",obj_camera},{"self"}}}},{"local","scale",{"bin","*",{"lv","projection"},{"idx",{"self"},{"s","scale_anim"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"lv","opacity"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"v",image},{"idx",{"lv","coords"},{"n",1}},{"idx",{"lv","coords"},{"n",2}},{"idx",{"self"},{"n",7}},{"bin","*",{"idx",{"self"},{"n",5}},{"lv","scale"}},{"bin","*",{"idx",{"self"},{"n",6}},{"lv","scale"}},{"n",500},{"n",500}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
function insert_VFX_game_scene_char_overdrive_badge_partical(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    if obj_char["height"] == "air" then
        obj_VFX["y_offset"] = 715
    else
        obj_VFX["y_offset"] = 845
    end
    obj_VFX["life"] = 70
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["scale_anim"] = 1
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"]["scale_anim"] = 0
    obj_VFX["LCD"]["scale_anim"] = 0
    init_point_linear_anim_without(obj_VFX,OVERDRIVE_BADGE_ANIM.scale)
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","f"},{"bin","+",{"idx",{"self"},{"s","f"}},{"n",1}}},{"if",{"bin",">=",{"idx",{"self"},{"s","f"}},{"n",1}},{{"set",{"self"},{"s","f"},{"n",0}},{"set",{"self"},{"n",8},{"bin","+",{"idx",{"self"},{"n",8}},{"n",1}}}},nil},{"call",{"g","point_linear_animator"},{{"self"},{"mem",{"g","OVERDRIVE_BADGE_ANIM"},"scale"}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}},{"if",{"bin","~=",{"idx",{"v",obj_char},{"s","state"}},{"s","burst_overdrive"}},{{"set",{"self"},{"s","life"},{"n",0}}},nil}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"idx",{"v",obj_char},{"s","x"}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"bin","-",{"idx",{"self"},{"s","y_offset"}},{"n",500}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"call",{"g","draw_VFX_game_scene_overdrive_badge_partical"},{{"self"},{"g","shader_game_scene_overdrive_badge_partical_3d"},{"g","shader_game_scene_overdrive_badge_particle"},{"idx",{"self"},{"n",8}},{"idx",{"self"},{"n",4}}}}},obj_VFX)
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
function insert_VFX_game_scene_char_overdrive_airflow(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["y_offset"] = 0
    if obj_char["height"] == "air" then
        obj_VFX["y_offset"] = 645
    else
        obj_VFX["y_offset"] = 775
    end
    obj_VFX["life"] = 35
    obj_VFX[1] = obj_char["x"] - obj_char[5]*(860)
    obj_VFX[2] = obj_char["y"] - obj_char[6]*obj_VFX["y_offset"]
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]*2
    obj_VFX[6] = obj_char[6]*2
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","f"},{"bin","+",{"idx",{"self"},{"s","f"}},{"n",1}}},{"if",{"bin",">=",{"idx",{"self"},{"s","f"}},{"n",1}},{{"set",{"self"},{"s","f"},{"n",0}},{"set",{"self"},{"n",8},{"bin","+",{"idx",{"self"},{"n",8}},{"n",1}}}},nil},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}},{"if",{"bin","~=",{"idx",{"v",obj_char},{"s","state"}},{"s","burst_overdrive"}},{{"set",{"self"},{"s","life"},{"n",0}}},nil}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",obj_char},{"s","height"}},{"s","air"}},{{"set",{"self"},{"s","y_offset"},{"n",645}}},{{"set",{"self"},{"s","y_offset"},{"n",775}}}},{"set",{"self"},{"n",1},{"bin","-",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"n",860}}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"self"},{"s","y_offset"}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"n",2}}},{"set",{"self"},{"n",6},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"n",2}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_overdrive_airflow"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
function insert_VFX_game_scene_char_overdrive_black_overlay(active_op_side_obj_char)
    -- 纯全屏 solid overlay:只保留透明度设计
    -- 渐入 0.00 -> 0.825(33 帧),OD 结束后 10 帧线性淡出
    local obj_VFX = {0,0,0,1,1,1,0,0}
    obj_VFX["rgb"] = {0,0,0}
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["life"] = 42
    obj_VFX["state"] = "ease_in"
    -- 峰值 0.825(原 0.50 整体 *1.65,曲线形状不变)
    obj_VFX["opacity_ease_in_anim"] = {}
    obj_VFX["opacity_ease_in_anim"][0] = {0.00,1}
    obj_VFX["opacity_ease_in_anim"][1] = {0.04,3}
    obj_VFX["opacity_ease_in_anim"][3] = {0.08,7}
    obj_VFX["opacity_ease_in_anim"][7] = {0.14,14}
    obj_VFX["opacity_ease_in_anim"][14] = {0.18,18}
    obj_VFX["opacity_ease_in_anim"][18] = {0.20,28}
    obj_VFX["opacity_ease_in_anim"][28] = {0.22,29}
    obj_VFX["opacity_ease_in_anim"][29] = {0.36,30}
    obj_VFX["opacity_ease_in_anim"][30] = {0.44,31}
    obj_VFX["opacity_ease_in_anim"][31] = {0.48,33}
    obj_VFX["opacity_ease_in_anim"][33] = {0.50,33}
    obj_VFX["opacity_ease_in_anim"]["prop"] = 4
    obj_VFX["opacity_ease_in_anim"]["length"] = 33
    obj_VFX["opacity_ease_in_anim"]["loop"] = false
    obj_VFX["opacity_ease_in_anim"]["fix_type"] = true
    obj_VFX["opacity_ease_out_anim"] = {}
    obj_VFX["opacity_ease_out_anim"][0] = {0.5,10}
    obj_VFX["opacity_ease_out_anim"][10] = {0.00,10}
    obj_VFX["opacity_ease_out_anim"]["prop"] = 4
    obj_VFX["opacity_ease_out_anim"]["length"] = 10
    obj_VFX["opacity_ease_out_anim"]["loop"] = false
    obj_VFX["opacity_ease_out_anim"]["fix_type"] = true
    init_point_linear_anim_without(
        obj_VFX,obj_VFX["opacity_ease_in_anim"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","switch",{"tbl",{{"kv",{"s","ease_in"},{"fn",{{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","opacity_ease_in_anim"}}}},{"set",{"self"},{"s","life"},{"n",42}},{"if",{"bin","==",{"idx",{"idx",{"v",active_op_side_obj_char},{"s","overdrive_gauge"}},{"n",3}},{"s","off"}},{{"set",{"self"},{"s","state"},{"s","ease_out"}},{"set",{"self"},{"s","life"},{"n",10}},{"set",{"self"},{"n",4},{"n",0.825}},{"call",{"g","init_point_linear_anim_with"},{{"self"},{"idx",{"self"},{"s","opacity_ease_out_anim"}}}}},nil}}}},{"kv",{"s","ease_out"},{"fn",{{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","opacity_ease_out_anim"}}}},{"if",{"call",{"g","get_point_linear_anim_end_state"},{{"self"},{"idx",{"self"},{"s","opacity_ease_out_anim"}}}},{{"set",{"self"},{"s","life"},{"n",0}}},nil}}}}}}},{"local","this_function",{"idx",{"lv","switch"},{"idx",{"self"},{"s","state"}}}},{"if",{"lv","this_function"},{{"call",{"lv","this_function"},{}}},nil},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","draw_solid"},{{"self"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_black_overlay_table"],obj_VFX)
end
-- RC
function insert_VFX_game_scene_char_RC_badge(obj_char,image_sprite_sheet,scale,color)
    local x_offset = 600*scale
    local y_offset = 0
    if obj_char["height"] == "air" then
        y_offset = 600*scale + 150
    else
        y_offset = 600*scale + 280
    end
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["life"] = 30
    obj_VFX[1] = obj_char["x"] - obj_char[5]*x_offset
    obj_VFX[2] = obj_char["y"] - obj_char[6]*y_offset
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]*scale
    obj_VFX[6] = obj_char[6]*scale
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    for i = 0,14 do
        obj_VFX["animation"][i*2] = i
    end
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 30
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",obj_char},{"s","height"}},{"s","air"}},{{"setbx","y_offset",{"bin","+",{"bin","*",{"n",600},{"v",scale}},{"n",150}}}},{{"setbx","y_offset",{"bin","+",{"bin","*",{"n",600},{"v",scale}},{"n",280}}}}},{"set",{"self"},{"n",1},{"bin","-",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"v",x_offset}}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"bx","y_offset"}}}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX,UNI_LIB.session.simulation.anim.boxes_of(obj_VFX,{y_offset=y_offset}))
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"idx",{"v",color},{"n",1}},{"idx",{"v",color},{"n",2}},{"idx",{"v",color},{"n",3}},{"n",1}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_RC_blast(obj_char,opacity,scale,color)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local x_offset = 540*scale
    local y_offset = 0
    if obj_char["height"] == "air" then
        y_offset = 540*scale + 150
    else
        y_offset = 540*scale + 280
    end
    obj_VFX["life"] = 32
    obj_VFX[1] = obj_char["x"] - obj_char[5]*x_offset
    obj_VFX[2] = obj_char["y"] - obj_char[6]*y_offset
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char[5]*scale
    obj_VFX[6] = obj_char[6]*scale
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    -- 线性帧动画:第 i 帧在 i*2 处出现
    obj_VFX["frame_animation"] = {}
    for i = 0,14 do
        obj_VFX["frame_animation"][i*2+1] = i
    end
    obj_VFX["frame_animation"]["prop"] = 8
    obj_VFX["frame_animation"]["length"] = 32
    obj_VFX["frame_animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["frame_animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","frame_animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    -- 每帧跟随角色刷新位置
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",obj_char},{"s","height"}},{"s","air"}},{{"setbx","y_offset",{"bin","+",{"bin","*",{"n",540},{"v",scale}},{"n",150}}}},{{"setbx","y_offset",{"bin","+",{"bin","*",{"n",540},{"v",scale}},{"n",280}}}}},{"set",{"self"},{"n",1},{"bin","-",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"v",x_offset}}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"bx","y_offset"}}}}},obj_VFX,UNI_LIB.session.simulation.anim.boxes_of(obj_VFX,{y_offset=y_offset}))
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_RC_blast"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"idx",{"v",color},{"n",1}},{"idx",{"v",color},{"n",2}},{"idx",{"v",color},{"n",3}},{"n",1}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_VFX)
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
function insert_VFX_game_scene_char_RC_partical(obj_char,color)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_RC_partical
    obj_VFX["y_offset"] = 0
    if obj_char["height"] == "air" then
        obj_VFX["y_offset"] = 750
    else
        obj_VFX["y_offset"] = 850
    end
    obj_VFX["life"] = 40
    obj_VFX[1] = obj_char["x"] - obj_char[5]*(600)
    obj_VFX[2] = obj_char["y"] - obj_char[6]*(obj_VFX["y_offset"])
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","f"},{"bin","+",{"idx",{"self"},{"s","f"}},{"n",1}}},{"if",{"bin",">=",{"idx",{"self"},{"s","f"}},{"n",1}},{{"set",{"self"},{"n",8},{"bin","+",{"idx",{"self"},{"n",8}},{"n",1}}},{"set",{"self"},{"s","f"},{"n",0}}},nil},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",obj_char},{"s","height"}},{"s","air"}},{{"set",{"self"},{"s","y_offset"},{"n",750}}},{{"set",{"self"},{"s","y_offset"},{"n",850}}}},{"set",{"self"},{"n",1},{"bin","-",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"n",600}}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"self"},{"s","y_offset"}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"idx",{"v",color},{"n",1}},{"idx",{"v",color},{"n",2}},{"idx",{"v",color},{"n",3}},{"n",1}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_VFX)
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
function insert_VFX_game_scene_char_RC_black_overlay(obj_char)
    local obj_VFX = {0,0,0,0,0,0,0,0}
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["life"] = 95
    obj_VFX["opacity_anim"] = {}
    obj_VFX["opacity_anim"][0] = {0.00,20}
    obj_VFX["opacity_anim"][20] = {0.825,85}
    obj_VFX["opacity_anim"][85] = {0.825,95}
    obj_VFX["opacity_anim"][95] = {0,95}
    obj_VFX["opacity_anim"]["prop"] = 4
    obj_VFX["opacity_anim"]["length"] = 95
    obj_VFX["opacity_anim"]["loop"] = false
    obj_VFX["opacity_anim"]["fix_type"] = true
    init_point_linear_anim_without(
        obj_VFX,obj_VFX["opacity_anim"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","opacity_anim"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",0},{"n",0},{"n",0},{"idx",{"self"},{"n",4}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"rectangle"},{{"s","fill"},{"n",0},{"n",0},{"call",{"mem",{"mem",{"g","love"},"graphics"},"getWidth"},{}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"getHeight"},{}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_VFX)
    table.insert(obj_char["VFX_black_overlay_table"],obj_VFX)
end
-- UA
function insert_VFX_game_scene_char_UA(obj_char,layer,x_offset,y_offset)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local image_sprite_sheet = nil
    local VFX_insert_table = nil
    if layer == "front" then
        image_sprite_sheet = image_sprite_sheet_VFX_game_scene_UA_front
        VFX_insert_table = "VFX_common_front_table"
    elseif layer == "back" then
        image_sprite_sheet = image_sprite_sheet_VFX_game_scene_UA_back
        VFX_insert_table = "VFX_common_back_table"
    end
    obj_VFX["life"] = 40
    obj_VFX[1] = obj_char["x"] - obj_char[5]*x_offset
    obj_VFX[2] = obj_char["y"] - obj_char[6]*y_offset
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]*1.5
    obj_VFX[6] = obj_char[6]*1.5
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","f"},{"bin","+",{"idx",{"self"},{"s","f"}},{"n",1}}},{"if",{"bin",">=",{"idx",{"self"},{"s","f"}},{"n",2}},{{"set",{"self"},{"n",8},{"bin","+",{"idx",{"self"},{"n",8}},{"n",1}}},{"set",{"self"},{"s","f"},{"n",0}}},nil},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","-",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"v",x_offset}}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"v",y_offset}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"n",1.5}}},{"set",{"self"},{"n",6},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"n",1.5}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}}},obj_VFX)
    table.insert(obj_char[VFX_insert_table],obj_VFX)
end
-- insert_VFX_game_scene_char_UA(obj_char_game_scene_char_LP,"front",915,1080) insert_VFX_game_scene_char_UA(obj_char_game_scene_char_LP,"back",915,1080)
-- blast_slash_directional_ray_impact
function insert_VFX_game_scene_char_blast_attack_socket_ver0(active_op_side_obj_char,passive_op_side_obj_char)
    -- active_op_x_active_op_y_z_active_op_opacity_active_op_sx_active_op_sy_active_op_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_hit_VFX_insert_function_argument = active_op_side_obj_char["hit_VFX_insert_function_argument"]
    local active_op_x = active_op_hit_VFX_insert_function_argument[1]
    local active_op_y = active_op_hit_VFX_insert_function_argument[2]
    local active_op_opacity = active_op_hit_VFX_insert_function_argument[3]
    local active_op_sx = active_op_hit_VFX_insert_function_argument[4]
    local active_op_sy = active_op_hit_VFX_insert_function_argument[5]
    local active_op_r = active_op_hit_VFX_insert_function_argument[6]
    local active_op_fix_pos = active_op_hit_VFX_insert_function_argument[7]
    local active_op_negative_side = active_op_hit_VFX_insert_function_argument[8]
    local active_op_center_x = active_op_x
    local active_op_center_y = active_op_y
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 220*active_op_sx
    local center_dy = 0
    if not active_op_fix_pos then
        if active_op_negative_side then
            active_op_center_x = math.max(-center_dx,active_op_x)
        else
            active_op_center_x = math.min(center_dx,active_op_x)
        end
    end
    active_op_center_y = active_op_center_y + center_dy
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 11
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(active_op_center_x)
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(active_op_center_y)
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][1] = 1
    obj_VFX["animation"][3] = 2
    obj_VFX["animation"][6] = 3
    obj_VFX["animation"][8] = 4
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 11
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","active_op_center_x",{"v",active_op_x}},{"local","active_op_center_y",{"v",active_op_y}},{"local","active_op_center_r",{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_r}}},{"local","center_dx",{"bin","-",{"call",{"mem",{"g","math"},"abs"},{{"bin","-",{"idx",{"v",passive_op_side_obj_char},{"s","x"}},{"idx",{"v",active_op_side_obj_char},{"s","x"}}}}},{"bin","*",{"n",220},{"v",active_op_sx}}}},{"local","center_dy",{"n",0}},{"if",{"un","not",{"v",active_op_fix_pos}},{{"if",{"v",active_op_negative_side},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"max"},{{"un","-",{"lv","center_dx"}},{"v",active_op_x}}}}},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"min"},{{"lv","center_dx"},{"v",active_op_x}}}}}}},nil},{"setlv","active_op_center_y",{"bin","+",{"lv","active_op_center_y"},{"lv","center_dy"}}},{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","active_op_center_x"}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","active_op_center_y"}}}},{"set",{"self"},{"n",3},{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_sx}}},{"set",{"self"},{"n",6},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"v",active_op_sy}}},{"set",{"self"},{"n",7},{"lv","active_op_center_r"}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_blast_ver0"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_blast_attack_socket_ver1(active_op_side_obj_char,passive_op_side_obj_char)
    -- active_op_x_active_op_y_z_active_op_opacity_active_op_sx_active_op_sy_active_op_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_hit_VFX_insert_function_argument = active_op_side_obj_char["hit_VFX_insert_function_argument"]
    local active_op_x = active_op_hit_VFX_insert_function_argument[1]
    local active_op_y = active_op_hit_VFX_insert_function_argument[2]
    local active_op_opacity = active_op_hit_VFX_insert_function_argument[3]
    local active_op_sx = active_op_hit_VFX_insert_function_argument[4]
    local active_op_sy = active_op_hit_VFX_insert_function_argument[5]
    local active_op_r = active_op_hit_VFX_insert_function_argument[6]
    local active_op_fix_pos = active_op_hit_VFX_insert_function_argument[7]
    local active_op_negative_side = active_op_hit_VFX_insert_function_argument[8]
    local active_op_center_x = active_op_x
    local active_op_center_y = active_op_y
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 310*active_op_sx
    local center_dy = 0
    if not active_op_fix_pos then
        if active_op_negative_side then
            active_op_center_x = math.max(-center_dx,active_op_x)
        else
            active_op_center_x = math.min(center_dx,active_op_x)
        end
    end
    active_op_center_y = active_op_center_y + center_dy
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 21
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(active_op_center_x)
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(active_op_center_y)
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.75
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][2] = 1
    obj_VFX["animation"][4] = 2
    obj_VFX["animation"][7] = 3
    obj_VFX["animation"][10] = 4
    obj_VFX["animation"][13] = 5
    obj_VFX["animation"][17] = 6
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 21
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","active_op_center_x",{"v",active_op_x}},{"local","active_op_center_y",{"v",active_op_y}},{"local","active_op_center_r",{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_r}}},{"local","center_dx",{"bin","-",{"call",{"mem",{"g","math"},"abs"},{{"bin","-",{"idx",{"v",passive_op_side_obj_char},{"s","x"}},{"idx",{"v",active_op_side_obj_char},{"s","x"}}}}},{"bin","*",{"n",310},{"v",active_op_sx}}}},{"local","center_dy",{"n",0}},{"if",{"un","not",{"v",active_op_fix_pos}},{{"if",{"v",active_op_negative_side},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"max"},{{"un","-",{"lv","center_dx"}},{"v",active_op_x}}}}},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"min"},{{"lv","center_dx"},{"v",active_op_x}}}}}}},nil},{"setlv","active_op_center_y",{"bin","+",{"lv","active_op_center_y"},{"lv","center_dy"}}},{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","active_op_center_x"}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","active_op_center_y"}}}},{"set",{"self"},{"n",3},{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_sx}}},{"set",{"self"},{"n",6},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"v",active_op_sy}}},{"set",{"self"},{"n",7},{"lv","active_op_center_r"}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_blast_ver1"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- air_blow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_center_x = active_op_x
    local active_op_center_y = active_op_y
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 310*active_op_sx
    local center_dy = 0
    local active_op_sub_dx = -50*active_op_sx
    local active_op_sub_dy = -200*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char[5]*math.cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char[6]*math.sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char[5]*math.sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char[6]*math.cos(active_op_center_r)
    if not active_op_fix_pos then
        if active_op_negative_side then
            active_op_center_x = math.max(-center_dx,active_op_x)
        else
            active_op_center_x = math.min(center_dx,active_op_x)
        end
    end
    active_op_center_y = active_op_center_y + center_dy
    obj_VFX["life"] = 16
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(active_op_center_x) + active_op_rot_dx
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(active_op_center_y) + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][1] = 1
    obj_VFX["animation"][2] = 2
    obj_VFX["animation"][3] = 3
    obj_VFX["animation"][4] = 4
    obj_VFX["animation"][6] = 5
    obj_VFX["animation"][8] = 6
    obj_VFX["animation"][10] = 7
    obj_VFX["animation"][11] = 8
    obj_VFX["animation"][12] = 9
    obj_VFX["animation"][15] = 10
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 16
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","active_op_center_x",{"v",active_op_x}},{"local","active_op_center_y",{"v",active_op_y}},{"local","active_op_center_r",{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_r}}},{"local","center_dx",{"bin","-",{"call",{"mem",{"g","math"},"abs"},{{"bin","-",{"idx",{"v",passive_op_side_obj_char},{"s","x"}},{"idx",{"v",active_op_side_obj_char},{"s","x"}}}}},{"bin","*",{"n",310},{"v",active_op_sx}}}},{"local","center_dy",{"n",0}},{"local","active_op_sub_dx",{"bin","*",{"un","-",{"n",50}},{"v",active_op_sx}}},{"local","active_op_sub_dy",{"bin","*",{"un","-",{"n",200}},{"v",active_op_sy}}},{"local","active_op_rot_dx",{"bin","-",{"bin","*",{"bin","*",{"lv","active_op_sub_dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"lv","active_op_center_r"}}}},{"bin","*",{"bin","*",{"lv","active_op_sub_dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"lv","active_op_center_r"}}}}}},{"local","active_op_rot_dy",{"bin","+",{"bin","*",{"bin","*",{"lv","active_op_sub_dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"lv","active_op_center_r"}}}},{"bin","*",{"bin","*",{"lv","active_op_sub_dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"lv","active_op_center_r"}}}}}},{"if",{"un","not",{"v",active_op_fix_pos}},{{"if",{"v",active_op_negative_side},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"max"},{{"un","-",{"lv","center_dx"}},{"v",active_op_x}}}}},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"min"},{{"lv","center_dx"},{"v",active_op_x}}}}}}},nil},{"setlv","active_op_center_y",{"bin","+",{"lv","active_op_center_y"},{"lv","center_dy"}}},{"set",{"self"},{"n",1},{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","active_op_center_x"}}},{"lv","active_op_rot_dx"}}},{"set",{"self"},{"n",2},{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","active_op_center_y"}}},{"lv","active_op_rot_dy"}}},{"set",{"self"},{"n",3},{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_sx}}},{"set",{"self"},{"n",6},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"v",active_op_sy}}},{"set",{"self"},{"n",7},{"lv","active_op_center_r"}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_air_blow"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_counter_blast_attack_socket_ver0(active_op_side_obj_char,passive_op_side_obj_char)
    -- active_op_x_active_op_y_z_active_op_opacity_active_op_sx_active_op_sy_active_op_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_hit_counter_VFX_insert_function_argument =
        active_op_side_obj_char["hit_counter_VFX_insert_function_argument"]
    local active_op_x = active_op_hit_counter_VFX_insert_function_argument[1]
    local active_op_y = active_op_hit_counter_VFX_insert_function_argument[2]
    local active_op_opacity = active_op_hit_counter_VFX_insert_function_argument[3]
    local active_op_sx = active_op_hit_counter_VFX_insert_function_argument[4]
    local active_op_sy = active_op_hit_counter_VFX_insert_function_argument[5]
    local active_op_r = active_op_hit_counter_VFX_insert_function_argument[6]
    local active_op_fix_pos = active_op_hit_counter_VFX_insert_function_argument[7]
    local active_op_negative_side = active_op_hit_counter_VFX_insert_function_argument[8]
    local active_op_center_x = active_op_x
    local active_op_center_y = active_op_y
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 185*active_op_sx
    local center_dy = 0
    if not active_op_fix_pos then
        if active_op_negative_side then
            active_op_center_x = math.max(-center_dx,active_op_x)
        else
            active_op_center_x = math.min(center_dx,active_op_x)
        end
    end
    active_op_center_y = active_op_center_y + center_dy
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 13
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(active_op_center_x)
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(active_op_center_y)
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][1] = 1
    obj_VFX["animation"][2] = 2
    obj_VFX["animation"][3] = 3
    obj_VFX["animation"][4] = 4
    obj_VFX["animation"][5] = 5
    obj_VFX["animation"][6] = 6
    obj_VFX["animation"][7] = 7
    obj_VFX["animation"][8] = 8
    obj_VFX["animation"][9] = 9
    obj_VFX["animation"][10] = 10
    obj_VFX["animation"][11] = 11
    obj_VFX["animation"][12] = 12
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 13
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","active_op_center_x",{"v",active_op_x}},{"local","active_op_center_y",{"v",active_op_y}},{"local","active_op_center_r",{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_r}}},{"local","center_dx",{"bin","-",{"call",{"mem",{"g","math"},"abs"},{{"bin","-",{"idx",{"v",passive_op_side_obj_char},{"s","x"}},{"idx",{"v",active_op_side_obj_char},{"s","x"}}}}},{"bin","*",{"n",185},{"v",active_op_sx}}}},{"local","center_dy",{"n",0}},{"if",{"un","not",{"v",active_op_fix_pos}},{{"if",{"v",active_op_negative_side},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"max"},{{"un","-",{"lv","center_dx"}},{"v",active_op_x}}}}},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"min"},{{"lv","center_dx"},{"v",active_op_x}}}}}}},nil},{"setlv","active_op_center_y",{"bin","+",{"lv","active_op_center_y"},{"lv","center_dy"}}},{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","active_op_center_x"}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","active_op_center_y"}}}},{"set",{"self"},{"n",3},{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_sx}}},{"set",{"self"},{"n",6},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"v",active_op_sy}}},{"set",{"self"},{"n",7},{"lv","active_op_center_r"}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_blast_ver0_counter"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_counter_blast_attack_socket_ver1(active_op_side_obj_char,passive_op_side_obj_char)
    -- active_op_x_active_op_y_z_active_op_opacity_active_op_sx_active_op_sy_active_op_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_hit_counter_VFX_insert_function_argument =
        active_op_side_obj_char["hit_counter_VFX_insert_function_argument"]
    local active_op_x = active_op_hit_counter_VFX_insert_function_argument[1]
    local active_op_y = active_op_hit_counter_VFX_insert_function_argument[2]
    local active_op_opacity = active_op_hit_counter_VFX_insert_function_argument[3]
    local active_op_sx = active_op_hit_counter_VFX_insert_function_argument[4]
    local active_op_sy = active_op_hit_counter_VFX_insert_function_argument[5]
    local active_op_r = active_op_hit_counter_VFX_insert_function_argument[6]
    local active_op_fix_pos = active_op_hit_counter_VFX_insert_function_argument[7]
    local active_op_negative_side = active_op_hit_counter_VFX_insert_function_argument[8]
    local active_op_center_x = active_op_x
    local active_op_center_y = active_op_y
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 310*active_op_sx
    local center_dy = 0
    if not active_op_fix_pos then
        if active_op_negative_side then
            active_op_center_x = math.max(-center_dx,active_op_x)
        else
            active_op_center_x = math.min(center_dx,active_op_x)
        end
    end
    active_op_center_y = active_op_center_y + center_dy
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 21
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(active_op_center_x)
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(active_op_center_y)
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.85
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][2] = 1
    obj_VFX["animation"][4] = 2
    obj_VFX["animation"][7] = 3
    obj_VFX["animation"][10] = 4
    obj_VFX["animation"][13] = 5
    obj_VFX["animation"][17] = 6
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 21
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","active_op_center_x",{"v",active_op_x}},{"local","active_op_center_y",{"v",active_op_y}},{"local","active_op_center_r",{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_r}}},{"local","center_dx",{"bin","-",{"call",{"mem",{"g","math"},"abs"},{{"bin","-",{"idx",{"v",passive_op_side_obj_char},{"s","x"}},{"idx",{"v",active_op_side_obj_char},{"s","x"}}}}},{"bin","*",{"n",220},{"v",active_op_sx}}}},{"local","center_dy",{"n",0}},{"if",{"un","not",{"v",active_op_fix_pos}},{{"if",{"v",active_op_negative_side},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"max"},{{"un","-",{"lv","center_dx"}},{"v",active_op_x}}}}},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"min"},{{"lv","center_dx"},{"v",active_op_x}}}}}}},nil},{"setlv","active_op_center_y",{"bin","+",{"lv","active_op_center_y"},{"lv","center_dy"}}},{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","active_op_center_x"}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","active_op_center_y"}}}},{"set",{"self"},{"n",3},{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_sx}}},{"set",{"self"},{"n",6},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"v",active_op_sy}}},{"set",{"self"},{"n",7},{"lv","active_op_center_r"}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_blast_ver1"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- air_blow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_center_x = active_op_x
    local active_op_center_y = active_op_y
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 310*active_op_sx
    local center_dy = 0
    local active_op_sub_dx = -50*active_op_sx
    local active_op_sub_dy = -200*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char[5]*math.cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char[6]*math.sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char[5]*math.sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char[6]*math.cos(active_op_center_r)
    if not active_op_fix_pos then
        if active_op_negative_side then
            active_op_center_x = math.max(-center_dx,active_op_x)
        else
            active_op_center_x = math.min(center_dx,active_op_x)
        end
    end
    active_op_center_y = active_op_center_y + center_dy
    obj_VFX["life"] = 16
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(active_op_center_x) + active_op_rot_dx
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(active_op_center_y) + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][1] = 1
    obj_VFX["animation"][2] = 2
    obj_VFX["animation"][3] = 3
    obj_VFX["animation"][4] = 4
    obj_VFX["animation"][6] = 5
    obj_VFX["animation"][8] = 6
    obj_VFX["animation"][10] = 7
    obj_VFX["animation"][11] = 8
    obj_VFX["animation"][12] = 9
    obj_VFX["animation"][15] = 10
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 16
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"lg","or",{"bin","~=",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{"bin","==",{"idx",{"v",passive_op_side_obj_char},{"s","state_cache"}},{"s","wallstick"}}},{{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},nil}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","active_op_center_x",{"v",active_op_x}},{"local","active_op_center_y",{"v",active_op_y}},{"local","active_op_center_r",{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_r}}},{"local","center_dx",{"bin","-",{"call",{"mem",{"g","math"},"abs"},{{"bin","-",{"idx",{"v",passive_op_side_obj_char},{"s","x"}},{"idx",{"v",active_op_side_obj_char},{"s","x"}}}}},{"bin","*",{"n",310},{"v",active_op_sx}}}},{"local","center_dy",{"n",0}},{"local","active_op_sub_dx",{"bin","*",{"un","-",{"n",50}},{"v",active_op_sx}}},{"local","active_op_sub_dy",{"bin","*",{"un","-",{"n",200}},{"v",active_op_sy}}},{"local","active_op_rot_dx",{"bin","-",{"bin","*",{"bin","*",{"lv","active_op_sub_dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"lv","active_op_center_r"}}}},{"bin","*",{"bin","*",{"lv","active_op_sub_dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"lv","active_op_center_r"}}}}}},{"local","active_op_rot_dy",{"bin","+",{"bin","*",{"bin","*",{"lv","active_op_sub_dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"lv","active_op_center_r"}}}},{"bin","*",{"bin","*",{"lv","active_op_sub_dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"lv","active_op_center_r"}}}}}},{"if",{"un","not",{"v",active_op_fix_pos}},{{"if",{"v",active_op_negative_side},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"max"},{{"un","-",{"lv","center_dx"}},{"v",active_op_x}}}}},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"min"},{{"lv","center_dx"},{"v",active_op_x}}}}}}},nil},{"setlv","active_op_center_y",{"bin","+",{"lv","active_op_center_y"},{"lv","center_dy"}}},{"set",{"self"},{"n",1},{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","active_op_center_x"}}},{"lv","active_op_rot_dx"}}},{"set",{"self"},{"n",2},{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","active_op_center_y"}}},{"lv","active_op_rot_dy"}}},{"set",{"self"},{"n",3},{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_sx}}},{"set",{"self"},{"n",6},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"v",active_op_sy}}},{"set",{"self"},{"n",7},{"lv","active_op_center_r"}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_air_blow"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- counter_glow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_center_x = active_op_x
    local active_op_center_y = active_op_y
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 310*active_op_sx
    local center_dy = 0
    local active_op_sub_dx = 45*active_op_sx
    local active_op_sub_dy = 30*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char[5]*math.cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char[6]*math.sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char[5]*math.sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char[6]*math.cos(active_op_center_r)
    if not active_op_fix_pos then
        if active_op_negative_side then
            active_op_center_x = math.max(-center_dx,active_op_x)
        else
            active_op_center_x = math.min(center_dx,active_op_x)
        end
    end
    active_op_center_y = active_op_center_y + center_dy
    obj_VFX["life"] = 5
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(active_op_center_x) + active_op_rot_dx
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(active_op_center_y) + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.65
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["opacity_point_linear_animation"] = {}
    obj_VFX["opacity_point_linear_animation"][0] = {0.9*active_op_opacity,5}
    obj_VFX["opacity_point_linear_animation"][5] = {0,5}
    obj_VFX["opacity_point_linear_animation"]["prop"] = 4
    obj_VFX["opacity_point_linear_animation"]["length"] = 5
    obj_VFX["opacity_point_linear_animation"]["loop"] = false
    init_point_linear_anim_without(
        obj_VFX,obj_VFX["opacity_point_linear_animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","opacity_point_linear_animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","active_op_center_x",{"v",active_op_x}},{"local","active_op_center_y",{"v",active_op_y}},{"local","active_op_center_r",{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_r}}},{"local","center_dx",{"bin","-",{"call",{"mem",{"g","math"},"abs"},{{"bin","-",{"idx",{"v",passive_op_side_obj_char},{"s","x"}},{"idx",{"v",active_op_side_obj_char},{"s","x"}}}}},{"bin","*",{"n",310},{"v",active_op_sx}}}},{"local","center_dy",{"n",0}},{"local","active_op_sub_dx",{"bin","*",{"n",45},{"v",active_op_sx}}},{"local","active_op_sub_dy",{"bin","*",{"n",30},{"v",active_op_sy}}},{"local","active_op_rot_dx",{"bin","-",{"bin","*",{"bin","*",{"lv","active_op_sub_dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"lv","active_op_center_r"}}}},{"bin","*",{"bin","*",{"lv","active_op_sub_dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"lv","active_op_center_r"}}}}}},{"local","active_op_rot_dy",{"bin","+",{"bin","*",{"bin","*",{"lv","active_op_sub_dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"lv","active_op_center_r"}}}},{"bin","*",{"bin","*",{"lv","active_op_sub_dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"lv","active_op_center_r"}}}}}},{"if",{"un","not",{"v",active_op_fix_pos}},{{"if",{"v",active_op_negative_side},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"max"},{{"un","-",{"lv","center_dx"}},{"v",active_op_x}}}}},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"min"},{{"lv","center_dx"},{"v",active_op_x}}}}}}},nil},{"setlv","active_op_center_y",{"bin","+",{"lv","active_op_center_y"},{"lv","center_dy"}}},{"set",{"self"},{"n",1},{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","active_op_center_x"}}},{"lv","active_op_rot_dx"}}},{"set",{"self"},{"n",2},{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","active_op_center_y"}}},{"lv","active_op_rot_dy"}}},{"set",{"self"},{"n",3},{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_sx}}},{"set",{"self"},{"n",6},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"v",active_op_sy}}},{"set",{"self"},{"n",7},{"lv","active_op_center_r"}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image",{"g","image_VFX_game_scene_counter_glow"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"idx",{"self"},{"n",4}}}},{"call",{"g","draw_3d_image"},{{"v",obj_camera},{"self"},{"lv","image"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_back_table"],obj_VFX)
    -- partical
    local obj_VFX = {0,0,0,1,1,1,0,0}
    obj_VFX["life"] = 36
    obj_VFX[1] = obj_camera["3d_pos_x"] + obj_camera["enclose_position_offset"][1] - 900
    obj_VFX[2] = obj_camera["3d_pos_y"] + obj_camera["enclose_position_offset"][2] - 550
    obj_VFX[3] = 0
    obj_VFX[4] = 1
    obj_VFX[5] = 1
    obj_VFX[6] = 1
    obj_VFX[7] = 0
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    for i = 0,35 do
        obj_VFX["animation"][i] = i
    end
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 36
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    -- 粒子场改由 shader 按摄像机位置实时重建,不再需要序列图与 2D 锚点
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","draw_VFX_game_scene_partical_3d_canvas"},{{"self"},{"g","shader_game_scene_counter_partical_3d"},{"idx",{"self"},{"n",8}},{"call",{"g","draw_VFX_game_scene_partical_3d_counter_opacity"},{{"idx",{"self"},{"n",8}}}}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_block_blast_attack_socket_ver0(active_op_side_obj_char,passive_op_side_obj_char)
    -- active_op_x_active_op_y_z_active_op_opacity_active_op_sx_active_op_sy_active_op_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_hit_block_VFX_insert_function_argument =
        active_op_side_obj_char["hit_block_VFX_insert_function_argument"]
    local active_op_x = active_op_hit_block_VFX_insert_function_argument[1]
    local active_op_y = active_op_hit_block_VFX_insert_function_argument[2]
    local active_op_opacity = active_op_hit_block_VFX_insert_function_argument[3]
    local active_op_sx = active_op_hit_block_VFX_insert_function_argument[4]
    local active_op_sy = active_op_hit_block_VFX_insert_function_argument[5]
    local active_op_r = active_op_hit_block_VFX_insert_function_argument[6]
    local active_op_fix_pos = active_op_hit_block_VFX_insert_function_argument[7]
    local active_op_negative_side = active_op_hit_block_VFX_insert_function_argument[8]
    local active_op_center_x = active_op_x
    local active_op_center_y = active_op_y
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 220*active_op_sx
    local center_dy = 0
    if not active_op_fix_pos then
        if active_op_negative_side then
            active_op_center_x = math.max(-center_dx,active_op_x)
        else
            active_op_center_x = math.min(center_dx,active_op_x)
        end
    end
    active_op_center_y = active_op_center_y + center_dy
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 11
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(active_op_center_x)
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(active_op_center_y)
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][1] = 1
    obj_VFX["animation"][3] = 2
    obj_VFX["animation"][6] = 3
    obj_VFX["animation"][8] = 4
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 11
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","active_op_center_x",{"v",active_op_x}},{"local","active_op_center_y",{"v",active_op_y}},{"local","active_op_center_r",{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_r}}},{"local","center_dx",{"bin","-",{"call",{"mem",{"g","math"},"abs"},{{"bin","-",{"idx",{"v",passive_op_side_obj_char},{"s","x"}},{"idx",{"v",active_op_side_obj_char},{"s","x"}}}}},{"bin","*",{"n",220},{"v",active_op_sx}}}},{"local","center_dy",{"n",0}},{"if",{"un","not",{"v",active_op_fix_pos}},{{"if",{"v",active_op_negative_side},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"max"},{{"un","-",{"lv","center_dx"}},{"v",active_op_x}}}}},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"min"},{{"lv","center_dx"},{"v",active_op_x}}}}}}},nil},{"setlv","active_op_center_y",{"bin","+",{"lv","active_op_center_y"},{"lv","center_dy"}}},{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","active_op_center_x"}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","active_op_center_y"}}}},{"set",{"self"},{"n",3},{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_sx}}},{"set",{"self"},{"n",6},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"v",active_op_sy}}},{"set",{"self"},{"n",7},{"lv","active_op_center_r"}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_blast_ver0"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_block_blast_attack_socket_ver1(active_op_side_obj_char,passive_op_side_obj_char)
    -- active_op_x_active_op_y_z_active_op_opacity_active_op_sx_active_op_sy_active_op_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_hit_block_VFX_insert_function_argument =
        active_op_side_obj_char["hit_block_VFX_insert_function_argument"]
    local active_op_x = active_op_hit_block_VFX_insert_function_argument[1]
    local active_op_y = active_op_hit_block_VFX_insert_function_argument[2]
    local active_op_opacity = active_op_hit_block_VFX_insert_function_argument[3]
    local active_op_sx = active_op_hit_block_VFX_insert_function_argument[4]
    local active_op_sy = active_op_hit_block_VFX_insert_function_argument[5]
    local active_op_r = active_op_hit_block_VFX_insert_function_argument[6]
    local active_op_fix_pos = active_op_hit_block_VFX_insert_function_argument[7]
    local active_op_negative_side = active_op_hit_block_VFX_insert_function_argument[8]
    local active_op_center_x = active_op_x
    local active_op_center_y = active_op_y
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 310*active_op_sx
    local center_dy = 0
    if not active_op_fix_pos then
        if active_op_negative_side then
            active_op_center_x = math.max(-center_dx,active_op_x)
        else
            active_op_center_x = math.min(center_dx,active_op_x)
        end
    end
    active_op_center_y = active_op_center_y + center_dy
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 21
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(active_op_center_x)
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(active_op_center_y)
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.75
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][2] = 1
    obj_VFX["animation"][4] = 2
    obj_VFX["animation"][7] = 3
    obj_VFX["animation"][10] = 4
    obj_VFX["animation"][13] = 5
    obj_VFX["animation"][17] = 6
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 21
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","active_op_center_x",{"v",active_op_x}},{"local","active_op_center_y",{"v",active_op_y}},{"local","active_op_center_r",{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_r}}},{"local","center_dx",{"bin","-",{"call",{"mem",{"g","math"},"abs"},{{"bin","-",{"idx",{"v",passive_op_side_obj_char},{"s","x"}},{"idx",{"v",active_op_side_obj_char},{"s","x"}}}}},{"bin","*",{"n",310},{"v",active_op_sx}}}},{"local","center_dy",{"n",0}},{"if",{"un","not",{"v",active_op_fix_pos}},{{"if",{"v",active_op_negative_side},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"max"},{{"un","-",{"lv","center_dx"}},{"v",active_op_x}}}}},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"min"},{{"lv","center_dx"},{"v",active_op_x}}}}}}},nil},{"setlv","active_op_center_y",{"bin","+",{"lv","active_op_center_y"},{"lv","center_dy"}}},{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","active_op_center_x"}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","active_op_center_y"}}}},{"set",{"self"},{"n",3},{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_sx}}},{"set",{"self"},{"n",6},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"v",active_op_sy}}},{"set",{"self"},{"n",7},{"lv","active_op_center_r"}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_blast_ver1"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- air_blow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_center_x = active_op_x
    local active_op_center_y = active_op_y
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 310*active_op_sx
    local center_dy = 0
    local active_op_sub_dx = -50*active_op_sx
    local active_op_sub_dy = -200*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char[5]*math.cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char[6]*math.sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char[5]*math.sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char[6]*math.cos(active_op_center_r)
    if not active_op_fix_pos then
        if active_op_negative_side then
            active_op_center_x = math.max(-center_dx,active_op_x)
        else
            active_op_center_x = math.min(center_dx,active_op_x)
        end
    end
    active_op_center_y = active_op_center_y + center_dy
    obj_VFX["life"] = 16
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(active_op_center_x) + active_op_rot_dx
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(active_op_center_y) + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][1] = 1
    obj_VFX["animation"][2] = 2
    obj_VFX["animation"][3] = 3
    obj_VFX["animation"][4] = 4
    obj_VFX["animation"][6] = 5
    obj_VFX["animation"][8] = 6
    obj_VFX["animation"][10] = 7
    obj_VFX["animation"][11] = 8
    obj_VFX["animation"][12] = 9
    obj_VFX["animation"][15] = 10
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 16
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","active_op_center_x",{"v",active_op_x}},{"local","active_op_center_y",{"v",active_op_y}},{"local","active_op_center_r",{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_r}}},{"local","center_dx",{"bin","-",{"call",{"mem",{"g","math"},"abs"},{{"bin","-",{"idx",{"v",passive_op_side_obj_char},{"s","x"}},{"idx",{"v",active_op_side_obj_char},{"s","x"}}}}},{"bin","*",{"n",310},{"v",active_op_sx}}}},{"local","center_dy",{"n",0}},{"local","active_op_sub_dx",{"bin","*",{"un","-",{"n",50}},{"v",active_op_sx}}},{"local","active_op_sub_dy",{"bin","*",{"un","-",{"n",200}},{"v",active_op_sy}}},{"local","active_op_rot_dx",{"bin","-",{"bin","*",{"bin","*",{"lv","active_op_sub_dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"lv","active_op_center_r"}}}},{"bin","*",{"bin","*",{"lv","active_op_sub_dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"lv","active_op_center_r"}}}}}},{"local","active_op_rot_dy",{"bin","+",{"bin","*",{"bin","*",{"lv","active_op_sub_dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"lv","active_op_center_r"}}}},{"bin","*",{"bin","*",{"lv","active_op_sub_dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"lv","active_op_center_r"}}}}}},{"if",{"un","not",{"v",active_op_fix_pos}},{{"if",{"v",active_op_negative_side},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"max"},{{"un","-",{"lv","center_dx"}},{"v",active_op_x}}}}},{{"setlv","active_op_center_x",{"call",{"mem",{"g","math"},"min"},{{"lv","center_dx"},{"v",active_op_x}}}}}}},nil},{"setlv","active_op_center_y",{"bin","+",{"lv","active_op_center_y"},{"lv","center_dy"}}},{"set",{"self"},{"n",1},{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","active_op_center_x"}}},{"lv","active_op_rot_dx"}}},{"set",{"self"},{"n",2},{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","active_op_center_y"}}},{"lv","active_op_rot_dy"}}},{"set",{"self"},{"n",3},{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",active_op_sx}}},{"set",{"self"},{"n",6},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"v",active_op_sy}}},{"set",{"self"},{"n",7},{"lv","active_op_center_r"}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_air_blow"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_blast_dynamic_ver0(active_op_side_obj_char,passive_op_side_obj_char)
    -- x_y_z_active_op_opacity_active_op_sx_active_op_sy_active_op_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_hit_VFX_insert_function_argument = active_op_side_obj_char["hit_VFX_insert_function_argument"]
    local active_op_hit_VFX_dynamic_spawn_pos = active_op_side_obj_char["hit_VFX_dynamic_spawn_pos"]
    local active_op_center_x = active_op_hit_VFX_dynamic_spawn_pos[1]
    local active_op_center_y = active_op_hit_VFX_dynamic_spawn_pos[2]
    local active_op_opacity = active_op_hit_VFX_insert_function_argument[3]
    local active_op_sx = active_op_hit_VFX_insert_function_argument[4]
    local active_op_sy = active_op_hit_VFX_insert_function_argument[5]
    local active_op_r = active_op_hit_VFX_insert_function_argument[6]
    local active_op_fix_pos = active_op_hit_VFX_insert_function_argument[7]
    local active_op_negative_side = active_op_hit_VFX_insert_function_argument[8]
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    active_op_center_x = active_op_center_x - 220*active_op_sx*active_op_side_obj_char[5]
    active_op_center_y = active_op_center_y - 255*active_op_sy*active_op_side_obj_char[6]
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 11
    obj_VFX[1] = active_op_center_x
    obj_VFX[2] = active_op_center_y
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][1] = 1
    obj_VFX["animation"][3] = 2
    obj_VFX["animation"][6] = 3
    obj_VFX["animation"][8] = 4
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 11
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_blast_ver0"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_blast_dynamic_ver1(active_op_side_obj_char,passive_op_side_obj_char)
    -- x_y_z_active_op_opacity_active_op_sx_active_op_sy_active_op_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_hit_VFX_insert_function_argument = active_op_side_obj_char["hit_VFX_insert_function_argument"]
    local active_op_hit_VFX_dynamic_spawn_pos = active_op_side_obj_char["hit_VFX_dynamic_spawn_pos"]
    local active_op_center_x = active_op_hit_VFX_dynamic_spawn_pos[1]
    local active_op_center_y = active_op_hit_VFX_dynamic_spawn_pos[2]
    local active_op_opacity = active_op_hit_VFX_insert_function_argument[3]
    local active_op_sx = active_op_hit_VFX_insert_function_argument[4]
    local active_op_sy = active_op_hit_VFX_insert_function_argument[5]
    local active_op_r = active_op_hit_VFX_insert_function_argument[6]
    local active_op_fix_pos = active_op_hit_VFX_insert_function_argument[7]
    local active_op_negative_side = active_op_hit_VFX_insert_function_argument[8]
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    active_op_center_x = active_op_center_x - 305*active_op_sx*active_op_side_obj_char[5]
    active_op_center_y = active_op_center_y - 340*active_op_sy*active_op_side_obj_char[6]
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 21
    obj_VFX[1] = active_op_center_x
    obj_VFX[2] = active_op_center_y
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.75
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][2] = 1
    obj_VFX["animation"][4] = 2
    obj_VFX["animation"][7] = 3
    obj_VFX["animation"][10] = 4
    obj_VFX["animation"][13] = 5
    obj_VFX["animation"][17] = 6
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 21
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_blast_ver1"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- air_blow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_center_x = active_op_hit_VFX_dynamic_spawn_pos[1]
    local active_op_center_y = active_op_hit_VFX_dynamic_spawn_pos[2]
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    local active_op_sub_dx = -50*active_op_sx
    local active_op_sub_dy = -200*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char[5]*math.cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char[6]*math.sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char[5]*math.sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char[6]*math.cos(active_op_center_r)
    active_op_center_x = active_op_center_x - 300*active_op_sx*active_op_side_obj_char[5]
    active_op_center_y = active_op_center_y - 300*active_op_sy*active_op_side_obj_char[6]
    obj_VFX["life"] = 16
    obj_VFX[1] = active_op_center_x + active_op_rot_dx
    obj_VFX[2] = active_op_center_y + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][1] = 1
    obj_VFX["animation"][2] = 2
    obj_VFX["animation"][3] = 3
    obj_VFX["animation"][4] = 4
    obj_VFX["animation"][6] = 5
    obj_VFX["animation"][8] = 6
    obj_VFX["animation"][10] = 7
    obj_VFX["animation"][11] = 8
    obj_VFX["animation"][12] = 9
    obj_VFX["animation"][15] = 10
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 16
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_air_blow"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_counter_blast_dynamic_ver0(active_op_side_obj_char,passive_op_side_obj_char)
    -- x_y_z_active_op_opacity_active_op_sx_active_op_sy_active_op_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_hit_VFX_insert_function_argument = active_op_side_obj_char["hit_VFX_insert_function_argument"]
    local active_op_hit_VFX_dynamic_spawn_pos = active_op_side_obj_char["hit_VFX_dynamic_spawn_pos"]
    local active_op_center_x = active_op_hit_VFX_dynamic_spawn_pos[1]
    local active_op_center_y = active_op_hit_VFX_dynamic_spawn_pos[2]
    local active_op_opacity = active_op_hit_VFX_insert_function_argument[3]
    local active_op_sx = active_op_hit_VFX_insert_function_argument[4]
    local active_op_sy = active_op_hit_VFX_insert_function_argument[5]
    local active_op_r = active_op_hit_VFX_insert_function_argument[6]
    local active_op_fix_pos = active_op_hit_VFX_insert_function_argument[7]
    local active_op_negative_side = active_op_hit_VFX_insert_function_argument[8]
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    active_op_center_x = active_op_center_x - 180*active_op_sx*active_op_side_obj_char[5]
    active_op_center_y = active_op_center_y - 470*active_op_sy*active_op_side_obj_char[6]
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 13
    obj_VFX[1] = active_op_center_x
    obj_VFX[2] = active_op_center_y
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][1] = 1
    obj_VFX["animation"][2] = 2
    obj_VFX["animation"][3] = 3
    obj_VFX["animation"][4] = 4
    obj_VFX["animation"][5] = 5
    obj_VFX["animation"][6] = 6
    obj_VFX["animation"][7] = 7
    obj_VFX["animation"][8] = 8
    obj_VFX["animation"][9] = 9
    obj_VFX["animation"][10] = 10
    obj_VFX["animation"][11] = 11
    obj_VFX["animation"][12] = 12
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 13
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_blast_ver0_counter"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_counter_blast_dynamic_ver1(active_op_side_obj_char,passive_op_side_obj_char)
    -- x_y_z_active_op_opacity_active_op_sx_active_op_sy_active_op_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_hit_VFX_insert_function_argument = active_op_side_obj_char["hit_VFX_insert_function_argument"]
    local active_op_hit_VFX_dynamic_spawn_pos = active_op_side_obj_char["hit_VFX_dynamic_spawn_pos"]
    local active_op_center_x = active_op_hit_VFX_dynamic_spawn_pos[1]
    local active_op_center_y = active_op_hit_VFX_dynamic_spawn_pos[2]
    local active_op_opacity = active_op_hit_VFX_insert_function_argument[3]
    local active_op_sx = active_op_hit_VFX_insert_function_argument[4]
    local active_op_sy = active_op_hit_VFX_insert_function_argument[5]
    local active_op_r = active_op_hit_VFX_insert_function_argument[6]
    local active_op_fix_pos = active_op_hit_VFX_insert_function_argument[7]
    local active_op_negative_side = active_op_hit_VFX_insert_function_argument[8]
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    active_op_center_x = active_op_center_x - 180*active_op_sx*active_op_side_obj_char[5]
    active_op_center_y = active_op_center_y - 470*active_op_sy*active_op_side_obj_char[6]
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 21
    obj_VFX[1] = active_op_center_x
    obj_VFX[2] = active_op_center_y
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.85
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][2] = 1
    obj_VFX["animation"][4] = 2
    obj_VFX["animation"][7] = 3
    obj_VFX["animation"][10] = 4
    obj_VFX["animation"][13] = 5
    obj_VFX["animation"][17] = 6
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 21
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_blast_ver1"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- air_blow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_sub_dx = -50*active_op_sx
    local active_op_sub_dy = -200*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char[5]*math.cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char[6]*math.sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char[5]*math.sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char[6]*math.cos(active_op_center_r)
    obj_VFX["life"] = 16
    obj_VFX[1] = active_op_center_x + active_op_rot_dx
    obj_VFX[2] = active_op_center_y + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][1] = 1
    obj_VFX["animation"][2] = 2
    obj_VFX["animation"][3] = 3
    obj_VFX["animation"][4] = 4
    obj_VFX["animation"][6] = 5
    obj_VFX["animation"][8] = 6
    obj_VFX["animation"][10] = 7
    obj_VFX["animation"][11] = 8
    obj_VFX["animation"][12] = 9
    obj_VFX["animation"][15] = 10
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 16
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_air_blow"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- counter_glow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_sub_dx = 45*active_op_sx
    local active_op_sub_dy = 30*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char[5]*math.cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char[6]*math.sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char[5]*math.sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char[6]*math.cos(active_op_center_r)
    obj_VFX["life"] = 5
    obj_VFX[1] = active_op_center_x + active_op_rot_dx
    obj_VFX[2] = active_op_center_y + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.65
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["opacity_point_linear_animation"] = {}
    obj_VFX["opacity_point_linear_animation"][0] = {0.9*active_op_opacity,5}
    obj_VFX["opacity_point_linear_animation"][5] = {0,5}
    obj_VFX["opacity_point_linear_animation"]["prop"] = 4
    obj_VFX["opacity_point_linear_animation"]["length"] = 5
    obj_VFX["opacity_point_linear_animation"]["loop"] = false
    init_point_linear_anim_without(
        obj_VFX,obj_VFX["opacity_point_linear_animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","opacity_point_linear_animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image",{"g","image_VFX_game_scene_counter_glow"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"idx",{"self"},{"n",4}}}},{"call",{"g","draw_3d_image"},{{"v",obj_camera},{"self"},{"lv","image"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_back_table"],obj_VFX)
    -- partical
    local obj_VFX = {0,0,0,1,1,1,0,0}
    obj_VFX["life"] = 36
    obj_VFX[1] = obj_camera["3d_pos_x"] + obj_camera["enclose_position_offset"][1] - 900
    obj_VFX[2] = obj_camera["3d_pos_y"] + obj_camera["enclose_position_offset"][2] - 550
    obj_VFX[3] = 0
    obj_VFX[4] = 1
    obj_VFX[5] = 1
    obj_VFX[6] = 1
    obj_VFX[7] = 0
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    for i = 0,35 do
        obj_VFX["animation"][i] = i
    end
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 36
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    -- 粒子场改由 shader 按摄像机位置实时重建,不再需要序列图与 2D 锚点
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","draw_VFX_game_scene_partical_3d_canvas"},{{"self"},{"g","shader_game_scene_counter_partical_3d"},{"idx",{"self"},{"n",8}},{"call",{"g","draw_VFX_game_scene_partical_3d_counter_opacity"},{{"idx",{"self"},{"n",8}}}}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_block_blast_dynamic_ver0(active_op_side_obj_char,passive_op_side_obj_char)
    -- x_y_z_active_op_opacity_active_op_sx_active_op_sy_active_op_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_hit_block_VFX_insert_function_argument =
        active_op_side_obj_char["hit_block_VFX_insert_function_argument"]
    local active_op_hit_VFX_dynamic_spawn_pos = active_op_side_obj_char["hit_VFX_dynamic_spawn_pos"]
    local active_op_center_x = active_op_hit_VFX_dynamic_spawn_pos[1]
    local active_op_center_y = active_op_hit_VFX_dynamic_spawn_pos[2]
    local active_op_opacity = active_op_hit_block_VFX_insert_function_argument[3]
    local active_op_sx = active_op_hit_block_VFX_insert_function_argument[4]
    local active_op_sy = active_op_hit_block_VFX_insert_function_argument[5]
    local active_op_r = active_op_hit_block_VFX_insert_function_argument[6]
    local active_op_fix_pos = active_op_hit_block_VFX_insert_function_argument[7]
    local active_op_negative_side = active_op_hit_block_VFX_insert_function_argument[8]
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    active_op_center_x = active_op_center_x - 220*active_op_sx*active_op_side_obj_char[5]
    active_op_center_y = active_op_center_y - 255*active_op_sy*active_op_side_obj_char[6]
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 11
    obj_VFX[1] = active_op_center_x
    obj_VFX[2] = active_op_center_y
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][1] = 1
    obj_VFX["animation"][3] = 2
    obj_VFX["animation"][6] = 3
    obj_VFX["animation"][8] = 4
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 11
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_blast_ver0"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_block_blast_dynamic_ver1(active_op_side_obj_char,passive_op_side_obj_char)
    -- x_y_z_active_op_opacity_active_op_sx_active_op_sy_active_op_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_hit_block_VFX_insert_function_argument =
        active_op_side_obj_char["hit_block_VFX_insert_function_argument"]
    local active_op_hit_VFX_dynamic_spawn_pos = active_op_side_obj_char["hit_VFX_dynamic_spawn_pos"]
    local active_op_center_x = active_op_hit_VFX_dynamic_spawn_pos[1]
    local active_op_center_y = active_op_hit_VFX_dynamic_spawn_pos[2]
    local active_op_opacity = active_op_hit_block_VFX_insert_function_argument[3]
    local active_op_sx = active_op_hit_block_VFX_insert_function_argument[4]
    local active_op_sy = active_op_hit_block_VFX_insert_function_argument[5]
    local active_op_r = active_op_hit_block_VFX_insert_function_argument[6]
    local active_op_fix_pos = active_op_hit_block_VFX_insert_function_argument[7]
    local active_op_negative_side = active_op_hit_block_VFX_insert_function_argument[8]
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    active_op_center_x = active_op_center_x - 305*active_op_sx*active_op_side_obj_char[5]
    active_op_center_y = active_op_center_y - 340*active_op_sy*active_op_side_obj_char[6]
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 21
    obj_VFX[1] = active_op_center_x
    obj_VFX[2] = active_op_center_y
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.75
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][2] = 1
    obj_VFX["animation"][4] = 2
    obj_VFX["animation"][7] = 3
    obj_VFX["animation"][10] = 4
    obj_VFX["animation"][13] = 5
    obj_VFX["animation"][17] = 6
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 21
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_blast_ver1"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- air_blow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_center_x = active_op_hit_VFX_dynamic_spawn_pos[1]
    local active_op_center_y = active_op_hit_VFX_dynamic_spawn_pos[2]
    local active_op_center_r = active_op_side_obj_char[5]*active_op_r
    local active_op_sub_dx = -50*active_op_sx
    local active_op_sub_dy = -200*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char[5]*math.cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char[6]*math.sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char[5]*math.sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char[6]*math.cos(active_op_center_r)
    active_op_center_x = active_op_center_x - 300*active_op_sx*active_op_side_obj_char[5]
    active_op_center_y = active_op_center_y - 300*active_op_sy*active_op_side_obj_char[6]
    obj_VFX["life"] = 16
    obj_VFX[1] = active_op_center_x + active_op_rot_dx
    obj_VFX[2] = active_op_center_y + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char[5]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char[6]*active_op_sy
    obj_VFX[7] = active_op_center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][1] = 1
    obj_VFX["animation"][2] = 2
    obj_VFX["animation"][3] = 3
    obj_VFX["animation"][4] = 4
    obj_VFX["animation"][6] = 5
    obj_VFX["animation"][8] = 6
    obj_VFX["animation"][10] = 7
    obj_VFX["animation"][11] = 8
    obj_VFX["animation"][12] = 9
    obj_VFX["animation"][15] = 10
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 16
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_air_blow"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_blast_special(active_op_side_obj_char,passive_op_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local x = -active_op_side_obj_char[5]*(active_op_side_obj_char["x"] - passive_op_side_obj_char["x"])
    local y = -active_op_side_obj_char[6]*((active_op_side_obj_char["y"] - passive_op_side_obj_char["y"]) + 100)
    local dx = -1410
    local dy = -200
    local center_black_offset = {}
    local center_white_offset = {}
    local active_op_r0 = (0.523 + (math.random()*0.087))*active_op_side_obj_char[5]
    local r_table_cache = {
        active_op_r0,
        active_op_r0 + (1.570 + (math.random() - 0.5)*0.174)*active_op_side_obj_char[5],
        active_op_r0 + (3.141 + (math.random() - 0.5)*0.174)*active_op_side_obj_char[5],
        active_op_r0 + (4.712 + (math.random() - 0.5)*0.174)*active_op_side_obj_char[5]
    }
    local rot_x_table_cache = {
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[1]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[1]),
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[2]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[2]),
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[3]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[3]),
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[4]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[4])
    }
    local rot_y_table_cache = {
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[1]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[1]),
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[2]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[2]),
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[3]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[3]),
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[4]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[4])
    }
    local obj_x_table = {
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[1],
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[2],
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[3],
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[4]
    }
    local obj_y_table = {
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[1],
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[2],
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[3],
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[4]
    }
    local obj_center = {
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x - 500),
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y - 500)
    }
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 26
    -- x_y_z_opacity_sx_sy_r_f
    obj_VFX["sub_obj"] = {
        [1] = {obj_x_table[1],obj_y_table[1],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[1],0},
        [2] = {obj_x_table[2],obj_y_table[2],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[2],0},
        [3] = {obj_x_table[3],obj_y_table[3],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[3],0},
        [4] = {obj_x_table[4],obj_y_table[4],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[4],0},
        [5] = {obj_center[1],obj_center[2],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],0,0}
    }
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][5] = 1
    obj_VFX["animation"][10] = 2
    obj_VFX["animation"][14] = 3
    obj_VFX["animation"][18] = 4
    obj_VFX["animation"][21] = 5
    obj_VFX["animation"][24] = 6
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 26
    obj_VFX["animation"]["loop"] = false
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","x",{"bin","*",{"un","-",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"bin","-",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"idx",{"v",passive_op_side_obj_char},{"s","x"}}}}},{"local","y",{"bin","*",{"un","-",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"bin","+",{"bin","-",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"idx",{"v",passive_op_side_obj_char},{"s","y"}}},{"n",100}}}},{"local","dx",{"un","-",{"n",1410}}},{"local","dy",{"un","-",{"n",200}}},{"local","center_black_offset",{"tbl",{}}},{"local","center_white_offset",{"tbl",{}}},{"local","active_op_r0",{"bin","*",{"bin","+",{"n",0.523},{"bin","*",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.087}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}},{"local","r_table_cache",{"tbl",{{"pos",{"lv","active_op_r0"}},{"pos",{"bin","+",{"lv","active_op_r0"},{"bin","*",{"bin","+",{"n",1.570},{"bin","*",{"bin","-",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.5}},{"n",0.174}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}}},{"pos",{"bin","+",{"lv","active_op_r0"},{"bin","*",{"bin","+",{"n",3.141},{"bin","*",{"bin","-",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.5}},{"n",0.174}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}}},{"pos",{"bin","+",{"lv","active_op_r0"},{"bin","*",{"bin","+",{"n",4.712},{"bin","*",{"bin","-",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.5}},{"n",0.174}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}}}}}},{"local","rot_x_table_cache",{"tbl",{{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}}}},{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}}}},{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}}}},{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}}}}}}},{"local","rot_y_table_cache",{"tbl",{{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}}}},{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}}}},{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}}}},{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}}}}}}},{"local","obj_x_table",{"tbl",{{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",1}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",2}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",3}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",4}}}}}}},{"local","obj_y_table",{"tbl",{{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",1}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",2}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",3}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",4}}}}}}},{"local","obj_center",{"tbl",{{"pos",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"bin","-",{"lv","x"},{"n",500}}}}},{"pos",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"bin","-",{"lv","y"},{"n",500}}}}}}}},{"set",{"self"},{"s","sub_obj"},{"tbl",{{"kv",{"n",1},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",1}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",1}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",1}}},{"pos",{"n",0}}}}},{"kv",{"n",2},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",2}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",2}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",2}}},{"pos",{"n",0}}}}},{"kv",{"n",3},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",3}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",3}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",3}}},{"pos",{"n",0}}}}},{"kv",{"n",4},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",4}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",4}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",4}}},{"pos",{"n",0}}}}},{"kv",{"n",5},{"tbl",{{"pos",{"idx",{"lv","obj_center"},{"n",1}}},{"pos",{"idx",{"lv","obj_center"},{"n",2}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"n",0}},{"pos",{"n",0}}}}}}}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_special_lighting_0"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"bin","/",{"n",255},{"n",255}},{"bin","/",{"n",175},{"n",255}},{"bin","/",{"n",60},{"n",255}},{"n",1}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",1}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",3}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"setlv","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_special_lighting_1"}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",2}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",4}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"setlv","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_special_radial"}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",5}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_back_table"],obj_VFX)
end
function insert_VFX_game_scene_char_counter_blast_special(active_op_side_obj_char,passive_op_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local x = -active_op_side_obj_char[5]*(active_op_side_obj_char["x"] - passive_op_side_obj_char["x"])
    local y = -active_op_side_obj_char[6]*((active_op_side_obj_char["y"] - passive_op_side_obj_char["y"]) + 100)
    local dx = -1410
    local dy = -200
    local center_black_offset = {}
    local center_white_offset = {}
    local active_op_r0 = (0.523 + (math.random()*0.087))*active_op_side_obj_char[5]
    local r_table_cache = {
        active_op_r0,
        active_op_r0 + (1.570 + (math.random() - 0.5)*0.174)*active_op_side_obj_char[5],
        active_op_r0 + (3.141 + (math.random() - 0.5)*0.174)*active_op_side_obj_char[5],
        active_op_r0 + (4.712 + (math.random() - 0.5)*0.174)*active_op_side_obj_char[5]
    }
    local rot_x_table_cache = {
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[1]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[1]),
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[2]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[2]),
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[3]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[3]),
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[4]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[4])
    }
    local rot_y_table_cache = {
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[1]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[1]),
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[2]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[2]),
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[3]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[3]),
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[4]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[4])
    }
    local obj_x_table = {
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[1],
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[2],
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[3],
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[4]
    }
    local obj_y_table = {
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[1],
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[2],
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[3],
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[4]
    }
    local obj_center = {
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x - 500),
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y - 500)
    }
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 26
    -- x_y_z_opacity_sx_sy_r_f
    obj_VFX["sub_obj"] = {
        [1] = {obj_x_table[1],obj_y_table[1],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[1],0},
        [2] = {obj_x_table[2],obj_y_table[2],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[2],0},
        [3] = {obj_x_table[3],obj_y_table[3],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[3],0},
        [4] = {obj_x_table[4],obj_y_table[4],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[4],0},
        [5] = {obj_center[1],obj_center[2],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],0,0}
    }
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][5] = 1
    obj_VFX["animation"][10] = 2
    obj_VFX["animation"][14] = 3
    obj_VFX["animation"][18] = 4
    obj_VFX["animation"][21] = 5
    obj_VFX["animation"][24] = 6
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 26
    obj_VFX["animation"]["loop"] = false
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","x",{"bin","*",{"un","-",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"bin","-",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"idx",{"v",passive_op_side_obj_char},{"s","x"}}}}},{"local","y",{"bin","*",{"un","-",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"bin","+",{"bin","-",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"idx",{"v",passive_op_side_obj_char},{"s","y"}}},{"n",100}}}},{"local","dx",{"un","-",{"n",1410}}},{"local","dy",{"un","-",{"n",200}}},{"local","center_black_offset",{"tbl",{}}},{"local","center_white_offset",{"tbl",{}}},{"local","active_op_r0",{"bin","*",{"bin","+",{"n",0.523},{"bin","*",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.087}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}},{"local","r_table_cache",{"tbl",{{"pos",{"lv","active_op_r0"}},{"pos",{"bin","+",{"lv","active_op_r0"},{"bin","*",{"bin","+",{"n",1.570},{"bin","*",{"bin","-",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.5}},{"n",0.174}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}}},{"pos",{"bin","+",{"lv","active_op_r0"},{"bin","*",{"bin","+",{"n",3.141},{"bin","*",{"bin","-",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.5}},{"n",0.174}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}}},{"pos",{"bin","+",{"lv","active_op_r0"},{"bin","*",{"bin","+",{"n",4.712},{"bin","*",{"bin","-",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.5}},{"n",0.174}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}}}}}},{"local","rot_x_table_cache",{"tbl",{{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}}}},{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}}}},{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}}}},{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}}}}}}},{"local","rot_y_table_cache",{"tbl",{{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}}}},{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}}}},{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}}}},{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}}}}}}},{"local","obj_x_table",{"tbl",{{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",1}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",2}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",3}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",4}}}}}}},{"local","obj_y_table",{"tbl",{{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",1}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",2}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",3}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",4}}}}}}},{"local","obj_center",{"tbl",{{"pos",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"bin","-",{"lv","x"},{"n",500}}}}},{"pos",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"bin","-",{"lv","y"},{"n",500}}}}}}}},{"set",{"self"},{"s","sub_obj"},{"tbl",{{"kv",{"n",1},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",1}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",1}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",1}}},{"pos",{"n",0}}}}},{"kv",{"n",2},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",2}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",2}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",2}}},{"pos",{"n",0}}}}},{"kv",{"n",3},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",3}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",3}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",3}}},{"pos",{"n",0}}}}},{"kv",{"n",4},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",4}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",4}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",4}}},{"pos",{"n",0}}}}},{"kv",{"n",5},{"tbl",{{"pos",{"idx",{"lv","obj_center"},{"n",1}}},{"pos",{"idx",{"lv","obj_center"},{"n",2}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"n",0}},{"pos",{"n",0}}}}}}}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_special_lighting_0"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"bin","/",{"n",255},{"n",255}},{"bin","/",{"n",175},{"n",255}},{"bin","/",{"n",60},{"n",255}},{"n",1}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",1}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",3}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"setlv","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_special_lighting_1"}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",2}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",4}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"setlv","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_special_radial"}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",5}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_back_table"],obj_VFX)
    -- partical
    local obj_VFX = {0,0,0,1,1,1,0,0}
    obj_VFX["life"] = 36
    obj_VFX[1] = obj_camera["3d_pos_x"] + obj_camera["enclose_position_offset"][1] - 900
    obj_VFX[2] = obj_camera["3d_pos_y"] + obj_camera["enclose_position_offset"][2] - 550
    obj_VFX[3] = 0
    obj_VFX[4] = 1
    obj_VFX[5] = 1
    obj_VFX[6] = 1
    obj_VFX[7] = 0
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    for i = 0,35 do
        obj_VFX["animation"][i] = i
    end
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 36
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    -- 粒子场改由 shader 按摄像机位置实时重建,不再需要序列图与 2D 锚点
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","draw_VFX_game_scene_partical_3d_canvas"},{{"self"},{"g","shader_game_scene_counter_partical_3d"},{"idx",{"self"},{"n",8}},{"call",{"g","draw_VFX_game_scene_partical_3d_counter_opacity"},{{"idx",{"self"},{"n",8}}}}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_blast_special_projectile(active_op_side_obj_char,passive_op_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local x = -active_op_side_obj_char[5]*(active_op_side_obj_char["x"] - passive_op_side_obj_char["x"])
    local y = -active_op_side_obj_char[6]*((active_op_side_obj_char["y"] - passive_op_side_obj_char["y"]) + 100)
    local dx = -1410
    local dy = -200
    local center_black_offset = {}
    local center_white_offset = {}
    local active_op_r0 = (0.523 + (math.random()*0.087))*active_op_side_obj_char[5]
    local r_table_cache = {
        active_op_r0,
        active_op_r0 + (1.570 + (math.random() - 0.5)*0.174)*active_op_side_obj_char[5],
        active_op_r0 + (3.141 + (math.random() - 0.5)*0.174)*active_op_side_obj_char[5],
        active_op_r0 + (4.712 + (math.random() - 0.5)*0.174)*active_op_side_obj_char[5]
    }
    local rot_x_table_cache = {
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[1]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[1]),
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[2]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[2]),
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[3]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[3]),
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[4]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[4])
    }
    local rot_y_table_cache = {
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[1]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[1]),
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[2]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[2]),
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[3]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[3]),
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[4]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[4])
    }
    local obj_x_table = {
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[1],
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[2],
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[3],
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[4]
    }
    local obj_y_table = {
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[1],
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[2],
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[3],
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[4]
    }
    local obj_center = {
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x - 500),
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y - 500)
    }
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 37
    -- x_y_z_opacity_sx_sy_r_f
    obj_VFX["sub_obj"] = {
        [1] = {obj_x_table[1],obj_y_table[1],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[1],0},
        [2] = {obj_x_table[2],obj_y_table[2],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[2],0},
        [3] = {obj_x_table[3],obj_y_table[3],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[3],0},
        [4] = {obj_x_table[4],obj_y_table[4],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[4],0},
        [5] = {obj_center[1],obj_center[2],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],0,0}
    }
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][17] = 1
    obj_VFX["animation"][22] = 2
    obj_VFX["animation"][26] = 3
    obj_VFX["animation"][30] = 4
    obj_VFX["animation"][33] = 5
    obj_VFX["animation"][35] = 6
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 37
    obj_VFX["animation"]["loop"] = false
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","x",{"bin","*",{"un","-",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"bin","-",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"idx",{"v",passive_op_side_obj_char},{"s","x"}}}}},{"local","y",{"bin","*",{"un","-",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"bin","+",{"bin","-",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"idx",{"v",passive_op_side_obj_char},{"s","y"}}},{"n",100}}}},{"local","dx",{"un","-",{"n",1410}}},{"local","dy",{"un","-",{"n",200}}},{"local","center_black_offset",{"tbl",{}}},{"local","center_white_offset",{"tbl",{}}},{"local","active_op_r0",{"bin","*",{"bin","+",{"n",0.523},{"bin","*",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.087}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}},{"local","r_table_cache",{"tbl",{{"pos",{"lv","active_op_r0"}},{"pos",{"bin","+",{"lv","active_op_r0"},{"bin","*",{"bin","+",{"n",1.570},{"bin","*",{"bin","-",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.5}},{"n",0.174}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}}},{"pos",{"bin","+",{"lv","active_op_r0"},{"bin","*",{"bin","+",{"n",3.141},{"bin","*",{"bin","-",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.5}},{"n",0.174}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}}},{"pos",{"bin","+",{"lv","active_op_r0"},{"bin","*",{"bin","+",{"n",4.712},{"bin","*",{"bin","-",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.5}},{"n",0.174}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}}}}}},{"local","rot_x_table_cache",{"tbl",{{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}}}},{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}}}},{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}}}},{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}}}}}}},{"local","rot_y_table_cache",{"tbl",{{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}}}},{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}}}},{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}}}},{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}}}}}}},{"local","obj_x_table",{"tbl",{{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",1}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",2}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",3}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",4}}}}}}},{"local","obj_y_table",{"tbl",{{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",1}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",2}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",3}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",4}}}}}}},{"local","obj_center",{"tbl",{{"pos",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"bin","-",{"lv","x"},{"n",500}}}}},{"pos",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"bin","-",{"lv","y"},{"n",500}}}}}}}},{"set",{"self"},{"s","sub_obj"},{"tbl",{{"kv",{"n",1},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",1}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",1}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",1}}},{"pos",{"n",0}}}}},{"kv",{"n",2},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",2}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",2}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",2}}},{"pos",{"n",0}}}}},{"kv",{"n",3},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",3}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",3}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",3}}},{"pos",{"n",0}}}}},{"kv",{"n",4},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",4}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",4}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",4}}},{"pos",{"n",0}}}}},{"kv",{"n",5},{"tbl",{{"pos",{"idx",{"lv","obj_center"},{"n",1}}},{"pos",{"idx",{"lv","obj_center"},{"n",2}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"n",0}},{"pos",{"n",0}}}}}}}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_special_lighting_0"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"bin","/",{"n",255},{"n",255}},{"bin","/",{"n",175},{"n",255}},{"bin","/",{"n",60},{"n",255}},{"n",1}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",1}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",3}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"setlv","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_special_lighting_1"}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",2}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",4}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"setlv","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_special_radial"}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",5}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_back_table"],obj_VFX)
end
function insert_VFX_game_scene_char_counter_blast_special_projectile(active_op_side_obj_char,passive_op_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local x = -active_op_side_obj_char[5]*(active_op_side_obj_char["x"] - passive_op_side_obj_char["x"])
    local y = -active_op_side_obj_char[6]*((active_op_side_obj_char["y"] - passive_op_side_obj_char["y"]) + 100)
    local dx = -1410
    local dy = -200
    local center_black_offset = {}
    local center_white_offset = {}
    local active_op_r0 = (0.523 + (math.random()*0.087))*active_op_side_obj_char[5]
    local r_table_cache = {
        active_op_r0,
        active_op_r0 + (1.570 + (math.random() - 0.5)*0.174)*active_op_side_obj_char[5],
        active_op_r0 + (3.141 + (math.random() - 0.5)*0.174)*active_op_side_obj_char[5],
        active_op_r0 + (4.712 + (math.random() - 0.5)*0.174)*active_op_side_obj_char[5]
    }
    local rot_x_table_cache = {
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[1]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[1]),
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[2]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[2]),
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[3]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[3]),
        dx*active_op_side_obj_char[5]*math.cos(r_table_cache[4]) -
        dy*active_op_side_obj_char[6]*math.sin(r_table_cache[4])
    }
    local rot_y_table_cache = {
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[1]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[1]),
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[2]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[2]),
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[3]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[3]),
        dx*active_op_side_obj_char[5]*math.sin(r_table_cache[4]) +
        dy*active_op_side_obj_char[6]*math.cos(r_table_cache[4])
    }
    local obj_x_table = {
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[1],
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[2],
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[3],
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x) + rot_x_table_cache[4]
    }
    local obj_y_table = {
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[1],
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[2],
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[3],
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y) + rot_y_table_cache[4]
    }
    local obj_center = {
        active_op_side_obj_char["x"] + active_op_side_obj_char[5]*(x - 500),
        active_op_side_obj_char["y"] + active_op_side_obj_char[6]*(y - 500)
    }
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 37
    -- x_y_z_opacity_sx_sy_r_f
    obj_VFX["sub_obj"] = {
        [1] = {obj_x_table[1],obj_y_table[1],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[1],0},
        [2] = {obj_x_table[2],obj_y_table[2],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[2],0},
        [3] = {obj_x_table[3],obj_y_table[3],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[3],0},
        [4] = {obj_x_table[4],obj_y_table[4],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],r_table_cache[4],0},
        [5] = {obj_center[1],obj_center[2],active_op_side_obj_char[3],1,active_op_side_obj_char[5],
            active_op_side_obj_char[6],0,0}
    }
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][17] = 1
    obj_VFX["animation"][22] = 2
    obj_VFX["animation"][26] = 3
    obj_VFX["animation"][30] = 4
    obj_VFX["animation"][33] = 5
    obj_VFX["animation"][35] = 6
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 37
    obj_VFX["animation"]["loop"] = false
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","x",{"bin","*",{"un","-",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"bin","-",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"idx",{"v",passive_op_side_obj_char},{"s","x"}}}}},{"local","y",{"bin","*",{"un","-",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"bin","+",{"bin","-",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"idx",{"v",passive_op_side_obj_char},{"s","y"}}},{"n",100}}}},{"local","dx",{"un","-",{"n",1410}}},{"local","dy",{"un","-",{"n",200}}},{"local","center_black_offset",{"tbl",{}}},{"local","center_white_offset",{"tbl",{}}},{"local","active_op_r0",{"bin","*",{"bin","+",{"n",0.523},{"bin","*",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.087}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}},{"local","r_table_cache",{"tbl",{{"pos",{"lv","active_op_r0"}},{"pos",{"bin","+",{"lv","active_op_r0"},{"bin","*",{"bin","+",{"n",1.570},{"bin","*",{"bin","-",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.5}},{"n",0.174}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}}},{"pos",{"bin","+",{"lv","active_op_r0"},{"bin","*",{"bin","+",{"n",3.141},{"bin","*",{"bin","-",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.5}},{"n",0.174}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}}},{"pos",{"bin","+",{"lv","active_op_r0"},{"bin","*",{"bin","+",{"n",4.712},{"bin","*",{"bin","-",{"call",{"mem",{"g","math"},"random"},{}},{"n",0.5}},{"n",0.174}}},{"idx",{"v",active_op_side_obj_char},{"n",5}}}}}}}},{"local","rot_x_table_cache",{"tbl",{{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}}}},{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}}}},{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}}}},{"pos",{"bin","-",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}}}}}}},{"local","rot_y_table_cache",{"tbl",{{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",1}}}}}}},{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",2}}}}}}},{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",3}}}}}}},{"pos",{"bin","+",{"bin","*",{"bin","*",{"lv","dx"},{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"call",{"mem",{"g","math"},"sin"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}},{"bin","*",{"bin","*",{"lv","dy"},{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"call",{"mem",{"g","math"},"cos"},{{"idx",{"lv","r_table_cache"},{"n",4}}}}}}}}}},{"local","obj_x_table",{"tbl",{{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",1}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",2}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",3}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"lv","x"}}},{"idx",{"lv","rot_x_table_cache"},{"n",4}}}}}}},{"local","obj_y_table",{"tbl",{{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",1}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",2}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",3}}}},{"pos",{"bin","+",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"lv","y"}}},{"idx",{"lv","rot_y_table_cache"},{"n",4}}}}}}},{"local","obj_center",{"tbl",{{"pos",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"bin","-",{"lv","x"},{"n",500}}}}},{"pos",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"bin","-",{"lv","y"},{"n",500}}}}}}}},{"set",{"self"},{"s","sub_obj"},{"tbl",{{"kv",{"n",1},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",1}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",1}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",1}}},{"pos",{"n",0}}}}},{"kv",{"n",2},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",2}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",2}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",2}}},{"pos",{"n",0}}}}},{"kv",{"n",3},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",3}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",3}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",3}}},{"pos",{"n",0}}}}},{"kv",{"n",4},{"tbl",{{"pos",{"idx",{"lv","obj_x_table"},{"n",4}}},{"pos",{"idx",{"lv","obj_y_table"},{"n",4}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"idx",{"lv","r_table_cache"},{"n",4}}},{"pos",{"n",0}}}}},{"kv",{"n",5},{"tbl",{{"pos",{"idx",{"lv","obj_center"},{"n",1}}},{"pos",{"idx",{"lv","obj_center"},{"n",2}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"pos",{"n",1}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",5}}},{"pos",{"idx",{"v",active_op_side_obj_char},{"n",6}}},{"pos",{"n",0}},{"pos",{"n",0}}}}}}}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_special_lighting_0"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"bin","/",{"n",255},{"n",255}},{"bin","/",{"n",175},{"n",255}},{"bin","/",{"n",60},{"n",255}},{"n",1}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",1}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",3}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"setlv","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_special_lighting_1"}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",2}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",4}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"setlv","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_special_radial"}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"idx",{"idx",{"self"},{"s","sub_obj"}},{"n",5}},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_back_table"],obj_VFX)
    -- partical
    local obj_VFX = {0,0,0,1,1,1,0,0}
    obj_VFX["life"] = 36
    obj_VFX[1] = obj_camera["3d_pos_x"] + obj_camera["enclose_position_offset"][1] - 900
    obj_VFX[2] = obj_camera["3d_pos_y"] + obj_camera["enclose_position_offset"][2] - 550
    obj_VFX[3] = 0
    obj_VFX[4] = 1
    obj_VFX[5] = 1
    obj_VFX[6] = 1
    obj_VFX[7] = 0
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    for i = 0,35 do
        obj_VFX["animation"][i] = i
    end
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 36
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",active_op_side_obj_char},{"s","state"}},{"s","hitstop"}},{{"ret"}},nil},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    -- 粒子场改由 shader 按摄像机位置实时重建,不再需要序列图与 2D 锚点
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","draw_VFX_game_scene_partical_3d_canvas"},{{"self"},{"g","shader_game_scene_counter_partical_3d"},{"idx",{"self"},{"n",8}},{"call",{"g","draw_VFX_game_scene_partical_3d_counter_opacity"},{{"idx",{"self"},{"n",8}}}}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
-- block
function insert_VFX_game_scene_char_FD_block(obj_char)
    local config = FD_BLOCK_VFX_CONFIG
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local anchor_table =
        common_game_scene_get_VFX_spawn_anchor(obj_char["player_side"])["FD_block_spawn_anchor_pos"]
    local anchor = anchor_table[obj_char["height"]] or anchor_table["stand"]
    local function FD_block_apply_frame(obj_VFX,config)
        local cycle = math.max(config.impact_loop_frame,1)
        local phase = (obj_VFX["frame_age"] % cycle)/cycle
        obj_VFX["impact_radius"] =
            config.impact_radius_start
            + (config.impact_radius_end - config.impact_radius_start)*phase
        local fade_in = math.max(config.impact_fade_in,1.0e-6)
        local fade_out = math.min(math.max(config.impact_fade_out,0.0),1.0 - 1.0e-6)
        local alpha = 1.0
        if phase < fade_in then
            alpha = phase/fade_in
        end
        if phase > fade_out then
            alpha = alpha * (1.0 - (phase - fade_out)/(1.0 - fade_out))
        end
        obj_VFX["impact_alpha"] = math.max(config.impact_peak*alpha,0.0)
    end
    for i = 1,#obj_char["VFX_hit_front_table"] do
        local vfx = obj_char["VFX_hit_front_table"][i]
        if vfx["type"] == "FD_block" then
            -- 复用:回到 active 并让环重播
            vfx["state"] = "active"
            vfx["ease_out_age"] = 0
            vfx["frame_age"] = 0
            FD_block_apply_frame(vfx,config)
            return vfx
        end
    end
    -- state
    obj_VFX["type"] = "FD_block"
    -- 状态机:active(跟踪角色位置 + 循环环) / ease_out(停止跟踪 + 淡出)
    obj_VFX["state"] = "active"
    obj_VFX["ease_out_age"] = 0
    obj_VFX["opacity_cache"] = 0.0
    obj_VFX["impact_alpha_cache"] = 0.0
    obj_VFX["fade_age"] = 0
    obj_VFX["frame_age"] = 0
    obj_VFX["opacity"] = 0.0
    obj_VFX["impact_radius"] = 0.0
    obj_VFX["impact_alpha"] = 0.0
    obj_VFX["life"] = 42
    -- position
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(anchor[1])
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(anchor[2])
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = 0
    obj_VFX[8] = 0
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"self"},{"s","state"}},{"s","active"}},{{"local","char_state",{"idx",{"v",obj_char},{"s","state"}}},{"if",{"lg","and",{"bin","~=",{"lv","char_state"},{"s","active_FD_block"}},{"bin","~=",{"call",{"mem",{"g","string"},"sub"},{{"lv","char_state"},{"n",1},{"n",5}}},{"s","block"}}},{{"set",{"self"},{"s","state"},{"s","ease_out"}},{"set",{"self"},{"s","ease_out_age"},{"n",0}},{"set",{"self"},{"s","opacity_cache"},{"idx",{"self"},{"s","opacity"}}},{"set",{"self"},{"s","impact_alpha_cache"},{"idx",{"self"},{"s","impact_alpha"}}},{"ret"}},nil},{"set",{"self"},{"s","fade_age"},{"bin","+",{"idx",{"self"},{"s","fade_age"}},{"n",1}}},{"set",{"self"},{"s","frame_age"},{"bin","+",{"idx",{"self"},{"s","frame_age"}},{"n",1}}},{"call",{"v",FD_block_apply_frame},{{"self"},{"v",config}}},{"set",{"self"},{"s","opacity"},{"bin","*",{"call",{"mem",{"g","math"},"min"},{{"n",1.0},{"bin","/",{"idx",{"self"},{"s","fade_age"}},{"call",{"mem",{"g","math"},"max"},{{"mem",{"v",config},"fade_in"},{"n",1}}}}}},{"mem",{"v",config},"stance_opacity"}}},{"ret"}},nil},{"set",{"self"},{"s","ease_out_age"},{"bin","+",{"idx",{"self"},{"s","ease_out_age"}},{"n",1}}},{"local","ratio",{"bin","-",{"n",1.0},{"bin","/",{"idx",{"self"},{"s","ease_out_age"}},{"call",{"mem",{"g","math"},"max"},{{"mem",{"v",config},"ease_out_frame"},{"n",1}}}}}},{"if",{"bin","<=",{"lv","ratio"},{"n",0.0}},{{"set",{"self"},{"s","opacity"},{"n",0.0}},{"set",{"self"},{"s","impact_alpha"},{"n",0.0}},{"set",{"self"},{"s","life"},{"n",0}},{"ret"}},nil},{"set",{"self"},{"s","opacity"},{"bin","*",{"idx",{"self"},{"s","opacity_cache"}},{"lv","ratio"}}},{"set",{"self"},{"s","impact_alpha"},{"bin","*",{"idx",{"self"},{"s","impact_alpha_cache"}},{"lv","ratio"}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","~=",{"idx",{"self"},{"s","state"}},{"s","active"}},{{"ret"}},nil},{"setbx","anchor",{"lg","or",{"idx",{"v",anchor_table},{"idx",{"v",obj_char},{"s","height"}}},{"idx",{"v",anchor_table},{"s","stand"}}}},{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"idx",{"bx","anchor"},{"n",1}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"bx","anchor"},{"n",2}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}}},obj_VFX,UNI_LIB.session.simulation.anim.boxes_of(obj_VFX,{anchor=anchor}))
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"if",{"bin","==",{"call",{"mem",{"mem",{"g","love"},"graphics"},"getCanvas"},{}},{"nil"}},{{"call",{"g","draw_VFX_game_scene_char_FD_block"},{{"g","shader_game_scene_fd_block_3d"},{"self"},{"idx",{"self"},{"s","opacity"}}}}},nil}},obj_VFX)
    FD_block_apply_frame(obj_VFX,config)
    table.insert(obj_char["VFX_hit_front_table"],obj_VFX)
    return obj_VFX
end
function insert_VFX_game_scene_char_block_ver0(obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_VFX_spawn_anchor =
        common_game_scene_get_VFX_spawn_anchor(obj_char["player_side"])["block_ver0_spawn_anchor_pos"][obj_char["sprite_sheet"]]
    obj_char["VFX_hit_front_table"] = {}
    obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 21
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(active_op_VFX_spawn_anchor[1])
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(active_op_VFX_spawn_anchor[2])
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0.75
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = 0
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][10] = 1
    obj_VFX["animation"][12] = 2
    obj_VFX["animation"][16] = 3
    obj_VFX["animation"][18] = 4
    obj_VFX["animation"][21] = 4
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 21
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",1}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",2}}}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_block_ver0"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_block_ver1(obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_VFX_spawn_anchor =
        common_game_scene_get_VFX_spawn_anchor(obj_char["player_side"])["block_ver1_spawn_anchor_pos"][obj_char["sprite_sheet"]]
    obj_char["VFX_hit_front_table"] = {}
    obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 31
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(active_op_VFX_spawn_anchor[1])
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(active_op_VFX_spawn_anchor[2])
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0.75
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = 0
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][12] = 1
    obj_VFX["animation"][14] = 2
    obj_VFX["animation"][17] = 3
    obj_VFX["animation"][20] = 4
    obj_VFX["animation"][23] = 5
    obj_VFX["animation"][27] = 6
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 31
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(active_op_VFX_spawn_anchor[1])
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",1}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",2}}}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_block_ver1"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",1}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",2}}}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_block_burst(obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_VFX_spawn_anchor =
        common_game_scene_get_VFX_spawn_anchor(obj_char["player_side"])["block_ver1_spawn_anchor_pos"][obj_char["sprite_sheet"]]
    obj_char["VFX_hit_front_table"] = {}
    obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 31
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(active_op_VFX_spawn_anchor[1])
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(active_op_VFX_spawn_anchor[2])
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0.75
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = 0
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][12] = 1
    obj_VFX["animation"][14] = 2
    obj_VFX["animation"][17] = 3
    obj_VFX["animation"][20] = 4
    obj_VFX["animation"][23] = 5
    obj_VFX["animation"][27] = 6
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 31
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(active_op_VFX_spawn_anchor[1])
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",1}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",2}}}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_block_ver1"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",1}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",2}}}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_block_RC_red(obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_VFX_spawn_anchor =
        common_game_scene_get_VFX_spawn_anchor(obj_char["player_side"])["block_ver1_spawn_anchor_pos"][obj_char["sprite_sheet"]]
    obj_char["VFX_hit_front_table"] = {}
    obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 18
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(active_op_VFX_spawn_anchor[1])
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(active_op_VFX_spawn_anchor[2])
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0.75
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = 0
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][1] = 1
    obj_VFX["animation"][3] = 2
    obj_VFX["animation"][5] = 3
    obj_VFX["animation"][8] = 4
    obj_VFX["animation"][11] = 5
    obj_VFX["animation"][14] = 6
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 18
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(active_op_VFX_spawn_anchor[1])
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",1}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",2}}}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_block_ver1"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",1}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",2}}}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_block_RC_yellow(obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local active_op_VFX_spawn_anchor =
        common_game_scene_get_VFX_spawn_anchor(obj_char["player_side"])["block_ver1_spawn_anchor_pos"][obj_char["sprite_sheet"]]
    obj_char["VFX_hit_front_table"] = {}
    obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 31
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(active_op_VFX_spawn_anchor[1])
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(active_op_VFX_spawn_anchor[2])
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0.75
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = 0
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][12] = 1
    obj_VFX["animation"][14] = 2
    obj_VFX["animation"][17] = 3
    obj_VFX["animation"][20] = 4
    obj_VFX["animation"][23] = 5
    obj_VFX["animation"][27] = 6
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 31
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(active_op_VFX_spawn_anchor[1])
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",1}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",2}}}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_block_ver1"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",1}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"v",active_op_VFX_spawn_anchor},{"n",2}}}}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_throw_tech(active_op_side_obj_char,passive_op_side_obj_char,x,y,opacity,sx,sy,r)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 20
    obj_VFX[1] = (active_op_side_obj_char["x"] + passive_op_side_obj_char["x"])/2 + active_op_side_obj_char[5]*(x)
    obj_VFX[2] = (active_op_side_obj_char["y"] + passive_op_side_obj_char["y"])/2 + active_op_side_obj_char[6]*(y)
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = active_op_side_obj_char[5]*sx
    obj_VFX[6] = active_op_side_obj_char[6]*sy
    obj_VFX[7] = r
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","f"},{"bin","+",{"idx",{"self"},{"s","f"}},{"n",1}}},{"if",{"bin",">=",{"idx",{"self"},{"s","f"}},{"n",2}},{{"set",{"self"},{"n",8},{"call",{"mem",{"g","math"},"min"},{{"bin","+",{"idx",{"self"},{"n",8}},{"n",1}},{"n",24}}}},{"set",{"self"},{"s","f"},{"n",0}}},nil},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"bin","/",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","x"}},{"idx",{"v",passive_op_side_obj_char},{"s","x"}}},{"n",2}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",x}}}},{"set",{"self"},{"n",2},{"bin","+",{"bin","/",{"bin","+",{"idx",{"v",active_op_side_obj_char},{"s","y"}},{"idx",{"v",passive_op_side_obj_char},{"s","y"}}},{"n",2}},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"v",y}}}},{"set",{"self"},{"n",3},{"idx",{"v",active_op_side_obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",5}},{"v",sx}}},{"set",{"self"},{"n",6},{"bin","*",{"idx",{"v",active_op_side_obj_char},{"n",6}},{"v",sy}}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_throw_tech"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(active_op_side_obj_char["VFX_hit_back_table"],obj_VFX)
end
-- smoke
function insert_VFX_game_scene_stage_smoke_dash_shot(obj_char,x,y,opacity,sx,sy,r)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["life"] = 30
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(x - math.random()*150)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(y)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char[5]*sx
    obj_VFX[6] = obj_char[6]*sy
    obj_VFX[7] = r
    obj_VFX[8] = math.random(5)
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["opacity_point_linear_animation"] = {}
    obj_VFX["opacity_point_linear_animation"][0] = {1*opacity,30}
    obj_VFX["opacity_point_linear_animation"][30] = {0,30}
    obj_VFX["opacity_point_linear_animation"]["prop"] = 4
    obj_VFX["opacity_point_linear_animation"]["length"] = 30
    obj_VFX["opacity_point_linear_animation"]["loop"] = false
    init_point_linear_anim_without(
        obj_VFX,obj_VFX["opacity_point_linear_animation"]
    )
    obj_VFX["f"] = -1
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","opacity_point_linear_animation"}}}},{"set",{"self"},{"s","f"},{"bin","+",{"idx",{"self"},{"s","f"}},{"n",1}}},{"if",{"bin",">=",{"idx",{"self"},{"s","f"}},{"n",3}},{{"set",{"self"},{"n",8},{"call",{"mem",{"g","math"},"min"},{{"bin","+",{"idx",{"self"},{"n",8}},{"n",1}},{"n",24}}}},{"if",{"bin","==",{"idx",{"self"},{"n",8}},{"n",6}},{{"set",{"self"},{"n",8},{"n",0}}},nil},{"set",{"self"},{"s","f"},{"n",0}}},nil},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_dash_shot"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_stage_smoke_horizontal_shot(
    obj_char,x,y,opacity,sx,sy,r
)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["life"] = 75
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(x)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(y)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char[5]*sx
    obj_VFX[6] = obj_char[6]*sy
    obj_VFX[7] = r
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","f"},{"bin","+",{"idx",{"self"},{"s","f"}},{"n",1}}},{"if",{"bin",">=",{"idx",{"self"},{"s","f"}},{"n",3}},{{"set",{"self"},{"n",8},{"call",{"mem",{"g","math"},"min"},{{"bin","+",{"idx",{"self"},{"n",8}},{"n",1}},{"n",24}}}},{"set",{"self"},{"s","f"},{"n",0}}},nil},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_horizontal_shot"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}}},obj_VFX)
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
function insert_VFX_game_scene_stage_smoke_land_blow(
    obj_char,x,y,opacity,sx,sy,r
)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["life"] = 63
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(x)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(y)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char[5]*sx
    obj_VFX[6] = obj_char[6]*sy
    obj_VFX[7] = r
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","f"},{"bin","+",{"idx",{"self"},{"s","f"}},{"n",1}}},{"if",{"bin",">=",{"idx",{"self"},{"s","f"}},{"n",3}},{{"set",{"self"},{"n",8},{"call",{"mem",{"g","math"},"min"},{{"bin","+",{"idx",{"self"},{"n",8}},{"n",1}},{"n",20}}}},{"set",{"self"},{"s","f"},{"n",0}}},nil},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_land_blow"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}}},obj_VFX)
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
function insert_VFX_game_scene_stage_smoke_vertical_shot(obj_char,x,y,opacity,sx,sy,r)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["life"] = 72
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(x)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(y)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char[5]*sx
    obj_VFX[6] = obj_char[6]*sy
    obj_VFX[7] = r
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","f"},{"bin","+",{"idx",{"self"},{"s","f"}},{"n",1}}},{"if",{"bin",">=",{"idx",{"self"},{"s","f"}},{"n",2}},{{"set",{"self"},{"n",8},{"call",{"mem",{"g","math"},"min"},{{"bin","+",{"idx",{"self"},{"n",8}},{"n",1}},{"n",17}}}},{"set",{"self"},{"s","f"},{"n",0}}},nil},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_vertical_shot"}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}}},obj_VFX)
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
-- shockwave
function insert_VFX_game_scene_stage_4dash_air_backdash_shockwave(obj_char,x,y,opacity,sx,sy,r)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["life"] = 26
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(x)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(y)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char[5]*sx
    obj_VFX[6] = obj_char[6]*sy
    obj_VFX[7] = r
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","f"},{"bin","+",{"idx",{"self"},{"s","f"}},{"n",1}}},{"if",{"bin",">=",{"idx",{"self"},{"s","f"}},{"n",2}},{{"set",{"self"},{"n",8},{"call",{"mem",{"g","math"},"min"},{{"bin","+",{"idx",{"self"},{"n",8}},{"n",1}},{"n",12}}}},{"set",{"self"},{"s","f"},{"n",0}}},nil},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}},{"if",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","burst_RC_blue"}},{{"set",{"self"},{"s","life"},{"n",0}}},nil}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_air_dash_shockwave"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}}},obj_VFX)
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
function insert_VFX_game_scene_stage_6dash_air_dash_shockwave(obj_char,x,y,opacity,sx,sy,r)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["life"] = 26
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(x)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(y)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char[5]*sx
    obj_VFX[6] = obj_char[6]*sy
    obj_VFX[7] = r
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","f"},{"bin","+",{"idx",{"self"},{"s","f"}},{"n",1}}},{"if",{"bin",">=",{"idx",{"self"},{"s","f"}},{"n",2}},{{"set",{"self"},{"n",8},{"call",{"mem",{"g","math"},"min"},{{"bin","+",{"idx",{"self"},{"n",8}},{"n",1}},{"n",12}}}},{"set",{"self"},{"s","f"},{"n",0}}},nil},{"set",{"self"},{"n",1},{"bin","-",{"idx",{"self"},{"n",1}},{"bin","*",{"n",0.2},{"idx",{"self"},{"n",5}}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}},{"if",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","burst_RC_blue"}},{{"set",{"self"},{"s","life"},{"n",0}}},nil}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_air_dash_shockwave"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}}},obj_VFX)
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
-- burst
function insert_VFX_game_scne_stage_dash_cancel_blow(obj_char,x,y,opacity,sx,sy,r)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["life"] = 36
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(x)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(y)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char[5]*sx
    obj_VFX[6] = obj_char[6]*sy
    obj_VFX[7] = r
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","f"},{"bin","+",{"idx",{"self"},{"s","f"}},{"n",1}}},{"if",{"bin",">=",{"idx",{"self"},{"s","f"}},{"n",2}},{{"set",{"self"},{"n",8},{"call",{"mem",{"g","math"},"min"},{{"bin","+",{"idx",{"self"},{"n",8}},{"n",1}},{"n",9}}}},{"set",{"self"},{"s","f"},{"n",0}}},nil},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"v",x}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"v",y}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"v",sx}}},{"set",{"self"},{"n",6},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"v",sy}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"g","image_sprite_sheet_VFX_game_scene_dcc_blow"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}}},obj_VFX)
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
-- GP
function insert_VFX_game_scene_char_armor(obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    obj_VFX["life"] = 42
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","life"},{"n",42}},{"if",{"bin","~=",{"idx",{"v",obj_char},{"s","state"}},{"s","hurtstop"}},{{"set",{"self"},{"s","life"},{"n",0}}},nil}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","active_op_opacity_cache",{"idx",{"v",obj_char},{"n",4}}},{"local","active_op_contrast_cache",{"idx",{"v",obj_char},{"s","contrast"}}},{"local","active_op_brightness_cache",{"idx",{"v",obj_char},{"s","brightness"}}},{"local","side_table",{"tbl",{{"kv",{"s","L"},{"g","draw_game_scene_char_LP"}},{"kv",{"s","R"},{"g","draw_game_scene_char_RP"}}}}},{"set",{"v",obj_char},{"n",4},{"n",0.2}},{"set",{"v",obj_char},{"s","contrast"},{"n",1}},{"set",{"v",obj_char},{"s","brightness"},{"n",1}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"idx",{"lv","side_table"},{"idx",{"v",obj_char},{"s","player_side"}}},{}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}},{"set",{"v",obj_char},{"n",4},{"lv","active_op_opacity_cache"}},{"set",{"v",obj_char},{"s","contrast"},{"lv","active_op_contrast_cache"}},{"set",{"v",obj_char},{"s","brightness"},{"lv","active_op_brightness_cache"}}},obj_VFX)
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
-- HUD
function insert_VFX_HUD_game_scene_counter_ver0_2(obj_char)
    local obj_VFX = {0,0,0,0,0.75,0.65,0,0}
    local side = obj_char["player_side"]
    local side_table = {
        ["L"] = 165,
        ["R"] = 1314
    }
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["image"] = image_VFX_game_scene_HUD_counter_ver0_2
    obj_VFX["life"] = 50
    obj_VFX[1] = side_table[side]
    obj_VFX[2] = 35
-- y_anim
    obj_VFX["y_anim"] = {}
    obj_VFX["y_anim"][0] = {0.00,1}
    obj_VFX["y_anim"][1] = {3.00,2}
    obj_VFX["y_anim"][2] = {-2.00,3}
    obj_VFX["y_anim"][3] = {1.00,5}
    obj_VFX["y_anim"][5] = {0.00,35}
    obj_VFX["y_anim"][35] = {0.00,40}
    obj_VFX["y_anim"][40] = {0.07,45}
    obj_VFX["y_anim"][45] = {0.45,47}
    obj_VFX["y_anim"][47] = {0.85,49}
    obj_VFX["y_anim"][49] = {1.87,50}
    obj_VFX["y_anim"][50] = {4.00,50}
    obj_VFX["y_anim"]["prop"] = 2
    obj_VFX["y_anim"]["length"] = 50
    obj_VFX["y_anim"]["loop"] = false
    obj_VFX["y_anim"]["fix_type"] = false
-- opacity_anim
    obj_VFX["opacity_anim"] = {}
    obj_VFX["opacity_anim"][0] = {0.00,1}
    obj_VFX["opacity_anim"][1] = {0.87,2}
    obj_VFX["opacity_anim"][2] = {1.00,5}
    obj_VFX["opacity_anim"][5] = {1.00,15}
    obj_VFX["opacity_anim"][15] = {0.99,25}
    obj_VFX["opacity_anim"][25] = {0.95,35}
    obj_VFX["opacity_anim"][35] = {0.84,40}
    obj_VFX["opacity_anim"][40] = {0.75,45}
    obj_VFX["opacity_anim"][45] = {0.57,47}
    obj_VFX["opacity_anim"][47] = {0.45,49}
    obj_VFX["opacity_anim"][49] = {0.25,50}
    obj_VFX["opacity_anim"][50] = {0.00,50}
    obj_VFX["opacity_anim"]["prop"] = 4
    obj_VFX["opacity_anim"]["length"] = 50
    obj_VFX["opacity_anim"]["loop"] = false
    obj_VFX["opacity_anim"]["fix_type"] = true
-- update
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","y_anim"}}}},{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","opacity_anim"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","draw_2d_image"},{{"self"},{"idx",{"self"},{"s","image"}}}}},obj_VFX)
    obj_char["VFX_HUD_table"] = {}
    table.insert(obj_char["VFX_HUD_table"],obj_VFX)
end
function insert_VFX_HUD_game_scene_counter_ver3(obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,0,1,1,0,0}
    obj_VFX["x"] = 800
    obj_VFX["y"] = 600
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"]["y"] = 0
    obj_VFX["LCD"]["y"] = 0
    obj_VFX["image"] = image_VFX_game_scene_HUD_counter_ver3
    obj_VFX["life"] = 40
    obj_VFX[1] = obj_VFX["x"] - obj_VFX[5]*(600)
    obj_VFX[2] = obj_VFX["y"] - obj_VFX[6]*(200)
-- sx_anim
    obj_VFX["sx_anim"] = {}
    obj_VFX["sx_anim"][0] = {1.000,1}
    obj_VFX["sx_anim"][1] = {1.134,2}
    obj_VFX["sx_anim"][2] = {1.176,3}
    obj_VFX["sx_anim"][3] = {1.199,4}
    obj_VFX["sx_anim"][4] = {1.213,5}
    obj_VFX["sx_anim"][5] = {1.220,7}
    obj_VFX["sx_anim"][7] = {1.228,9}
    obj_VFX["sx_anim"][9] = {1.234,10}
    obj_VFX["sx_anim"][10] = {1.236,12}
    obj_VFX["sx_anim"][12] = {1.240,14}
    obj_VFX["sx_anim"][14] = {1.245,16}
    obj_VFX["sx_anim"][16] = {1.246,18}
    obj_VFX["sx_anim"][18] = {1.247,20}
    obj_VFX["sx_anim"][20] = {1.248,25}
    obj_VFX["sx_anim"][25] = {1.249,30}
    obj_VFX["sx_anim"][30] = {1.250,32}
    obj_VFX["sx_anim"][32] = {1.251,33}
    obj_VFX["sx_anim"][33] = {1.252,34}
    obj_VFX["sx_anim"][34] = {1.253,35}
    obj_VFX["sx_anim"][35] = {1.256,36}
    obj_VFX["sx_anim"][36] = {1.258,37}
    obj_VFX["sx_anim"][37] = {1.263,38}
    obj_VFX["sx_anim"][38] = {1.270,39}
    obj_VFX["sx_anim"][39] = {1.281,40}
    obj_VFX["sx_anim"][40] = {1.300,40}
    obj_VFX["sx_anim"]["prop"] = 5
    obj_VFX["sx_anim"]["length"] = 40
    obj_VFX["sx_anim"]["loop"] = false
    obj_VFX["sx_anim"]["fix_type"] = true
-- y_anim
    obj_VFX["y_anim"] = {}
    obj_VFX["y_anim"][0] = {600.00,1}
    obj_VFX["y_anim"][1] = {584.41,2}
    obj_VFX["y_anim"][2] = {575.88,3}
    obj_VFX["y_anim"][3] = {571.29,4}
    obj_VFX["y_anim"][4] = {568.60,5}
    obj_VFX["y_anim"][5] = {567.10,7}
    obj_VFX["y_anim"][7] = {565.20,9}
    obj_VFX["y_anim"][9] = {563.69,11}
    obj_VFX["y_anim"][11] = {562.51,14}
    obj_VFX["y_anim"][14] = {561.24,16}
    obj_VFX["y_anim"][16] = {560.69,20}
    obj_VFX["y_anim"][20] = {560.00,30}
    obj_VFX["y_anim"][30] = {560.00,40}
    obj_VFX["y_anim"][40] = {560.00,40}
    obj_VFX["y_anim"]["prop"] = "y"
    obj_VFX["y_anim"]["length"] = 40
    obj_VFX["y_anim"]["loop"] = false
    obj_VFX["y_anim"]["fix_type"] = true
-- opacity_anim
    obj_VFX["opacity_anim"] = {}
    obj_VFX["opacity_anim"][0] = {0.00,1}
    obj_VFX["opacity_anim"][1] = {0.58,2}
    obj_VFX["opacity_anim"][2] = {0.70,3}
    obj_VFX["opacity_anim"][3] = {0.77,4}
    obj_VFX["opacity_anim"][4] = {0.82,5}
    obj_VFX["opacity_anim"][5] = {0.85,6}
    obj_VFX["opacity_anim"][6] = {0.88,7}
    obj_VFX["opacity_anim"][7] = {0.90,9}
    obj_VFX["opacity_anim"][9] = {0.93,11}
    obj_VFX["opacity_anim"][11] = {0.95,13}
    obj_VFX["opacity_anim"][13] = {0.97,15}
    obj_VFX["opacity_anim"][15] = {0.98,20}
    obj_VFX["opacity_anim"][20] = {0.99,30}
    obj_VFX["opacity_anim"][30] = {1.00,31}
    obj_VFX["opacity_anim"][31] = {1.00,32}
    obj_VFX["opacity_anim"][32] = {0.99,33}
    obj_VFX["opacity_anim"][33] = {0.96,34}
    obj_VFX["opacity_anim"][34] = {0.93,35}
    obj_VFX["opacity_anim"][35] = {0.89,36}
    obj_VFX["opacity_anim"][36] = {0.82,37}
    obj_VFX["opacity_anim"][37] = {0.73,38}
    obj_VFX["opacity_anim"][38] = {0.60,39}
    obj_VFX["opacity_anim"][39] = {0.38,40}
    obj_VFX["opacity_anim"][40] = {0.00,40}
    obj_VFX["opacity_anim"]["prop"] = 4
    obj_VFX["opacity_anim"]["length"] = 40
    obj_VFX["opacity_anim"]["loop"] = false
    obj_VFX["opacity_anim"]["fix_type"] = true
-- update
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","sx_anim"}}}},{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","y_anim"}}}},{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","opacity_anim"}}}},{"set",{"self"},{"n",1},{"bin","-",{"idx",{"self"},{"s","x"}},{"bin","*",{"idx",{"self"},{"n",5}},{"n",600}}}},{"set",{"self"},{"n",2},{"bin","-",{"idx",{"self"},{"s","y"}},{"bin","*",{"idx",{"self"},{"n",6}},{"n",200}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"g","draw_2d_image"},{{"self"},{"idx",{"self"},{"s","image"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_HUD_table"],obj_VFX)
-- black_overlay
    local obj_VFX = {0,0,0,0.5,0,0,0,0}
    local width = love.graphics.getWidth()
    local height = love.graphics.getHeight()
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["life"] = 60
    obj_VFX["opacity_anim"] = {}
    obj_VFX["opacity_anim"][0] = {0.5,60}
    obj_VFX["opacity_anim"][60] = {0,60}
    obj_VFX["opacity_anim"]["prop"] = 4
    obj_VFX["opacity_anim"]["length"] = 60
    obj_VFX["opacity_anim"]["loop"] = false
    obj_VFX["opacity_anim"]["fix_type"] = true
    init_point_linear_anim_without(
        obj_VFX,obj_VFX["opacity_anim"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","opacity_anim"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",0},{"n",0},{"n",0},{"idx",{"self"},{"n",4}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"rectangle"},{{"s","fill"},{"n",0},{"n",0},{"v",width},{"v",height}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_VFX)
    table.insert(obj_char["VFX_black_overlay_table"],obj_VFX)
end
function insert_VFX_HUD_game_scene_punish(obj_char)
    local obj_VFX = {0,0,0,0,0.75,0.65,0,0}
    local side = obj_char["player_side"]
    local side_table = {
        ["L"] = 165,
        ["R"] = 1314
    }
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["image"] = image_VFX_game_scene_HUD_punish
    obj_VFX["life"] = 50
    obj_VFX[1] = side_table[side]
    obj_VFX[2] = 35
-- y_anim
    obj_VFX["y_anim"] = {}
    obj_VFX["y_anim"][0] = {0.00,1}
    obj_VFX["y_anim"][1] = {3.00,2}
    obj_VFX["y_anim"][2] = {-2.00,3}
    obj_VFX["y_anim"][3] = {1.00,5}
    obj_VFX["y_anim"][5] = {0.00,35}
    obj_VFX["y_anim"][35] = {0.00,40}
    obj_VFX["y_anim"][40] = {0.07,45}
    obj_VFX["y_anim"][45] = {0.45,47}
    obj_VFX["y_anim"][47] = {0.85,49}
    obj_VFX["y_anim"][49] = {1.87,50}
    obj_VFX["y_anim"][50] = {4.00,50}
    obj_VFX["y_anim"]["prop"] = 2
    obj_VFX["y_anim"]["length"] = 50
    obj_VFX["y_anim"]["loop"] = false
    obj_VFX["y_anim"]["fix_type"] = false
-- opacity_anim
    obj_VFX["opacity_anim"] = {}
    obj_VFX["opacity_anim"][0] = {0.00,1}
    obj_VFX["opacity_anim"][1] = {0.87,2}
    obj_VFX["opacity_anim"][2] = {1.00,5}
    obj_VFX["opacity_anim"][5] = {1.00,15}
    obj_VFX["opacity_anim"][15] = {0.99,25}
    obj_VFX["opacity_anim"][25] = {0.95,35}
    obj_VFX["opacity_anim"][35] = {0.84,40}
    obj_VFX["opacity_anim"][40] = {0.75,45}
    obj_VFX["opacity_anim"][45] = {0.57,47}
    obj_VFX["opacity_anim"][47] = {0.45,49}
    obj_VFX["opacity_anim"][49] = {0.25,50}
    obj_VFX["opacity_anim"][50] = {0.00,50}
    obj_VFX["opacity_anim"]["prop"] = 4
    obj_VFX["opacity_anim"]["length"] = 50
    obj_VFX["opacity_anim"]["loop"] = false
    obj_VFX["opacity_anim"]["fix_type"] = true
-- update
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","y_anim"}}}},{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","opacity_anim"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","draw_2d_image"},{{"self"},{"idx",{"self"},{"s","image"}}}}},obj_VFX)
    obj_char["VFX_HUD_table"] = {}
    table.insert(obj_char["VFX_HUD_table"],obj_VFX)
end
-- overdrive 亮度: 不绘制, 只跟着角色更新 brightness
-- 由动画帧里 overdrive_gauge[3] = "on" 时插入; ease_out 走完自己 life=0 删除
function insert_VFX_game_scene_char_overdrive_brightness(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    obj_VFX["life"] = 100000
    obj_VFX["state"] = "default"
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({},obj_VFX)
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","overdrive_on",{"bin","==",{"idx",{"idx",{"v",obj_char},{"s","overdrive_gauge"}},{"n",3}},{"s","on"}}},{"local","ease_in",{"g","anim_char_point_linear_game_scene_overdrive_brightness_ease_in"}},{"local","ease_out",{"g","anim_char_point_linear_game_scene_overdrive_brightness_ease_out"}},{"local","state",{"idx",{"self"},{"s","state"}}},{"if",{"bin","==",{"lv","state"},{"s","default"}},{{"set",{"v",obj_char},{"s","brightness"},{"idx",{"v",obj_char},{"s","brightness_const"}}},{"if",{"lv","overdrive_on"},{{"set",{"self"},{"s","state"},{"s","ease_in"}},{"call",{"g","init_point_linear_anim_with"},{{"v",obj_char},{"lv","ease_in"}}}},nil}},{"if",{"bin","==",{"lv","state"},{"s","ease_in"}},{{"call",{"g","point_linear_animator"},{{"v",obj_char},{"lv","ease_in"}}},{"if",{"call",{"g","get_point_linear_anim_end_state"},{{"v",obj_char},{"lv","ease_in"}}},{{"set",{"self"},{"s","state"},{"s","active"}},{"set",{"v",obj_char},{"s","brightness"},{"idx",{"v",obj_char},{"s","brightness_overdrive_const"}}}},{"if",{"un","not",{"lv","overdrive_on"}},{{"set",{"self"},{"s","state"},{"s","ease_out"}},{"call",{"g","init_point_linear_anim_with"},{{"v",obj_char},{"lv","ease_out"}}}},nil}}},{"if",{"bin","==",{"lv","state"},{"s","active"}},{{"set",{"v",obj_char},{"s","brightness"},{"idx",{"v",obj_char},{"s","brightness_overdrive_const"}}},{"if",{"un","not",{"lv","overdrive_on"}},{{"set",{"self"},{"s","state"},{"s","ease_out"}},{"call",{"g","init_point_linear_anim_with"},{{"v",obj_char},{"lv","ease_out"}}}},nil}},{"if",{"bin","==",{"lv","state"},{"s","ease_out"}},{{"call",{"g","point_linear_animator"},{{"v",obj_char},{"lv","ease_out"}}},{"if",{"call",{"g","get_point_linear_anim_end_state"},{{"v",obj_char},{"lv","ease_out"}}},{{"set",{"v",obj_char},{"s","brightness"},{"idx",{"v",obj_char},{"s","brightness_const"}}},{"set",{"self"},{"s","life"},{"n",0}}},{"if",{"lv","overdrive_on"},{{"set",{"self"},{"s","state"},{"s","ease_in"}},{"call",{"g","init_point_linear_anim_with"},{{"v",obj_char},{"lv","ease_in"}}}},nil}}},nil}}}}},obj_VFX)
    table.insert(obj_char["VFX_status_back_table"],obj_VFX)
end