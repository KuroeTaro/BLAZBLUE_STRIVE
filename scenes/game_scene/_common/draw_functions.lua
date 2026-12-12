-- main
function draw_game_scene_main()
    -- 绘制场景固定物
    draw_game_scene_stage_static() -- alpha 2 draw calls
    -- 更新角色的图像位置
    draw_game_scene_char_LP_logic_graphic_pos_sync()
    draw_game_scene_char_RP_logic_graphic_pos_sync()
    -- 绘制 overlay
    draw_game_scene_char_LP_black_overlay()
    draw_game_scene_char_RP_black_overlay()
    -- 绘制wallbreak_背景
    draw_game_scene_stage_wallbreak_at_character_back()
    -- 绘制角色阴影
    draw_game_scene_char_LP_shadow()
    draw_game_scene_char_RP_shadow()
    -- 绘制RC飞行道具
    draw_game_scene_char_LP_projectile_RC()
    draw_game_scene_char_RP_projectile_RC()
    -- 绘制背侧飞行道具
    draw_game_scene_char_LP_projectile_back()
    draw_game_scene_char_RP_projectile_back()
    -- 绘制背侧VFX
    draw_game_scene_char_LP_VFX_back()
    draw_game_scene_char_RP_VFX_back()
    -- 绘制背侧挂件
    draw_game_scene_char_LP_attachment_back()
    draw_game_scene_char_RP_attachment_back()
    -- 绘制角色
    love.graphics.setCanvas(DRAW_MAIN_CHARACTER_CANVAS)
    love.graphics.clear()
    local side_table = {
        ["L"] = function()
            draw_game_scene_char_RP()
            draw_game_scene_char_LP()
        end,
        ["R"] = function()
            draw_game_scene_char_LP()
            draw_game_scene_char_RP()
        end
    }
    side_table[CHARACTER_VISUAL_FRONT]()
    love.graphics.setCanvas()
    love.graphics.draw(DRAW_MAIN_CHARACTER_CANVAS)
    -- 绘制上帝光
    draw_game_scene_stage_glow() -- 5 draw calls 10
    -- 绘制静态HUD
    draw_2d_image(obj_HUD_game_scene_background_gauge,image_HUD_game_scene_background_gauge) -- 1 draw call 11
    -- 绘制HUD缓入动画
    local obj = obj_HUD_game_scene_ease_in
    local image_sprite_sheet = image_sprite_sheet_announcer_game_scene_HUD_ease_in
    if obj[4] ~= 0 then
        image_sprite_sheet["sprite_batch"]:clear()
        draw_2d_image_sprite_batch(obj,image_sprite_sheet,obj[8])
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
        -- draw_2d_image_table(obj_HUD_game_scene_ease_in,image_table_announcer_game_scene_HUD_ease_in) -- 1 draw call 16
    end
    -- 绘制动态HUD
    image_sprite_sheet = image_sprite_sheet_HUD_game_scene_common
    image_sprite_sheet["sprite_batch"]:clear()
    local L_character = obj_char_game_scene_char_LP
    local R_character = obj_char_game_scene_char_RP
    -- match_point
    draw_2d_image_sprite_batch(obj_HUD_game_scene_match_point_LP,image_sprite_sheet,"HUD_match_point")
    draw_2d_image_sprite_batch(obj_HUD_game_scene_match_point_RP,image_sprite_sheet,"HUD_match_point")
    -- round_timer
    draw_game_scene_add_to_sprite_batch_round_timer(obj_HUD_game_scene_timer,image_sprite_sheet)
    -- round_win_mark
    draw_game_scene_add_to_sprite_batch_round_win_marks(
        obj_HUD_game_scene_win_marks_LP,image_sprite_sheet,"HUD_win_mark",WIN_MARK["L"]
    )
    draw_game_scene_add_to_sprite_batch_round_win_marks(
        obj_HUD_game_scene_win_marks_RP,image_sprite_sheet,"HUD_win_mark",WIN_MARK["R"]
    )
    -- health
    draw_game_scene_add_to_sprite_batch_linear_bars(
        obj_HUD_game_scene_health_bar_LP,image_sprite_sheet,"HUD_health_bar",
        L_character["health_gauge"][1]/L_character["health_gauge"][3]
    )
    draw_game_scene_add_to_sprite_batch_linear_bars(
        obj_HUD_game_scene_health_bar_RP,image_sprite_sheet,"HUD_health_bar",
        R_character["health_gauge"][1]/R_character["health_gauge"][3]
    )
    draw_game_scene_add_to_sprite_batch_linear_bars(
        obj_HUD_game_scene_health_bar_LP_fade,image_sprite_sheet,"HUD_health_bar",
        L_character["health_gauge"][2]/L_character["health_gauge"][3]
    )
    draw_game_scene_add_to_sprite_batch_linear_bars(
        obj_HUD_game_scene_health_bar_RP_fade,image_sprite_sheet,"HUD_health_bar",
        R_character["health_gauge"][2]/R_character["health_gauge"][3]
    )
    -- ability
    draw_game_scene_add_to_sprite_batch_linear_bars(
        obj_HUD_game_scene_ability_bar_LP,image_sprite_sheet,"HUD_ability_bar",
        L_character["ability_gauge"][1]/L_character["ability_gauge"][2]
    )
    draw_game_scene_add_to_sprite_batch_linear_bars(
        obj_HUD_game_scene_ability_bar_RP,image_sprite_sheet,"HUD_ability_bar",
        R_character["ability_gauge"][1]/R_character["ability_gauge"][2]
    )
    -- heat
    draw_game_scene_add_to_sprite_batch_linear_bars(
        obj_HUD_game_scene_heat_bar_LP,image_sprite_sheet,"HUD_heat_bar",
        L_character["heat_gauge"][1]/L_character["heat_gauge"][2]
    )
    draw_game_scene_add_to_sprite_batch_linear_bars(
        obj_HUD_game_scene_heat_bar_RP,image_sprite_sheet,"HUD_heat_bar",
        R_character["heat_gauge"][1]/R_character["heat_gauge"][2]
    )
    draw_game_scene_add_to_sprite_batch_heat_mark(
        obj_HUD_game_scene_heat_bar_LP,image_sprite_sheet,"HUD_heat_mark",
        L_character["heat_gauge"][1]*4/L_character["heat_gauge"][2]
    )
    draw_game_scene_add_to_sprite_batch_heat_mark(
        obj_HUD_game_scene_heat_bar_RP,image_sprite_sheet,"HUD_heat_mark",
        R_character["heat_gauge"][1]*4/R_character["heat_gauge"][2]
    )
    -- overdrive
    draw_game_scene_add_to_sprite_batch_overdrive_pie(
        obj_HUD_game_scene_overdrive_pie_LP,image_sprite_sheet,
        L_character["overdrive_gauge"][1]*6/L_character["overdrive_gauge"][2]
    )
    draw_game_scene_add_to_sprite_batch_overdrive_pie(
        obj_HUD_game_scene_overdrive_pie_RP,image_sprite_sheet,
        R_character["overdrive_gauge"][1]*6/R_character["overdrive_gauge"][2]
    )
    -- overdrive_text
    draw_2d_image_sprite_batch(
        obj_HUD_game_scene_overdrive_text_LP,image_sprite_sheet,"HUD_overdrive_text"
    )
    draw_2d_image_sprite_batch(
        obj_HUD_game_scene_overdrive_text_RP,image_sprite_sheet,"HUD_overdrive_text"
    )
    -- overdrive_timer
    draw_game_scene_add_to_sprite_batch_overdrive_timer(
        obj_HUD_game_scene_overdrive_timer_LP,image_sprite_sheet,L_character["overdrive_timer"]
    )
    draw_game_scene_add_to_sprite_batch_overdrive_timer(
        obj_HUD_game_scene_overdrive_timer_RP,image_sprite_sheet,R_character["overdrive_timer"]
    )
    -- risk
    draw_game_scene_add_to_sprite_batch_risk_bars(
        obj_HUD_game_scene_risk_LP,image_sprite_sheet,"HUD_risk_bar",
        L_character["risk_gauge"][1]*3/L_character["risk_gauge"][2]
    )
    draw_game_scene_add_to_sprite_batch_risk_bars(
        obj_HUD_game_scene_risk_RP,image_sprite_sheet,"HUD_risk_bar",
        R_character["risk_gauge"][1]*3/R_character["risk_gauge"][2]
    )
    -- positive_bonus_text
    draw_2d_image_sprite_batch(obj_HUD_game_scene_positive_bonus_text_LP,image_sprite_sheet,"HUD_positive_bouns_text_LP")
    draw_2d_image_sprite_batch(obj_HUD_game_scene_positive_bonus_text_RP,image_sprite_sheet,"HUD_positive_bouns_text_RP")
    love.graphics.draw(image_sprite_sheet["sprite_batch"])
    -- VFX_HUD
    draw_game_scene_char_LP_VFX_HUD()
    draw_game_scene_char_RP_VFX_HUD()
    -- 透过上帝光和HUD
    love.graphics.setColor(1,1,1,0.5)
    love.graphics.draw(DRAW_MAIN_CHARACTER_CANVAS) -- 1 draw call 13
    love.graphics.setColor(1,1,1,1)
    -- 绘制前侧挂件
    draw_game_scene_char_LP_attachment_front()
    draw_game_scene_char_RP_attachment_front()
    -- 绘制前侧VFX
    draw_game_scene_char_LP_VFX_front()
    draw_game_scene_char_RP_VFX_front()
    -- 绘制飞行道具
    draw_game_scene_char_LP_projectile_front()
    draw_game_scene_char_RP_projectile_front()
    -- 绘制wallbreak_前景
    draw_game_scene_stage_wallbreak_at_character_front()
    -- 绘制ease_in annoucer 和 HUD ease in
    obj = obj_annoucer_game_scene_act_common
    if obj[4] ~= 0 then
        image_sprite_sheet = image_sprite_sheet_announcer_game_scene_act_common
        image_sprite_sheet["sprite_batch"]:clear()
        draw_game_scene_act_common(obj_annoucer_game_scene_act_common,image_sprite_sheet)
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
    end
    obj = obj_annoucer_game_scene_act_num
    if obj[4] ~= 0 then
        image_sprite_sheet = image_sprite_sheet_table_announcer_game_scene_act_number[ROUND_COUNTER]
        image_sprite_sheet["sprite_batch"]:clear()
        draw_2d_image_sprite_batch(obj,image_sprite_sheet,obj[8])
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
    end
    obj = obj_annoucer_game_scene_lets_dance
    if obj[4] ~= 0 then
        image_sprite_sheet = image_sprite_sheet_announcer_game_scene_lets_dance
        image_sprite_sheet["sprite_batch"]:clear()
        draw_2d_image_sprite_batch(obj,image_sprite_sheet,obj[8])
        love.graphics.draw(image_sprite_sheet["sprite_batch"])
    end
    -- draw_game_scene_act_common(obj_annoucer_game_scene_act_common,image_table_announcer_game_scene_act_common)
    -- draw_2d_image_table(obj_annoucer_game_scene_act_num,image_table_announcer_game_scene_act_number[ROUND_COUNTER]) -- 1 draw call 15
    -- draw_2d_image_table(obj_annoucer_game_scene_lets_dance,image_table_announcer_game_scene_lets_dance) -- 1 draw call 17
    obj = obj_UI_game_scene_movie_cover
    image_sprite_sheet = image_sprite_sheet_UI_game_scene_movie_cover
    image_sprite_sheet["sprite_batch"]:clear()
    draw_2d_image_sprite_batch(obj,image_sprite_sheet,obj[8])
    love.graphics.setBlendMode("add")
    love.graphics.draw(image_sprite_sheet["sprite_batch"])
    love.graphics.setBlendMode("alpha")
    -- HUD_log
    draw_game_scene_HUD_log()
    -- DEBUG
    draw_game_scene_char_LP_hurtbox()
    draw_game_scene_char_RP_hurtbox()
    draw_game_scene_char_LP_pushbox()
    draw_game_scene_char_RP_pushbox()
    draw_game_scene_char_LP_hitbox()
    draw_game_scene_char_RP_hitbox()
    -- 绘制ease in black solid
    draw_solid(obj_UI_game_scene_black_solid)
