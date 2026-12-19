function draw_resolution_correction(length)
    local ratio = love.graphics.getWidth()/1600
    local result = length*ratio
    return result
end
function draw_solid(obj)
    local w = love.graphics.getWidth()
    local h = love.graphics.getHeight()
    local opacity = obj[4]
    if opacity == 0 then
        return
    end
    love.graphics.setColor(obj["rgb"][1],obj["rgb"][2],obj["rgb"][3],obj[4])
    love.graphics.rectangle("fill",0,0,w,h)
    love.graphics.setColor(1,1,1,1)
end
function draw_sector(x,y,radius,startAngle,endAngle,segments)
    -- 计算每个三角形的角度增量
    local angleIncrement = (endAngle - startAngle)/segments
    -- 画扇形
    for i = 0,segments do
        local angle1 = startAngle + i*angleIncrement
        local angle2 = startAngle + (i + 1)*angleIncrement
        -- 计算每个三角形的三个顶点
        local x1 = x + radius*math.cos(angle1)
        local y1 = y + radius*math.sin(angle1)
        local x2 = x + radius*math.cos(angle2)
        local y2 = y + radius*math.sin(angle2)
        -- 绘制三角形
        love.graphics.polygon("fill",x,y,x1,y1,x2,y2)
    end
end