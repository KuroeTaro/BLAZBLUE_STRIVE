-- 空 block: 新 block 从拷贝这个文件开始
local M = {name = "empty"}
function M.preset()
end
function M.update()
end
function M.draw()
    love.graphics.print("(empty block)",40,190)
end
return M