end
-- x_y_z_opacity_sx_sy_r_f
function draw_game_scene_add_to_sprite_batch_round_timer(
    obj,image_sprite_sheet
)
    local x = draw_resolution_correction(obj[1])
    local y = draw_resolution_correction(obj[2])
    local r = obj[7]
    local sx = draw_resolution_correction(obj[5])
    local sy = draw_resolution_correction(obj[6])
    local opacity = obj[4]
    local quad_name_table = {
        "HUD_nums_0",
        "HUD_nums_1",
        "HUD_nums_2",
        "HUD_nums_3",
        "HUD_nums_4",
        "HUD_nums_5",
        "HUD_nums_6",
        "HUD_nums_7",
        "HUD_nums_8",
        "HUD_nums_9"
    }
    local frames = {}
    for i = 1,10,1 do
        frames[i] = image_sprite_sheet["frames"][quad_name_table[i]]
    end
    local quads = {}
    for i = 1,10,1 do
        quads[i] = love.graphics.newQuad(frames[i][1],frames[i][2],frames[i][3],frames[i][4],frames[i][5],frames[i][6])
    end
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,opacity)
    for i = 1,2,1 do
        image_sprite_sheet["sprite_batch"]:add(
            quads[ROUND_TIMER[i] + 1],x + draw_resolution_correction((i - 1)*23),y,r,sx,sy
        )
    end
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,1)
end
function draw_game_scene_add_to_sprite_batch_round_win_marks(
    obj,image_sprite_sheet,quad_name,mark_value
)
    local x = draw_resolution_correction(obj[1])
    local y = draw_resolution_correction(obj[2])
    local r = obj[7]
    local sx = draw_resolution_correction(obj[5])
    local sy = draw_resolution_correction(obj[6])
    local opacity = obj[4]
    local frame = image_sprite_sheet["frames"][quad_name]
    local quad = love.graphics.newQuad(frame[1],frame[2],frame[3],frame[4],frame[5],frame[6])
    local offset_counter = 0
    local full_count = math.floor(mark_value)
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,opacity)
    for i = 1,10,1 do
        if full_count >= 1 then
            image_sprite_sheet["sprite_batch"]:add(quad,x - offset_counter*15*sx,y + offset_counter*3*sy,r,sx,sy)
            full_count = full_count - 1
            offset_counter = offset_counter + 1
        else
            break
        end
    end
    -- 小数部分:整格都画完之后,按剩余值在 batch 里补一个半透明的 sprite
    local remain = mark_value - math.floor(mark_value)
    if remain > 0 and offset_counter < 10 then
        image_sprite_sheet["sprite_batch"]:setColor(1,1,1,opacity*remain)
        image_sprite_sheet["sprite_batch"]:add(quad,x - offset_counter*15*sx,y + offset_counter*3*sy,r,sx,sy)
    end
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,1)
end
function draw_game_scene_add_to_sprite_batch_linear_bars(
    obj,image_sprite_sheet,quad_name,
    percentage
)
    local x = draw_resolution_correction(obj[1])
    local y = draw_resolution_correction(obj[2])
    local r = obj[7]
    local sx = draw_resolution_correction(obj[5])
    local sy = draw_resolution_correction(obj[6])
    local opacity = obj[4]
    local frame = image_sprite_sheet["frames"][quad_name]
    local quad = love.graphics.newQuad(frame[1],frame[2],frame[3]*percentage,frame[4],frame[5],frame[6])
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,opacity)
    image_sprite_sheet["sprite_batch"]:add(quad,x,y,r,sx,sy)
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,1)
end
function draw_game_scene_add_to_sprite_batch_heat_mark(
    obj,image_sprite_sheet,quad_name,
    mark_value
)
    local x = draw_resolution_correction(obj[1])
    local y = draw_resolution_correction(obj[2])
    local r = obj[7]
    local sx = draw_resolution_correction(obj[5])
    local sy = draw_resolution_correction(obj[6])
    local opacity = obj[4]
    x = x + 97*sx
    y = y + 11*sy
    local frame = image_sprite_sheet["frames"][quad_name]
    local quad = love.graphics.newQuad(frame[1],frame[2],frame[3],frame[4],frame[5],frame[6])
    local offset_counter = 0
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,opacity)
    for i = 1,3,1 do
        if mark_value >= 1 then
            image_sprite_sheet["sprite_batch"]:add(quad,x + offset_counter*97*sx,y,r,-sx,sy)
            mark_value = mark_value - 1
            offset_counter = offset_counter + 1
        else
            break
        end
    end
    if mark_value >= 1 then
        x = draw_resolution_correction(obj[1])
        y = draw_resolution_correction(obj[2])
        image_sprite_sheet["sprite_batch"]:add(quad,x + 393*sx,y + 6*sy,r,-sx,sy)
    end
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,1)
end
function draw_game_scene_add_to_sprite_batch_overdrive_pie(
    obj,image_sprite_sheet,
    overdrive_value
)
    local x = draw_resolution_correction(obj[1])
    local y = draw_resolution_correction(obj[2])
    local r = obj[7]
    local sx = draw_resolution_correction(obj[5])
    local sy = draw_resolution_correction(obj[6])
    local opacity = obj[4]
    local quad_name_table = {
        "HUD_OD_pie_0",
        "HUD_OD_pie_1",
        "HUD_OD_pie_2",
        "HUD_OD_pie_3",
        "HUD_OD_pie_4",
        "HUD_OD_pie_5"
    }
    local frames = {}
    for i = 1,6,1 do
        frames[i] = image_sprite_sheet["frames"][quad_name_table[i]]
    end
    local quads = {}
    for i = 1,6,1 do
        quads[i] = love.graphics.newQuad(frames[i][1],frames[i][2],frames[i][3],frames[i][4],frames[i][5],frames[i][6])
    end
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,opacity)
    for i = 1,6,1 do
        if overdrive_value >= 1 then
            image_sprite_sheet["sprite_batch"]:add(quads[i],x,y,r,sx,sy)
            overdrive_value = overdrive_value - 1
        else
            image_sprite_sheet["sprite_batch"]:setColor(1,1,1,overdrive_value*opacity)
            image_sprite_sheet["sprite_batch"]:add(quads[i],x,y,r,sx,sy)
            break
        end
    end
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,1)
end
function draw_game_scene_add_to_sprite_batch_overdrive_timer(
    obj,image_sprite_sheet,time
)
    local x = draw_resolution_correction(obj[1])
    local y = draw_resolution_correction(obj[2])
    local r = obj[7]
    local sx = draw_resolution_correction(obj[5])
    local sy = draw_resolution_correction(obj[6])
    local opacity = obj[4]
    local quad_name_table = {
        "HUD_nums_0",
        "HUD_nums_1",
        "HUD_nums_2",
        "HUD_nums_3",
        "HUD_nums_4",
        "HUD_nums_5",
        "HUD_nums_6",
        "HUD_nums_7",
        "HUD_nums_8",
        "HUD_nums_9",
        "HUD_nums_colon"
    }
    local frames = {}
    for i = 1,11,1 do
        frames[i] = image_sprite_sheet["frames"][quad_name_table[i]]
    end
    local quads = {}
    for i = 1,11,1 do
        quads[i] = love.graphics.newQuad(frames[i][1],frames[i][2],frames[i][3],frames[i][4],frames[i][5],frames[i][6])
    end
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,opacity)
    for i = 1,2,1 do
        image_sprite_sheet["sprite_batch"]:add(quads[time[i] + 1],x + draw_resolution_correction((i - 1)*27),y,r,sx,sy)
    end
    for i = 1,2,1 do
        image_sprite_sheet["sprite_batch"]:add(
            quads[time[i + 2] + 1],x + draw_resolution_correction((i - 1)*27 + 72),y,r,sx,sy
        )
    end
    image_sprite_sheet["sprite_batch"]:add(quads[11],x + draw_resolution_correction(49),y,r,sx,sy)
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,1)
end
function draw_game_scene_add_to_sprite_batch_risk_bars(
    obj,image_sprite_sheet,quad_name,
    risk_value
)
    local x = draw_resolution_correction(obj[1])
    local y = draw_resolution_correction(obj[2])
    local r = obj[7]
    local sx = draw_resolution_correction(obj[5])
    local sy = draw_resolution_correction(obj[6])
    local opacity = obj[4]
    local frame = image_sprite_sheet["frames"][quad_name]
    local quad = love.graphics.newQuad(frame[1],frame[2],frame[3],frame[4],frame[5],frame[6])
    local offset_counter = 0
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,opacity)
    for i = 1,3,1 do
        if risk_value >= 1 then
            image_sprite_sheet["sprite_batch"]:add(quad,x - offset_counter*30*sx,y,r,sx,sy)
            risk_value = risk_value - 1
            offset_counter = offset_counter + 1
        else
            image_sprite_sheet["sprite_batch"]:setColor(1,1,1,risk_value*opacity)
            image_sprite_sheet["sprite_batch"]:add(quad,x - offset_counter*30*sx,y,r,sx,sy)
            break
        end
    end
    image_sprite_sheet["sprite_batch"]:setColor(1,1,1,1)
