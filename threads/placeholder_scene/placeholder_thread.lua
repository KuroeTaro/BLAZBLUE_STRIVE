-- 占位场景没有资源: 推一个空表, 让 load_scene 的线程流程正常结束
local thread_data = {}
love.thread.getChannel('thread_data_1'):push(thread_data)
