#!/usr/bin/env node
// 从人类可读源生成运行时 op 数据.
//
//   scenes/game_scene/_source/**/*.lua  ->  scenes/game_scene/**/*.lua  (同相对路径)
//
// 角色目录自动发现: _source/characters/<CHAR>/_anim.lua -> characters/<CHAR>/_anim.lua,
// 以后加新角色只要放同结构的源, 不用改这个脚本.
//
//   node tools/simulation/build_game_scene_ops.js          # 生成/更新
//   node tools/simulation/build_game_scene_ops.js --check  # 只检查是否过期(过期 exit 1)
'use strict';
const fs = require('fs');
const path = require('path');
const crypto = require('crypto');
const { execFileSync } = require('child_process');

const ROOT = path.resolve(__dirname, '..', '..');
const SOURCE_ROOT = path.join(ROOT, 'scenes', 'game_scene', '_source');
const TARGET_ROOT = path.join(ROOT, 'scenes', 'game_scene');
const TMP = path.join(ROOT, 'tools', '_scratch', 'build');
const CHECK = process.argv.includes('--check');

function walkLua(dir, out) {
  for (const name of fs.readdirSync(dir).sort()) {
    const full = path.join(dir, name);
    const stat = fs.statSync(full);
    if (stat.isDirectory()) {
      walkLua(full, out);
    } else if (name.endsWith('.lua')) {
      out.push(full);
    }
  }
  return out;
}
function run(scriptPath, args) {
  execFileSync(process.execPath, [path.join(ROOT, 'tools', 'simulation', scriptPath), ...args], {
    cwd: ROOT, stdio: ['ignore', 'ignore', 'inherit']
  });
}
function header(sourceRel, sourceText) {
  const sha = crypto.createHash('sha1').update(sourceText).digest('hex').slice(0, 12);
  return [
    '-- [[自动生成, 请勿手改]]',
    '-- 人类可读源: ' + sourceRel,
    '-- 源指纹: ' + sha,
    '-- 重新生成: node tools/simulation/build_game_scene_ops.js',
    ''
  ].join('\n');
}

if (!fs.existsSync(SOURCE_ROOT)) {
  console.error('source root not found: ' + SOURCE_ROOT);
  process.exit(1);
}
fs.mkdirSync(TMP, { recursive: true });

const sources = walkLua(SOURCE_ROOT, []);
let failed = 0, built = 0, same = 0;
for (const sourcePath of sources) {
  const sourceRel = path.relative(ROOT, sourcePath).split(path.sep).join('/');
  const rel = path.relative(SOURCE_ROOT, sourcePath);
  const targetPath = path.join(TARGET_ROOT, rel);
  const targetRel = path.relative(ROOT, targetPath).split(path.sep).join('/');
  const sourceText = fs.readFileSync(sourcePath, 'utf8');
  // 源文件顶部的说明不要带进生成物(生成物自己有头部)
  const sourceForCompile = sourceText.replace(/^-- \[\[人类可读源\]\][\s\S]*?\n\n/, '');
  const tmpPath = path.join(TMP, rel.replace(/[\\\/]/g, '__'));
  fs.writeFileSync(tmpPath, sourceForCompile);
  run('compile_animations.js', ['--write', tmpPath]);
  run('compile_behaviors.js', ['--write', tmpPath]);
  run('patch_camera_calls.js', [tmpPath]);
  run('patch_camera_ops.js', [tmpPath]);
  const output = header(sourceRel, sourceText) + fs.readFileSync(tmpPath, 'utf8');
  const current = fs.existsSync(targetPath) ? fs.readFileSync(targetPath, 'utf8') : null;
  if (current === output) {
    same++;
    if (CHECK) console.log('ok    ' + targetRel);
  } else if (CHECK) {
    failed++;
    console.log('STALE ' + targetRel);
  } else {
    fs.writeFileSync(targetPath, output);
    built++;
    console.log('wrote ' + targetRel);
  }
}
console.log('\n' + (CHECK ? ('检查 ' + sources.length + ' 个源, 过期 ' + failed) :
  ('源 ' + sources.length + ' 个, 写入 ' + built + ', 未变 ' + same)));
if (CHECK && failed > 0) {
  console.error('跑 node tools/simulation/build_game_scene_ops.js 重新生成');
  process.exit(1);
}