end
function draw_game_scene_act_common(obj,image_sprite_sheet)
    local f = obj[8]
    local opacity = obj[4]
    if opacity == 0 then
        return
    end
    if image_sprite_sheet["frames"][f] == nil then
        f = 50
    end
    draw_2d_image_sprite_batch(obj,image_sprite_sheet,f)
end
-- ===== 联机状态 HUD(文字绘制) =====
-- 对外只有两个全局: load_game_scene_HUD_log_font(load_function.lua 调), draw_game_scene_HUD_log(绘制入口)
-- 其余都是本文件 local; update_game_scene_HUD_log(main_blocks.lua) 只往 obj_HUD_game_scene_log 写
-- text_status / text_rb / text_ping 三个值, 文案拼接和排版都在这里
-- 字体: Noto Sans SC(与思源黑体同一套字形), 按顺序找第一个存在的文件
-- NotoSansSC-Medium.ttf 是从可变字体固定成 wght=500 的静态版本(LÖVE 读可变字体只会用默认的 Thin)
local HUD_LOG_FONT_PATHS = {
    "asset/game_scene/common/font/NotoSansSC-Medium.ttf",
    "asset/game_scene/common/font/SourceHanSansSC-Medium.otf",
    "asset/game_scene/common/font/SourceHanSansSC-Regular.otf",
    "asset/game_scene/common/font/SourceHanSansSC-Regular.ttf"
}
local HUD_LOG_FONT_SIZE = 18       -- 以 1600x900 为基准的字号
local HUD_LOG_GAP = 36             -- 栏与栏之间的间距(1600 基准)
local HUD_LOG_LABEL_GAP = 6        -- "ROLLBACK"/"PING" 和数值之间的间距(1600 基准)
local HUD_LOG_OUTLINE = 0.75       -- 描边粗细(1600 基准, 1600x900 下约 1px)
-- 文案(只有英文); *_sample 是排版用的"最宽值", 用来预留每一栏的宽度
local HUD_LOG_LABELS = {
    connected = "CONNECTED",
    reconnecting = "RECONNECTING",
    timeout = "DISCONNECTED",
    desync = "DESYNC",
    rollback = "ROLLBACK",
    rollback_value = "%dF",
    rollback_sample = "99F",
    ping = "PING",
    ping_value = "%dms",
    ping_none = "--",
    ping_sample = "999ms"
}
local HUD_LOG_STATUS_KEYS = {"connected","reconnecting","timeout","desync"}
-- 状态文字颜色: 已连接=绿, 正在重连=黄, 已断连/同步错误=红
local HUD_LOG_STATUS_COLOR = {
    connected = {0.45,1.00,0.55},
    reconnecting = {1.00,0.85,0.30},
    timeout = {1.00,0.40,0.40},
    desync = {1.00,0.40,0.40}
}
-- 缓存
local hud_log_font_data = nil      -- 字体文件数据(找不到时为 nil, 用 LÖVE 默认字体)
local hud_log_font = nil           -- 当前字号的 Font
local hud_log_font_px = nil
local hud_log_layout = nil         -- 排版结果(字体/窗口宽度变了才重算)
local hud_log_text = {status = nil, rb = nil, ping = nil, rb_str = nil, ping_str = nil}
function load_game_scene_HUD_log_font()
    if hud_log_font_data ~= nil then
        return
    end
    for i = 1,#HUD_LOG_FONT_PATHS do
        local path = HUD_LOG_FONT_PATHS[i]
        if love.filesystem.getInfo(path) ~= nil then
            hud_log_font_data = love.filesystem.newFileData(path)
            return
        end
    end
    print("[HUD_log] 找不到字体文件, 联机状态 HUD 退回 LÖVE 默认字体: " .. HUD_LOG_FONT_PATHS[1])
