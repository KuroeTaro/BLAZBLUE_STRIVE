# UNILIB 函数清单（现状）

> 配套 [README.md](./README.md)。本文件只回答“这个函数现在做什么”，不评价好坏、不提出改法。
> “对外”指模块 `return` 的表里能拿到的函数；“内部”指只在模块内使用的函数。
> 函数名后的括号是参数；`S:` 开头的是 session 对象方法。

## 1. `__UNILIB/main.lua`

没有函数，只负责按顺序 require `_global` → `dev`（条件）→ `match`，并把 `UNILIB.dev` / `UNILIB.match` 挂到 `UNILIB` 上。

## 2. `__UNILIB/_global.lua`

这一文件主要是数据表：模式常量、`DEV_MODE` / `DEV_TEST` / `GAME_MODE`、`MATCH` / `SIMULATION` / `NETWORK` 三个全局状态容器。函数如下：

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `game_mode_dev_training_active()` | 判断“DEV_MODE + 本地训练”（开发者手动测试） | 返回布尔，读全局 `G.DEV_MODE`/`G.GAME_MODE` |
| `game_mode_is_dev()` | 判断是否 dev_case（GAME_MODE=5） |  |
| `game_mode_is_match()` | 判断是否本地或线上对战 | 回放录制等用它决定是否录制 |
| `game_mode_is_online()` | 判断是否线上对战或线上训练 | 输入确认、联机分支大量使用 |
| `game_mode_is_training()` | 判断是否本地或线上训练 |  |
| `init_match()` | 组装 `MATCH`：默认联机参数、开发环境变量覆盖、根命名/容器/忽略名单、断线时间常量、`NETWORK_LINK` 初值 | 数据定义（L67-208）；**同时调用 `init_simulation()`/`init_network()`（L257-259）** |
| `init_network()` | 重置 `NETWORK` 全部回滚/快照/hash/desync/开发计数与 `input_frozen` | 模块加载时调用；`network_init()` 再次调用；**会把 `max_snapshot` 重置为 `snap_window`** |
| `init_simulation()` | 重置 `SIMULATION`：帧号 0、输入表、trace/dump、resimulating、capture_events、事件确认帧、随机流等 | 场景 preset 时调用 |

`DEV_MODE` 在这里从 `os.getenv` 读入，并在 L109 决定是否把一批 `NETWORK_*` 环境变量写入 `NETWORK_OPTIONS`。发行模式下这些字段保持硬编码默认值。

## 3. `__UNILIB/match/main.lua`

这是 `match` 的编排层。下面按功能分组列出全部函数；除特别说明外都是模块内部函数，只有文件末尾 `M` 表中列出的才对外。

### 3.1 根集与初始化

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `network_assert_roots_complete()` | 开发校验：扫描 `_G` 中 `obj_*game_scene*` 表，和已登记根比对，打印缺失/多余 | 仅在 `DEV_MODE` 且 `dev.options.assert_roots` 时由 `network_build_roots` 调用 |
| `network_build_roots()` | 按固定顺序生成快照根：双方角色、舞台前缀、ROUND_TIMER/WIN_MARK/MATCH_POINT、输入命令及状态表；标量 `SCENE_TIMER`/舞台锚点；所有 `anim_*` 指针作为引用标量 | 内部 `add`/`add_prefix` 辅助；结果写 `NETWORK.root_object_names`/`root_scalar_names`/`root_ref_scalars` |
| `network_init()` | 重置网络状态、清事件、RNG 起流、构建根集、包装动画冻结、把 `_G`/`UNILIB`/`_global`/`MATCH`/`SIMULATION`/`NETWORK`/`package.loaded` 标为 opaque | 由 `network_scene_preset` 调用 |
| `network_scene_preset()` | 场景入口：`network_init`、重置 link、跑测试 boot、根据 `NETWORK_OPTIONS.enabled` 设置 `NETWORK.online`、在线时开会话 | 对外 |
| `network_net_start_from_env()` | 校验联机参数，创建 transport、打开 bind、创建 session（传 `opts.dev = net_dev`、接线 desync 回调）、设置延迟、存 `NETWORK.net`、设置本地/远端 side 与控制器、开始握手、启动回放 | 需要 `PEER`，否则 error；在线但出错不静默跳过 |
| `network_wrap_anim_freeze()` | 用包装替换全局 `init_character_anim_with/without`、`init_stage_anim_with/without`，初始化动画表时调用 `STATE.freeze` | 只包装一次 |
| `network_side_char(side)` | 按 `"L"`/`"R"` 返回角色全局表 | 外部/dev 也用（`UNILIB.match.side_char`） |
| `network_is_presentation_name(name)` | 判断名字是否 HUD/播报/UI 前缀（从快照/断言中排除） | 用于根断言 |

