-- burst
function insert_VFX_game_scene_char_burst_front(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local x_offset = 1050
    local y_offset = 1435
    obj_VFX["life"] = 10
    obj_VFX[1] = obj_char["x"] - obj_char["sx"]*x_offset
    obj_VFX[2] = obj_char["y"] - obj_char["sy"]*y_offset
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0.5
    obj_VFX[5] = obj_char["sx"]
    obj_VFX[6] = obj_char["sy"]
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
    obj_VFX["update"] = function()
        frame_animator(
            obj_VFX,obj_VFX["frame_animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    -- 每帧跟随角色刷新位置
    obj_VFX["draw_sync"] = function()
        obj_VFX[1] = obj_char["x"] - obj_char["sx"]*x_offset
        obj_VFX[2] = obj_char["y"] - obj_char["sy"]*y_offset
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_burst_front
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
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
    obj_VFX[1] = obj_char["x"] - obj_char["sx"]*x_offset
    obj_VFX[2] = obj_char["y"] - obj_char["sy"]*y_offset
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char["sx"]
    obj_VFX[6] = obj_char["sy"]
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
    obj_VFX["update"] = function()
        frame_animator(
            obj_VFX,obj_VFX["frame_animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    -- 每帧跟随角色刷新位置
    obj_VFX["draw_sync"] = function()
        if obj_char["height"] == "air" then
            y_offset = 690
        else
            y_offset = 820
        end
        obj_VFX[1] = obj_char["x"] - obj_char["sx"]*x_offset
        obj_VFX[2] = obj_char["y"] - obj_char["sy"]*y_offset
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_burst_back
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
    end
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
-- overdrive
function insert_VFX_game_scene_char_overdrive_badge(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local image = common_game_scene_get_overdrive_badge_image_table(obj_char["player_side"])
    local anim = GAME_SCENE_OVERDRIVE_BADGE_ANIM
    if obj_char["height"] == "air" then
        obj_VFX["y_offset"] = 715
    else
        obj_VFX["y_offset"] = 845
    end
    obj_VFX["life"] = 70
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0
    obj_VFX[5] = obj_char["sx"]
    obj_VFX[6] = obj_char["sy"]
    obj_VFX[7] = obj_char[7]
    obj_VFX["scale_anim"] = 1
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"]["scale_anim"] = 0
    obj_VFX["LCD"]["scale_anim"] = 0
    init_point_linear_anim_without(obj_VFX,anim.scale)
    init_point_linear_anim_without(obj_VFX,anim.alpha)
    obj_VFX["update"] = function()
        point_linear_animator(obj_VFX,anim.scale)
        point_linear_animator(obj_VFX,anim.alpha)
        obj_VFX["life"] = obj_VFX["life"] - 1
        if obj_char["state"] ~= "burst_overdrive" then
            obj_VFX["life"] = 0
        end
    end
    -- 只在第一次绘制时同步一次位置:徽章固定在 OD 起手的世界坐标上,
    -- 之后的镜头推拉由 draw_3d_point_to_2D 每帧重新投影
    obj_VFX["draw_sync"] = function()
        obj_VFX[1] = obj_char["x"]
        obj_VFX[2] = obj_char["y"] - obj_char["sy"]*(obj_VFX["y_offset"] - 500)
        obj_VFX[3] = obj_char[3]
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        obj_VFX["draw_sync"]()
        local opacity = obj_VFX[4]
        if opacity <= 0 then
            return
        end
        local projection = draw_resolution_correction(800)/(obj_VFX[3] - obj_camera[3])
        local coords = draw_3d_point_to_2D(obj_camera,obj_VFX)
        local scale = projection*obj_VFX["scale_anim"]
        love.graphics.setBlendMode("add")
        love.graphics.setColor(1,1,1,opacity)
        -- 原点放在 1000x1000 的正中心,缩放/镜像都绕中心做
        love.graphics.draw(
            image,coords[1],coords[2],obj_VFX[7],
            obj_VFX[5]*scale,obj_VFX[6]*scale,500,500
        )
        love.graphics.setColor(1,1,1,1)
        love.graphics.setBlendMode("alpha")
    end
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
    obj_VFX[5] = obj_char["sx"]
    obj_VFX[6] = obj_char["sy"]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["scale_anim"] = 1
    obj_VFX["LCT"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCD"] = {0,0,0,0,0,0,0,0}
    obj_VFX["LCT"]["scale_anim"] = 0
    obj_VFX["LCD"]["scale_anim"] = 0
    init_point_linear_anim_without(obj_VFX,GAME_SCENE_OVERDRIVE_BADGE_ANIM.scale)
    obj_VFX["update"] = function()
        -- 帧号只用于粒子的 phase / 时间轴;缩放交给 point_linear_anim
        obj_VFX["f"] = obj_VFX["f"] + 1
        if obj_VFX["f"] >= 1 then
            obj_VFX["f"] = 0
            obj_VFX[8] = obj_VFX[8] + 1
        end
        point_linear_animator(obj_VFX,GAME_SCENE_OVERDRIVE_BADGE_ANIM.scale)
        obj_VFX["life"] = obj_VFX["life"] - 1
        if obj_char["state"] ~= "burst_overdrive" then
            obj_VFX["life"] = 0
        end
    end
    obj_VFX["draw_sync"] = function()
        obj_VFX[1] = obj_char["x"]
        obj_VFX[2] = obj_char["y"] - obj_char["sy"]*(obj_VFX["y_offset"] - 500)
        obj_VFX[3] = obj_char[3]
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        obj_VFX["draw_sync"]()
        draw_VFX_game_scene_overdrive_badge_partical(
            obj_VFX,shader_game_scene_overdrive_badge_partical_3d,
            shader_game_scene_overdrive_badge_particle,
            obj_VFX[8],obj_VFX[4]
        )
    end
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
    obj_VFX[1] = obj_char["x"] - obj_char["sx"]*(860)
    obj_VFX[2] = obj_char["y"] - obj_char["sy"]*obj_VFX["y_offset"]
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char["sx"]*2
    obj_VFX[6] = obj_char["sy"]*2
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = function()
        obj_VFX["f"] = obj_VFX["f"] + 1
        if obj_VFX["f"] >= 1 then
            obj_VFX["f"] = 0
            obj_VFX[8] = obj_VFX[8] + 1
        end
        obj_VFX["life"] = obj_VFX["life"] - 1
        if obj_char["state"] ~= "burst_overdrive" then
            obj_VFX["life"] = 0
        end
    end
    obj_VFX["draw_sync"] = function()
        if obj_char["height"] == "air" then
            obj_VFX["y_offset"] = 645
        else
            obj_VFX["y_offset"] = 775
        end
        obj_VFX[1] = obj_char["x"] - obj_char["sx"]*(860)
        obj_VFX[2] = obj_char["y"] - obj_char["sy"]*obj_VFX["y_offset"]
        obj_VFX[3] = obj_char[3]
        obj_VFX[5] = obj_char["sx"]*2
        obj_VFX[6] = obj_char["sy"]*2
        obj_VFX[7] = obj_char[7]
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_overdrive_airflow
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
function insert_VFX_game_scene_char_overdrive_black_overlay(obj_char)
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
    obj_VFX["update"] = function()
        local switch = {
            ["ease_in"] = function()
                point_linear_animator(
                    obj_VFX,obj_VFX["opacity_ease_in_anim"]
                )
                obj_VFX["life"] = 42
                if obj_char["overdrive_gauge"][3] == "off" then
                    obj_VFX["state"] = "ease_out"
                    obj_VFX["life"] = 10
                    obj_VFX[4] = 0.825
                    init_point_linear_anim_with(
                        obj_VFX,obj_VFX["opacity_ease_out_anim"]
                    )
                end
            end,
            ["ease_out"] = function()
                point_linear_animator(
                    obj_VFX,obj_VFX["opacity_ease_out_anim"]
                )
                if get_point_linear_anim_end_state(
                    obj_VFX,obj_VFX["opacity_ease_out_anim"]
                ) then
                    obj_VFX["life"] = 0
                end
            end
        }
        local this_function = switch[obj_VFX["state"]]
        if this_function then this_function() end
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw"] = function()
        draw_solid(obj_VFX)
    end
    table.insert(obj_char["VFX_black_overlay_table"],obj_VFX)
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
    obj_VFX[1] = obj_char["x"] - obj_char["sx"]*x_offset
    obj_VFX[2] = obj_char["y"] - obj_char["sy"]*y_offset
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char["sx"]*scale
    obj_VFX[6] = obj_char["sy"]*scale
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
    obj_VFX["update"] = function()
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        if obj_char["height"] == "air" then
            y_offset = 600*scale + 150
        else
            y_offset = 600*scale + 280
        end
        obj_VFX[1] = obj_char["x"] - obj_char["sx"]*x_offset
        obj_VFX[2] = obj_char["y"] - obj_char["sy"]*y_offset
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.setColor(color[1],color[2],color[3],1)
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setColor(1,1,1,1)
        love.graphics.setBlendMode("alpha")
    end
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
    obj_VFX[1] = obj_char["x"] - obj_char["sx"]*x_offset
    obj_VFX[2] = obj_char["y"] - obj_char["sy"]*y_offset
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char["sx"]*scale
    obj_VFX[6] = obj_char["sy"]*scale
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
    obj_VFX["update"] = function()
        frame_animator(
            obj_VFX,obj_VFX["frame_animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    -- 每帧跟随角色刷新位置
    obj_VFX["draw_sync"] = function()
        if obj_char["height"] == "air" then
            y_offset = 540*scale + 150
        else
            y_offset = 540*scale + 280
        end
        obj_VFX[1] = obj_char["x"] - obj_char["sx"]*x_offset
        obj_VFX[2] = obj_char["y"] - obj_char["sy"]*y_offset
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_RC_blast
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setColor(color[1],color[2],color[3],1)
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setColor(1,1,1,1)
    end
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
    obj_VFX[1] = obj_char["x"] - obj_char["sx"]*(600)
    obj_VFX[2] = obj_char["y"] - obj_char["sy"]*(obj_VFX["y_offset"])
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char["sx"]
    obj_VFX[6] = obj_char["sy"]
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = function()
        obj_VFX["f"] = obj_VFX["f"] + 1
        if obj_VFX["f"] >= 1 then
            obj_VFX[8] = obj_VFX[8] + 1
            obj_VFX["f"] = 0
        end
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        if obj_char["height"] == "air" then
            obj_VFX["y_offset"] = 750
        else
            obj_VFX["y_offset"] = 850
        end
        obj_VFX[1] = obj_char["x"] - obj_char["sx"]*(600)
        obj_VFX[2] = obj_char["y"] - obj_char["sy"]*(obj_VFX["y_offset"])
        obj_VFX[3] = obj_char[3]
        obj_VFX[5] = obj_char["sx"]
        obj_VFX[6] = obj_char["sy"]
        obj_VFX[7] = obj_char[7]
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setColor(color[1],color[2],color[3],1)
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setColor(1,1,1,1)
    end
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
    obj_VFX["update"] = function()
        point_linear_animator(
            obj_VFX,obj_VFX["opacity_anim"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        -- obj_VFX["draw_sync"]()
        love.graphics.setColor(0,0,0,obj_VFX[4])
        love.graphics.rectangle("fill",0,0,love.graphics.getWidth(),love.graphics.getHeight())
        love.graphics.setColor(1,1,1,1)
    end
    table.insert(obj_char["VFX_black_overlay_table"],obj_VFX)
end
-- overdrive 亮度: 不绘制, 只跟着角色更新 brightness
-- 由动画帧里 overdrive_gauge[3] = "on" 时插入; ease_out 走完自己 life=0 删除
function insert_VFX_game_scene_char_overdrive_brightness(obj_char)
    local obj_VFX = {0,0,0,1,1,1,0,0}
    obj_VFX["life"] = 100000
    obj_VFX["state"] = "default"
    obj_VFX["draw"] = function() end
    obj_VFX["draw_sync"] = function() end
    obj_VFX["update"] = function()
        local overdrive_on = obj_char["overdrive_gauge"][3] == "on"
        local ease_in = anim_char_point_linear_game_scene_overdrive_brightness_ease_in
        local ease_out = anim_char_point_linear_game_scene_overdrive_brightness_ease_out
        local state = obj_VFX["state"]
        if state == "default" then
            obj_char["brightness"] = obj_char["brightness_const"]
            if overdrive_on then
                obj_VFX["state"] = "ease_in"
                init_point_linear_anim_with(obj_char,ease_in)
            end
        elseif state == "ease_in" then
            point_linear_animator(obj_char,ease_in)
            if get_point_linear_anim_end_state(obj_char,ease_in) then
                obj_VFX["state"] = "active"
                obj_char["brightness"] = obj_char["brightness_overdrive_const"]
            elseif not overdrive_on then
                obj_VFX["state"] = "ease_out"
                init_point_linear_anim_with(obj_char,ease_out)
            end
        elseif state == "active" then
            obj_char["brightness"] = obj_char["brightness_overdrive_const"]
            if not overdrive_on then
                obj_VFX["state"] = "ease_out"
                init_point_linear_anim_with(obj_char,ease_out)
            end
        elseif state == "ease_out" then
            point_linear_animator(obj_char,ease_out)
            if get_point_linear_anim_end_state(obj_char,ease_out) then
                obj_char["brightness"] = obj_char["brightness_const"]
                obj_VFX["life"] = 0
            elseif overdrive_on then
                obj_VFX["state"] = "ease_in"
                init_point_linear_anim_with(obj_char,ease_in)
            end
        end
    end
    table.insert(obj_char["VFX_status_back_table"],obj_VFX)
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
    obj_VFX[1] = obj_char["x"] - obj_char["sx"]*x_offset
    obj_VFX[2] = obj_char["y"] - obj_char["sy"]*y_offset
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char["sx"]*1.5
    obj_VFX[6] = obj_char["sy"]*1.5
    obj_VFX[7] = obj_char[7]
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = function()
        obj_VFX["f"] = obj_VFX["f"] + 1
        if obj_VFX["f"] >= 2 then
            obj_VFX[8] = obj_VFX[8] + 1
            obj_VFX["f"] = 0
        end
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        obj_VFX[1] = obj_char["x"] - obj_char["sx"]*x_offset
        obj_VFX[2] = obj_char["y"] - obj_char["sy"]*y_offset
        obj_VFX[3] = obj_char[3]
        obj_VFX[5] = obj_char["sx"]*1.5
        obj_VFX[6] = obj_char["sy"]*1.5
        obj_VFX[7] = obj_char[7]
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setColor(1.00,0.83,0.33)
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setColor(1,1,1,1)
    end
    table.insert(obj_char[VFX_insert_table],obj_VFX)
end
-- insert_VFX_game_scene_char_UA(obj_char_game_scene_char_LP,"front",1200,1600) insert_VFX_game_scene_char_UA(obj_char_game_scene_char_LP,"back",1200,1600)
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
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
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
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 11
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x)
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y)
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        local active_op_center_x = active_op_x
        local active_op_center_y = active_op_y
        local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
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
        obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x)
        obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y)
        obj_VFX[3] = active_op_side_obj_char[3]
        obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
        obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
        obj_VFX[7] = active_op_center_r
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_blast_ver0
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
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
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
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
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 21
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x)
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y)
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.75
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        local active_op_center_x = active_op_x
        local active_op_center_y = active_op_y
        local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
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
        obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x)
        obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y)
        obj_VFX[3] = active_op_side_obj_char[3]
        obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
        obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
        obj_VFX[7] = active_op_center_r
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_blast_ver1
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- air_blow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_center_x = active_op_x
    local active_op_center_y = active_op_y
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
    local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 310*active_op_sx
    local center_dy = 0
    local active_op_sub_dx = -50*active_op_sx
    local active_op_sub_dy = -200*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_cos(active_op_center_r)
    if not active_op_fix_pos then
        if active_op_negative_side then
            active_op_center_x = math.max(-center_dx,active_op_x)
        else
            active_op_center_x = math.min(center_dx,active_op_x)
        end
    end
    active_op_center_y = active_op_center_y + center_dy
    obj_VFX["life"] = 16
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x) + active_op_rot_dx
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y) + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        local active_op_center_x = active_op_x
        local active_op_center_y = active_op_y
        local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
        local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 310*active_op_sx
        local center_dy = 0
        local active_op_sub_dx = -50*active_op_sx
        local active_op_sub_dy = -200*active_op_sy
        local active_op_rot_dx =
            active_op_sub_dx*active_op_side_obj_char["sx"]*math_cos(active_op_center_r) -
            active_op_sub_dy*active_op_side_obj_char["sy"]*math_sin(active_op_center_r)
        local active_op_rot_dy =
            active_op_sub_dx*active_op_side_obj_char["sx"]*math_sin(active_op_center_r) +
            active_op_sub_dy*active_op_side_obj_char["sy"]*math_cos(active_op_center_r)
        if not active_op_fix_pos then
            if active_op_negative_side then
                active_op_center_x = math.max(-center_dx,active_op_x)
            else
                active_op_center_x = math.min(center_dx,active_op_x)
            end
        end
        active_op_center_y = active_op_center_y + center_dy
        obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x) + active_op_rot_dx
        obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y) + active_op_rot_dy
        obj_VFX[3] = active_op_side_obj_char[3]
        obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
        obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
        obj_VFX[7] = active_op_center_r
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_air_blow
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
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
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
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
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 13
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x)
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y)
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        local active_op_center_x = active_op_x
        local active_op_center_y = active_op_y
        local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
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
        obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x)
        obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y)
        obj_VFX[3] = active_op_side_obj_char[3]
        obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
        obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
        obj_VFX[7] = active_op_center_r
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_blast_ver0_counter
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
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
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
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
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 21
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x)
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y)
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.85
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        local active_op_center_x = active_op_x
        local active_op_center_y = active_op_y
        local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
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
        obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x)
        obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y)
        obj_VFX[3] = active_op_side_obj_char[3]
        obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
        obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
        obj_VFX[7] = active_op_center_r
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_blast_ver1
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- air_blow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_center_x = active_op_x
    local active_op_center_y = active_op_y
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
    local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 310*active_op_sx
    local center_dy = 0
    local active_op_sub_dx = -50*active_op_sx
    local active_op_sub_dy = -200*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_cos(active_op_center_r)
    if not active_op_fix_pos then
        if active_op_negative_side then
            active_op_center_x = math.max(-center_dx,active_op_x)
        else
            active_op_center_x = math.min(center_dx,active_op_x)
        end
    end
    active_op_center_y = active_op_center_y + center_dy
    obj_VFX["life"] = 16
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x) + active_op_rot_dx
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y) + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] ~= "hitstop"
        or passive_op_side_obj_char["state_cache"] == "wallstick" then
            frame_animator(
                obj_VFX,obj_VFX["animation"]
            )
            obj_VFX["life"] = obj_VFX["life"] - 1
        end
    end
    obj_VFX["draw_sync"] = function()
        local active_op_center_x = active_op_x
        local active_op_center_y = active_op_y
        local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
        local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 310*active_op_sx
        local center_dy = 0
        local active_op_sub_dx = -50*active_op_sx
        local active_op_sub_dy = -200*active_op_sy
        local active_op_rot_dx =
            active_op_sub_dx*active_op_side_obj_char["sx"]*math_cos(active_op_center_r) -
            active_op_sub_dy*active_op_side_obj_char["sy"]*math_sin(active_op_center_r)
        local active_op_rot_dy =
            active_op_sub_dx*active_op_side_obj_char["sx"]*math_sin(active_op_center_r) +
            active_op_sub_dy*active_op_side_obj_char["sy"]*math_cos(active_op_center_r)
        if not active_op_fix_pos then
            if active_op_negative_side then
                active_op_center_x = math.max(-center_dx,active_op_x)
            else
                active_op_center_x = math.min(center_dx,active_op_x)
            end
        end
        active_op_center_y = active_op_center_y + center_dy
        obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x) + active_op_rot_dx
        obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y) + active_op_rot_dy
        obj_VFX[3] = active_op_side_obj_char[3]
        obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
        obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
        obj_VFX[7] = active_op_center_r
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_air_blow
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- counter_glow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_center_x = active_op_x
    local active_op_center_y = active_op_y
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
    local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 310*active_op_sx
    local center_dy = 0
    local active_op_sub_dx = 45*active_op_sx
    local active_op_sub_dy = 30*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_cos(active_op_center_r)
    if not active_op_fix_pos then
        if active_op_negative_side then
            active_op_center_x = math.max(-center_dx,active_op_x)
        else
            active_op_center_x = math.min(center_dx,active_op_x)
        end
    end
    active_op_center_y = active_op_center_y + center_dy
    obj_VFX["life"] = 5
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x) + active_op_rot_dx
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y) + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.65
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["opacity_point_linear_animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        local active_op_center_x = active_op_x
        local active_op_center_y = active_op_y
        local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
        local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 310*active_op_sx
        local center_dy = 0
        local active_op_sub_dx = 45*active_op_sx
        local active_op_sub_dy = 30*active_op_sy
        local active_op_rot_dx =
            active_op_sub_dx*active_op_side_obj_char["sx"]*math_cos(active_op_center_r) -
            active_op_sub_dy*active_op_side_obj_char["sy"]*math_sin(active_op_center_r)
        local active_op_rot_dy =
            active_op_sub_dx*active_op_side_obj_char["sx"]*math_sin(active_op_center_r) +
            active_op_sub_dy*active_op_side_obj_char["sy"]*math_cos(active_op_center_r)
        if not active_op_fix_pos then
            if active_op_negative_side then
                active_op_center_x = math.max(-center_dx,active_op_x)
            else
                active_op_center_x = math.min(center_dx,active_op_x)
            end
        end
        active_op_center_y = active_op_center_y + center_dy
        obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x) + active_op_rot_dx
        obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y) + active_op_rot_dy
        obj_VFX[3] = active_op_side_obj_char[3]
        obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
        obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
        obj_VFX[7] = active_op_center_r
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image = image_VFX_game_scene_counter_glow
        obj_VFX["draw_sync"]()
        love.graphics.setBlendMode("add")
        love.graphics.setColor(1,1,1,obj_VFX[4])
        draw_3d_image(obj_camera,obj_VFX,image)
        love.graphics.setColor(1,1,1,1)
        love.graphics.setBlendMode("alpha")
    end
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    -- 粒子场改由 shader 按摄像机位置实时重建,不再需要序列图与 2D 锚点
    obj_VFX["draw"] = function()
        draw_VFX_game_scene_partical_3d_canvas(
            obj_VFX,shader_game_scene_counter_partical_3d,
            obj_VFX[8],draw_VFX_game_scene_partical_3d_counter_opacity(obj_VFX[8])
        )
    end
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
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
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
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 11
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x)
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y)
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        local active_op_center_x = active_op_x
        local active_op_center_y = active_op_y
        local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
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
        obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x)
        obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y)
        obj_VFX[3] = active_op_side_obj_char[3]
        obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
        obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
        obj_VFX[7] = active_op_center_r
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_blast_ver0
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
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
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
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
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 21
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x)
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y)
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.75
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        local active_op_center_x = active_op_x
        local active_op_center_y = active_op_y
        local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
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
        obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x)
        obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y)
        obj_VFX[3] = active_op_side_obj_char[3]
        obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
        obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
        obj_VFX[7] = active_op_center_r
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_blast_ver1
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- air_blow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_center_x = active_op_x
    local active_op_center_y = active_op_y
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
    local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 310*active_op_sx
    local center_dy = 0
    local active_op_sub_dx = -50*active_op_sx
    local active_op_sub_dy = -200*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_cos(active_op_center_r)
    if not active_op_fix_pos then
        if active_op_negative_side then
            active_op_center_x = math.max(-center_dx,active_op_x)
        else
            active_op_center_x = math.min(center_dx,active_op_x)
        end
    end
    active_op_center_y = active_op_center_y + center_dy
    obj_VFX["life"] = 16
    obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x) + active_op_rot_dx
    obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y) + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        local active_op_center_x = active_op_x
        local active_op_center_y = active_op_y
        local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
        local center_dx = math.abs(passive_op_side_obj_char["x"] - active_op_side_obj_char["x"]) - 310*active_op_sx
        local center_dy = 0
        local active_op_sub_dx = -50*active_op_sx
        local active_op_sub_dy = -200*active_op_sy
        local active_op_rot_dx =
            active_op_sub_dx*active_op_side_obj_char["sx"]*math_cos(active_op_center_r) -
            active_op_sub_dy*active_op_side_obj_char["sy"]*math_sin(active_op_center_r)
        local active_op_rot_dy =
            active_op_sub_dx*active_op_side_obj_char["sx"]*math_sin(active_op_center_r) +
            active_op_sub_dy*active_op_side_obj_char["sy"]*math_cos(active_op_center_r)
        if not active_op_fix_pos then
            if active_op_negative_side then
                active_op_center_x = math.max(-center_dx,active_op_x)
            else
                active_op_center_x = math.min(center_dx,active_op_x)
            end
        end
        active_op_center_y = active_op_center_y + center_dy
        obj_VFX[1] = active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(active_op_center_x) + active_op_rot_dx
        obj_VFX[2] = active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(active_op_center_y) + active_op_rot_dy
        obj_VFX[3] = active_op_side_obj_char[3]
        obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
        obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
        obj_VFX[7] = active_op_center_r
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_air_blow
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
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
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
    active_op_center_x = active_op_center_x - 220*active_op_sx*active_op_side_obj_char["sx"]
    active_op_center_y = active_op_center_y - 255*active_op_sy*active_op_side_obj_char["sy"]
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 11
    obj_VFX[1] = active_op_center_x
    obj_VFX[2] = active_op_center_y
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_blast_ver0
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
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
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
    active_op_center_x = active_op_center_x - 305*active_op_sx*active_op_side_obj_char["sx"]
    active_op_center_y = active_op_center_y - 340*active_op_sy*active_op_side_obj_char["sy"]
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 21
    obj_VFX[1] = active_op_center_x
    obj_VFX[2] = active_op_center_y
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.75
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_blast_ver1
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- air_blow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_center_x = active_op_hit_VFX_dynamic_spawn_pos[1]
    local active_op_center_y = active_op_hit_VFX_dynamic_spawn_pos[2]
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
    local active_op_sub_dx = -50*active_op_sx
    local active_op_sub_dy = -200*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_cos(active_op_center_r)
    active_op_center_x = active_op_center_x - 300*active_op_sx*active_op_side_obj_char["sx"]
    active_op_center_y = active_op_center_y - 300*active_op_sy*active_op_side_obj_char["sy"]
    obj_VFX["life"] = 16
    obj_VFX[1] = active_op_center_x + active_op_rot_dx
    obj_VFX[2] = active_op_center_y + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_air_blow
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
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
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
    active_op_center_x = active_op_center_x - 180*active_op_sx*active_op_side_obj_char["sx"]
    active_op_center_y = active_op_center_y - 470*active_op_sy*active_op_side_obj_char["sy"]
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 13
    obj_VFX[1] = active_op_center_x
    obj_VFX[2] = active_op_center_y
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_blast_ver0_counter
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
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
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
    active_op_center_x = active_op_center_x - 180*active_op_sx*active_op_side_obj_char["sx"]
    active_op_center_y = active_op_center_y - 470*active_op_sy*active_op_side_obj_char["sy"]
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 21
    obj_VFX[1] = active_op_center_x
    obj_VFX[2] = active_op_center_y
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.85
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_blast_ver1
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- air_blow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_sub_dx = -50*active_op_sx
    local active_op_sub_dy = -200*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_cos(active_op_center_r)
    obj_VFX["life"] = 16
    obj_VFX[1] = active_op_center_x + active_op_rot_dx
    obj_VFX[2] = active_op_center_y + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_air_blow
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- counter_glow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_sub_dx = 45*active_op_sx
    local active_op_sub_dy = 30*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_cos(active_op_center_r)
    obj_VFX["life"] = 5
    obj_VFX[1] = active_op_center_x + active_op_rot_dx
    obj_VFX[2] = active_op_center_y + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.65
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["opacity_point_linear_animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
    end
    obj_VFX["draw"] = function()
        local image = image_VFX_game_scene_counter_glow
        obj_VFX["draw_sync"]()
        love.graphics.setBlendMode("add")
        love.graphics.setColor(1,1,1,obj_VFX[4])
        draw_3d_image(obj_camera,obj_VFX,image)
        love.graphics.setColor(1,1,1,1)
        love.graphics.setBlendMode("alpha")
    end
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    -- 粒子场改由 shader 按摄像机位置实时重建,不再需要序列图与 2D 锚点
    obj_VFX["draw"] = function()
        draw_VFX_game_scene_partical_3d_canvas(
            obj_VFX,shader_game_scene_counter_partical_3d,
            obj_VFX[8],draw_VFX_game_scene_partical_3d_counter_opacity(obj_VFX[8])
        )
    end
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
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
    active_op_center_x = active_op_center_x - 220*active_op_sx*active_op_side_obj_char["sx"]
    active_op_center_y = active_op_center_y - 255*active_op_sy*active_op_side_obj_char["sy"]
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 11
    obj_VFX[1] = active_op_center_x
    obj_VFX[2] = active_op_center_y
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_blast_ver0
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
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
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
    active_op_center_x = active_op_center_x - 305*active_op_sx*active_op_side_obj_char["sx"]
    active_op_center_y = active_op_center_y - 340*active_op_sy*active_op_side_obj_char["sy"]
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 21
    obj_VFX[1] = active_op_center_x
    obj_VFX[2] = active_op_center_y
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity*0.75
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_blast_ver1
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
    -- air_blow
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local active_op_center_x = active_op_hit_VFX_dynamic_spawn_pos[1]
    local active_op_center_y = active_op_hit_VFX_dynamic_spawn_pos[2]
    local active_op_center_r = active_op_side_obj_char["sx"]*active_op_r
    local active_op_sub_dx = -50*active_op_sx
    local active_op_sub_dy = -200*active_op_sy
    local active_op_rot_dx =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_cos(active_op_center_r) -
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_sin(active_op_center_r)
    local active_op_rot_dy =
        active_op_sub_dx*active_op_side_obj_char["sx"]*math_sin(active_op_center_r) +
        active_op_sub_dy*active_op_side_obj_char["sy"]*math_cos(active_op_center_r)
    active_op_center_x = active_op_center_x - 300*active_op_sx*active_op_side_obj_char["sx"]
    active_op_center_y = active_op_center_y - 300*active_op_sy*active_op_side_obj_char["sy"]
    obj_VFX["life"] = 16
    obj_VFX[1] = active_op_center_x + active_op_rot_dx
    obj_VFX[2] = active_op_center_y + active_op_rot_dy
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = active_op_opacity
    obj_VFX[5] = active_op_side_obj_char["sx"]*active_op_sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*active_op_sy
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_air_blow
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_blast_special(active_op_side_obj_char,passive_op_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local x = -active_op_side_obj_char["sx"]*(active_op_side_obj_char["x"] - passive_op_side_obj_char["x"])
    local y = -active_op_side_obj_char["sy"]*((active_op_side_obj_char["y"] - passive_op_side_obj_char["y"]) + 100)
    local dx = -1410
    local dy = -200
    local center_black_offset = {}
    local center_white_offset = {}
    local active_op_r0 = (0.523 + (math_random_get(MATH_RANDOM_GENERAL)*0.087))*active_op_side_obj_char["sx"]
    local r_table_cache = {
        active_op_r0,
        active_op_r0 + (1.570 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
        active_op_r0 + (3.141 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
        active_op_r0 + (4.712 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"]
    }
    local rot_x_table_cache = {
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[1]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[1]),
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[2]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[2]),
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[3]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[3]),
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[4]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[4])
    }
    local rot_y_table_cache = {
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[1]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[1]),
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[2]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[2]),
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[3]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[3]),
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[4]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[4])
    }
    local obj_x_table = {
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[1],
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[2],
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[3],
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[4]
    }
    local obj_y_table = {
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[1],
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[2],
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[3],
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[4]
    }
    local obj_center = {
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x - 500),
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y - 500)
    }
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 26
    -- x_y_z_opacity_sx_sy_r_f
    obj_VFX["sub_obj"] = {
        [1] = {obj_x_table[1],obj_y_table[1],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[1],0},
        [2] = {obj_x_table[2],obj_y_table[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[2],0},
        [3] = {obj_x_table[3],obj_y_table[3],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[3],0},
        [4] = {obj_x_table[4],obj_y_table[4],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[4],0},
        [5] = {obj_center[1],obj_center[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],0,0}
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        local x = -active_op_side_obj_char["sx"]*(active_op_side_obj_char["x"] - passive_op_side_obj_char["x"])
        local y = -active_op_side_obj_char["sy"]*((active_op_side_obj_char["y"] - passive_op_side_obj_char["y"]) + 100)
        local dx = -1410
        local dy = -200
        local center_black_offset = {}
        local center_white_offset = {}
        local active_op_r0 = (0.523 + (math_random_get(MATH_RANDOM_GENERAL)*0.087))*active_op_side_obj_char["sx"]
        local r_table_cache = {
            active_op_r0,
            active_op_r0 + (1.570 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
            active_op_r0 + (3.141 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
            active_op_r0 + (4.712 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"]
        }
        local rot_x_table_cache = {
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[1]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[1]),
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[2]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[2]),
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[3]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[3]),
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[4]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[4])
        }
        local rot_y_table_cache = {
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[1]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[1]),
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[2]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[2]),
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[3]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[3]),
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[4]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[4])
        }
        local obj_x_table = {
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[1],
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[2],
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[3],
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[4]
        }
        local obj_y_table = {
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[1],
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[2],
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[3],
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[4]
        }
        local obj_center = {
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x - 500),
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y - 500)
        }
        obj_VFX["sub_obj"] = {
            [1] = {obj_x_table[1],obj_y_table[1],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[1],0},
            [2] = {obj_x_table[2],obj_y_table[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[2],0},
            [3] = {obj_x_table[3],obj_y_table[3],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[3],0},
            [4] = {obj_x_table[4],obj_y_table[4],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[4],0},
            [5] = {obj_center[1],obj_center[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],0,0}
        }
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_special_lighting_0
        obj_VFX["draw_sync"]()
        love.graphics.setColor(255/255,175/255,60/255,1)
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][1],image_sprite_sheet,obj_VFX[8]
        )
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][3],image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        image_sprite_sheet = image_sprite_sheet_VFX_game_scene_special_lighting_1
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][2],image_sprite_sheet,obj_VFX[8]
        )
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][4],image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        image_sprite_sheet = image_sprite_sheet_VFX_game_scene_special_radial
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][5],image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setColor(1,1,1,1)
    end
    table.insert(active_op_side_obj_char["VFX_hit_back_table"],obj_VFX)