end
-- 字号跟着窗口宽度走; 分辨率变了才重建
local function get_hud_log_font()
    local px = math.max(8,math.floor(draw_resolution_correction(HUD_LOG_FONT_SIZE) + 0.5))
    if hud_log_font == nil or hud_log_font_px ~= px then
        if hud_log_font_data ~= nil then
            hud_log_font = love.graphics.newFont(love.font.newRasterizer(hud_log_font_data,px))
        else
            hud_log_font = love.graphics.newFont(px)
        end
        hud_log_font_px = px
    end
    return hud_log_font
end
-- 三栏固定排版: [状态(栏内居中)] [ROLLBACK + 数值] [PING + 数值]
-- 每栏宽度按"最宽的可能值"预留, 整组在屏幕水平居中;
-- 数值左对齐从固定位置开始写, 状态/数字变化只影响自己那一栏, 其它栏不会跟着移动
local function get_hud_log_layout(font)
    local w = love.graphics.getWidth()
    local layout = hud_log_layout
    if layout ~= nil and layout.font == font and layout.w == w then
        return layout
    end
    local labels = HUD_LOG_LABELS
    local status_w = 0
    for i = 1,#HUD_LOG_STATUS_KEYS do
        status_w = math.max(status_w,font:getWidth(labels[HUD_LOG_STATUS_KEYS[i]]))
    end
    local gap = draw_resolution_correction(HUD_LOG_GAP)
    local label_gap = draw_resolution_correction(HUD_LOG_LABEL_GAP)
    local rb_label_w = font:getWidth(labels.rollback)
    local rb_w = rb_label_w + label_gap + font:getWidth(labels.rollback_sample)
    local ping_label_w = font:getWidth(labels.ping)
    local ping_w = ping_label_w + label_gap + font:getWidth(labels.ping_sample)
    local total = status_w + gap + rb_w + gap + ping_w
    local x0 = (w - total)/2
    local rb_x = x0 + status_w + gap
    local ping_x = rb_x + rb_w + gap
    -- 取整到像素, 文字不会发糊
    layout = {
        font = font,
        w = w,
        status_x = math.floor(x0 + 0.5),
        status_w = math.floor(status_w + 0.5),
        rb_x = math.floor(rb_x + 0.5),
        rb_value_x = math.floor(rb_x + rb_label_w + label_gap + 0.5),
        ping_x = math.floor(ping_x + 0.5),
        ping_value_x = math.floor(ping_x + ping_label_w + label_gap + 0.5)
    }
    hud_log_layout = layout
    return layout
