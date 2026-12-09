-- 占位场景: 对象/动画/资源全部为空
-- 场景本身只是壳, 真正开发的是 scenes/placeholder_scene/blocks/ 下的 update_block
function load_placeholder_scene_obj()
end
function preset_placeholder_scene()
    require("scenes/placeholder_scene/block")
    -- 开发时可以用 NETWORK_PLACEHOLDER_BLOCK=<名字> 直接进指定 block
    local name = os.getenv("NETWORK_PLACEHOLDER_BLOCK")
    if name ~= nil and name ~= "" then
        DEV_placeholder_block_load_name(name)
    else
        DEV_placeholder_block_load(1)
    end
end