end
function insert_VFX_game_scene_char_counter_blast_special(active_op_side_obj_char,passive_op_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local x = -active_op_side_obj_char["sx"]*(active_op_side_obj_char["x"] - passive_op_side_obj_char["x"])
    local y = -active_op_side_obj_char["sy"]*((active_op_side_obj_char["y"] - passive_op_side_obj_char["y"]) + 100)
    local dx = -1410
    local dy = -200
    local center_black_offset = {}
    local center_white_offset = {}
    local active_op_r0 = (0.523 + (math_random_get(MATH_RANDOM_GENERAL)*0.087))*active_op_side_obj_char["sx"]
    local r_table_cache = {
        active_op_r0,
        active_op_r0 + (1.570 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
        active_op_r0 + (3.141 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
        active_op_r0 + (4.712 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"]
    }
    local rot_x_table_cache = {
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[1]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[1]),
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[2]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[2]),
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[3]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[3]),
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[4]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[4])
    }
    local rot_y_table_cache = {
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[1]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[1]),
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[2]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[2]),
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[3]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[3]),
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[4]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[4])
    }
    local obj_x_table = {
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[1],
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[2],
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[3],
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[4]
    }
    local obj_y_table = {
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[1],
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[2],
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[3],
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[4]
    }
    local obj_center = {
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x - 500),
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y - 500)
    }
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 26
    -- x_y_z_opacity_sx_sy_r_f
    obj_VFX["sub_obj"] = {
        [1] = {obj_x_table[1],obj_y_table[1],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[1],0},
        [2] = {obj_x_table[2],obj_y_table[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[2],0},
        [3] = {obj_x_table[3],obj_y_table[3],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[3],0},
        [4] = {obj_x_table[4],obj_y_table[4],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[4],0},
        [5] = {obj_center[1],obj_center[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],0,0}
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        local x = -active_op_side_obj_char["sx"]*(active_op_side_obj_char["x"] - passive_op_side_obj_char["x"])
        local y = -active_op_side_obj_char["sy"]*((active_op_side_obj_char["y"] - passive_op_side_obj_char["y"]) + 100)
        local dx = -1410
        local dy = -200
        local center_black_offset = {}
        local center_white_offset = {}
        local active_op_r0 = (0.523 + (math_random_get(MATH_RANDOM_GENERAL)*0.087))*active_op_side_obj_char["sx"]
        local r_table_cache = {
            active_op_r0,
            active_op_r0 + (1.570 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
            active_op_r0 + (3.141 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
            active_op_r0 + (4.712 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"]
        }
        local rot_x_table_cache = {
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[1]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[1]),
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[2]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[2]),
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[3]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[3]),
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[4]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[4])
        }
        local rot_y_table_cache = {
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[1]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[1]),
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[2]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[2]),
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[3]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[3]),
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[4]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[4])
        }
        local obj_x_table = {
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[1],
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[2],
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[3],
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[4]
        }
        local obj_y_table = {
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[1],
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[2],
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[3],
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[4]
        }
        local obj_center = {
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x - 500),
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y - 500)
        }
        obj_VFX["sub_obj"] = {
            [1] = {obj_x_table[1],obj_y_table[1],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[1],0},
            [2] = {obj_x_table[2],obj_y_table[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[2],0},
            [3] = {obj_x_table[3],obj_y_table[3],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[3],0},
            [4] = {obj_x_table[4],obj_y_table[4],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[4],0},
            [5] = {obj_center[1],obj_center[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],0,0}
        }
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_special_lighting_0
        obj_VFX["draw_sync"]()
        love.graphics.setColor(255/255,175/255,60/255,1)
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][1],image_sprite_sheet,obj_VFX[8]
        )
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][3],image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        image_sprite_sheet = image_sprite_sheet_VFX_game_scene_special_lighting_1
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][2],image_sprite_sheet,obj_VFX[8]
        )
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][4],image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        image_sprite_sheet = image_sprite_sheet_VFX_game_scene_special_radial
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][5],image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setColor(1,1,1,1)
    end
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    -- 粒子场改由 shader 按摄像机位置实时重建,不再需要序列图与 2D 锚点
    obj_VFX["draw"] = function()
        draw_VFX_game_scene_partical_3d_canvas(
            obj_VFX,shader_game_scene_counter_partical_3d,
            obj_VFX[8],draw_VFX_game_scene_partical_3d_counter_opacity(obj_VFX[8])
        )
    end
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_blast_special_projectile(active_op_side_obj_char,passive_op_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local x = -active_op_side_obj_char["sx"]*(active_op_side_obj_char["x"] - passive_op_side_obj_char["x"])
    local y = -active_op_side_obj_char["sy"]*((active_op_side_obj_char["y"] - passive_op_side_obj_char["y"]) + 100)
    local dx = -1410
    local dy = -200
    local center_black_offset = {}
    local center_white_offset = {}
    local active_op_r0 = (0.523 + (math_random_get(MATH_RANDOM_GENERAL)*0.087))*active_op_side_obj_char["sx"]
    local r_table_cache = {
        active_op_r0,
        active_op_r0 + (1.570 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
        active_op_r0 + (3.141 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
        active_op_r0 + (4.712 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"]
    }
    local rot_x_table_cache = {
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[1]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[1]),
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[2]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[2]),
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[3]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[3]),
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[4]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[4])
    }
    local rot_y_table_cache = {
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[1]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[1]),
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[2]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[2]),
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[3]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[3]),
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[4]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[4])
    }
    local obj_x_table = {
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[1],
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[2],
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[3],
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[4]
    }
    local obj_y_table = {
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[1],
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[2],
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[3],
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[4]
    }
    local obj_center = {
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x - 500),
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y - 500)
    }
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 37
    -- x_y_z_opacity_sx_sy_r_f
    obj_VFX["sub_obj"] = {
        [1] = {obj_x_table[1],obj_y_table[1],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[1],0},
        [2] = {obj_x_table[2],obj_y_table[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[2],0},
        [3] = {obj_x_table[3],obj_y_table[3],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[3],0},
        [4] = {obj_x_table[4],obj_y_table[4],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[4],0},
        [5] = {obj_center[1],obj_center[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],0,0}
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        local x = -active_op_side_obj_char["sx"]*(active_op_side_obj_char["x"] - passive_op_side_obj_char["x"])
        local y = -active_op_side_obj_char["sy"]*((active_op_side_obj_char["y"] - passive_op_side_obj_char["y"]) + 100)
        local dx = -1410
        local dy = -200
        local center_black_offset = {}
        local center_white_offset = {}
        local active_op_r0 = (0.523 + (math_random_get(MATH_RANDOM_GENERAL)*0.087))*active_op_side_obj_char["sx"]
        local r_table_cache = {
            active_op_r0,
            active_op_r0 + (1.570 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
            active_op_r0 + (3.141 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
            active_op_r0 + (4.712 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"]
        }
        local rot_x_table_cache = {
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[1]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[1]),
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[2]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[2]),
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[3]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[3]),
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[4]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[4])
        }
        local rot_y_table_cache = {
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[1]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[1]),
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[2]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[2]),
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[3]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[3]),
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[4]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[4])
        }
        local obj_x_table = {
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[1],
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[2],
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[3],
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[4]
        }
        local obj_y_table = {
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[1],
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[2],
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[3],
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[4]
        }
        local obj_center = {
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x - 500),
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y - 500)
        }
        obj_VFX["sub_obj"] = {
            [1] = {obj_x_table[1],obj_y_table[1],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[1],0},
            [2] = {obj_x_table[2],obj_y_table[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[2],0},
            [3] = {obj_x_table[3],obj_y_table[3],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[3],0},
            [4] = {obj_x_table[4],obj_y_table[4],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[4],0},
            [5] = {obj_center[1],obj_center[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],0,0}
        }
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_special_lighting_0
        obj_VFX["draw_sync"]()
        love.graphics.setColor(255/255,175/255,60/255,1)
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][1],image_sprite_sheet,obj_VFX[8]
        )
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][3],image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        image_sprite_sheet = image_sprite_sheet_VFX_game_scene_special_lighting_1
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][2],image_sprite_sheet,obj_VFX[8]
        )
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][4],image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        image_sprite_sheet = image_sprite_sheet_VFX_game_scene_special_radial
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][5],image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setColor(1,1,1,1)
    end
    table.insert(active_op_side_obj_char["VFX_hit_back_table"],obj_VFX)