end
-- 数值有变化才重新拼字符串(项目开了 nuGC, 避免每帧 string.format)
local function refresh_hud_log_text(status,rb,ping)
    local cache = hud_log_text
    if cache.status == status and cache.rb == rb and cache.ping == ping and cache.rb_str ~= nil then
        return cache
    end
    cache.status = status
    cache.rb = rb
    cache.ping = ping
    cache.rb_str = string.format(HUD_LOG_LABELS.rollback_value,rb)
    if ping ~= nil then
        cache.ping_str = string.format(HUD_LOG_LABELS.ping_value,ping)
    else
        cache.ping_str = HUD_LOG_LABELS.ping_none
    end
    return cache
end
-- 带黑色描边写一段字(align 为 nil 时左对齐 print, 否则在 limit 宽度内 printf)
local function draw_hud_log_outlined(text,x,y,limit,align,o,r,g,b,opacity)
    love.graphics.setColor(0,0,0,0.8*opacity)
    if align == nil then
        love.graphics.print(text,x - o,y)
        love.graphics.print(text,x + o,y)
        love.graphics.print(text,x,y - o)
        love.graphics.print(text,x,y + o)
        love.graphics.setColor(r,g,b,opacity)
        love.graphics.print(text,x,y)
    else
        love.graphics.printf(text,x - o,y,limit,align)
        love.graphics.printf(text,x + o,y,limit,align)
        love.graphics.printf(text,x,y - o,limit,align)
        love.graphics.printf(text,x,y + o,limit,align)
        love.graphics.setColor(r,g,b,opacity)
        love.graphics.printf(text,x,y,limit,align)
    end