### 3.2 快照、哈希、还原

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `network_snapshot_side_rng(side)` | 按角色 config 的 `RNG_name_table` 读取每个 RNG 状态（userdata 用 `getState`，table 用 `.s`） | 角色 config 缺表会 error |
| `network_snapshot_world(frame,hash_only)` | 生成世界快照：根引用、各根判定 hash、标量、side RNG、投物 hash、图快照 | `hash_only` 不抓图（当前未见调用者传入 true） |
| `network_restore_side_rng(side,snap)` | 按快照恢复某侧 RNG 状态 |  |
| `network_restore_world(world)` | 还原根全局引用、标量、图快照、双侧 RNG、帧号 |  |
| `network_restore_frame(target)` | 用 `snapshot[target]` 恢复一帧：丢弃该帧之后的事件，调用 `restore_world`，设置帧号 | 失败（快照不存在）返回 false |
| `network_snapshot_gc()` | 删除窗口/确认帧之外的快照；60 的倍数帧在删除前计算最终 `snap_hash`；`DEV_MODE` 下跑 `gc`/`gc_per60`；清理过老的 hash 明细 |  |
| `network_hash_snapshot(world)` | 合成世界 hash：各根 hash（按索引加）、标量、投物 hash | 不包含 side RNG |
| `network_hash_projectiles()` | 按 L/R × 投物表顺序 × 下标计算投物判定 hash | 容器 key 不进 `hash_obj`，所以单独算 |
| `network_record_hash_detail(frame,world)` | 每 60 帧保存各根哈希、投物哈希、side RNG、数字标量，供 desync 报告 |  |

### 3.3 推进、回滚、重算

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `network_step()` | 推进一帧的唯一入口：pump → 消费回滚点并回滚 → 帧号+1 → 采样/发送输入 → reseed → apply → 记录 used_bits → events begin/capture → `update_game_scene_core` → VFX 同步 → 快照+hash → 每 60 帧明细 → 确认帧/发 hash/比 hash/desync 复核 → 回放记录 → 快照 GC | 联机、回滚测试都走这里；对外 `step`（测试） |
| `network_pump(now)` | 同步帧号给 session、调用 `session:update(now)`、把新收到的远端输入 `apply_to` 输入表 | 只收/发、不推进 |
| `network_poll_only()` | 仅有会话时 pump（握手/黑屏/断线冻结阶段） |  |
| `network_step_capped()` | 若当前帧 - 确认帧 > 预测上限，则只 poll 不推进；否则走 catch-up 版本 | PREDICT_MAX=9 |
| `network_step_with_catchup()` | 先 step 一次；对方输入领先时（`remote_max - frame > 2`）在预测上限内最多再补 8 步 | 仅联机 UI 更新路径 |
| `network_rollback_to(target)` | 记录当前帧、恢复 target、重算到原当前帧、累加 rollback_count | 失败返回 false；对外 `rollback_to`（dev） |
| `network_resim_frames(from,to)` | 重算 from+1..to 帧：reseed/apply/used_bits/events/core/snapshot/hash/60 帧明细；期间 `resimulating=true`；结尾丢弃已确认事件 | 与 `network_step` 有意识地区分：不 pump、不采样、不发包、不做确认 |
| `network_sync_vfx_spawn()` | 遍历双方角色 VFX 表，对每个 VFX 的 `draw_sync` 调一次，把“首次绘制时锁位置”提前到仿真帧末 | 受 `NETWORK_OPTIONS.vfx_sim_sync` 控制 |
| `new_update_block_network()` | 返回联机更新闭包，内部是链路状态机：未 ready 走 step；离线走 catch-up；在线 connected 时若 1s 无包转 reconnecting 并冻结，否则 step_capped；reconnecting 时只 poll，处理 desync 重发、fuzz 退出、恢复/7s 超时 | 对外的主要驱动 API；调用方是 game_scene |
| `new_update_block_network_poll()` | 返回只做 `network_poll_only` 的闭包 | 对外；黑屏阶段用 |

