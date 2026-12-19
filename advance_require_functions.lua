local INIT_LOAD_FUNCTION_MODULE_TABLE = {
    "scenes.disclaimer_and_logos_scene.load_function",
    "scenes.disclaimer_and_logos_scene.init",
    "scenes.start_scene.load_function",
    "scenes.start_scene.init",
    "scenes.char_select_scene.load_function",
    "scenes.char_select_scene.init",
    "scenes.game_scene._common.load_function",
    "scenes.game_scene._common.init"
}
function require_init_load_function()
    for i = 1,#INIT_LOAD_FUNCTION_MODULE_TABLE do
        require(INIT_LOAD_FUNCTION_MODULE_TABLE[i])
    end
end
function require_load_all_in_folder(folder)
    -- 获取文件夹内的所有文件和子文件夹
    local files = love.filesystem.getDirectoryItems(folder)
    for i = 1,#files do
        local file = files[i]
        local filePath = folder .. "/" .. file
        -- 检查是否是文件
        if love.filesystem.getInfo(filePath,"file") then
            -- 检查扩展名是否是 .lua
            if file:sub(-4) == ".lua" then
                -- 动态加载文件，去掉 .lua 扩展名
                local moduleName = filePath:gsub("%.lua$",""):gsub("/",".")
                require(moduleName)
            end
        elseif love.filesystem.getInfo(filePath,"directory") then
            -- 如果是子文件夹，递归加载
            require_load_all_in_folder(filePath)
        end
    end
end
function require_unload_by_prefix(prefix)
    for name,_ in pairs(package.loaded) do
        if name:sub(1,#prefix) == prefix then
            package.loaded[name] = nil
        end
    end
    for i = 1,#INIT_LOAD_FUNCTION_MODULE_TABLE do
        local name = INIT_LOAD_FUNCTION_MODULE_TABLE[i]
        if name:sub(1,#prefix) == prefix then
            load_sys_require_queue_push_module(name)
        end
    end
end