end
-- 屏幕中央下方: 连接状态 / 回滚帧数 / 延迟 三项分开画
function draw_game_scene_HUD_log()
    local obj = obj_HUD_game_scene_log
    if obj == nil or obj[4] == 0 or obj["text_status"] == nil then
        return
    end
    local opacity = obj[4]
    local status = obj["text_status"]
    local text = refresh_hud_log_text(status,obj["text_rb"],obj["text_ping"])
    local font = get_hud_log_font()
    local layout = get_hud_log_layout(font)
    local y = math.floor(draw_resolution_correction(obj[2]) + 0.5)
    local o = math.max(1,math.floor(draw_resolution_correction(HUD_LOG_OUTLINE) + 0.5))
    local c = HUD_LOG_STATUS_COLOR[status]
    local prev_font = love.graphics.getFont()
    love.graphics.setFont(font)
    -- 连接状态(栏内居中)
    draw_hud_log_outlined(HUD_LOG_LABELS[status],layout.status_x,y,layout.status_w,"center",o,c[1],c[2],c[3],opacity)
    -- 回滚帧数
    draw_hud_log_outlined(HUD_LOG_LABELS.rollback,layout.rb_x,y,nil,nil,o,1,1,1,opacity)
    draw_hud_log_outlined(text.rb_str,layout.rb_value_x,y,nil,nil,o,1,1,1,opacity)
    -- 延迟
    draw_hud_log_outlined(HUD_LOG_LABELS.ping,layout.ping_x,y,nil,nil,o,1,1,1,opacity)
    draw_hud_log_outlined(text.ping_str,layout.ping_value_x,y,nil,nil,o,1,1,1,opacity)
    love.graphics.setColor(1,1,1,1)
    love.graphics.setFont(prev_font)
