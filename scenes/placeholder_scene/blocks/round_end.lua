-- 示例: 回合结束动画的占位实现
-- 真正做完后把这里的内容移成 game_scene 的 round_end update_block
local M = {name = "round_end"}
local timer = 0
function M.preset()
    timer = 0
end
function M.update()
    timer = timer + 1
end
function M.draw()
    love.graphics.print("round_end block  t=" .. timer,40,190)
end
return M