end
function insert_VFX_game_scene_char_counter_blast_special_projectile(active_op_side_obj_char,passive_op_side_obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    local x = -active_op_side_obj_char["sx"]*(active_op_side_obj_char["x"] - passive_op_side_obj_char["x"])
    local y = -active_op_side_obj_char["sy"]*((active_op_side_obj_char["y"] - passive_op_side_obj_char["y"]) + 100)
    local dx = -1410
    local dy = -200
    local center_black_offset = {}
    local center_white_offset = {}
    local active_op_r0 = (0.523 + (math_random_get(MATH_RANDOM_GENERAL)*0.087))*active_op_side_obj_char["sx"]
    local r_table_cache = {
        active_op_r0,
        active_op_r0 + (1.570 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
        active_op_r0 + (3.141 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
        active_op_r0 + (4.712 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"]
    }
    local rot_x_table_cache = {
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[1]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[1]),
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[2]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[2]),
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[3]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[3]),
        dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[4]) -
        dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[4])
    }
    local rot_y_table_cache = {
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[1]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[1]),
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[2]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[2]),
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[3]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[3]),
        dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[4]) +
        dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[4])
    }
    local obj_x_table = {
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[1],
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[2],
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[3],
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[4]
    }
    local obj_y_table = {
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[1],
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[2],
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[3],
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[4]
    }
    local obj_center = {
        active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x - 500),
        active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y - 500)
    }
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 37
    -- x_y_z_opacity_sx_sy_r_f
    obj_VFX["sub_obj"] = {
        [1] = {obj_x_table[1],obj_y_table[1],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[1],0},
        [2] = {obj_x_table[2],obj_y_table[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[2],0},
        [3] = {obj_x_table[3],obj_y_table[3],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[3],0},
        [4] = {obj_x_table[4],obj_y_table[4],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],r_table_cache[4],0},
        [5] = {obj_center[1],obj_center[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
            active_op_side_obj_char["sy"],0,0}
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        local x = -active_op_side_obj_char["sx"]*(active_op_side_obj_char["x"] - passive_op_side_obj_char["x"])
        local y = -active_op_side_obj_char["sy"]*((active_op_side_obj_char["y"] - passive_op_side_obj_char["y"]) + 100)
        local dx = -1410
        local dy = -200
        local center_black_offset = {}
        local center_white_offset = {}
        local active_op_r0 = (0.523 + (math_random_get(MATH_RANDOM_GENERAL)*0.087))*active_op_side_obj_char["sx"]
        local r_table_cache = {
            active_op_r0,
            active_op_r0 + (1.570 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
            active_op_r0 + (3.141 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"],
            active_op_r0 + (4.712 + (math_random_get(MATH_RANDOM_GENERAL) - 0.5)*0.174)*active_op_side_obj_char["sx"]
        }
        local rot_x_table_cache = {
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[1]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[1]),
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[2]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[2]),
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[3]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[3]),
            dx*active_op_side_obj_char["sx"]*math_cos(r_table_cache[4]) -
            dy*active_op_side_obj_char["sy"]*math_sin(r_table_cache[4])
        }
        local rot_y_table_cache = {
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[1]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[1]),
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[2]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[2]),
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[3]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[3]),
            dx*active_op_side_obj_char["sx"]*math_sin(r_table_cache[4]) +
            dy*active_op_side_obj_char["sy"]*math_cos(r_table_cache[4])
        }
        local obj_x_table = {
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[1],
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[2],
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[3],
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x) + rot_x_table_cache[4]
        }
        local obj_y_table = {
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[1],
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[2],
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[3],
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y) + rot_y_table_cache[4]
        }
        local obj_center = {
            active_op_side_obj_char["x"] + active_op_side_obj_char["sx"]*(x - 500),
            active_op_side_obj_char["y"] + active_op_side_obj_char["sy"]*(y - 500)
        }
        obj_VFX["sub_obj"] = {
            [1] = {obj_x_table[1],obj_y_table[1],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[1],0},
            [2] = {obj_x_table[2],obj_y_table[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[2],0},
            [3] = {obj_x_table[3],obj_y_table[3],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[3],0},
            [4] = {obj_x_table[4],obj_y_table[4],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],r_table_cache[4],0},
            [5] = {obj_center[1],obj_center[2],active_op_side_obj_char[3],1,active_op_side_obj_char["sx"],
                active_op_side_obj_char["sy"],0,0}
        }
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_special_lighting_0
        obj_VFX["draw_sync"]()
        love.graphics.setColor(255/255,175/255,60/255,1)
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][1],image_sprite_sheet,obj_VFX[8]
        )
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][3],image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        image_sprite_sheet = image_sprite_sheet_VFX_game_scene_special_lighting_1
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][2],image_sprite_sheet,obj_VFX[8]
        )
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][4],image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        image_sprite_sheet = image_sprite_sheet_VFX_game_scene_special_radial
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX["sub_obj"][5],image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setColor(1,1,1,1)
    end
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
    obj_VFX["update"] = function()
        if active_op_side_obj_char["state"] == "hitstop" then
            return
        end
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    -- 粒子场改由 shader 按摄像机位置实时重建,不再需要序列图与 2D 锚点
    obj_VFX["draw"] = function()
        draw_VFX_game_scene_partical_3d_canvas(
            obj_VFX,shader_game_scene_counter_partical_3d,
            obj_VFX[8],draw_VFX_game_scene_partical_3d_counter_opacity(obj_VFX[8])
        )
    end
    table.insert(active_op_side_obj_char["VFX_hit_front_table"],obj_VFX)