end
-- glsl_draws
-- VFX
function draw_VFX_game_scene_partical_3d_canvas(obj_VFX,shader,time,opacity)
    -- DRAW_VFX_PARTICAL_3D_CANVAS 固定贴在 (0,0),不随摄像机移动。
    -- 每次绘制都把摄像机位置与特效平面 z 送进 shader,由 shader 重建世界空间粒子场,
    -- 因此摄像机横移/推拉时粒子会产生真实视差,而画面四周永远是满的。
    -- obj_VFX[3] 是特效所在的世界平面 z
    -- time 是逻辑帧计数(顿帧时调用方不推进它,闪烁也会跟着冻结)
    -- opacity 是整体不透明度(亮度包络)
    -- 这版 LOVE 的 Shader:send 不接受「多个数字」形式,vec 必须给表;
    -- 下面两张表复用同一份,避免每帧新建(项目开了 nuGC)
    local obj_camera = obj_stage_game_scene_camera
    local camera_pos = {obj_camera[1],obj_camera[2],obj_camera[3]}
    local width,height = DRAW_VFX_PARTICAL_3D_CANVAS:getDimensions()
    local partical_3d_res = {width,height}
    love.graphics.setCanvas(DRAW_VFX_PARTICAL_3D_CANVAS)
    love.graphics.clear(0,0,0,0)
    love.graphics.setShader(shader)
    shader:send("time",time)
    shader:send("opacity",opacity)
    shader:send("camera_pos",camera_pos)
    shader:send("anchor_z",obj_VFX[3])
    shader:send("resolution",partical_3d_res)
    love.graphics.rectangle("fill",0,0,width,height)
    love.graphics.setShader()
    love.graphics.setCanvas()
    love.graphics.setBlendMode("add")
    love.graphics.setColor(1,1,1,1)
    love.graphics.draw(DRAW_VFX_PARTICAL_3D_CANVAS)
    love.graphics.setBlendMode("alpha")
end
function draw_VFX_game_scene_partical_3d_counter_opacity(frame)
    -- partical_ver1_counter:12 帧渐入 + 24 帧渐出,总共 36 帧
    -- (_VFX.lua 里 counter 粒子 VFX 的 life / 帧动画长度也同步改成 36)
    return math.min(1.00,math.max(0.00,(24 - frame)/24))*0.425
end
function draw_VFX_game_scene_char_FD_block(shader,obj_VFX,opacity)
    -- VFX:FD 屏障(FD_bubble 球罩 + block_FD 命中环,同一个 shader 画)
    -- 半径 / 环位置按设计像素送,和 overdrive / burst shockwave 同一套坐标约定。
    -- opacity:整体透明度(命中时的包络 / 常驻时的渐入);
    -- 命中环的半径与峰值由 VFX 每帧从 8 帧表插值好放在 obj_VFX 上,这里直接送。
    if opacity <= 0.0 then
        return
    end
    local config = FD_BLOCK_VFX_CONFIG
    local obj_camera = obj_stage_game_scene_camera
    local width,height = love.graphics.getDimensions()
    local projection = draw_resolution_correction(800)/(obj_VFX[3] - obj_camera[3])
    local coords = draw_3d_point_to_2D(obj_camera,obj_VFX)
    local radius = config.base_radius*projection
    local center = {coords[1] + obj_VFX[5]*radius,coords[2] + obj_VFX[6]*radius}
    -- 球罩呼吸用 VFX 自己的帧计数(obj_VFX 上没有 age 字段,曾经恒为 0 -> 呼吸不动)
    shader:send("time",obj_VFX["frame_age"] or 0)
    shader:send("opacity",opacity)
    shader:send("center",center)
    shader:send("radius",radius)
    shader:send("resolution",{width,height})
    shader:send("tint",config.color)
    shader:send("bubble_size",config.bubble_size)
    shader:send("bubble_edge",config.bubble_edge)
    shader:send("bubble_power",config.bubble_power)
    shader:send("bubble_brightness",config.bubble_brightness)
    shader:send("bubble_inner_size",config.bubble_inner_size)
    shader:send("bubble_inner_feather",config.bubble_inner_feather)
    shader:send("bubble_inner_brightness",config.bubble_inner_brightness)
    shader:send("bubble_highlight",config.bubble_highlight)
    shader:send("bubble_wobble",config.bubble_wobble)
    shader:send("bubble_wobble_frequency",config.bubble_wobble_frequency)
    shader:send("impact_radius",obj_VFX["impact_radius"] or 0.0)
    shader:send("impact_alpha",obj_VFX["impact_alpha"] or 0.0)
    shader:send("impact_width",config.impact_width)
    shader:send("impact_inner_feather",config.impact_inner_feather)
    shader:send("impact_opacity",config.impact_opacity)
    -- add 混合:屏障是纯发光
    love.graphics.setBlendMode("add")
    love.graphics.setColor(1,1,1,1)
    love.graphics.setShader(shader)
    love.graphics.rectangle("fill",0,0,width,height)
    love.graphics.setShader()
    love.graphics.setBlendMode("alpha")
