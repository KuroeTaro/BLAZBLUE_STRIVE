function love.load()
    print("[probe] load ok")
    print("[probe] renderer " .. tostring(love.graphics.getRendererInfo()))
    FRAMES = 0
end
function love.update()
    FRAMES = FRAMES + 1
    if FRAMES >= 5 then print("[probe] done " .. FRAMES); love.event.quit(0) end
end
function love.draw() love.graphics.clear(0,0,0,1) end
