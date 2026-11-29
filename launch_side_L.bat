@echo off
rem ============================================================
rem BLAZBLUE_STRIVE 联机测试启动脚本 —— L 侧
rem 用于 Tailscale 地址 100.64.35.24 这台机器(当前这台默认就是)。
rem 双击直接运行,会用 --side=L 参数启动 love2d。
rem _game_scenel_config.lua 里默认值本来就是 L,这个脚本主要是为了
rem 和 launch_side_R.bat 配套、保持两边启动方式一致,方便以后交换角色测试。
rem ============================================================
rem 如果双击后黑窗口一闪而过或提示"不是内部或外部命令",
rem 说明你的系统 PATH 里没有 love2d 的可执行文件,
rem 把下面这一行注释掉(行首加 rem),改用下面被注释的那一行,
rem 换成你本机实际安装的 love.exe 完整路径。
love "%~dp0" --side=L
rem "C:\Program Files\LOVE\love.exe" "%~dp0" --side=L
pause