end
function draw_VFX_game_scene_overdrive_badge_partical(
    obj_VFX,shockwave_shader,particle_shader,frame,opacity
)
    local obj_camera = obj_stage_game_scene_camera
    local width,height = love.graphics.getDimensions()
    local coords = draw_3d_point_to_2D(obj_camera,obj_VFX)
    local projection = draw_resolution_correction(800)/(obj_VFX[3] - obj_camera[3])
    local radius = 500*projection
    local config = OVERDRIVE_BADGE_PARTICAL_CONFIG
    local particle_mesh = image_mesh_VFX_game_scene_overdrive_badge_partical
    love.graphics.setBlendMode("add")
    love.graphics.setColor(1,1,1,1)
    -- 粒子:收缩段(phase 0)与爆发段(phase 1)在 28-29 帧重叠
    if frame <= 29 or frame >= 28 then
        particle_shader:send("time",frame)
        particle_shader:send("opacity",opacity)
        particle_shader:send("center",coords)
        particle_shader:send("radius",radius)
        particle_shader:send("scale_anim",obj_VFX["scale_anim"])
        particle_shader:send("size_scale",config.size_scale)
        particle_shader:send("spin_scale",config.spin_scale)
        particle_shader:send("trail_scale",config.trail_scale)
        particle_shader:send("start_radius_min",config.converge_start_min)
        particle_shader:send("start_radius_max",config.converge_start_max)
        particle_shader:send("target_radius_ratio",config.converge_target)
        love.graphics.setShader(particle_shader)
        if frame <= 29 then
            particle_shader:send("phase",0)
            love.graphics.draw(particle_mesh)
        end
        if frame >= 28 then
            particle_shader:send("phase",1)
            love.graphics.draw(particle_mesh)
        end
    end
    -- 冲击波 / 向内收束充能波 / 中心闪光 / 蓄力光
    love.graphics.setShader(shockwave_shader)
    shockwave_shader:send("time",frame)
    shockwave_shader:send("opacity",opacity)
    shockwave_shader:send("center",coords)
    shockwave_shader:send("radius",radius)
    shockwave_shader:send("resolution",{width,height})
    shockwave_shader:send("shockwave_radius_start",config.shockwave_radius_start)
    shockwave_shader:send("shockwave_radius_grow",config.shockwave_radius_grow)
    shockwave_shader:send("shockwave_width_base",config.shockwave_width_base)
    shockwave_shader:send("shockwave_width_grow",config.shockwave_width_grow)
    shockwave_shader:send("shockwave_brightness",config.shockwave_brightness)
    shockwave_shader:send("charge_brightness",config.charge_brightness)
    shockwave_shader:send("charge_radius_start",config.charge_radius_start)
    shockwave_shader:send("charge_radius_end",config.charge_radius_end)
    shockwave_shader:send("charge_width_start",config.charge_width_start)
    shockwave_shader:send("charge_width_end",config.charge_width_end)
    shockwave_shader:send("charge_count",config.charge_count)
    shockwave_shader:send("charge_speed",config.charge_speed)
    shockwave_shader:send("charge_softness",config.charge_softness)
    love.graphics.rectangle("fill",0,0,width,height)
    love.graphics.setColor(1,1,1,1)
    love.graphics.setBlendMode("alpha")
    love.graphics.setShader()
end
-- projectile
function draw_projectile_game_scene_burst_shockwave(shader,obj_projectile,frame,opacity)
    -- projectile:burst shockwave —— 程序化冲击波飞行道具的全屏绘制入口
    -- 和 overdrive badge 的冲击波同一套坐标约定:shader 内部把屏幕像素换算成
    -- 1600x900 设计坐标,center / radius 都按设计像素送,所以分辨率变化不用重算。
    -- 数值全部来自 BURST_SHOCKWAVE_PROJECTILE_CONFIG。
    local config = BURST_SHOCKWAVE_PROJECTILE_CONFIG
    local obj_camera = obj_stage_game_scene_camera
    local width,height = love.graphics.getDimensions()
    local projection = draw_resolution_correction(800)/(obj_projectile[3] - obj_camera[3])
    local coords = draw_3d_point_to_2D(obj_camera,obj_projectile)
    shader:send("time",frame)
    shader:send("life",config.life)
    shader:send("opacity",opacity)
    shader:send("center",coords)
    shader:send("radius",config.radius*projection)
    shader:send("resolution",{width,height})
    shader:send("tint",config.color)
    shader:send("shockwave_radius_start",config.radius_start)
    shader:send("shockwave_radius_grow",config.radius_grow)
    shader:send("shockwave_width_base",config.width_base)
    shader:send("shockwave_width_grow",config.width_grow)
    shader:send("shockwave_brightness",config.brightness)
    shader:send("shockwave_echo_scale",config.echo_scale)
    shader:send("shockwave_echo_strength",config.echo_strength)
    shader:send("shockwave_flash_strength",config.flash_strength)
    shader:send("shockwave_flash_size",config.flash_size)
    shader:send("shockwave_fade_power",config.fade_power)
    -- add 混合:冲击波是纯发光,黑的地方叠不脏画面
    love.graphics.setBlendMode("add")
    love.graphics.setColor(1,1,1,1)
    love.graphics.setShader(shader)
    love.graphics.rectangle("fill",0,0,width,height)
    love.graphics.setShader()
    love.graphics.setBlendMode("alpha")
end
