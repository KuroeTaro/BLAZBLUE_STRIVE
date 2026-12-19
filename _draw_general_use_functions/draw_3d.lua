function draw_3d_point_to_2D(obj_camera,obj)
    -- x y z opacity sx sy r f
    local x = obj[1]
    local y = obj[2]
    local z = obj[3]
    local camera_x = obj_camera[1]
    local camera_y = obj_camera[2]
    local camera_z = obj_camera[3]
    local scale = draw_resolution_correction(800)/(z - camera_z)
    local cood_res = {
        scale*(x - camera_x) + draw_resolution_correction(800),
        scale*(y - camera_y) + draw_resolution_correction(450)
    }
    return cood_res
end
function draw_3d_color_box(obj_camera,obj_box,color)
    local cood_res = draw_3d_point_to_2D(obj_camera,obj_box)
    local x = draw_resolution_correction(cood_res[1])
    local y = draw_resolution_correction(cood_res[2])
    local sx = obj_box[4]
    local sy = obj_box[5]
    local z = obj_box[3]
    local camera_z = obj_camera[3]
    local scale = draw_resolution_correction(800)/(z - camera_z)
    love.graphics.setColor(color[1],color[2],color[3],color[4])
    love.graphics.rectangle("fill",cood_res[1],cood_res[2],obj_box["w"]*scale*sx,obj_box["h"]*scale*sy)
    love.graphics.setColor(1,1,1,1)
end
function draw_3d_image(obj_camera,obj,image)
    local z = obj[3]
    local sx = obj[5]
    local sy = obj[6]
    local r = obj[7]
    local f = obj[8]
    local opacity = obj[4]
    local camera_z = obj_camera[3]
    local scale = draw_resolution_correction(800)/(z - camera_z)
    local cood_res = draw_3d_point_to_2D(obj_camera,obj)
    if opacity == 0 then
        return
    end
    love.graphics.setColor(1,1,1,opacity)
    love.graphics.draw(image,cood_res[1],cood_res[2],r,sx*scale,sy*scale)
    love.graphics.setColor(1,1,1,1)
end
function draw_3d_image_table(obj_camera,obj,image_table)
    local z = obj[3]
    local sx = obj[5]
    local sy = obj[6]
    local r = obj[7]
    local f = obj[8]
    local opacity = obj[4]
    local camera_z = obj_camera[3]
    local scale = draw_resolution_correction(800)/(z - camera_z)
    local cood_res = draw_3d_point_to_2D(obj_camera,obj)
    if opacity == 0 then
        return
    end
    love.graphics.setColor(1,1,1,opacity)
    love.graphics.draw(image_table[f],cood_res[1],cood_res[2],r,sx*scale,sy*scale)
    love.graphics.setColor(1,1,1,1)
end
function draw_3d_image_sprite_batch(obj_camera,obj,image_sprite_sheet,quad_name)
    local z = obj[3]
    local sx = obj[5]
    local sy = obj[6]
    local r = obj[7]
    local opacity = obj[4]
    local camera_z = obj_camera[3]
    local scale = draw_resolution_correction(800)/(z - camera_z)
    local cood_res = draw_3d_point_to_2D(obj_camera,obj)
    if opacity == 0 then
        return
    end
    local frame = image_sprite_sheet["frames"][quad_name]
    local quad = love.graphics.newQuad(frame[1],frame[2],frame[3],frame[4],frame[5],frame[6])
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,opacity)
    image_sprite_sheet["sprite_batch"]:add(quad,cood_res[1],cood_res[2],r,sx*scale,sy*scale)
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,1)
end
-- draw_capsule_collider
---------------------------------------------------------------------------------------------------