### 3.4 联机链路、诊断、事件

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `network_link_reset()` | 重置 `MATCH.NETWORK_LINK`（connected、since、timeout_at、leaving、reason、desync 字段） |  |
| `network_desync_abort(f,local_hash,remote_hash,source)` | 确认 desync：写报告、把 link 置为 timeout + reason=desync | 若已 reason=desync 则不重复 |
| `network_send_pkt(data)` | 通过当前 session 发原始包 | desync 通知用 |
| `network_write_desync_report(f,local_hash,remote_hash,source)` | 生成 desync 报告：摘要、最近 600 帧各根/标量明细、双方输入；`DEV_MODE` 时追加 dev 输入/实时 hash；写入存档目录并打印路径 | 文件名含 session id |
| `network_count_vfx()` | 统计双方角色 VFX 表对象总数 | dev/vfxtest 用；对外 |

### 3.5 文件末尾对外表

`UNILIB.match = { count_vfx, hash_snapshot, network, new_update_block_network, new_update_block_network_poll, replay, rollback_to, scene_preset, side_char, simulation, state, step }`（L996-1010）。

## 4. `__UNILIB/match/state/main.lua`

快照/恢复/哈希的纯工具层，但它通过 `UNILIB._global.MATCH.NETWORK_*` 读取忽略名单、容器 key、opaque key、校验配置，所以并非纯数据模块。

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `freeze(t)` | 把表登记为冻结（弱键集合） | 返回 t；冻结表不被抓图 |
| `graph_capture(roots)` | 从根出发 DFS，每张可达可变表按身份浅拷贝一份；跳过冻结表、opaque 表、带元表、行为/opaque key | 返回 `index[原表]=浅拷贝` |
| `graph_restore(index)` | 对每张原表做原地还原（删多余 key、写回不同值） | 保持表身份不变 |
| `graph_count(index)` | 统计图快照的表数与字段数 | 开发报告 |
| `graph_digest_diff(a,b)` | 比较两份“路径→摘要”映射，返回不同的路径（排序） | 回滚校验 |
| `graph_digest_roots(names,ignore)` | 对根集做**全量字段**摘要（含视觉字段，排除忽略 key、角色根数字键 [1..8]、容器内忽略字段），用于回滚前后逐字段比较 | 容器额外展开一层；硬编码 `obj_char_` 前缀判断绘制缓存 |
| `graph_digest_scalar(v)` | 标量摘要：数字按 %.17g、字符串、布尔、nil、function 分别处理 |  |
| `graph_digest_value(v,depth,path)` | 递归摘要：冻结表→结构签名；opaque/带元表→地址字符串；根→身份；深度>12 或环→固定值 | 内部还有 `graph_frozen_signature` |
| `graph_frozen_signature(t,depth)` | 冻结表的结构签名（key + 非函数值递归，顶层缓存） |  |
| `graph_key_digest(k)` | key 的摘要（区分类型） |  |
| `graph_key_is_opaque(k)` | key 是否在 `NETWORK_GRAPH_OPAQUE_KEYS` 或行为 key |  |
| `graph_profile(names)` | 统计各根的直接子表中 `根.key` 的表数/字段数，按字段降序 | 用于决定是否登记 opaque key |
| `graph_skip(k,v)` | 判断该 key/value 是否跳过抓图（冻结、opaque、带元表、opaque key） |  |
| `mark_opaque(t)` | 标记表为 opaque（不抓图） | 返回 t |
| `hash_obj(obj)` | 顶层对象判定 hash：跳过 `NETWORK_HASH_IGNORE`、容器 key、行为 key、所有数字键；纯数据表递归哈希，对象引用忽略 |  |
| `hash_pair(k,v)` | 单字段 hash，规则同 `hash_obj`，用于定位字段 |  |
| `hash_projectile(obj)` | 投物 hash = `hash_obj` |  |
| `hash_key(h,k)` / `hash_number(h,v)` / `hash_mix(h,v)` / `hash_string(h,text)` / `hash_value(h,value)` / `hash_table(hash,t,depth)` | 哈希基础运算：key、定点数、混合、字符串、标量、纯表递归（深度≤6，引用跳过） | FNV-1a 风格，与遍历顺序无关（逐对累加） |
| `key_is_behavior(k)` | 判断 key 是否行为/表现资源：`*_function`、`*_animation`、`*_SFX`、audio/sprite_batch/state_machine/texture |  |
| `key_is_container(k)` | 判断 key 是否在 `NETWORK_CONTAINER_KEYS` | 投物/VFX 列表 |
| `table_is_pure(v,depth)` | 判断一张表是否为纯数据（无元表、key 为 number/string、值只含标量或纯表、深度≤6、字段≤512） |  |
| 内部 `plain(v)`（L117） | `graph_digest_roots` 用：表为普通可变表（非冻结/opaque/有元表/根） | 局部函数 |
| 内部 `is_draw_index(k)`（L122） | 数字 key 是否在 1..8（角色绘制缓存） | 局部函数 |
| 内部 `root_has_draw_cache(name)`（L125） | 根名是否以 `obj_char_` 开头 | 局部函数 |

