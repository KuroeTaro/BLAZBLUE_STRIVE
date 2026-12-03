-- 回放录制: 每帧记录双方"实际参与仿真的输入", 定期落盘
-- 格式(纯文本, 便于 diff / 手改):
--   # BBSTRIVE replay v1
--   # mode=.. build=.. side=.. chars=L,R stage=..
--   frame bitsL bitsR
local M = {}

local VERSION = 1

function M.start(meta)
    M.active = true
    M.meta = meta or {}
    M.lines = {}
    M.frame = -1
    M.path = string.format("replay/%s.txt", os.date("%Y%m%d_%H%M%S"))
    love.filesystem.createDirectory("replay")
    M.active = true
end

function M.is_active()
    return M.active == true
end

function M.record(frame, bits_l, bits_r)
    if not M.active then
        return
    end
    M.lines[#M.lines + 1] = string.format("%d %d %d", frame, bits_l or 0, bits_r or 0)
    M.frame = frame
    if frame % 120 == 0 then
        M.flush()
    end
end

function M.flush()
    if not M.active then
        return
    end
    local out = {
        "# BBSTRIVE replay v" .. VERSION,
        string.format("# mode=%s build=%s side=%s chars=%s,%s stage=%s",
            tostring(M.meta.mode), tostring(M.meta.build), tostring(M.meta.side),
            tostring(M.meta.char_l), tostring(M.meta.char_r), tostring(M.meta.stage)),
    }
    for i = 1,#M.lines do
        out[#out + 1] = M.lines[i]
    end
    love.filesystem.write(M.path, table.concat(out,"\n") .. "\n")
end

function M.finish()
    if not M.active then
        return
    end
    M.flush()
    print(string.format("[replay] 已保存 %s (%d 帧)", M.path, (M.frame or 0) + 1))
    M.active = false
end

return M
