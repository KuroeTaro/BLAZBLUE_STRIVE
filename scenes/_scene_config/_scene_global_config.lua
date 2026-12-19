-- global
JSON = require("dkjson")
FPS = love.timer.getFPS()
FRAMES_DRAWN = 0
SCENE_TIMER = 0
GAME_MODE = -1 -- -1.非游戏场景 0.训练模式 1.本地多人 2.在线多人 3.回放模式
DEBUG_MODE = 1 -- -1.非DEBUG模式 0.DEBUG模式测试例运行 1.DEBUG模式现实游戏
CHAR_SELECT_LR = {}
CHAR_SELECT_LR["L"] = 4
CHAR_SELECT_LR["R"] = 5
CONTROL_METHOD = {}
CONTROL_METHOD["L"] = 1
CONTROL_METHOD["R"] = 1