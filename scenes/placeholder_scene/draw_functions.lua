function draw_placeholder_scene_main()
    love.graphics.setColor(1,1,1,1)
    love.graphics.print("PLACEHOLDER SCENE",40,40)
    if UNILIB._global.DEV_MODE then
        love.graphics.print("block: " .. DEV_placeholder_block_name(),40,70)
        love.graphics.print("kp0..kp5: jump to game_scene with UNILIB._global.GAME_MODE",40,95)
        love.graphics.print("kp+ / kp*: next / prev block",40,115)
        love.graphics.print("kp-: quit",40,135)
        love.graphics.print("UNILIB._global.GAME_MODE = " .. tostring(UNILIB._global.GAME_MODE),40,155)
        DEV_placeholder_block_draw()
    end
end
