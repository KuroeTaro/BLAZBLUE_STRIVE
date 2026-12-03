function draw_placeholder_scene_main()
    love.graphics.setColor(1,1,1,1)
    love.graphics.print("PLACEHOLDER SCENE",40,40)
    if DEV_MODE then
        love.graphics.print("kp0..kp5: jump to game_scene with GAME_MODE",40,70)
        love.graphics.print("kp-: quit",40,90)
        love.graphics.print("GAME_MODE = " .. tostring(GAME_MODE),40,110)
    end
end
