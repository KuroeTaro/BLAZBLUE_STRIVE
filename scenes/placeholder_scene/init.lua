-- 占位场景: 对象/动画/资源全部为空
function load_placeholder_scene_obj()
end
function preset_placeholder_scene()
    -- 空功能: 保持标准 load scene 流程
end
function unload_placeholder_scene_all()
    for key in pairs(_G) do
        if string.find(key,"placeholder_scene") then
            _G[key] = nil
        end
    end
    unrequire_prefix("scenes/placeholder_scene")
    unrequire_prefix("threads/placeholder_scene")
end
