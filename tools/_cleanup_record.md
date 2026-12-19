# tools 目录清理记录

- 日期：2026-12-19
- 原因：只保留 `tools/_cmd_lines.txt` 里当前命令会用到的工具脚本，其余一次性分析/格式检查脚本、报告、临时探针、备份和缓存全部清理。
- 依据：`tools/_cmd_lines.txt` 当前只有 3 条命令：

```
python tools\json_frame_key_to_number.py --fix
python tools\asset_pack.py
python h:\_love\BLAZBLUE_STRIVE\scenes\game_scene\characters\TRM\script\__REPLACE_SCRIPT.py
```

## 保留的文件

- `tools/_cmd_lines.txt`：命令清单本身。
- `tools/json_frame_key_to_number.py`：第 1 条命令使用；只依赖 Python 标准库，扫描仓库 `asset/` 下的 JSON。
- `tools/asset_pack.py`：第 2 条命令使用；只依赖 Python 标准库，打包仓库 `asset/` 下的素材。
- `tools/_cleanup_record.md`：本记录文件。

第 3 条命令指向 `scenes/game_scene/characters/TRM/script/__REPLACE_SCRIPT.py`，不在 `tools/` 下，且不依赖 `tools/` 内任何文件，所以本次清理不影响它。

## 清理范围

清理前 `tools/` 下共 190 个文件，删除 187 个，保留 3 个，并新增本记录文件。删除内容分三类：

- `tools/_scratch/`：138 个文件。包含一次性 LÖVE 探针、截图、备份的 Lua/GLSL、`CODE_AUDIT.md`、`ffmpeg` 可执行文件、临时分析脚本和结果等。
- `tools/__pycache__/`：5 个 `.pyc` 缓存文件。
- `tools/` 根目录：44 个文件。包含一次性分析脚本、代码格式/检查脚本、报告 txt 以及 `state_machine_analysis.json`、`format_lua.ps1` 等；完整列表见下方附录。

## 对后续 LLM 的说明

- 当前 `tools/` 只需要维护 `_cmd_lines.txt` 和其中引用的 `json_frame_key_to_number.py`、`asset_pack.py`。
- 不要恢复或重新生成下面列出的旧脚本/报告，除非用户明确要求；它们已经不属于当前工作流。
- 若需要找回被删内容，请优先查看版本控制/历史备份；本文件只保留路径清单，不包含文件内容。

## 删除文件完整清单（187 个）

