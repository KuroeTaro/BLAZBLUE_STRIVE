@echo off
rem ============================================================
rem BLAZBLUE_STRIVE 联机测试启动脚本 —— R 侧
rem 用于另一台机器(非 Tailscale 地址 100.64.35.24 的那台)。
rem 双击直接运行,会用 --side=R 参数启动 love2d,
rem main.lua 的 love.load 会据此把 NETWORK_MATCH_SIDE 覆盖成 "R",
rem 不需要手动改 scenes/_scene_config/_game_scenel_config.lua。
rem ============================================================
rem 如果双击后黑窗口一闪而过或提示"不是内部或外部命令",
rem 说明你的系统 PATH 里没有 love2d 的可执行文件,
rem 把下面这一行注释掉(行首加 rem),改用下面被注释的那一行,
rem 换成你本机实际安装的 love.exe 完整路径。
love "%~dp0" --side=R
rem "C:\Program Files\LOVE\love.exe" "%~dp0" --side=R
pause