对外返回：`freeze, graph_capture, graph_count, graph_digest_diff, graph_digest_roots, graph_profile, graph_restore, hash_mix, hash_number, hash_obj, hash_pair, hash_projectile, mark_opaque, table_is_pure`。

## 5. `__UNILIB/match/network/protocol.lua`

报文头：`NP`(2) + version(1) + type(1) + seq(u32 LE)，共 8 字节。所有 `u32` 为 LE。

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `decode(data)` | 校验长度/魔数/版本，返回 `{type,seq,payload}` 或 `nil,原因` | 对外 |
| `encode(ptype,seq,payload)` | 拼头 + payload | 对外 |
| `pkt_ack(seq,ack)` | ACK 包：ack(u32) + BUILD(u32) | 对外 |
| `pkt_desync(seq,frame)` | DESYNC 包：frame | 对外 |
| `pkt_hash(seq,frame,hash)` | HASH 包：frame + hash | 对外 |
| `pkt_hello(ptype,seq,session,char_l,char_r,name)` | HELLO/HELLO_ACK：session、char_l、char_r、name（≤32 字节） | 对外 |
| `pkt_input(seq,frame,mask)` | INPUT 包：frame + 20bit 输入 | 对外 |
| `pkt_ping(ptype,seq,t)` | PING/PONG：时间戳 | 对外 |
| `read_ack(pkt)` | 读 ACK → ack, build | 对外 |
| `read_desync(pkt)` / `read_hash(pkt)` / `read_hello(pkt)` / `read_input(pkt)` / `read_t(pkt)` | 相应 payload 解析 | 对外 |
| `r32(s,off)` / `u32(n)` / `u8(n)` | 小端 32 位读写、单字节 | 内部 |

常量：`BUILD=24`、`VERSION=1`；TYPE：HELLO=1、HELLO_ACK=2、INPUT=3、PING=4、PONG=5、BYE=6、HASH=7、ACK=8、DESYNC=15。

## 6. `__UNILIB/match/network/transport.lua`

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `ensure_started()` | 调 `WSAStartup`，只成功一次 | 内部 |
| `make_addr(ip,port)` | 构造 `sockaddr_in`，非法 IP 返回 nil+错误 | 内部 |
| `new()` | 返回 Socket 对象（缓冲区、fd_set、timeval） | 对外唯一函数 |
| `Socket:_readable()` | `select` 检查可读 | 方法 |
| `Socket:close()` / `Socket:is_open()` | 关闭套接字 / 是否已打开 | 方法 |
| `Socket:open(bind_ip,bind_port)` | 新建 UDP socket 并 bind | 方法 |
| `Socket:poll(max_packets=128)` | 非阻塞收包，返回 `{data, ip, port}` 列表；非 wouldblock 错误记入 `recv_error` | 方法 |
| `Socket:send_to(ip,port,data)` | 发送 UDP 数据 | 方法 |

## 7. `__UNILIB/match/network/session.lua`

