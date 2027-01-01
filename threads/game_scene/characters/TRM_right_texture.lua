local thread_text = {}
local thread_data = {}
local load_universal_name_table = {
    "0_air_Launcher_teched",
    "0_air_Launcher_teching",
    "0_crouch_hurt",
    "0_general_hurt_falled_knockout",
    "0_general_hurt_hard_knockdown_down",
    "0_general_hurt_hard_knockdown_head_down",
    "0_general_hurt_hard_knockdown_up",
    "0_general_hurt_hard_knockdown_wallstick_ground",
    "0_general_hurt_hard_recovery_down",
    "0_general_hurt_hard_recovery_up",
    "0_general_hurt_hard_recovery_wallstick_ground",
    "0_general_hurt_launched_float",
    "0_general_hurt_launched_groundbounce",
    "0_general_hurt_launched_high",
    "0_general_hurt_launched_low",
    "0_general_hurt_launched_mid_hori_heavy",
    "0_general_hurt_launched_mid_up",
    "0_general_hurt_launched_rolling",
    "0_general_hurt_launched_rotate",
    "0_general_hurt_launched_wallbounce",
    "0_general_hurt_semi_launched_mid",
    "0_general_hurt_semi_launched_rotate",
    "0_general_hurt_soft_knockdown_wallstick_air",
    "0_general_hurt_soft_recovery_ground",
    "0_general_hurt_soft_recovery_wallstick_air",
    "0_ground_Launcher_teched",
    "0_ground_Launcher_teching",
    "0_stand_hurt_high",
    "0_stand_hurt_low",
    "0_stand_hurt_mid",
    "0_wallbreak_hit",
    "0_wallbreak_hurt_adv",
    "0_wallbreak_hurt_non_adv",
    "1_2_3_crouch",
    "1_2_3_crouch_to_stand_idle",
    "1_2_3_crouch_turn",
    "1_4_7_air_block",
    "1_4_7_air_block_guard_crash",
    "1_crouch_block",
    "1_crouch_block_guard_crash",
    "4_stand_block_guard_crash",
    "4_stand_block_high",
    "4_stand_block_mid",
    "4_walk",
    "4_walk_to_stand_idle",
    "4dash_air_backdash",
    "4dash_backdash",
    "5_stand_idle",
    "5_stand_dash_skid",
    "5_stand_turn",
    "6_walk",
    "6_walk_to_stand_idle",
    "6dash_air_dash",
    "6dash_dash",
    "7_8_9[Launcher]_follow_jump",
    "7_8_9_jump_air_to_stand_idle",
    "7_8_9_pre_jump",
    "7_jump",
    "8_jump",
    "9_jump"
}
local load_attack_name_table = {
    "burst_overdrive_ground",
    "burst_overdrive_RC_air",
    "burst_RC_ground",
    "2P",
    "6P",
    "5P",
    "2K",
    "6K",
    "5K",
    "2S",
    "6S",
    "cS",
    "fS",
    "5H",
    "5H_oroboros_ease_in_mid",
    "5H_oroboros_ease_out_mid",
    "5H_oroboros_loop_back",
    "5H_oroboros_loop_front",
    "5H_oroboros_loop_mid",
    "5H_oroboros_shot",
    "5H_reticle_ease_out",
    "5H_reticle_locked",
    "5H_reticle_locking",
    "5H_reticle_shot",
    "5H_reticle_unlocked",
    "5H_reticle_unlocking",
    "2Launcher",
    "4_6Launcher",
    "4_6Launcher_success",
    "5Launcher",
    "j5P",
    "j2K",
    "j5K",
    "j5S",
    "j5Launcher",
    "j4_6Launcher",
    "j4_6Launcher_success",
        -- special
    "4SP_P",
    "4SP_P_4SP_P",
    "4SP_P_4SP_S",
    "4SP_P_6SP_S",
    "6SP_P",
    "4SP_K",
    "6SP_K",
    "4SP_S",
    "4SP_S_reticle_lock_to_off",
    "4SP_S_reticle_lock_to_ready",
    "4SP_S_reticle_lock",
    "4SP_S_reticle_shot",
    "4SP_S_4P",
    "4SP_S_4S",
    "4SP_S_H",
    "6SP_S",
        -- UA 超必杀 5UA
    "5UA",
}
local load_move_VFX_name_table = {
    "2P",
    "6P",
    "5P",
    -- "2K",
    -- "6K",
    -- "5K",
    "2S",
    "6S",
    "cS",
    -- "fS",
    "5H_hit_blast",
    "5H_shot_oroboros_blast",
    "5H_switch",
    -- "2Launcher"
    -- "4_6Launcher",
    -- "4_6Launcher_success",
    "5Launcher",
    "5Launcher_glow",
    -- "j5P",
    -- "j5K",
    "j5S",
        -- special
    -- "4SP_P",
    -- "6SP_P",
    "6SP_P_curse_ball_spawn_halo",
    "6SP_P_curse_ball_spawner",
    "4SP_S_switch",
    "4SP_S_H_hit_blast",
    "4SP_S_H_shot_oroboros_blast",
    "6SP_S",
    "5UA_arua",
    "5UA_drone_0",
    "5UA_drone_1",
    "5UA_drone_2",
    "5UA_drone_3",
    "5UA_halo",
    "5UA_halo_blast",
    "5UA_hit_blast",
    "5UA_hit_blast_special_0",
    "5UA_hit_blast_special_1",
    "5UA_hit_mass_partical",
    "5UA_hit_slash",
    "5UA_smoke"
}
local load_projectile_name_table = {
    "4SP_S_H_hit",
    "4SP_S_H_miss",
    "5H_hit",
    "5H_miss",
    "6SP_P_curse_ball_blast",
    "6SP_P_curse_ball_loop",
    "6SP_K_scapegoat_buff_flow",
    "6SP_K_scapegoat_ease_in",
    "6SP_K_scapegoat_ease_out",
    "6SP_K_scapegoat_hurt",
    "6SP_K_scapegoat_idle",
    "5UA_hit_blast",
    "5UA_hit_blast_mass"
}
local thread_common = require "threads/thread_common"
local filesys_module = require "love.filesystem"
local image_module = require "love.image"
local auido_module = require "love.sound"
local compress_module = thread_common.with_sibling_json(thread_common.new_compressed_data,thread_text)
local non_compress_module = thread_common.with_sibling_json(image_module.newImageData,thread_text)
local sound_module = auido_module.newSoundData
-- 通用类
for i = 1,#load_universal_name_table do
    local v = load_universal_name_table[i]
    thread_data[v] = compress_module("asset/game_scene/characters/TRM/texture/universal/TRM_"..v..".dds")
end
-- 攻击类
for i = 1,#load_attack_name_table do
    local v = load_attack_name_table[i]
    thread_data[v] = compress_module("asset/game_scene/characters/TRM/texture/attack/TRM_"..v..".dds")
end
-- 角色move_VFX类
for i = 1,#load_move_VFX_name_table do
    local v = load_move_VFX_name_table[i]
    thread_data[v.."_move_VFX"] =
    compress_module("asset/game_scene/characters/TRM/texture/move_VFX/".."TRM_"..v..".dds")
end
-- projectile
for i = 1,#load_projectile_name_table do
    local v = load_projectile_name_table[i]
    thread_data[v.."_projectile"] =
    compress_module("asset/game_scene/characters/TRM/texture/projectile/".."TRM_"..v..".dds")
end
-- overdrive_badge
-- 70 帧 14000x5000 的序列图不再加载,改用单张 static + _VFX.lua 的时间轴重建
thread_data["overdrive_badge_static"] =
compress_module("asset/game_scene/characters/TRM/texture/overdrive_badge/TRM_overdrive_badge_static.dds")
thread_data["__text"] = thread_text
love.thread.getChannel('thread_data_16'):push(thread_data)