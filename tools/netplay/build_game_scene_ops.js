#!/usr/bin/env node
// 从人类可读源(scenes/game_scene/_source/anim/*.lua)生成运行时使用的 op 数据文件.
//
//   node tools/netplay/build_game_scene_ops.js          # 生成/更新
//   node tools/netplay/build_game_scene_ops.js --check  # 只检查是否过期(过期 exit 1)
//
// 流水线: 动画闭包 -> op 数据, 方法闭包 -> op 数据, 相机队列 push -> 命令 op.
'use strict';
const fs = require('fs');
const path = require('path');
const crypto = require('crypto');
const { execFileSync } = require('child_process');

const ROOT = path.resolve(__dirname, '..', '..');
const TMP = path.join(ROOT, 'tools', '_scratch', 'build');
const PAIRS = [
  ['scenes/game_scene/_source/anim/common_anim.lua',       'scenes/game_scene/_common/_anim.lua'],
  ['scenes/game_scene/_source/anim/char_anim.lua',         'scenes/game_scene/characters/TRM/_anim.lua'],
  ['scenes/game_scene/_source/anim/common_projectile.lua', 'scenes/game_scene/_common/_projectile.lua'],
  ['scenes/game_scene/_source/anim/char_projectile.lua',   'scenes/game_scene/characters/TRM/_projectile.lua']
];
const CHECK = process.argv.includes('--check');

function run(scriptPath, args) {
  execFileSync(process.execPath, [path.join(ROOT, 'tools', 'netplay', scriptPath), ...args], {
    cwd: ROOT, stdio: ['ignore', 'ignore', 'inherit']
  });
}
function header(sourceRel, sourceText) {
  const sha = crypto.createHash('sha1').update(sourceText).digest('hex').slice(0, 12);
  return [
    '-- [[自动生成, 请勿手改]]',
    '-- 人类可读源: ' + sourceRel,
    '-- 源指纹: ' + sha,
    '-- 重新生成: node tools/netplay/build_game_scene_ops.js',
    '-- 编译器: compile_animations.js + compile_behaviors.js + patch_camera_ops.js',
    ''
  ].join('\n');
}

let failed = 0;
fs.mkdirSync(TMP, { recursive: true });
for (const [sourceRel, targetRel] of PAIRS) {
  const sourcePath = path.join(ROOT, sourceRel);
  const targetPath = path.join(ROOT, targetRel);
  const sourceText = fs.readFileSync(sourcePath, 'utf8');
  const tmpPath = path.join(TMP, path.basename(targetRel));
  fs.writeFileSync(tmpPath, sourceText);
  run('compile_animations.js', ['--write', tmpPath]);
  run('compile_behaviors.js', ['--write', tmpPath]);
  run('patch_camera_calls.js', [tmpPath]);
  run('patch_camera_ops.js', [tmpPath]);
  const built = header(sourceRel, sourceText) + fs.readFileSync(tmpPath, 'utf8');
  const current = fs.existsSync(targetPath) ? fs.readFileSync(targetPath, 'utf8') : null;
  const same = current === built;
  if (CHECK) {
    if (!same) {
      failed++;
      console.log('STALE ' + targetRel);
    } else {
      console.log('ok    ' + targetRel);
    }
  } else if (!same) {
    fs.writeFileSync(targetPath, built);
    console.log('wrote ' + targetRel);
  } else {
    console.log('same  ' + targetRel);
  }
}
if (CHECK && failed > 0) {
  console.error('\n' + failed + ' 个文件过期, 跑 node tools/netplay/build_game_scene_ops.js 重新生成');
  process.exit(1);
}