会话对象 `S`（`session.new` 创建）。只依赖 protocol/transport 和 `love.timer`；不引用仿真和全局表。

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `S.new(sock,opts)` | 必填校验并初始化：对端地址、side/session/角色/名字、输入缓冲、used、hash、统计、RTT、握手状态、开发注入项 | opts 缺项直接 error；`opts.dev` 必填 |
| `fuzz_rand(self)` | 网络注入专用 LCG 随机数（丢包/重复/抖动/乱序） | 不依赖仿真 RNG |
| `S:apply_to(input,side)` | 把 `dirty_inputs` 里变化过的远端输入写入仿真输入表（覆盖旧预测） | 有 inputlog 时打印 `[fix]` |
| `S:confirmed_frame()` | 从当前 confirmed 向后扫描连续存在的 `remote_inputs`，推进并返回确认帧 |  |
| `S:flush_out()` | 发送 `at <= now` 的延迟队列包 |  |
| `S:handle(pkt)` | 按类型处理：HELLO/HELLO_ACK 握手；INPUT 存输入并判断是否需要回滚；ACK 更新 peer_ack/告警 BUILD；DESYNC 回调；HASH 存 pending；PING 回 PONG；PONG 更新 RTT（平滑） | 迟到输入与 `used` 不同且 ≤ 当前帧时记 `rollback_frame` 最小值 |
| `need(tbl,key,where)` | 必填字段检查（局部函数） |  |
| `S:next_seq()` | seq 自增 |  |
| `S:note_used(side,frame,bits)` | 仅远端 side：记该帧实际使用的输入；若尚无远端输入则计 predicted | 用于回滚判定 |
| `S:ready()` | state == ready |  |
| `S:remote_bits(frame)` | 返回已收到的远端输入 |  |
| `S:retransmit()` | 重发 peer_ack+1 起最多 7 帧输入；若落后超过 32 帧则跳过（视为自己领先） |  |
| `S:send_ack(session)` / `S:send_hello(ptype)` | 发送 ACK（HELLO_ACK）/ HELLO |  |
| `S:send_hash(frame,hash)` | 发送 hash 包 |  |
| `S:send_input(frame,bits)` | 记录本地输入并冗余发送最近 8 帧 | 每包独立 seq |
| `S:send_raw(data)` | 发送入口：按注入项决定丢包/重复/抖动/重排/延迟，必要时排队 | 实际 socket 发送也在内 |
| `S:set_frame(frame)` | 记当前仿真帧 |  |
| `S:set_latency(ms)` | 设置人为延迟 |  |
| `S:send_ping(now)` | 每 0.5s 发 PING，上一个 2s 未回则重发 |  |
| `S:ping_ms()` | 返回平滑后的 RTT 毫秒或 nil |  |
| `S:silent_time(now)` | now - 最近有效收包时间 |  |
| `S:start_handshake()` | state=handshaking，发首个 HELLO |  |
| `S:started(now)` | 仅 ready 且经过 0.5s 起跑延迟后返回 true | 两端各自计时 |
| `S:take_rollback()` | 取出并清空 `rollback_frame`，计 rollbacks |  |
| `S:update(time_now)` | 每帧：flush 队列；装配开发断线注入（到时间后丢包 Ms）；轮询收包并 dispatch；ready 时 retransmit/ping/每 10 帧或 ACK 变化时发 ACK；handshaking 每 0.25s 重发 HELLO | 唯一网络时间入口 |

## 8. `__UNILIB/match/simulation/input.lua`

输入以“每侧每帧一个 20bit 位图”存储；“命令表→位图”依赖游戏全局 `INPUT_SYS_COMMAND_TABLE`。导出的只有 `apply,current_bits,dump_input_trace,fuzz_coverage,get,sample_local,set`。

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `input_apply(frame)` | 正向/重算都调用：两侧取该帧输入（`<0` 取 0），在线时 `session:note_used`，解码写入 `INPUT_SYS_CURRENT_COMMAND[side]`，推进输入状态机；DEV 下打印输入日志、输入轨迹、按帧 dump | 会调用游戏函数 `state_machine_input`；**这是把游戏输入状态机耦合进 input 模块的位置** |
| `input_get(side,frame)` | 取已存输入；没有则向前找最近一个已存值（最多 64 帧），再没有返回 0 | 预测稳定性的关键 |
| `input_sample_local(side,frame)` | 采样本地输入：fuzz 模式用 pattern，bot 模式用固定 bot，否则读本地控制器；写入输入表并返回 | 在线时由 `network_step` 调用；回滚重算不走采样 |
| `input_set(side,frame,bits)` | 直接写入输入表（tobit） | 测试用；对外 |
| `input_current_bits(side)` | 把当前 `INPUT_SYS_CURRENT_COMMAND[side]` 转成位图 | 离线回放录制用 |
| `input_bits_to_table(bits,command)` | 位图解码到命令表（20 个字段） | 游戏输入表 |
| `input_table_to_bits(command)` | 命令表编码为位图 |  |
| `input_trace_push(frame,bits_l,bits_r)` | 非重算时追加一行输入轨迹，保留最近 300 帧 | DEV 下由 `input_apply` 调用；`dump_input_trace` 写盘 |
| `dump_input_trace()` | 把输入轨迹写到 `input_trace_<side>.txt` | 对外；dev_case 手动导出 |
| `fuzz_dir_bits(side,dir)` | 方向字符串转位图（相对 side 的前后） | 内部；非法方向 error |
| `fuzz_next_plan(side)` | 从洗牌后的 pattern 袋取下一个，记录覆盖 | 内部 |
| `fuzz_rand(side)` | fuzz 专用确定性随机（独立 RNG，种子来自 `fuzz_seed`） | 内部 |
| `input_fuzz_pattern_bits(side,frame)` | 按当前 pattern 计划逐帧输出位图，步进/用完换下一个 | 内部 |
| `input_bot_bits(side,frame)` | 测试 bot：周期 40 帧的固定按键序列 | 内部 |

