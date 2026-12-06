-- [[自动生成, 请勿手改]]
-- 人类可读源: scenes/game_scene/_source/characters/TRM/_VFX.lua
-- 源指纹: 1a0da777bf00
-- 重新生成: node tools/simulation/build_game_scene_ops.js
function insert_VFX_game_scene_char_TRM_2P_move(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local side = obj_char["player_side"]
    local image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(side)
    local image_sprite_sheet = image_sprite_sheet_table["2P_move_VFX"]
    obj_VFX["life"] = 8
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(35)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(-230)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][3] = 1
    obj_VFX["animation"][6] = 2
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 8
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","2P"}},{{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},{"if",{"lg","or",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","hitstop"}},{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","wallbreak_hit"}}},{},{{"set",{"self"},{"s","life"},{"n",0}}}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"n",35}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"un","-",{"n",230}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_6P_move(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local side = obj_char["player_side"]
    local image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(side)
    local image_sprite_sheet = image_sprite_sheet_table["6P_move_VFX"]
    obj_VFX["life"] = 15
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(-294)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(-543)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][2] = 1
    obj_VFX["animation"][4] = 2
    obj_VFX["animation"][6] = 3
    obj_VFX["animation"][10] = 4
    obj_VFX["animation"][13] = 5
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 15
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","6P"}},{{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},{"if",{"lg","or",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","hitstop"}},{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","wallbreak_hit"}}},{},{{"set",{"self"},{"s","life"},{"n",0}}}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"un","-",{"n",294}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"un","-",{"n",543}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_5P_move(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local side = obj_char["player_side"]
    local image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(side)
    local image_sprite_sheet = image_sprite_sheet_table["5P_move_VFX"]
    obj_VFX["life"] = 8
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(56)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(-468)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][2] = 1
    obj_VFX["animation"][4] = 2
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 8
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","5P"}},{{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},{"if",{"lg","or",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","hitstop"}},{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","wallbreak_hit"}}},{},{{"set",{"self"},{"s","life"},{"n",0}}}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"n",56}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"un","-",{"n",468}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_2S_move(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local side = obj_char["player_side"]
    local image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(side)
    local image_sprite_sheet = image_sprite_sheet_table["2S_move_VFX"]
    obj_VFX["life"] = 6
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(115)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(-247)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][2] = 1
    obj_VFX["animation"][4] = 2
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 6
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","2S"}},{{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},{"if",{"lg","or",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","hitstop"}},{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","wallbreak_hit"}}},{},{{"set",{"self"},{"s","life"},{"n",0}}}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"n",115}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"un","-",{"n",247}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_6S_move(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local side = obj_char["player_side"]
    local image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(side)
    local image_sprite_sheet = image_sprite_sheet_table["6S_move_VFX"]
    obj_VFX["life"] = 36
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(-430)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(-510)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][2] = 1
    obj_VFX["animation"][5] = 2
    obj_VFX["animation"][11] = 3
    obj_VFX["animation"][15] = 4
    obj_VFX["animation"][19] = 5
    obj_VFX["animation"][24] = 6
    obj_VFX["animation"][29] = 7
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 36
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","6S"}},{{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},{"if",{"lg","or",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","hitstop"}},{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","wallbreak_hit"}}},{},{{"set",{"self"},{"s","life"},{"n",0}}}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"un","-",{"n",430}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"un","-",{"n",510}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_cS_move(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local side = obj_char["player_side"]
    local image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(side)
    local image_sprite_sheet = image_sprite_sheet_table["cS_move_VFX"]
    obj_VFX["life"] = 19
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(140)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(-440)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0.25
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][6] = 1
    obj_VFX["animation"][9] = 2
    obj_VFX["animation"][12] = 3
    obj_VFX["animation"][15] = 4
    obj_VFX["animation"][18] = 5
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 19
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","cS"}},{{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},{"if",{"lg","or",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","hitstop"}},{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","wallbreak_hit"}}},{},{{"set",{"self"},{"s","life"},{"n",0}}}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"n",140}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"un","-",{"n",440}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_5H_at_the_ready_projectile_hit_blast(
    hit_side_obj_char,hurt_side_obj_char
)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local hit_side = hit_side_obj_char["player_side"]
    local hit_side_image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(hit_side)
    local hit_side_image_sprite_sheet = hit_side_image_sprite_sheet_table["5H_hit_blast_move_VFX"]
    obj_VFX["life"] = 16
    obj_VFX[1] = hit_side_obj_char["shot_sys_reticle"][1] - 230 + 160
    obj_VFX[2] = hit_side_obj_char["shot_sys_reticle"][2] - 255 + 160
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
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][3] = 1
    obj_VFX["animation"][7] = 2
    obj_VFX["animation"][10] = 3
    obj_VFX["animation"][13] = 4
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 16
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    if hit_side_obj_char["x"] > hurt_side_obj_char["x"] then
        obj_VFX[1] = hit_side_obj_char["shot_sys_reticle"][1] + 230 + 160
        obj_VFX[5] = -1
    elseif hit_side_obj_char["x"] == hurt_side_obj_char["x"] then
        if math.random(0,1) == 0 then
            obj_VFX[1] = hit_side_obj_char["shot_sys_reticle"][1] + 230 + 160
            obj_VFX[5] = -1
        end
    end
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin",">",{"idx",{"v",hit_side_obj_char},{"s","x"}},{"idx",{"v",hurt_side_obj_char},{"s","x"}}},{{"set",{"self"},{"n",1},{"bin","+",{"bin","+",{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",1}},{"n",230}},{"n",160}}},{"set",{"self"},{"n",5},{"un","-",{"n",1}}}},{"if",{"bin","==",{"idx",{"v",hit_side_obj_char},{"s","x"}},{"idx",{"v",hurt_side_obj_char},{"s","x"}}},{{"if",{"bin","==",{"call",{"mem",{"g","math"},"random"},{{"n",0},{"n",1}}},{"n",0}},{{"set",{"self"},{"n",1},{"bin","+",{"bin","+",{"idx",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_reticle"}},{"n",1}},{"n",230}},{"n",160}}},{"set",{"self"},{"n",5},{"un","-",{"n",1}}}},nil}},nil}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"v",hit_side_image_sprite_sheet}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"bin","/",{"n",35},{"n",255}},{"bin","/",{"n",35},{"n",255}},{"bin","/",{"n",35},{"n",255}},{"bin","/",{"n",175},{"n",255}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_VFX)
    table.insert(hit_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_5Launcher_move_slash(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local side = obj_char["player_side"]
    local image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(side)
    local image_sprite_sheet = image_sprite_sheet_table["5Launcher_move_VFX"]
    obj_VFX["life"] = 3
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(-285)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(-535)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][1] = 1
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 3
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","5Launcher"}},{{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},{"if",{"lg","or",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","hitstop"}},{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","wallbreak_hit"}}},{},{{"set",{"self"},{"s","life"},{"n",0}}}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"un","-",{"n",285}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"un","-",{"n",535}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_5Launcher_move_glow(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local side = obj_char["player_side"]
    local image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(side)
    local image_sprite_sheet = image_sprite_sheet_table["5Launcher_glow_move_VFX"]
    obj_VFX["life"] = 18
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(-380)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(-636)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0.65
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    for i = 0,17 do
        obj_VFX["animation"][i] = i
    end
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 18
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","5Launcher"}},{{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},{"if",{"lg","or",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","hitstop"}},{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","wallbreak_hit"}}},{},{{"set",{"self"},{"s","life"},{"n",0}}}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"un","-",{"n",380}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"un","-",{"n",636}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_j5S_move(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local side = obj_char["player_side"]
    local image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(side)
    local image_sprite_sheet = image_sprite_sheet_table["j5S_move_VFX"]
    obj_VFX["life"] = 9
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(-160)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(-370)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][3] = 1
    obj_VFX["animation"][5] = 2
    obj_VFX["animation"][7] = 3
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 9
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"lg","or",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","hitstop"}},{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","wallbreak_hit"}}},{},{{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"lg","and",{"bin","<",{"idx",{"idx",{"self"},{"s","FCT"}},{"n",8}},{"n",7}},{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","j5S"}}},{{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"un","-",{"n",120}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"un","-",{"n",370}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",4},{"n",1}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}}},{"if",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","j5S"}},{{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"un","-",{"n",120}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"un","-",{"n",370}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",4},{"n",0.75}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}}},nil}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_6SP_P_curse_ball_spawner(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local side = obj_char["player_side"]
    local image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(side)
    local image_sprite_sheet = image_sprite_sheet_table["6SP_P_curse_ball_spawner_move_VFX"]
    obj_VFX["life"] = 9
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(180)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(110)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["x_offset"] = -95
    obj_VFX["y_offset"] = -395
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    -- x_point_linear_animation
    obj_VFX["x_point_linear_animation"] = {}
    obj_VFX["x_point_linear_animation"][0] = {-95,1}
    obj_VFX["x_point_linear_animation"][1] = {-98.6,2}
    obj_VFX["x_point_linear_animation"][2] = {-100.7,4}
    obj_VFX["x_point_linear_animation"][4] = {-102.9,6}
    obj_VFX["x_point_linear_animation"][6] = {-104.1,8}
    obj_VFX["x_point_linear_animation"][8] = {-104.7,9}
    obj_VFX["x_point_linear_animation"][9] = {-105,9}
    obj_VFX["x_point_linear_animation"]["prop"] = "x_offset"
    obj_VFX["x_point_linear_animation"]["length"] = 9
    obj_VFX["x_point_linear_animation"]["loop"] = false
    init_point_linear_anim_without(
        obj_VFX,obj_VFX["x_point_linear_animation"]
    )
    -- y_point_linear_animation
    obj_VFX["y_point_linear_animation"] = {}
    obj_VFX["y_point_linear_animation"][0] = {-395,1}
    obj_VFX["y_point_linear_animation"][1] = {-393.2,2}
    obj_VFX["y_point_linear_animation"][2] = {-392.2,4}
    obj_VFX["y_point_linear_animation"][4] = {-391.0,6}
    obj_VFX["y_point_linear_animation"][6] = {-390.5,8}
    obj_VFX["y_point_linear_animation"][8] = {-390.1,9}
    obj_VFX["y_point_linear_animation"][9] = {-390,9}
    obj_VFX["y_point_linear_animation"]["prop"] = "y_offset"
    obj_VFX["y_point_linear_animation"]["length"] = 9
    obj_VFX["y_point_linear_animation"]["loop"] = false
    init_point_linear_anim_without(
        obj_VFX,obj_VFX["y_point_linear_animation"]
    )
    -- opacity_point_linear_animation
    obj_VFX["opacity_point_linear_animation"] = {}
    obj_VFX["opacity_point_linear_animation"][0] = {0,1}
    obj_VFX["opacity_point_linear_animation"][1] = {0.44,2}
    obj_VFX["opacity_point_linear_animation"][2] = {0.57,3}
    obj_VFX["opacity_point_linear_animation"][3] = {0.60,4}
    obj_VFX["opacity_point_linear_animation"][4] = {0.57,5}
    obj_VFX["opacity_point_linear_animation"][5] = {0.51,8}
    obj_VFX["opacity_point_linear_animation"][8] = {0.12,9}
    obj_VFX["opacity_point_linear_animation"][9] = {0.,9}
    obj_VFX["opacity_point_linear_animation"]["prop"] = 4
    obj_VFX["opacity_point_linear_animation"]["length"] = 9
    obj_VFX["opacity_point_linear_animation"]["loop"] = false
    init_point_linear_anim_without(
        obj_VFX,obj_VFX["opacity_point_linear_animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"lg","or",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","hitstop"}},{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","wallbreak_hit"}}},{},{{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","x_point_linear_animation"}}}},{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","y_point_linear_animation"}}}},{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","opacity_point_linear_animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"idx",{"self"},{"s","x_offset"}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"self"},{"s","y_offset"}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_6SP_P_spawn_halo(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local side = obj_char["player_side"]
    local image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(side)
    local image_sprite_sheet = image_sprite_sheet_table["6SP_P_curse_ball_spawn_halo_move_VFX"]
    obj_VFX["life"] = 5
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(-72.5)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(-352.5)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["x_offset"] = -72.5
    obj_VFX["y_offset"] = -352.5
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    -- x_point_linear_animation
    obj_VFX["x_point_linear_animation"] = {}
    obj_VFX["x_point_linear_animation"][0] = {-72.5,2}
    obj_VFX["x_point_linear_animation"][2] = {-72.5,5}
    obj_VFX["x_point_linear_animation"][5] = {-52.5,5}
    obj_VFX["x_point_linear_animation"]["prop"] = "x_offset"
    obj_VFX["x_point_linear_animation"]["length"] = 5
    obj_VFX["x_point_linear_animation"]["loop"] = false
    init_point_linear_anim_without(
        obj_VFX,obj_VFX["x_point_linear_animation"]
    )
    -- y_point_linear_animation
    obj_VFX["y_point_linear_animation"] = {}
    obj_VFX["y_point_linear_animation"][0] = {-352.5,2}
    obj_VFX["y_point_linear_animation"][2] = {-352.5,5}
    obj_VFX["y_point_linear_animation"][5] = {-355,5}
    obj_VFX["y_point_linear_animation"]["prop"] = "y_offset"
    obj_VFX["y_point_linear_animation"]["length"] = 5
    obj_VFX["y_point_linear_animation"]["loop"] = false
    init_point_linear_anim_without(
        obj_VFX,obj_VFX["y_point_linear_animation"]
    )
    -- frame_animation
    obj_VFX["frame_animation"] = {}
    obj_VFX["frame_animation"][0] = 0
    obj_VFX["frame_animation"][1] = 1
    obj_VFX["frame_animation"][2] = 2
    obj_VFX["frame_animation"][3] = 3
    obj_VFX["frame_animation"][4] = 4
    obj_VFX["frame_animation"]["prop"] = 8
    obj_VFX["frame_animation"]["length"] = 4
    obj_VFX["frame_animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["frame_animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"lg","or",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","hitstop"}},{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","wallbreak_hit"}}},{},{{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","x_point_linear_animation"}}}},{"call",{"g","point_linear_animator"},{{"self"},{"idx",{"self"},{"s","y_point_linear_animation"}}}},{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","frame_animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"idx",{"self"},{"s","x_offset"}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"self"},{"s","y_offset"}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_6SP_P_arua(hit_side_obj_char,hurt_side_obj_char)
    -- 6SP_P 诅咒光环(shaders/characters/TRM/6SP_P_arua.glsl)
    -- 粒子的发射 / 回收 / 绘制见 _character_function.lua 的 character_function_game_scene_TRM_6SP_P_arua_*
    -- 参数在 left.lua / right.lua 的 load_game_scene_config_char_LP / RP 里,贴图在 load_game_scene_texture_LP / RP 里
    local obj_VFX = {0,0,0,0.75,0,0,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local hit_side = hit_side_obj_char["player_side"]
    local hit_side_shot_sys_curse_ban_state = hit_side_obj_char["shot_sys_curse_ban_state"]
    -- 画面由 shaders/characters/TRM/6SP_P_arua.glsl 程序化生成
    local hit_side_shader = common_game_scene_get_shader(hit_side)["6SP_P_arua"]
    local hit_side_config = common_game_scene_get_config(hit_side)
    local hit_side_image_table = common_game_scene_get_texture_table(hit_side)
    local hit_side_move_SFX_table = common_game_scene_get_SFX_move(hit_side)
    if hurt_side_obj_char["height"] == "air" then
        obj_VFX["y_offset"] = 550
    elseif hurt_side_obj_char["height"] == "wallstick" then
        obj_VFX["y_offset"] = 550
    else
        obj_VFX["y_offset"] = 400
    end
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["life"] = 42
    obj_VFX[1] = hurt_side_obj_char["x"] - 400
    obj_VFX[2] = math.min(hurt_side_obj_char["y"] - hurt_side_obj_char[6]*obj_VFX["y_offset"],-677.5)
    obj_VFX[3] = hurt_side_obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = 1
    obj_VFX[6] = 1
    obj_VFX[7] = 0
    obj_VFX[8] = 0
    obj_VFX["state"] = "loop"
    obj_VFX["status_name"] = "TRM_6SP_P_arua"
    -- 参数和随机数发生器都用释放方(hit side)的 config
    obj_VFX["config"] = hit_side_config["6SP_P_arua"]
    obj_VFX["6SP_P_arua_RNG"] = hit_side_config["6SP_P_arua_RNG"]
    -- 贴图用释放方的 image_table_VFX(canvas 加载时已经建好,同一侧共用),释放时不新建
    obj_VFX["6SP_P_arua_quad_image"] = hit_side_image_table["6SP_P_arua_quad_image"]
    obj_VFX["particle_image_data"] = hit_side_image_table["6SP_P_arua_particle_image_data"]
    obj_VFX["particle_image"] = hit_side_image_table["6SP_P_arua_particle_image"]
    -- draw 里复用的表(投影用的点、send 用的 vec2),不每帧新建
    obj_VFX["corner_point"] = {0,0,0}
    obj_VFX["area_origin"] = {0,0}
    obj_VFX["area_size"] = {0,0}
    -- config 里的 shader 参数在释放时送一次(shader 会一直保留 uniform 的值,不用每帧送)
    -- shader 子表里的每一项都必须是 shader 里用到的 uniform
    for name,value in pairs(obj_VFX["config"]["shader"]) do
        hit_side_shader:send(name,value)
    end
    -- shader 用的连续时间(单位:序列帧,1 序列帧 = 2 tick),只增不跳
    obj_VFX["shader_time"] = 0
    obj_VFX["emitting"] = true
    -- 每次释放随机一个噪波偏移,图案不重复
    obj_VFX["noise_offset"] = {obj_VFX["6SP_P_arua_RNG"]:random()*100,obj_VFX["6SP_P_arua_RNG"]:random()*100}
    -- 粒子出生范围的中心 = 原来那一帧 800x800 的中心
    character_function_game_scene_TRM_6SP_P_arua_reset_particles(obj_VFX,obj_VFX[1] + 400,obj_VFX[2] + 400)
    -- 每 tick:时间前进半个序列帧,跟着受击方位置发射 / 回收粒子
    local function update_particles()
        obj_VFX["shader_time"] = obj_VFX["shader_time"] + 0.5
        obj_VFX["draw_sync"]()
        character_function_game_scene_TRM_6SP_P_arua_update_particles(obj_VFX,obj_VFX[1] + 400,obj_VFX[2] + 400,0.5)
    end
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","switch",{"tbl",{{"kv",{"s","loop"},{"fn",{{"call",{"v",update_particles},{}},{"if",{"lg","or",{"idx",{"v",hit_side_shot_sys_curse_ban_state},{"idx",{"v",hit_side_obj_char},{"s","state"}}},{"un","not",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_curse"}}}},{{"set",{"self"},{"s","state"},{"s","end"}},{"set",{"self"},{"s","emitting"},{"b",false}},{"call",{"g","play_obj_audio"},{{"idx",{"v",hit_side_move_SFX_table},{"s","6SP_P_curse_end"}}}}},nil},{"if",{"bin","==",{"idx",{"v",hurt_side_obj_char},{"s","state"}},{"s","wallbreak_hurt"}},{{"set",{"self"},{"n",4},{"n",0}},{"set",{"self"},{"s","state"},{"s","wallbreak"}}},nil}}}},{"kv",{"s","end"},{"fn",{{"call",{"v",update_particles},{}},{"if",{"lg","or",{"bin","==",{"un","#",{"idx",{"self"},{"s","particles"}}},{"n",0}},{"bin","==",{"idx",{"v",hurt_side_obj_char},{"s","state"}},{"s","wallbreak_hurt"}}},{{"set",{"self"},{"s","life"},{"n",0}}},nil}}}},{"kv",{"s","wallbreak"},{"fn",{{"if",{"lg","and",{"bin","~=",{"idx",{"v",hurt_side_obj_char},{"s","state"}},{"s","wallbreak_hit"}},{"bin","~=",{"idx",{"v",hurt_side_obj_char},{"s","state"}},{"s","wallbreak_hurt"}}},{{"set",{"self"},{"n",4},{"n",1}},{"set",{"self"},{"s","state"},{"s","ease_in_after_wallbreak"}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"call",{"g","character_function_game_scene_TRM_6SP_P_arua_reset_particles"},{{"self"},{"bin","+",{"idx",{"self"},{"n",1}},{"n",400}},{"bin","+",{"idx",{"self"},{"n",2}},{"n",400}}}}},nil}}}},{"kv",{"s","ease_in_after_wallbreak"},{"fn",{{"call",{"v",update_particles},{}},{"set",{"self"},{"s","state"},{"s","loop"}},{"if",{"lg","or",{"idx",{"v",hit_side_shot_sys_curse_ban_state},{"idx",{"v",hit_side_obj_char},{"s","state"}}},{"un","not",{"idx",{"v",hit_side_obj_char},{"s","shot_sys_curse"}}}},{{"set",{"self"},{"s","state"},{"s","end"}},{"set",{"self"},{"s","emitting"},{"b",false}}},nil},{"if",{"bin","==",{"idx",{"v",hurt_side_obj_char},{"s","state"}},{"s","wallbreak_hurt"}},{{"set",{"self"},{"n",4},{"n",0}},{"set",{"self"},{"s","state"},{"s","wallbreak"}}},nil}}}}}}},{"local","this_function",{"idx",{"lv","switch"},{"idx",{"self"},{"s","state"}}}},{"if",{"lv","this_function"},{{"call",{"lv","this_function"},{}}},nil}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",hurt_side_obj_char},{"s","height"}},{"s","air"}},{{"set",{"self"},{"s","y_offset"},{"n",550}}},{"if",{"bin","==",{"idx",{"v",hurt_side_obj_char},{"s","height"}},{"s","wallstick"}},{{"set",{"self"},{"s","y_offset"},{"n",550}}},{{"set",{"self"},{"s","y_offset"},{"n",400}}}}},{"set",{"self"},{"n",1},{"bin","-",{"idx",{"v",hurt_side_obj_char},{"s","x"}},{"n",400}}},{"set",{"self"},{"n",2},{"call",{"mem",{"g","math"},"min"},{{"bin","-",{"idx",{"v",hurt_side_obj_char},{"s","y"}},{"bin","*",{"idx",{"v",hurt_side_obj_char},{"n",6}},{"idx",{"self"},{"s","y_offset"}}}},{"un","-",{"n",677.5}}}}},{"set",{"self"},{"n",3},{"idx",{"v",hurt_side_obj_char},{"n",3}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"if",{"bin","==",{"idx",{"self"},{"n",4}},{"n",0}},{{"ret"}},nil},{"call",{"g","character_function_game_scene_TRM_6SP_P_arua_draw"},{{"v",obj_camera},{"self"},{"v",hit_side_shader}}}},obj_VFX)
    table.insert(hurt_side_obj_char["VFX_status_back_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_4SP_S_H_at_the_steady_projectile_hit_blast(
    hit_side_obj_char,hurt_side_obj_char
)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local hit_side = hit_side_obj_char["player_side"]
    local hit_side_image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(hit_side)
    local hit_side_image_sprite_sheet = hit_side_image_sprite_sheet_table["4SP_S_H_hit_blast_move_VFX"]
    -- 旋转角取 oroboros 指向 reticle 的方向
    local oroboros_pos = {
        hit_side_obj_char["shot_sys_oroboros_ease_current"][1],
        hit_side_obj_char["shot_sys_oroboros_ease_current"][2]
    }
    local reticle_pos = {
        hit_side_obj_char["shot_sys_reticle_stage_pos_current"][1] + 160,
        hit_side_obj_char["shot_sys_reticle_stage_pos_current"][2] + 160
    }
    -- 旋转锚点为命中点(reticle 中心), -260/-300 为未旋转时贴图左上角相对锚点的偏移
    local center_dx = -260
    local center_dy = -300
    local center_r = character_function_game_scene_TRM_shot_sys_at_the_ready_aim_r_calculation(
        hit_side_obj_char,oroboros_pos,reticle_pos
    )
    local rot_dx = center_dx*math.cos(center_r) - center_dy*math.sin(center_r)
    local rot_dy = center_dx*math.sin(center_r) + center_dy*math.cos(center_r)
    -- 反向情况(命中方在受击方右侧)贴图水平翻转, 偏移量的 x 分量同步取反
    local rot_dx_reverse = -center_dx*math.cos(center_r) - center_dy*math.sin(center_r)
    local rot_dy_reverse = -center_dx*math.sin(center_r) + center_dy*math.cos(center_r)
    obj_VFX["life"] = 17
    obj_VFX[1] = reticle_pos[1] + rot_dx
    obj_VFX[2] = reticle_pos[2] + rot_dy
    obj_VFX[3] = 0
    obj_VFX[4] = 1
    obj_VFX[5] = 1
    obj_VFX[6] = 1
    obj_VFX[7] = center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][5] = 1
    obj_VFX["animation"][8] = 2
    obj_VFX["animation"][11] = 3
    obj_VFX["animation"][13] = 4
    obj_VFX["animation"][15] = 5
    obj_VFX["animation"][16] = 6
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 17
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin",">",{"idx",{"v",hit_side_obj_char},{"s","x"}},{"idx",{"v",hurt_side_obj_char},{"s","x"}}},{{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",reticle_pos},{"n",1}},{"v",rot_dx_reverse}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",reticle_pos},{"n",2}},{"v",rot_dy_reverse}}},{"set",{"self"},{"n",5},{"un","-",{"n",1}}}},{"if",{"bin","==",{"idx",{"v",hit_side_obj_char},{"s","x"}},{"idx",{"v",hurt_side_obj_char},{"s","x"}}},{{"if",{"bin","==",{"call",{"mem",{"g","math"},"random"},{{"n",0},{"n",1}}},{"n",0}},{{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",reticle_pos},{"n",1}},{"v",rot_dx_reverse}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",reticle_pos},{"n",2}},{"v",rot_dy_reverse}}},{"set",{"self"},{"n",5},{"un","-",{"n",1}}}},nil}},nil}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","image_sprite_sheet",{"v",hit_side_image_sprite_sheet}},{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"lv","image_sprite_sheet"},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"bin","/",{"n",35},{"n",255}},{"bin","/",{"n",35},{"n",255}},{"bin","/",{"n",35},{"n",255}},{"bin","/",{"n",225},{"n",255}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"lv","image_sprite_sheet"},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_VFX)
    table.insert(hit_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_6SP_S_move(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local side = obj_char["player_side"]
    local image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(side)
    local image_sprite_sheet = image_sprite_sheet_table["6SP_S_move_VFX"]
    obj_VFX["life"] = 21
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(-63)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*(-727)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = obj_char[7]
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
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"if",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","6SP_S"}},{{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},{"if",{"lg","or",{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","hitstop"}},{"bin","==",{"idx",{"v",obj_char},{"s","state"}},{"s","wallbreak_hit"}}},{},{{"set",{"self"},{"s","life"},{"n",0}}}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"un","-",{"n",63}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"un","-",{"n",727}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","add"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_5UA_100_heat_follow_arua(obj_char)
    -- 5UA_100_heat_follow 光环(shaders/characters/TRM/5UA_100_heat_follow_arua.glsl)
    -- 以角色身上一点为圆心、圆形为基底向外扩散的分形噪波,画面全部由 shader 逐像素生成,不用序列帧
    -- 参考:asset/game_scene/characters/TRM/texture/_IMG/move_VFX/5UA_100_heat_follow_ease_arua
    -- 参数在 left.lua / right.lua 的 load_game_scene_config_char_LP / RP 里,shader 在 order_load_game_scene_char_LP / RP_shader 里建
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local side = obj_char["player_side"]
    local shader = common_game_scene_get_shader(side)["5UA_100_heat_follow_arua"]
    local side_config = common_game_scene_get_config(side)
    local config = side_config["5UA_100_heat_follow_arua"]
    local shader_config = config["shader"]
    local RNG = side_config["5UA_100_heat_follow_arua_RNG"]
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["life"] = 1
    obj_VFX[1] = obj_char["x"] + obj_char[5]*config["center_dx"]
    obj_VFX[2] = obj_char["y"] + obj_char[6]*config["center_dy"]
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1 -- 整体不透明度(被打断 / 动作结束时淡出)
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = 0
    obj_VFX[8] = 0
    obj_VFX["state"] = "play"
    obj_VFX["status_name"] = "TRM_5UA_100_heat_follow_arua"
    -- shader 用的连续时间(单位:tick,参考序列帧 1 张 = 1 tick),只增不跳
    obj_VFX["shader_time"] = 0
    -- 每次释放随机一个噪波偏移,图案不重复
    obj_VFX["noise_offset"] = {RNG:random()*100,RNG:random()*100}
    -- draw 里复用的表(圆心的屏幕坐标),不每帧新建
    obj_VFX["center"] = {0,0}
    -- config 里的 shader 参数在释放时送一次(shader 会一直保留 uniform 的值,不用每帧送)
    -- shader 子表里的每一项都必须是 shader 里用到的 uniform
    for name,value in pairs(shader_config) do
        shader:send(name,value)
    end
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","char_state",{"idx",{"v",obj_char},{"s","state"}}},{"if",{"bin","==",{"idx",{"self"},{"s","state"}},{"s","play"}},{{"if",{"bin","==",{"lv","char_state"},{"s","5UA_follow"}},{{"set",{"self"},{"s","shader_time"},{"bin","+",{"idx",{"self"},{"s","shader_time"}},{"idx",{"v",config},{"s","time_step"}}}}},{"if",{"lg","or",{"bin","==",{"lv","char_state"},{"s","hitstop"}},{"bin","==",{"lv","char_state"},{"s","wallbreak_hit"}}},{},{{"set",{"self"},{"s","state"},{"s","end"}}}}}},nil},{"if",{"bin","==",{"idx",{"self"},{"s","state"}},{"s","end"}},{{"set",{"self"},{"s","shader_time"},{"bin","+",{"idx",{"self"},{"s","shader_time"}},{"idx",{"v",config},{"s","time_step"}}}},{"set",{"self"},{"n",4},{"bin","-",{"idx",{"self"},{"n",4}},{"bin","/",{"n",1},{"idx",{"v",config},{"s","interrupt_fade_time"}}}}},{"if",{"bin","<=",{"idx",{"self"},{"n",4}},{"n",0}},{{"set",{"self"},{"s","life"},{"n",0}}},nil}},nil},{"if",{"bin",">=",{"idx",{"self"},{"s","shader_time"}},{"idx",{"v",shader_config},{"s","end_time"}}},{{"set",{"self"},{"s","life"},{"n",0}}},nil}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"idx",{"v",config},{"s","center_dx"}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"v",config},{"s","center_dy"}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"if",{"bin","<=",{"idx",{"self"},{"n",4}},{"n",0}},{{"ret"}},nil},{"local","scale",{"bin","/",{"call",{"g","draw_resolution_correction"},{{"n",800}}},{"bin","-",{"idx",{"self"},{"n",3}},{"idx",{"v",obj_camera},{"n",3}}}}},{"local","center",{"idx",{"self"},{"s","center"}}},{"set",{"lv","center"},{"n",1},{"bin","+",{"bin","*",{"lv","scale"},{"bin","-",{"idx",{"self"},{"n",1}},{"idx",{"v",obj_camera},{"n",1}}}},{"call",{"g","draw_resolution_correction"},{{"n",800}}}}},{"set",{"lv","center"},{"n",2},{"bin","+",{"bin","*",{"lv","scale"},{"bin","-",{"idx",{"self"},{"n",2}},{"idx",{"v",obj_camera},{"n",2}}}},{"call",{"g","draw_resolution_correction"},{{"n",450}}}}},{"mcall",{"v",shader},"send",{{"s","time"},{"idx",{"self"},{"s","shader_time"}}}},{"mcall",{"v",shader},"send",{{"s","center"},{"lv","center"}}},{"mcall",{"v",shader},"send",{{"s","unit_px"},{"bin","*",{"idx",{"v",config},{"s","unit"}},{"lv","scale"}}}},{"mcall",{"v",shader},"send",{{"s","opacity"},{"idx",{"self"},{"n",4}}}},{"mcall",{"v",shader},"send",{{"s","noise_offset"},{"idx",{"self"},{"s","noise_offset"}}}},{"local","previous_shader",{"call",{"mem",{"mem",{"g","love"},"graphics"},"getShader"},{}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setShader"},{{"v",shader}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"idx",{"v",config},{"s","blend_mode"}}}},{"local","radius",{"bin","*",{"bin","*",{"bin","+",{"bin","*",{"idx",{"v",shader_config},{"s","ring_radius_end"}},{"bin","+",{"n",1},{"idx",{"v",shader_config},{"s","fog_spread"}}}},{"idx",{"v",shader_config},{"s","edge_distort"}}},{"idx",{"v",config},{"s","unit"}}},{"lv","scale"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"rectangle"},{{"s","fill"},{"bin","-",{"idx",{"lv","center"},{"n",1}},{"lv","radius"}},{"bin","-",{"idx",{"lv","center"},{"n",2}},{"lv","radius"}},{"bin","*",{"lv","radius"},{"n",2}},{"bin","*",{"lv","radius"},{"n",2}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setBlendMode"},{{"s","alpha"}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setShader"},{{"lv","previous_shader"}}}},obj_VFX)
    table.insert(obj_char[config["draw_table"]],obj_VFX)