```
tools/__pycache__/check_operator_spacing.cpython-313.pyc
tools/__pycache__/vertical_call_args.cpython-313.pyc
tools/__pycache__/vertical_function_params.cpython-313.pyc
tools/__pycache__/wrap_arg_lists.cpython-313.pyc
tools/__pycache__/wrap_long_lines.cpython-313.pyc
tools/_scratch/CODE_AUDIT.md
tools/_scratch/ae_5ua_startup.txt
tools/_scratch/anim_5ua_check/main.lua
tools/_scratch/anim_5ua_check/result.txt
tools/_scratch/asset_audit.py
tools/_scratch/asset_warm_up_probe/conf.lua
tools/_scratch/asset_warm_up_probe/main.lua
tools/_scratch/asset_warm_up_probe/result.txt
tools/_scratch/audit_dead_code.py
tools/_scratch/audit_report.txt
tools/_scratch/backup_rc_color_v1_20261017_185404/README.txt
tools/_scratch/backup_rc_color_v1_20261017_185404/_VFX.lua
tools/_scratch/backup_rc_color_v1_20261017_185404/_anim.lua
tools/_scratch/backup_rc_color_v1_20261017_185404/_projectile.lua
tools/_scratch/backup_rc_color_v1_20261017_185404/current.diff
tools/_scratch/backup_rc_color_v2_20261017_185457/README.txt
tools/_scratch/backup_rc_color_v2_20261017_185457/_VFX.lua
tools/_scratch/backup_rc_color_v2_20261017_185457/_anim.lua
tools/_scratch/backup_rc_color_v2_20261017_185457/_projectile.lua
tools/_scratch/backup_rc_color_v3_20261017_191831/README.txt
tools/_scratch/backup_rc_color_v3_20261017_191831/_VFX.lua
tools/_scratch/backup_rc_color_v3_20261017_191831/_anim.lua
tools/_scratch/backup_rc_color_v3_20261017_191831/_projectile.lua
tools/_scratch/backup_rc_color_v3_20261017_191831/draw_general_use_functions.lua
tools/_scratch/backup_rc_color_v3_20261017_191831/vfx_tint_sprite.glsl
tools/_scratch/burst_anim_check/conf.lua
tools/_scratch/burst_anim_check/main.lua
tools/_scratch/burst_anim_check/result.txt
tools/_scratch/burst_shockwave_probe/conf.lua
tools/_scratch/burst_shockwave_probe/main.lua
tools/_scratch/burst_shockwave_probe/result.txt
tools/_scratch/burst_shockwave_probe/shots/case_half_op.png
tools/_scratch/burst_shockwave_probe/shots/case_left.png
tools/_scratch/burst_shockwave_probe/shots/case_right.png
tools/_scratch/burst_shockwave_probe/shots/contact.png
tools/_scratch/burst_shockwave_probe/shots/f00.png
tools/_scratch/burst_shockwave_probe/shots/f02.png
tools/_scratch/burst_shockwave_probe/shots/f04.png
tools/_scratch/burst_shockwave_probe/shots/f06.png
tools/_scratch/burst_shockwave_probe/shots/f08.png
tools/_scratch/burst_shockwave_probe/shots/f10.png
tools/_scratch/burst_shockwave_probe/shots/f12.png
tools/_scratch/burst_shockwave_probe/shots/f14.png
tools/_scratch/burst_shockwave_probe/shots/f16.png
tools/_scratch/burst_shockwave_probe/shots/f18.png
tools/_scratch/burst_shockwave_probe/shots/f20.png
tools/_scratch/burst_shockwave_probe/shots/f22.png
tools/_scratch/burst_shockwave_probe/shots/f24.png
tools/_scratch/burst_shockwave_probe/shots/f26.png
tools/_scratch/burst_shockwave_probe/shots/f28.png
tools/_scratch/burst_shockwave_probe/shots/f30.png
tools/_scratch/burst_state_gate_check/conf.lua
tools/_scratch/burst_state_gate_check/main.lua
tools/_scratch/burst_state_gate_check/result.txt
tools/_scratch/fd_block_anim_check/conf.lua
tools/_scratch/fd_block_anim_check/main.lua
tools/_scratch/fd_block_anim_check/result.txt
tools/_scratch/fd_block_check/conf.lua
tools/_scratch/fd_block_check/main.lua
tools/_scratch/fd_block_check/result.txt
tools/_scratch/fd_block_probe/conf.lua
tools/_scratch/fd_block_probe/main.lua
tools/_scratch/fd_block_probe/result.txt
tools/_scratch/fd_block_probe/shots/block_0.png
tools/_scratch/fd_block_probe/shots/block_12.png
tools/_scratch/fd_block_probe/shots/block_16.png
tools/_scratch/fd_block_probe/shots/block_20.png
tools/_scratch/fd_block_probe/shots/block_24.png
tools/_scratch/fd_block_probe/shots/block_28.png
tools/_scratch/fd_block_probe/shots/block_32.png
tools/_scratch/fd_block_probe/shots/block_4.png
tools/_scratch/fd_block_probe/shots/block_8.png
tools/_scratch/fd_block_probe/shots/cmp_orig_1.png
tools/_scratch/fd_block_probe/shots/cmp_orig_13.png
tools/_scratch/fd_block_probe/shots/cmp_orig_21.png
tools/_scratch/fd_block_probe/shots/cmp_orig_32.png
tools/_scratch/fd_block_probe/shots/cmp_shader_1.png
tools/_scratch/fd_block_probe/shots/cmp_shader_13.png
tools/_scratch/fd_block_probe/shots/cmp_shader_21.png
tools/_scratch/fd_block_probe/shots/cmp_shader_32.png
tools/_scratch/fd_block_probe/shots/compare.png
tools/_scratch/fd_block_probe/shots/contact.png
tools/_scratch/fd_block_probe/shots/stance_1.png
tools/_scratch/fd_block_probe/shots/stance_15.png
tools/_scratch/fd_block_probe/shots/stance_4.png
tools/_scratch/fd_block_probe/shots/stance_8.png
tools/_scratch/fd_wobble_probe/conf.lua
tools/_scratch/fd_wobble_probe/main.lua
tools/_scratch/fd_wobble_probe/result.txt
tools/_scratch/fd_wobble_probe/shots/a_f0.png
tools/_scratch/fd_wobble_probe/shots/b_f4.png
tools/_scratch/fd_wobble_probe/shots/c_f13.png
tools/_scratch/fd_wobble_probe/shots/d_age4.png
tools/_scratch/fd_wobble_probe/shots/e_age13.png
tools/_scratch/fd_wobble_probe/shots/frame_00.png
tools/_scratch/fd_wobble_probe/shots/frame_04.png
tools/_scratch/fd_wobble_probe/shots/frame_13.png
tools/_scratch/fd_wobble_probe/shots/tmp1.png
tools/_scratch/ffmpeg/ffmpeg-win-x86_64-v7.1.exe
tools/_scratch/get_ffmpeg.py
tools/_scratch/load_order_check/conf.lua
tools/_scratch/load_order_check/main.lua
tools/_scratch/load_order_check/result.txt
tools/_scratch/love_probe/conf.lua
tools/_scratch/love_probe/main.lua
tools/_scratch/love_probe/shots/counter_f0.png
tools/_scratch/love_probe/shots/counter_f12.png
tools/_scratch/love_probe/shots/counter_f24.png
tools/_scratch/love_probe/shots/counter_f35.png
tools/_scratch/love_probe/shots/counter_f6.png
tools/_scratch/love_probe/shots/grad_0_0_1_0.png
tools/_scratch/love_probe/shots/grad_0_3_0_9.png
tools/_scratch/love_probe/shots/grad_0_5_1_0.png
tools/_scratch/love_probe/shots/grad_0_65_1_1.png
tools/_scratch/love_probe/shots/grad_1_0_0_0.png
tools/_scratch/love_probe/shots/od_f0.png
tools/_scratch/love_probe/shots/od_f10.png
tools/_scratch/love_probe/shots/od_f20.png
tools/_scratch/love_probe/shots/od_f40.png
tools/_scratch/love_probe/shots/od_f60.png
tools/_scratch/love_probe/shots/partical_debug.png
tools/_scratch/love_probe/shots/size_variation.png
tools/_scratch/od_badge_probe/conf.lua
tools/_scratch/od_badge_probe/main.lua
tools/_scratch/od_badge_probe/result.txt
tools/_scratch/od_badge_probe/shots/contact_mid.png
tools/_scratch/od_badge_sweep/conf.lua
tools/_scratch/od_badge_sweep/main.lua
tools/_scratch/od_badge_sweep/shots/contact_count_speed.png
tools/_scratch/od_badge_sweep/shots/contact_old_vs_new.png
tools/_scratch/od_badge_sweep/shots/contact_softness.png
tools/_scratch/od_mesh_probe/conf.lua
tools/_scratch/od_mesh_probe/main.lua
tools/_scratch/od_mesh_probe/result.txt
tools/_scratch/trm_5ua_probe/main.lua
tools/_scratch/trm_5ua_probe/result.txt
tools/_scratch/ua_vfx_probe/main.lua
tools/_scratch/ua_vfx_probe/result.txt
tools/ae_keyframe_to_res.py
tools/analyze_hurt_params.py
tools/analyze_overdrive_badge_anim.py
tools/analyze_state_machine.py
tools/call_wrap_report.txt
tools/check_call_wrap.py
tools/check_comment_underscore.py
tools/check_input_cache_report.py
tools/check_operator_spacing.py
tools/check_section_placement.py
tools/classify_states.py
tools/comment_underscore_report.txt
tools/convert_wav_to_ogg.py
tools/equal_align_review.txt
tools/extract_hurt_by_move.py
tools/extract_hurt_params.py
tools/find_unused_locals.py
tools/fix_game_speed_init_comments.py
tools/fix_section_placement.py
tools/format_lua.ps1
tools/line_length_report.txt
tools/long_line_shapes.txt
tools/long_line_wrap_report.txt
tools/multi_space_review.txt
tools/normalize_gate_comments.py
tools/operator_spacing_report.txt
tools/refactor_vfx_prefixes.py
tools/rejoin_single_args.py
tools/rejoin_single_args_report.txt
tools/state_machine_analysis.json
tools/state_machine_report.txt
tools/test_scapegoat_ref.py
tools/trim_eof_blank_lines.py
tools/trim_eof_report.txt
tools/unused_locals_report.txt
tools/verify_section_fix_reorder.py
tools/vertical_call_args.py
tools/vertical_call_args_report.txt
tools/vertical_function_params.py
tools/vertical_params_report.txt
tools/wrap_arg_lists.py
tools/wrap_arg_lists_report.txt
tools/wrap_long_lines.py
tools/wrap_style_survey.txt
docs/
```