## 9. `__UNILIB/match/simulation/events.lua`

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `events_begin(frame)` | 为当前帧建事件列表 | 帧开始时调用 |
| `events_emit(event)` | 仅 `capture_events` 时把事件追加到当前帧列表 | 对外；音频等发出 `{kind="sfx"/"sfx_stop",obj=...}` |
| `events_confirm(frame)` | 播放 `events_confirmed+1..frame` 的事件（sfx 播放/停止），删除列表并推进确认帧；不允许回退 | 对外 |
| `events_discard_after(frame)` | 删除帧号 > frame 的事件列表，不回退 `events_confirmed` | 回滚时调用 |
| `events_drop_until(frame)` | 删除帧号 ≤ frame 的列表（不播放） | 对外 |
| `events_count(frame)` / `events_reset()` | 查数量 / 清空全部（重置事件表） | reset 对外 |
| `events_play_sfx(sfx_obj)` | 停止并播放 `obj.audio`，累加 `sfx_play_count` | 内部 |

## 10. `__UNILIB/match/simulation/rng.lua`

加载时把 `math.random` 替换为 `_random`。导出 `new,next,reseed,start`。

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `_random(a,b)` | `math.random` 替代：走当前活动随机流 | 内部 |
| `active_rng()` | `SIMULATION.rng` 尚未建立时返回 `BOOT_RNG` | 内部 |
| `reseed(frame)` | 按帧号计算种子并建立新的仿真随机流 | 正向和重算每帧都调用 |
| `rng_new(seed)` | 创建随机流表 `{s=...}`（0 种子回退默认） | 对外 `new` |
| `rng_next(rng)` | xorshift32 推进一步，返回 [0,1) | 对外 `next` |
| `rng_random(rng,a,b)` | 兼容 math.random 的参数形式 | 内部 |
| `start()` | 用固定 `START_SEED` 建立随机流 | 场景网络初始化时调用；离线只走这条 |

## 11. `__UNILIB/match/replay/main.lua`

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `start(meta)` | 若上一场未收尾先 finish；仅 match 模式真正录制；初始化元数据、帧号 -1、带时间戳路径、清理旧文件 | 对外 |
| `record(frame,bits_l,bits_r)` | 追加一行 `frame bitsL bitsR`，每 120 帧写盘 | 对外 |
| `record_frame(bits_l,bits_r)` | 用内部帧计数器记录下一帧 | 内部；离线录制 |
| `record_current()` | 取当前输入位图并记录一帧 | 内部 |
| `update_game_scene_match_replay()` | 离线对战主循环调用：match 模式首次自动 start，然后每帧 record_current | 对外 |
| `finish()` | 写盘并关闭录制 | 对外；场景离开时调用 |
| `flush()` | 把当前内存行覆盖写入文件 | 对外 |
| `is_active()` | 是否正在录制 | 对外 |
| `prune_old_replays()` | 只保留最近 100 个符合命名格式的回放文件 | 内部 |

## 12. `__UNILIB/dev/*`

dev 目录只在 DEV_MODE 加载。模块自身不判断 DEV_MODE。

### 12.1 `dev/main.lua`

没有函数；require 并组装 `diagnostics / match_hooks / mode / options / test.{rollbacktest,udptest,vfxtest}` 到 `UNILIB.dev`。

### 12.2 `dev/options.lua`

没有函数；模块表是加载时读一次的环境变量开关：`rootdump`、`snapdump_frame/from/to/ranges`、`statedump_frame`、`snap_autodump`、`inputlog/from/to`、`inputdump`、`framehash`、`pairhash`、`chardump_frame`、`assert_roots`。