end
-- block
function insert_VFX_game_scene_char_FD_block(obj_char)
    local config = GAME_SCENE_FD_BLOCK_VFX_CONFIG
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
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(anchor[1])
    obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(anchor[2])
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 1
    obj_VFX[5] = obj_char["sx"]
    obj_VFX[6] = obj_char["sy"]
    obj_VFX[7] = 0
    obj_VFX[8] = 0
    obj_VFX["update"] = function()
        if obj_VFX["state"] == "active" then
            -- active:持续跟踪角色位置 + 循环命中环
            local char_state = obj_char["state"]
            if char_state ~= "active_FD_block" and string.sub(char_state,1,5) ~= "block" then
                -- 离开 FD / block:进 ease_out,先把当前透明度存下来
                obj_VFX["state"] = "ease_out"
                obj_VFX["ease_out_age"] = 0
                obj_VFX["opacity_cache"] = obj_VFX["opacity"]
                obj_VFX["impact_alpha_cache"] = obj_VFX["impact_alpha"]
                return
            end
            obj_VFX["fade_age"] = obj_VFX["fade_age"] + 1
            obj_VFX["frame_age"] = obj_VFX["frame_age"] + 1
            FD_block_apply_frame(obj_VFX,config)
            obj_VFX["opacity"] =
                math.min(1.0,obj_VFX["fade_age"]/math.max(config.fade_in,1)) * config.stance_opacity
            return
        end
        -- ease_out:不再跟踪角色位置,只把透明度(和环)淡出
        obj_VFX["ease_out_age"] = obj_VFX["ease_out_age"] + 1
        local ratio = 1.0 - obj_VFX["ease_out_age"]/math.max(config.ease_out_frame,1)
        if ratio <= 0.0 then
            obj_VFX["opacity"] = 0.0
            obj_VFX["impact_alpha"] = 0.0
            obj_VFX["life"] = 0
            return
        end
        obj_VFX["opacity"] = obj_VFX["opacity_cache"] * ratio
        obj_VFX["impact_alpha"] = obj_VFX["impact_alpha_cache"] * ratio
    end
    obj_VFX["draw_sync"] = function()
        if obj_VFX["state"] ~= "active" then
            -- ease_out:位置停在离开时的那一帧
            return
        end
        anchor = anchor_table[obj_char["height"]] or anchor_table["stand"]
        obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(anchor[1])
        obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(anchor[2])
        obj_VFX[3] = obj_char[3]
        obj_VFX[5] = obj_char["sx"]
        obj_VFX[6] = obj_char["sy"]
    end
    obj_VFX["draw"] = function()
        obj_VFX["draw_sync"]()
        if love.graphics.getCanvas() == nil then
            draw_VFX_game_scene_char_FD_block(
                shader_game_scene_fd_block_3d,obj_VFX,obj_VFX["opacity"]
            )
        end
    end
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
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
    obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(active_op_VFX_spawn_anchor[2])
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0.75
    obj_VFX[5] = obj_char["sx"]
    obj_VFX[6] = obj_char["sy"]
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
    obj_VFX["update"] = function()
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
        obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(active_op_VFX_spawn_anchor[2])
        obj_VFX[5] = obj_char["sx"]
        obj_VFX[6] = obj_char["sy"]
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_block_ver0
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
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
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
    obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(active_op_VFX_spawn_anchor[2])
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0.75
    obj_VFX[5] = obj_char["sx"]
    obj_VFX[6] = obj_char["sy"]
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
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
    obj_VFX["update"] = function()
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
        obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(active_op_VFX_spawn_anchor[2])
        obj_VFX[5] = obj_char["sx"]
        obj_VFX[6] = obj_char["sy"]
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_block_ver1
        obj_VFX["draw_sync"]()
        obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
        obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(active_op_VFX_spawn_anchor[2])
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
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
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
    obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(active_op_VFX_spawn_anchor[2])
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0.75
    obj_VFX[5] = obj_char["sx"]
    obj_VFX[6] = obj_char["sy"]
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
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
    obj_VFX["update"] = function()
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
        obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(active_op_VFX_spawn_anchor[2])
        obj_VFX[5] = obj_char["sx"]
        obj_VFX[6] = obj_char["sy"]
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_block_ver1
        obj_VFX["draw_sync"]()
        obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
        obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(active_op_VFX_spawn_anchor[2])
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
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
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
    obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(active_op_VFX_spawn_anchor[2])
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0.75
    obj_VFX[5] = obj_char["sx"]
    obj_VFX[6] = obj_char["sy"]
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
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
    obj_VFX["update"] = function()
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
        obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(active_op_VFX_spawn_anchor[2])
        obj_VFX[5] = obj_char["sx"]
        obj_VFX[6] = obj_char["sy"]
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_block_ver1
        obj_VFX["draw_sync"]()
        obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
        obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(active_op_VFX_spawn_anchor[2])
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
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
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
    obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(active_op_VFX_spawn_anchor[2])
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = 0.75
    obj_VFX[5] = obj_char["sx"]
    obj_VFX[6] = obj_char["sy"]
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
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
    obj_VFX["update"] = function()
        frame_animator(
            obj_VFX,obj_VFX["animation"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
        obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(active_op_VFX_spawn_anchor[2])
        obj_VFX[5] = obj_char["sx"]
        obj_VFX[6] = obj_char["sy"]
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_block_ver1
        obj_VFX["draw_sync"]()
        obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(active_op_VFX_spawn_anchor[1])
        obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(active_op_VFX_spawn_anchor[2])
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    table.insert(obj_char["VFX_hit_front_table"],obj_VFX)
end
function insert_VFX_game_scene_char_throw_tech(active_op_side_obj_char,passive_op_side_obj_char,x,y,opacity,sx,sy,r)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    active_op_side_obj_char["VFX_hit_front_table"] = {}
    active_op_side_obj_char["VFX_hit_back_table"] = {}
    passive_op_side_obj_char["VFX_hit_front_table"] = {}
    passive_op_side_obj_char["VFX_hit_back_table"] = {}
    obj_VFX["life"] = 20
    obj_VFX[1] = (active_op_side_obj_char["x"] + passive_op_side_obj_char["x"])/2 + active_op_side_obj_char["sx"]*(x)
    obj_VFX[2] = (active_op_side_obj_char["y"] + passive_op_side_obj_char["y"])/2 + active_op_side_obj_char["sy"]*(y)
    obj_VFX[3] = active_op_side_obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = active_op_side_obj_char["sx"]*sx
    obj_VFX[6] = active_op_side_obj_char["sy"]*sy
    obj_VFX[7] = r
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = function()
        obj_VFX["f"] = obj_VFX["f"] + 1
        if obj_VFX["f"] >= 2 then
            obj_VFX[8] = math.min(obj_VFX[8] + 1,24)
            obj_VFX["f"] = 0
        end
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        obj_VFX[1] = (active_op_side_obj_char["x"] + passive_op_side_obj_char["x"])/2 + active_op_side_obj_char["sx"]*(x)
        obj_VFX[2] = (active_op_side_obj_char["y"] + passive_op_side_obj_char["y"])/2 + active_op_side_obj_char["sy"]*(y)
        obj_VFX[3] = active_op_side_obj_char[3]
        obj_VFX[5] = active_op_side_obj_char["sx"]*sx
        obj_VFX[6] = active_op_side_obj_char["sy"]*sy
        obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_throw_tech
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.setBlendMode("add")
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        love.graphics.setBlendMode("alpha")
    end
    table.insert(active_op_side_obj_char["VFX_hit_back_table"],obj_VFX)
end
-- smoke
function insert_VFX_game_scene_stage_smoke_dash_shot(obj_char,x,y,opacity,sx,sy,r)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["life"] = 30
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(x - math_random_get(MATH_RANDOM_GENERAL)*150)
    obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(y)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char["sx"]*sx
    obj_VFX[6] = obj_char["sy"]*sy
    obj_VFX[7] = r
    obj_VFX[8] = math_random_get(MATH_RANDOM_GENERAL,5)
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
    obj_VFX["update"] = function()
        point_linear_animator(
            obj_VFX,obj_VFX["opacity_point_linear_animation"]
        )
        obj_VFX["f"] = obj_VFX["f"] + 1
        if obj_VFX["f"] >= 3 then
            obj_VFX[8] = math.min(obj_VFX[8] + 1,24)
            if obj_VFX[8] == 6 then
                obj_VFX[8] = 0
            end
            obj_VFX["f"] = 0
        end
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        -- obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(x-math_random_get(MATH_RANDOM_GENERAL)*150)
        -- obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(y)
        -- obj_VFX[3] = obj_char[3]
        -- obj_VFX[5] = obj_char["sx"]*sx
        -- obj_VFX[6] = obj_char["sy"]*sy
        -- obj_VFX[8] = math_random_get(MATH_RANDOM_GENERAL,5)
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_dash_shot
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
    end
    table.insert(obj_char["VFX_common_front_table"],obj_VFX)
end
function insert_VFX_game_scene_stage_smoke_horizontal_shot(
    obj_char,x,y,opacity,sx,sy,r
)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["life"] = 75
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(x)
    obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(y)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char["sx"]*sx
    obj_VFX[6] = obj_char["sy"]*sy
    obj_VFX[7] = r
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = function()
        obj_VFX["f"] = obj_VFX["f"] + 1
        if obj_VFX["f"] >= 3 then
            obj_VFX[8] = math.min(obj_VFX[8] + 1,24)
            obj_VFX["f"] = 0
        end
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        -- obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(x)
        -- obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(y)
        -- obj_VFX[3] = obj_char[3]
        -- obj_VFX[5] = obj_char["sx"]*sx
        -- obj_VFX[6] = obj_char["sy"]*sy
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_horizontal_shot
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
    end
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
function insert_VFX_game_scene_stage_smoke_land_blow(
    obj_char,x,y,opacity,sx,sy,r
)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["life"] = 63
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(x)
    obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(y)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char["sx"]*sx
    obj_VFX[6] = obj_char["sy"]*sy
    obj_VFX[7] = r
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = function()
        obj_VFX["f"] = obj_VFX["f"] + 1
        if obj_VFX["f"] >= 3 then
            obj_VFX[8] = math.min(obj_VFX[8] + 1,20)
            obj_VFX["f"] = 0
        end
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        -- obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(x)
        -- obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(y)
        -- obj_VFX[3] = obj_char[3]
        -- obj_VFX[5] = obj_char["sx"]*sx
        -- obj_VFX[6] = obj_char["sy"]*sy
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_land_blow
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
    end
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
function insert_VFX_game_scene_stage_smoke_vertical_shot(obj_char,x,y,opacity,sx,sy,r)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["life"] = 72
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(x)
    obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(y)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char["sx"]*sx
    obj_VFX[6] = obj_char["sy"]*sy
    obj_VFX[7] = r
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = function()
        obj_VFX["f"] = obj_VFX["f"] + 1
        if obj_VFX["f"] >= 2 then
            obj_VFX[8] = math.min(obj_VFX[8] + 1,17)
            obj_VFX["f"] = 0
        end
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        -- obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(x)
        -- obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(y)
        -- obj_VFX[3] = obj_char[3]
        -- obj_VFX[5] = obj_char["sx"]*sx
        -- obj_VFX[6] = obj_char["sy"]*sy
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_vertical_shot
        image_sprite_sheet["sprite_batch"]:clear()
        obj_VFX["draw_sync"]()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
    end
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
-- shockwave
function insert_VFX_game_scene_stage_4dash_air_backdash_shockwave(obj_char,x,y,opacity,sx,sy,r)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["life"] = 26
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(x)
    obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(y)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char["sx"]*sx
    obj_VFX[6] = obj_char["sy"]*sy
    obj_VFX[7] = r
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = function()
        obj_VFX["f"] = obj_VFX["f"] + 1
        if obj_VFX["f"] >= 2 then
            obj_VFX[8] = math.min(obj_VFX[8] + 1,12)
            obj_VFX["f"] = 0
        end
        obj_VFX["life"] = obj_VFX["life"] - 1
        if obj_char["state"] == "burst_RC_blue" then
            obj_VFX["life"] = 0
        end
    end
    obj_VFX["draw_sync"] = function()
        -- obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(x)
        -- obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(y)
        -- obj_VFX[3] = obj_char[3]
        -- obj_VFX[5] = obj_char["sx"]*sx
        -- obj_VFX[6] = obj_char["sy"]*sy
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_air_dash_shockwave
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
    end
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
function insert_VFX_game_scene_stage_6dash_air_dash_shockwave(obj_char,x,y,opacity,sx,sy,r)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["life"] = 26
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(x)
    obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(y)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char["sx"]*sx
    obj_VFX[6] = obj_char["sy"]*sy
    obj_VFX[7] = r
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = function()
        obj_VFX["f"] = obj_VFX["f"] + 1
        if obj_VFX["f"] >= 2 then
            obj_VFX[8] = math.min(obj_VFX[8] + 1,12)
            obj_VFX["f"] = 0
        end
        obj_VFX[1] = obj_VFX[1] - 0.2*obj_VFX[5]
        obj_VFX["life"] = obj_VFX["life"] - 1
        if obj_char["state"] == "burst_RC_blue" then
            obj_VFX["life"] = 0
        end
    end
    obj_VFX["draw_sync"] = function()
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_air_dash_shockwave
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
    end
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
-- burst
function insert_VFX_game_scne_stage_dash_cancel_blow(obj_char,x,y,opacity,sx,sy,r)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    local obj_camera = obj_stage_game_scene_camera
    obj_VFX["life"] = 36
    obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(x)
    obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(y)
    obj_VFX[3] = obj_char[3]
    obj_VFX[4] = opacity
    obj_VFX[5] = obj_char["sx"]*sx
    obj_VFX[6] = obj_char["sy"]*sy
    obj_VFX[7] = r
    obj_VFX[8] = 0
    obj_VFX["f"] = -1
    obj_VFX["update"] = function()
        obj_VFX["f"] = obj_VFX["f"] + 1
        if obj_VFX["f"] >= 2 then
            obj_VFX[8] = math.min(obj_VFX[8] + 1,9)
            obj_VFX["f"] = 0
        end
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        obj_VFX[1] = obj_char["x"] + obj_char["sx"]*(x)
        obj_VFX[2] = obj_char["y"] + obj_char["sy"]*(y)
        obj_VFX[3] = obj_char[3]
        obj_VFX[5] = obj_char["sx"]*sx
        obj_VFX[6] = obj_char["sy"]*sy
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local image_sprite_sheet = image_sprite_sheet_VFX_game_scene_dcc_blow
        obj_VFX["draw_sync"]()
        image_sprite_sheet["sprite_batch"]:clear()
        draw_3d_image_sprite_batch(
            obj_camera,obj_VFX,image_sprite_sheet,obj_VFX[8]
        )
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
    end
    table.insert(obj_char["VFX_common_back_table"],obj_VFX)
end
-- GP
function insert_VFX_game_scene_char_armor(obj_char)
    -- x_y_z_opacity_sx_sy_r_f
    local obj_VFX = {0,0,0,1,1,1,0,0}
    obj_VFX["life"] = 42
    obj_VFX["update"] = function()
        obj_VFX["life"] = 42
        if obj_char["state"] ~= "hurtstop" then
            obj_VFX["life"] = 0
        end
    end
    obj_VFX["draw_sync"] = function()
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        local active_op_opacity_cache = obj_char[4]
        local active_op_contrast_cache = obj_char["contrast"]
        local active_op_brightness_cache = obj_char["brightness"]
        local side_table = {
            ["L"] = draw_game_scene_char_LP,
            ["R"] = draw_game_scene_char_RP
        }
        -- obj_VFX["draw_sync"]()
        obj_char[4] = 0.2
        obj_char["contrast"] = 1
        obj_char["brightness"] = 1
        love.graphics.setBlendMode("add")
        side_table[obj_char["player_side"]]()
        love.graphics.setBlendMode("alpha")
        obj_char[4] = active_op_opacity_cache
        obj_char["contrast"] = active_op_contrast_cache
        obj_char["brightness"] = active_op_brightness_cache
    end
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
    obj_VFX["update"] = function()
        point_linear_animator(
            obj_VFX,obj_VFX["y_anim"]
        )
        point_linear_animator(
            obj_VFX,obj_VFX["opacity_anim"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        -- obj_VFX["draw_sync"]()
        draw_2d_image(obj_VFX,obj_VFX["image"])
    end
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
    obj_VFX["update"] = function()
        point_linear_animator(
            obj_VFX,obj_VFX["sx_anim"]
        )
        point_linear_animator(
            obj_VFX,obj_VFX["y_anim"]
        )
        point_linear_animator(
            obj_VFX,obj_VFX["opacity_anim"]
        )
        obj_VFX[1] = obj_VFX["x"] - obj_VFX[5]*(600)
        obj_VFX[2] = obj_VFX["y"] - obj_VFX[6]*(200)
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        -- obj_VFX[1] = obj_VFX["x"] - obj_VFX[5]*(600)
        -- obj_VFX[2] = obj_VFX["y"] - obj_VFX[6]*(200)
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        -- obj_VFX["draw_sync"]()
        love.graphics.setBlendMode("add")
        draw_2d_image(obj_VFX,obj_VFX["image"])
        love.graphics.setBlendMode("alpha")
    end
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
    obj_VFX["update"] = function()
        point_linear_animator(
            obj_VFX,obj_VFX["opacity_anim"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        -- obj_VFX["draw_sync"]()
        love.graphics.setColor(0,0,0,obj_VFX[4])
        love.graphics.rectangle("fill",0,0,width,height)
        love.graphics.setColor(1,1,1,1)
    end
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
    obj_VFX["update"] = function()
        point_linear_animator(
            obj_VFX,obj_VFX["y_anim"]
        )
        point_linear_animator(
            obj_VFX,obj_VFX["opacity_anim"]
        )
        obj_VFX["life"] = obj_VFX["life"] - 1
    end
    obj_VFX["draw_sync"] = function()
        -- obj_VFX["draw_sync"] = function() end
    end
    obj_VFX["draw"] = function()
        -- obj_VFX["draw_sync"]()
        draw_2d_image(obj_VFX,obj_VFX["image"])
    end
    obj_char["VFX_HUD_table"] = {}
    table.insert(obj_char["VFX_HUD_table"],obj_VFX)
end