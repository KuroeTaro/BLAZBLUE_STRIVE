'use strict';
const { execSync } = require('child_process');
const fs = require('fs');

const range = '46177426..HEAD';
const log = execSync('git log ' + range + ' --reverse --format=%h%x09%ad%x09%s --date=short', {encoding:'utf8'}).trim().split('\n');
const rows = [];
for (const line of log) {
  const [hash, date, subject] = line.split('\t');
  const stat = execSync('git show --numstat --format= ' + hash, {encoding:'utf8'}).trim().split('\n').filter(Boolean);
  let add = 0, del = 0, files = 0;
  const list = [];
  for (const s of stat) {
    const m = s.split('\t');
    if (m.length < 3) continue;
    files++;
    const a = m[0] === '-' ? 0 : parseInt(m[0], 10);
    const d = m[1] === '-' ? 0 : parseInt(m[1], 10);
    add += a; del += d;
    list.push({path:m[2], a, d});
  }
  rows.push({hash, date, subject, files, add, del, list});
}

let md = '# 46177426 → HEAD 提交与文件变更记录\n\n';
md += '> 自动生成：每个 commit 的改动文件、增删行数。按时间顺序。\n\n';
md += '总计 **' + rows.length + ' 个 commit**。\n\n';
md += '| # | commit | 日期 | 说明 | 文件 | + | − |\n|---|---|---|---|---|---|---|\n';
rows.forEach((r, i) => {
  md += '| ' + (i+1) + ' | `' + r.hash + '` | ' + r.date + ' | ' + r.subject.replace(/\|/g,'\\|') +
        ' | ' + r.files + ' | ' + r.add + ' | ' + r.del + ' |\n';
});
md += '\n---\n\n## 每个 commit 的改动文件\n\n';
for (const r of rows) {
  md += '### `' + r.hash + '` ' + r.subject + '\n\n';
  md += '日期 ' + r.date + '，' + r.files + ' 个文件，+' + r.add + ' / −' + r.del + '\n\n';
  const top = r.list.slice().sort((x,y)=>(y.a+y.d)-(x.a+x.d)).slice(0, 12);
  for (const f of top) {
    md += '- `' + f.path + '` (+' + f.a + '/−' + f.d + ')\n';
  }
  if (r.list.length > top.length) md += '- ……另有 ' + (r.list.length - top.length) + ' 个文件\n';
  md += '\n';
}
fs.writeFileSync('docs/history/changelog_46177426_to_HEAD.md', md);
console.log('commits', rows.length, 'size', md.length);