### 12.3 `dev/mode.lua`

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `boot_select()` | 扫 `TEST_ENV` 里的环境变量：写 `DEV_TEST[flag]`、选第一个命中的模式设置 `GAME_MODE` 与 `NETWORK_OPTIONS.enabled`；自动测试时安装错误处理器；读测试角色/关卡；关闭训练调试开关；返回是否走测试启动 | 只在 `main.love.load` 的 DEV 分支调用；无命中返回 false |
| `test_char_id(env)` | 从环境变量读角色编号，校验范围与角色文件是否存在 | 内部 |
| `test_stage_name()` | 从 `NETWORK_TEST_STAGE` 读关卡并校验文件 | 内部 |
| `install_test_errorhandler()` | 替换 `love.errorhandler`：打印错误/栈/帧号/准星/最近轨迹后 `os.exit(3)` | 内部 |
| `test_reticle_line(tag,obj)` | 格式化角色准星相关状态（`shot_sys_*`、动画槽位） | 内部；依赖角色字段 |
| `test_trace_push()` | 非重算时把两侧准星状态压入最近 40 帧轨迹 | 内部；`match_hooks.after_core` 在 fuzz 时调用 |
| `active_tests()` | 根据 `DEV_TEST` 与 `UNILIB.dev.test` 组装开启的测试模块列表；缺模块 error | 内部 |
| `boot_tests()` | 对开启的测试调用 `boot()` | 对外；由 `network_scene_preset` 调用 |
| `test_takeover()` | 返回第一个 `should_takeover()` 为真的测试 | 对外；main.lua 用 |
| `test_owns_input(takeover)` | 有接管者或任一开启测试声明 `owns_input` 时返回 true | 对外；main.lua 据此跳过 `update_input` |
| `test_owns_exit()` | 任一开启测试声明 `owns_exit` | 对外；fuzz 结束时不替它退出 |
| `udp_case_run()` | 若 `NETWORK_UDP_TEST=1` 运行 udptest.run/session 并 `love.event.quit`，返回 true | 对外；main.love.load 调用 |
| `update()` | 按 `GAME_MODE` 分发 `MODE_UPDATE`：训练模式调用 `DEV_debug_game_scene_set_update()`；dev_case 在按小键盘减号时 dump 输入轨迹并退出 | 对外；main.lua 的调用点是 `if ...update() then return end`，但 update() 没有 return 分发结果，该分支目前永远不会命中 |

启动模式环境变量（`TEST_ENV`）：`NETWORK_VFX_TEST`→mode 5 且 flag vfxtest；`NETWORK_ROLLBACK_TEST`→mode 5 且 flag rollbacktest；`NETWORK_UDP_TEST` 由 udp_case_run 单独处理（不进 game_scene）；`NETWORK_ONLINE_TEST`→mode 3 且 net=true；`NETWORK_OFFLINE_TEST`→mode 0。

### 12.4 `dev/match_hooks.lua`

由 `match/main.lua` 在帧管线固定位置调用（只在 DEV_MODE 下）。

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `before_core(frame)` | 若 `NETWORK_DESYNC_INJECT` 等于该帧且本端为 L，则扣 L 方 1 点血 | 正向与重算都会执行 → 结果确定 |
| `after_core(frame)` | fuzz 时记准星轨迹；第 1 帧打印输入/控制器信息；fuzz 达到 `fuzz_frames` 且测试不 owns_exit 时调用 `fuzz_finish` | 仅正向管线 |
| `after_snapshot(frame)` | 第 1 帧打印图快照规模与 top10 子树；满足条件时做 `verify_rollback(frame,k)` | 仅正向管线；校验内部会再做一次回滚重算 |
| `handshake_wait(now)` | fuzz 模式下握手超过 20s 退出（码 4） | 仅 session 未 started 时 |
| `fuzz_finish(frame)` | 写 framehash、打印覆盖率/会话统计/回滚与 desync 统计，按失败数退出 | 内部 |
| `verify_presync()` | 调用 `NETWORK_VERIFY_PRESYNC` 登记的函数（绘制定位前置同步） | 内部 |
| `verify_rollback(frame,k)` | 记录当前图摘要 → `rollback_to(frame-k)` → 再取摘要并 diff；累计 verify 统计与差异字段；不把校验回滚计入正常计数 | 内部；当前较重 |
| `verify_summary()` | 打印校验汇总、差异字段、状态覆盖统计，返回 fail 数 | 对外；rollbacktest 结束时调用 |
| `verify_trace()` | 采样双方角色 `NETWORK_VERIFY_TRACE_KEYS` 字段值到 `NETWORK.verify_trace` | 内部 |

### 12.5 `dev/diagnostics.lua`

