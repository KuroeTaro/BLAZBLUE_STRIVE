-- 占位场景: 没有资源/没有逻辑, 只在开发模式下用来占位和做场景跳转
function load_placeholder_scene_require()
    require_queue_push_folder("scenes/placeholder_scene")
end
function load_placeholder_scene_prep()
    load_placeholder_scene_require()
    THREAD_TABLE = {"threads/placeholder_scene/placeholder_thread.lua"}
    THREAD_AMOUNT = 1
    THREAD_ONCE_TABLE = {false}
    ASSET_DATA = {}
    ORDER_LOAD_TABLE = {"order_load_placeholder_scene"}
    CURRENT_ORDER_TABLE = {1}
    ORDER_SIZE_TABLE = {1}
    LOAD_ONCE_TABLE = {false}
    LOADING_FUNCTION_AMOUNT = 1
    NEXT_UPDATE_BLOCK = "update_placeholder_scene_main"
    NEXT_DRAW_BLOCK = "draw_placeholder_scene_main"
    NEXT_PRESET = "preset_placeholder_scene"
end
function order_load_placeholder_scene(load_order)
    local switch =
    {
        [1] = function()
            load_placeholder_scene_obj()
        end
    }
    local this_function = switch[load_order]
    if this_function then this_function() end
end
