-- 示例: 对局结算动画的占位实现
local M = {name = "match_result"}
local timer = 0
function M.preset()
    timer = 0
end
function M.update()
    timer = timer + 1
end
function M.draw()
    love.graphics.print("match_result block  t=" .. timer,40,190)
end
return M