只导出 `before_snapshot, desync_lines, gc, gc_per60, hash_roots_live`；其余为内部辅助。

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `before_snapshot(frame)` | 按开关在指定帧转储快照 / 实时状态 / 角色字段（chardump） | `match/main` 正向帧调用 |
| `dump_snapshot(frame,side)` | 把指定帧快照展开成文本并存盘（含每个根 hash、可选 pair hash、世界 hash） | 内部 |
| `dump_value(lines,prefix,v,depth)` | 递归展开纯数据表为 `a.b.c=值` 行（深度≤8） | 内部 |
| `gc(f)` | 快照被清理前：按开关记 framehash、区间快照转储、最终输入 dump | 由 `network_snapshot_gc` 调用 |
| `gc_per60(f)` | 60 倍数帧快照被清理前：rootdump / autodump | 同上 |
| `hash_roots_live()` | 对当前全局根/标量/投物算 hash（不走快照） | 对外；desync 报告每 60 帧记录用 |
| `desync_lines(f,lines)` | 在 desync 报告中追加该帧输入、used/remote、root_hash 明细 | 对外 |
| `materialize(index,t,memo)` | 按图快照把某表展开成只读深拷贝（诊断视图，不用于恢复） | 内部 |
| `snapshot_lines(world)` | 把整个快照展开为文本行（根、标量、side RNG） | 内部 |
| `state_dump(frame,side)` | 把实时状态（根、标量、投物、±6 帧输入/used/remote）写到 `state_<side>.txt` | 内部 |
| `world_obj(world,i)` | 按需展开并缓存快照第 i 个根的只读视图；hash-only 快照返回 nil | 内部 |

### 12.6 `dev/test/rollbacktest.lua`

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `boot()` | 打开 fuzz、默认回滚深度 3 / 3000 帧、扩大快照窗口；把全局 `update_game_scene_core` 替换为“按需驱动 match.step”的包装 | 只在测试标志打开时由 `boot_tests` 调用；覆盖全局函数 |
| `step()` | 每帧：为 R 侧采样 fuzz 输入，调用 `UNILIB.match.step()`，每 600 帧打印进度，到帧数后 finish | 内部 |
| `maybe_refill()` | 每 `NETWORK_REFILL_EVERY` 帧在仿真内把双方热量/OD 槽加满，制造 UA/OD 覆盖 | 内部；原函数/重算都执行 |
| `maybe_wallbreak()` | 每 `NETWORK_WALLBREAK_EVERY` 帧在仿真内交替触发 L→R/R→L 碎墙 | 内部；依赖舞台/角色/游戏函数 |
| `finish(code)` | 调 verify_summary、检查 wallbreak 次数、按失败/错误定制退出码并退出 | 内部 |

导出 `boot`、`owns_input=true`、`owns_exit=true`。

### 12.7 `dev/test/udptest.lua`

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `run()`（内部名 `test_network_udptest_run`） | 同进程两个 socket 跑：握手、输入冗余抗丢包、ping/pong、坏包不崩 | 对外 `run` |
| `session()`（内部名 `test_network_udptest_session`） | 构造两个 session：握手、双向输入交换、迟到输入触发回滚点检测 | 对外 |
| `log(fmt,...)` | 打印 `[udp test]` 日志 | 内部 |
| 局部 `check` / `should_drop` / `pump` | 断言记录、确定性丢包、驱动两个会话 | 内部 |

### 12.8 `dev/test/vfxtest.lua`

| 函数 | 作用 | 备注 |
| --- | --- | --- |
| `boot()`（内部名 `test_network_vfxtes_boot`） | 初始化测试状态、冻结输入、设本地 L、预填 0..600 帧空输入、保存截图目录 | 对外 `boot` |
| `should_takeover()`（内部名 `test_network_vfxtes_should_takeover`） | 当进入主 update 块且 `SCENE_TIMER>=20` 时接管本帧 | 对外 |
| `update()`（内部名 `test_network_vfxtes_update`） | 逐帧：摆位、按脚本写输入、驱动 `update_game_scene_network` 与表现、可选性能采样、定时截图、到帧数退出 | 对外 |
| `test_network_vfxtes_dump(tag)` | 打印双方 VFX 数量、血量/状态、每个 VFX 字段 | 内部 |
| `test_network_vfxtes_mem_test()` | 测动画加载与 VFX 插入的内存/耗时 | 内部 |
| `test_network_vfxtes_shot(name,frame)` | dump 后 `captureScreenshot` | 内部 |
