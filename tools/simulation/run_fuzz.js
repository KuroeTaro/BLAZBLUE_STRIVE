const { spawn } = require("child_process");
const fs = require("fs");
const path = require("path");

const root = "H:/_love/BLAZBLUE_STRIVE";
const lovec = "H:/_love/_11.5/lovec.exe";
const saveDir = path.join(process.env.APPDATA || "", "LOVE", "BLAZBLUE_STRIVE");
const scratch = path.join(root, "tools", "_scratch");
const target = Number(process.env.NETWORK_UDP_FUZZ_TARGET || process.env.NETWORK_UDP_FUZZ_FRAMES || 600);
const confirm = Number(process.env.NETWORK_UDP_FUZZ_CONFIRM || 600);
const frames = target + confirm;
const basePort = Number(process.env.NETWORK_FUZZ_PORT || 32100);
const timeoutMs = Number(process.env.NETWORK_FUZZ_TIMEOUT || 240000);

fs.mkdirSync(scratch, { recursive: true });
for (const f of ["framehash_L.txt", "framehash_R.txt"]) {
  try { fs.unlinkSync(path.join(saveDir, f)); } catch (e) {}
}

function run(side, bindPort, peerPort, seed) {
  const env = {
    ...process.env,
    DEV_MODE: "1",
    NETWORK_ONLINE_TEST: "1",
    NETWORK_UDP_SIDE: side,
    NETWORK_UDP_BIND: `127.0.0.1:${bindPort}`,
    NETWORK_UDP_PEER: `127.0.0.1:${peerPort}`,
    NETWORK_UDP_FUZZ: "1",
    NETWORK_UDP_FUZZ_SEED: String(seed),
    NETWORK_UDP_FUZZ_FRAMES: String(frames),
    NETWORK_UDP_LOSS: process.env.NETWORK_UDP_LOSS || "0.02",
    NETWORK_UDP_DUP: process.env.NETWORK_UDP_DUP || "0.01",
    NETWORK_UDP_JITTER_MS: process.env.NETWORK_UDP_JITTER_MS || "12",
    NETWORK_UDP_REORDER: process.env.NETWORK_UDP_REORDER || "0.01",
    NETWORK_UDP_LATENCY_MS: process.env.NETWORK_UDP_LATENCY_MS || "20",
    NETWORK_UDP_HASHCHECK: "1",
    NETWORK_FRAMEHASH: "1",
    NETWORK_SNAP_WINDOW: "20",
    NETWORK_UDP_LOG: "1",
  };
  const out = fs.createWriteStream(path.join(scratch, `fuzz_${side}.txt`));
  const err = fs.createWriteStream(path.join(scratch, `fuzz_${side}.err`));
  const p = spawn(lovec, [root], { cwd: root, env });
  p.stdout.pipe(out);
  p.stderr.pipe(err);
  return p;
}

function wait(p) {
  return new Promise((resolve) => {
    const t = setTimeout(() => { try { p.kill(); } catch (e) {} resolve("TIMEOUT"); }, timeoutMs);
    p.on("exit", (code) => { clearTimeout(t); resolve(code); });
  });
}

(async () => {
  const L = run("L", basePort + 1, basePort, 11);
  const R = run("R", basePort, basePort + 1, 22);
  const codes = await Promise.all([wait(L), wait(R)]);
  console.log("exit L/R:", codes);

  function read(name) {
    const p = path.join(saveDir, name);
    if (!fs.existsSync(p)) return null;
    const map = new Map();
    for (const line of fs.readFileSync(p, "utf8").split(/\r?\n/)) {
      const m = line.match(/^(\d+)\s+(\d+)$/);
      if (m) map.set(Number(m[1]), Number(m[2]));
    }
    return map;
  }
  const l = read("framehash_L.txt");
  const r = read("framehash_R.txt");
  if (!l || !r) {
    console.log("missing framehash:", !!l, !!r);
    process.exit(2);
  }
  const framesL = [...l.keys()].sort((a,b)=>a-b);
  const framesR = [...r.keys()].sort((a,b)=>a-b);
  const common = framesL.filter(f => r.has(f) && f <= target);
  let bad = 0;
  let first = null;
  for (const f of common) {
    if (l.get(f) !== r.get(f)) {
      bad++;
      if (!first) first = { f, L: l.get(f), R: r.get(f) };
    }
  }
  console.log(`target=${target} confirm=${confirm} frames L=${framesL.length} R=${framesR.length} compared<=${target} common=${common.length} mismatch=${bad}`);
  if (first) console.log("first mismatch:", JSON.stringify(first));
  else console.log("hash match:", common.length > 0);
  process.exit(first ? 1 : (common.length > 0 ? 0 : 2));
})();
