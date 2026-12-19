-- setup force hot compilation
require("jit.opt").start("hotloop=1","hotexit=120")
---- include required modules
require("advance_require_functions")
require("draw_general_use_functions")
require_load_all_in_folder("update_general_use_functions")
require_load_all_in_folder("scenes/load_scene")
require_init_load_function()
-- int main()/mandatory entry point
function love.run()
	if love.load then love.load(love.arg.parseGameArguments(arg),arg) end
	-- We don't want the first frame's dt to include time taken by love.load.
	if love.timer then love.timer.step() end
	local UPDATE_RATE = 60
	local DRAW_RATE = 120
	local dt = 0
	local LFRST = 1/UPDATE_RATE --logic frame rate stabilization timer
	local GFRST = 1/DRAW_RATE --graphic frame rate stabilization timer
	local LAST_SLEEP = 0
	-- Main loop time.
	return function()
		-- Process events.
		if love.event then
			love.event.pump()
			for name,a,b,c,d,e,f in love.event.poll() do
				if name == "quit" then
					if not love.quit or not love.quit() then
						return a or 0
					end
				end
				love.handlers[name](a,b,c,d,e,f)
			end
		end
		-- Update dt,as we'll be passing it to update
		dt = love.timer.step()
		LFRST = LFRST + dt
		GFRST = GFRST + dt
		-- Call update and draw
		if LFRST >= 1/UPDATE_RATE then
			if love.update then love.update() end -- will pass 0 if love.timer is disabled
			LFRST = LFRST%(1/UPDATE_RATE)
		end
		if GFRST >= 1/DRAW_RATE then
			if love.draw then love.draw() end
			love.graphics.present()
			GFRST = GFRST%(1/DRAW_RATE)
		end
		LAST_SLEEP = math.max(0,(1/DRAW_RATE - GFRST))
		if love.timer then love.timer.sleep(LAST_SLEEP) end
	end
end
function love.load()
	-- 启动时的暖机(见 update_general_use_functions/warm_up.lua)
	init_warm_up()
	-- 所有可调配置都在 scenes/_scene_config 下,启动时一次性全部加载
	require_load_all_in_folder("scenes/_scene_config")
	-- init_input_sys
	init_input_sys()
	-- read save data
	read_audio_volume_config()
	read_game_duration()
	get_current_resolution()
	modify_quit_game_reocrd()
	-- init_load_sys
	THREAD_TABLE = {}
	THREAD_AMOUNT = 0
	THREAD_ONCE_TABLE = {}
	ASSET_DATA = {}
	ORDER_LOAD_TABLE = {}
	ORDER_SIZE_TABLE = {}
	LOAD_ONCE_TABLE = {}
	LOADING_FUNCTION_AMOUNT = 0
	-- load_scene
	LOAD_SCENE_AUDIO_PLAYED_ONCE = false
	-- 函数名字符串,由 load_scene 从 _G 取(disclaimer 的 prep 也会再设一次)
	NEXT_UPDATE_BLOCK = "update_disclaimer_and_logos_scene_main"
	NEXT_DRAW_BLOCK = "draw_disclaimer_and_logos_scene_main"
	NEXT_PRESET = "preset_disclaimer_and_logos_scene"
	--	general_scene_global_variable
	FRAMES_DRAWN = 0
	SCENE_TIMER = 0
---------------------------------------------------
	CURRENT_UPDATE_BLOCK = update_load_scene_load_pre_timer
	CURRENT_DRAW_BLOCK = function() end
end
function love.update()
	-- http://127.0.0.1:8000
	require("lovebird").update()
	set_nuGC(0.001,32,true)
	-- trainning_mode_debug_low_ver
	-- change_later
	debug_set_pause()
	debug_set_show_info()
	debug_set_show_hitbox()
	debug_set_hot_update()
	debug_set_jump_breakpoint()
	debug_set_toggle()
	debug_set_counter()
	debug_set_height()
	debug_set_block()
	debug_set_recovery()
	debug_set_throw_clash()
	debug_set_spawn_pos()
	-- input
	update_input_sys()
	if not DEBUG_PAUSE then
		update_record_game_duration()
		CURRENT_UPDATE_BLOCK()
	end
	FPS = love.timer.getFPS()
	FRAMES_DRAWN = FRAMES_DRAWN + 1
end
function love.draw()
	love.graphics.clear(7/255,19/255,31/255,1)
	CURRENT_DRAW_BLOCK()
	if DEBUG_INFO_SHOWS then
		love.graphics.setColor(0,0,0,0.5)
		debug_draw_debug_info_all(2,2)
		debug_draw_debug_info_all(0,2)
		debug_draw_debug_info_all(2,0)
		debug_draw_debug_info_all(0,0)
		love.graphics.setColor(1,1,1,1)
		debug_draw_debug_info_all(1,1)
	end
end