end
-- attachment
function insert_VFX_game_scene_char_TRM_oroboros_switch(obj_char,sprite_sheet)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local height_y_offset = {
        ["stand"] = -730,
        ["crouch"] = -530,
        ["air"] = -440,
        ["OTG"] = -230
    }
    local side = obj_char["player_side"]
    local image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(side)
    local image_sprite_sheet = image_sprite_sheet_table[sprite_sheet]
    obj_VFX["y_offset"] = height_y_offset[obj_char["height"]]
    obj_VFX["life"] = 30
    obj_VFX[1] = obj_char["x"] + obj_char[5]*(-370)
    obj_VFX[2] = obj_char["y"] + obj_char[6]*obj_VFX["y_offset"]
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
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
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"set",{"self"},{"s","y_offset"},{"idx",{"v",height_y_offset},{"idx",{"v",obj_char},{"s","height"}}}},{"set",{"self"},{"n",1},{"bin","+",{"idx",{"v",obj_char},{"s","x"}},{"bin","*",{"idx",{"v",obj_char},{"n",5}},{"un","-",{"n",370}}}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"v",obj_char},{"s","y"}},{"bin","*",{"idx",{"v",obj_char},{"n",6}},{"idx",{"self"},{"s","y_offset"}}}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"idx",{"v",obj_char},{"n",7}}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"bin","/",{"n",5},{"n",255}},{"bin","/",{"n",5},{"n",255}},{"bin","/",{"n",5},{"n",255}},{"n",0.5}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_VFX)
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
function insert_VFX_game_scene_char_TRM_oroboros_blast(obj_char,sprite_sheet)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local oroboros_pos = {
        obj_char["shot_sys_oroboros_ease_current"][1],obj_char["shot_sys_oroboros_ease_current"][2]
    }
    local reticle_pos = {
        obj_char["shot_sys_reticle_stage_pos_current"][1] + 160,
        obj_char["shot_sys_reticle_stage_pos_current"][2] + 160
    }
    local center_dx = 35
    local center_dy = -210
    local center_r = character_function_game_scene_TRM_shot_sys_at_the_ready_aim_r_calculation(
        obj_char,oroboros_pos,reticle_pos
    )
    local rot_dx =
        center_dx*obj_char["shot_sys_oroboros_ease_current"][3]*math.cos(center_r) -
        center_dy*obj_char["shot_sys_oroboros_ease_current"][4]*math.sin(center_r)
    local rot_dy =
        center_dx*obj_char["shot_sys_oroboros_ease_current"][3]*math.sin(center_r) +
        center_dy*obj_char["shot_sys_oroboros_ease_current"][4]*math.cos(center_r)
    local side = obj_char["player_side"]
    local image_sprite_sheet_table = common_game_scene_get_VFX_sprite_sheet_table(side)
    local image_sprite_sheet = image_sprite_sheet_table[sprite_sheet]
    obj_VFX["life"] = 15
    obj_VFX[1] = obj_char["shot_sys_oroboros_ease_current"][1] + rot_dx
    obj_VFX[2] = obj_char["shot_sys_oroboros_ease_current"][2] + rot_dy
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char[5]
    obj_VFX[6] = obj_char[6]
    obj_VFX[7] = center_r
    obj_VFX[8] = 0
    obj_VFX["FCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["animation"] = {}
    obj_VFX["animation"][0] = 0
    obj_VFX["animation"][1] = 1
    obj_VFX["animation"][3] = 2
    obj_VFX["animation"][6] = 3
    obj_VFX["animation"][10] = 4
    obj_VFX["animation"]["prop"] = 8
    obj_VFX["animation"]["length"] = 15
    obj_VFX["animation"]["loop"] = false
    init_frame_anim_without(
        obj_VFX,obj_VFX["animation"]
    )
    obj_VFX["update"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"g","frame_animator"},{{"self"},{"idx",{"self"},{"s","animation"}}}},{"set",{"self"},{"s","life"},{"bin","-",{"idx",{"self"},{"s","life"}},{"n",1}}}},obj_VFX)
    obj_VFX["draw_sync"] = UNI_LIB.session.simulation.anim.behavior_fn({{"local","oroboros_pos",{"tbl",{{"pos",{"idx",{"idx",{"v",obj_char},{"s","shot_sys_oroboros_ease_current"}},{"n",1}}},{"pos",{"idx",{"idx",{"v",obj_char},{"s","shot_sys_oroboros_ease_current"}},{"n",2}}}}}},{"local","reticle_pos",{"tbl",{{"pos",{"bin","+",{"idx",{"idx",{"v",obj_char},{"s","shot_sys_reticle_stage_pos_current"}},{"n",1}},{"n",160}}},{"pos",{"bin","+",{"idx",{"idx",{"v",obj_char},{"s","shot_sys_reticle_stage_pos_current"}},{"n",2}},{"n",160}}}}}},{"local","center_dx",{"n",35}},{"local","center_dy",{"un","-",{"n",210}}},{"local","center_r",{"call",{"g","character_function_game_scene_TRM_shot_sys_at_the_ready_aim_r_calculation"},{{"v",obj_char},{"lv","oroboros_pos"},{"lv","reticle_pos"}}}},{"local","rot_dx",{"bin","-",{"bin","*",{"bin","*",{"lv","center_dx"},{"idx",{"idx",{"v",obj_char},{"s","shot_sys_oroboros_ease_current"}},{"n",3}}},{"call",{"mem",{"g","math"},"cos"},{{"lv","center_r"}}}},{"bin","*",{"bin","*",{"lv","center_dy"},{"idx",{"idx",{"v",obj_char},{"s","shot_sys_oroboros_ease_current"}},{"n",4}}},{"call",{"mem",{"g","math"},"sin"},{{"lv","center_r"}}}}}},{"local","rot_dy",{"bin","+",{"bin","*",{"bin","*",{"lv","center_dx"},{"idx",{"idx",{"v",obj_char},{"s","shot_sys_oroboros_ease_current"}},{"n",3}}},{"call",{"mem",{"g","math"},"sin"},{{"lv","center_r"}}}},{"bin","*",{"bin","*",{"lv","center_dy"},{"idx",{"idx",{"v",obj_char},{"s","shot_sys_oroboros_ease_current"}},{"n",4}}},{"call",{"mem",{"g","math"},"cos"},{{"lv","center_r"}}}}}},{"set",{"self"},{"n",1},{"bin","+",{"idx",{"idx",{"v",obj_char},{"s","shot_sys_oroboros_ease_current"}},{"n",1}},{"lv","rot_dx"}}},{"set",{"self"},{"n",2},{"bin","+",{"idx",{"idx",{"v",obj_char},{"s","shot_sys_oroboros_ease_current"}},{"n",2}},{"lv","rot_dy"}}},{"set",{"self"},{"n",3},{"idx",{"v",obj_char},{"n",3}}},{"set",{"self"},{"n",5},{"idx",{"v",obj_char},{"n",5}}},{"set",{"self"},{"n",6},{"idx",{"v",obj_char},{"n",6}}},{"set",{"self"},{"n",7},{"lv","center_r"}},{"set",{"self"},{"s","draw_sync"},{"fn",{}}}},obj_VFX)
    obj_VFX["draw"] = UNI_LIB.session.simulation.anim.behavior_fn({{"call",{"idx",{"self"},{"s","draw_sync"}},{}},{"mcall",{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}},"clear",{}},{"call",{"g","draw_3d_image_sprite_batch"},{{"v",obj_camera},{"self"},{"v",image_sprite_sheet},{"idx",{"self"},{"n",8}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"bin","/",{"n",55},{"n",255}},{"bin","/",{"n",55},{"n",255}},{"bin","/",{"n",55},{"n",255}},{"bin","/",{"n",255},{"n",255}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"idx",{"v",image_sprite_sheet},{"s","sprite_batch"}}}},{"call",{"mem",{"mem",{"g","love"},"graphics"},"setColor"},{{"n",1},{"n",1},{"n",1},{"n",1}}}},obj_VFX)
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end