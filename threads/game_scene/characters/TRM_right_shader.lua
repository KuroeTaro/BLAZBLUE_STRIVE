require "love.filesystem"
local thread_text = {}
local thread_common = require "threads/thread_common"
thread_common.read_text_list({
    "shaders/characters/TRM/6SP_P_arua.glsl",
    "shaders/characters/TRM/5UA_partical_shockwave.glsl",
    "shaders/characters/TRM/5UA_partical_particle.glsl"
},thread_text)
love.thread.getChannel('thread_data_17'):push({["__text"] = thread_text})