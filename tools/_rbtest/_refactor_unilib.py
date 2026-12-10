# __UNILIB 组件化重排(12-10 晚): 组件只在 __UNILIB/main.lua(_global) / dev/main.lua / match/main.lua 挂到 UNILIB 上
# 用法: exec(open(...).read()) ; run(write=False) 只预览, run(write=True) 备份后写入
import io,re,os,shutil
B=r'H:\_love\BLAZBLUE_STRIVE'; U=B+r'\__UNILIB'
BK=B+r'\tools\_rbtest\_refactor_backup'
exec(open(B+r'\tools\_rbtest\_luarefactor.py',encoding='utf-8').read())

def rd(rel):
    return io.open(os.path.join(U,rel),encoding='utf-8',newline='').read()
def nl_of(s): return '\r\n' if '\r\n' in s else '\n'
def lf(s): return s.replace('\r\n','\n')
def back(s,nl): return s.replace('\n',nl)
def must(s,old,new,n=1):
    c=s.count(old); assert c==n,(c,n,old[:80]); return s.replace(old,new)

OUT={};REP={}

def generic(rel,pre=None,**kw):
    s=rd(rel)
    if pre: s=back(pre(lf(s)),nl_of(s))
    out,rep=restructure(s,**kw); OUT[rel]=out; REP[rel]=rep

def dissolve_file(rel,T,pre=None,drop_extra=None,extra_names=()):
    s0=rd(rel); nl=nl_of(s0); s=lf(s0)
    if pre: s=pre(s)
    s,names,same,others,shadow,colon=dissolve(s,T)
    assert not shadow,(rel,shadow); assert colon==0,(rel,'colon'); assert not others,(rel,others)
    def drop(c):
        if c['kind']=='var' and c['name']==T: return True
        if c['kind']=='assign' and c['name'] in same and len(c['val'])==1 and c['val'][0].v==c['name']: return True
        if drop_extra and drop_extra(c): return True
        return False
    out,rep=restructure(back(s,nl),drop=drop,force_return=sorted(names|set(extra_names)),extra_locals=sorted(names))
    left=[t for t in tokenize(lf(out)) if t.t=='name' and t.v==T]
    assert not left,(rel,'table still referenced',left[:3])
    OUT[rel]=out; REP[rel]=rep

# ---------------- 入口 / 组装文件(手写) ----------------
def hand_files():
    s0=rd('main.lua'); OUT['main.lua']=back('''-- UNILIB 基础功能库: main.lua 最早期全局导入的唯一接口
-- 组件挂到 UNILIB 上只在三处: 这里(_global), dev/main.lua(UNILIB.dev), match/main.lua(UNILIB.match)
-- 其他文件只 return 自己的组件表, 由所在文件夹的 main 组装
UNILIB = UNILIB or {}
UNILIB._global = require("__UNILIB._global")
if UNILIB._global.DEV_MODE then
    require("__UNILIB.dev.main")
end
require("__UNILIB.match.main")
return UNILIB
''',nl_of(s0))
    s0=rd(r'dev\main.lua'); OUT[r'dev\main.lua']=back('''-- dev 组件入口: 按文件夹/文件名组织模块, 组装后挂到 UNILIB.dev
local diagnostics = require("__UNILIB.dev.diagnostics")
local mode = require("__UNILIB.dev.mode")
local options = require("__UNILIB.dev.options")
local overdrivetest = require("__UNILIB.dev.test.overdrivetest")
local rollbacktest = require("__UNILIB.dev.test.rollbacktest")
local selftest = require("__UNILIB.dev.test.selftest")
local udptest = require("__UNILIB.dev.test.udptest")
local vfxtest = require("__UNILIB.dev.test.vfxtest")
local dev = {
    diagnostics = diagnostics,
    mode = mode,
    options = options,
    test = {
        overdrivetest = overdrivetest,
        rollbacktest = rollbacktest,
        selftest = selftest,
        udptest = udptest,
        vfxtest = vfxtest,
    },
}
UNILIB.dev = dev
return dev
''',nl_of(s0))
    s0=rd(r'match\network\main.lua'); OUT[r'match\network\main.lua']=back('''-- network 组件入口: 只暴露传输层(protocol/transport/session)
local protocol = require("__UNILIB.match.network.protocol")
local session = require("__UNILIB.match.network.session")
local transport = require("__UNILIB.match.network.transport")
return {
    protocol = protocol,
    session = session,
    transport = transport,
}
''',nl_of(s0))
    s0=rd(r'match\simulation\main.lua'); OUT[r'match\simulation\main.lua']=back('''-- simulation 组件入口: 只组合本文件夹实现, 返回对外 API
-- rng 最先加载: 它在加载时把 math.random 换成固定种子的实现
local rng = require("__UNILIB.match.simulation.rng")
local commands = require("__UNILIB.match.simulation.commands")
local events = require("__UNILIB.match.simulation.events")
local input = require("__UNILIB.match.simulation.input")
return {
    commands = commands,
    events = events,
    input = input,
    rng = rng,
}
''',nl_of(s0))

# ---------------- _global.lua: 数据字段保持原顺序, 只排函数 ----------------
def global_file():
    s0=rd('_global.lua'); nl=nl_of(s0); s=lf(s0)
    toks=tokenize(s); stmts=split_statements(toks); header,pre,texts,trailing=layout(s,toks,stmts)
    data=[];fns=[];calls=[];group=[]
    for st,tx,p in zip(stmts,texts,pre):
        v=[t.v for t in st]
        if tx.startswith('UNILIB = UNILIB or {}') or tx.startswith('UNILIB._global = G'): continue
        if v[0]=='G' and v[1]=='.' and v[3]=='=' and v[4]=='function':
            fns.append((v[2],p,tx)); continue
        if v[0]=='G' and v[1]=='.' and v[3]=='(' and v[2].startswith('init_'):
            calls.append('\n'.join(p+[tx])); continue
        data.append('\n'.join(p+[tx]))
    # 第一个判定函数上方的"模式判定"分组注释留在函数段开头
    fns2=[]
    for name,p,tx in fns:
        g=[l for l in p if '模式判定' in l]
        group+=g; fns2.append((name,[l for l in p if l not in g],tx))
    body=header+data+group+['\n'.join(p+[tx]) for name,p,tx in sorted(fns2,key=lambda x:(x[0].lower(),x[0]))]+calls+['return G']+trailing
    OUT['_global.lua']=back('\n'.join(body)+'\n',nl)

# ---------------- replay(手写: 模块状态从 M.xxx 改成 local rec 表) ----------------
def replay_file():
    s0=rd(r'match\replay\main.lua'); nl=nl_of(s0); s=lf(s0)
    s=must(s,'''local M = {}
local VERSION = 1
local MAX_REPLAYS = 100
''','''local M = {}
local rec = {}
local VERSION = 1
local MAX_REPLAYS = 100
''')
    s=must(s,'''UNILIB = UNILIB or {}
UNILIB.replay = M
return M''','''return M''')
    for f in ['active','meta','lines','frame','path']:
        s=re.sub(r'(?<![\w\.])M\.'+f+r'\b','rec.'+f,s)
    # record_current 在原代码里就没有定义(调用会报错), 先声明保留原行为, 见文档
    s=must(s,'''    M.record_current()
end''','''    -- 注意: record_current 从来没有定义过(本地对战录制走到这里会报错), 重构前后行为相同, 待补
    M.record_current()
end''')
    s=must(s,'function update_game_scene_match_replay()','function M.update_game_scene_match_replay()')
    s,names,same,others,shadow,colon=dissolve(s,'M')
    assert not shadow and not colon,(shadow,colon); assert others=={'record_current'},others
    s=re.sub(r'(?<![\w\.])M\.record_current\b','record_current',s)
    out,rep=restructure(back(s,nl),drop=lambda c:c['kind']=='var' and c['name']=='M',
                        force_return=sorted(names),extra_locals=['record_current'])
    OUT[r'match\replay\main.lua']=out; REP[r'match\replay\main.lua']=rep

# ---------------- match/main.lua ----------------
def match_main_pre(s):
    s=must(s,'local protocol = require("__UNILIB.match.network.protocol")\n',
             'local protocol = require("__UNILIB.match.network.protocol")\nlocal NETWORK = require("__UNILIB.match.network.main")\n')
    s=must(s,'''if UNILIB._global.DEV_MODE then
    require("__UNILIB.dev.options")
    dev_diag = require("__UNILIB.dev.diagnostics")
    if NETWORK_SELF_TEST_MODE then
        require("__UNILIB.dev.test.selftest")
    end
    if NETWORK_VFX_TEST_MODE then
        require("__UNILIB.dev.test.vfxtest")
    end
    if NETWORK_OVERDRIVE_TEST_MODE then
        require("__UNILIB.dev.test.overdrivetest")
    end
end''','''if UNILIB._global.DEV_MODE then
    dev_diag = UNILIB.dev.diagnostics
end''')
    s=must(s,'-- 装配: session 是编排层, 允许单向依赖 simulation/replay/state\n',
             '-- 装配: session 是编排层, 允许单向依赖 simulation/replay/state; 子组件在这里挂上, 整个 match 组件挂到 UNILIB.match\n')
    # 这三行注释说的是 network_build_roots, 原来挂在前置声明上面, 挪到函数定义上面
    blk='''-- 找出所有需要进快照的全局(只在场景初始化时做一次)
-- 快照对象登记表: 按类别 + 固定顺序生成, 顺序在两端一致
-- 以后要缩小边界(比如把 HUD/播报/UI 移出仿真)只需要删对应的 add_prefix
'''
    s=must(s,blk,'')
    s=must(s,'\nfunction network_build_roots(','\n'+blk+'function network_build_roots(')
    s,n1=replace_path(s,['UNILIB','match','simulation'],'SIM')
    s,n2=replace_path(s,['UNILIB','match','state'],'STATE')
    print('  match/main: UNILIB.match.simulation->SIM',n1,'UNILIB.match.state->STATE',n2)
    return s

def state_pre(s):
    s,n=replace_path(s,['UNILIB','match','state'],'')
    print('  state: UNILIB.match.state.x -> x',n)
    return s

def run(write=False):
    OUT.clear();REP.clear()
    hand_files(); global_file(); replay_file()
    generic(r'match\main.lua',pre=match_main_pre,
            return_extra=[('network','network = NETWORK'),('replay','replay = R'),('simulation','simulation = SIM'),('state','state = STATE')],
            before_return=['UNILIB.match = M'])
    dissolve_file(r'match\state\main.lua','M',pre=state_pre,drop_extra=lambda c:c['text'].startswith('UNILIB'))
    dissolve_file(r'match\network\protocol.lua','M')
    dissolve_file(r'match\network\transport.lua','M')
    generic(r'match\network\session.lua')
    for r in ['commands','events','rng']: generic('match\\simulation\\%s.lua'%r)
    generic(r'match\simulation\input.lua',pre=lambda s:must(s,'''-- 开发者选项: 只有 UNILIB._global.DEV_MODE 才加载(见 __UNILIB/dev/options.lua)
if UNILIB._global.DEV_MODE then
    require("__UNILIB.dev.options")
end
''',''))
    def mode_pre(s):
        c='-- 返回 true 表示这是"测试/自检"启动, 需要跳过片头直接进 game_scene\n'
        s=must(s,c+'local M = {}\n','local M = {}\n')
        return must(s,'function M.boot_select()',c+'function M.boot_select()')
    dissolve_file(r'dev\mode.lua','M',pre=mode_pre)
    generic(r'dev\diagnostics.lua',pre=lambda s:must(s,'require("__UNILIB.dev.options")\nlocal O','local O'))
    for t in ['overdrivetest','rollbacktest','selftest','udptest','vfxtest']: generic('dev\\test\\%s.lua'%t)
    # 游戏侧唯一调用点
    mb=B+r'\scenes\game_scene\_common\main_blocks.lua'
    m0=io.open(mb,encoding='utf-8',newline='').read()
    mbo=must(m0,'    update_game_scene_match_replay()\n'.replace('\n',nl_of(m0)),'    UNILIB.match.replay.update_game_scene_match_replay()\n'.replace('\n',nl_of(m0)))
    for rel,rep in REP.items():
        print('##',rel,'made_local',rep['made_local'],'dropped',rep['dropped'],'late_deps',rep['late_deps'],'dup',rep['dup'])
        if rep['global_writes']: print('   global writes:',rep['global_writes'])
        print('   load-time:',rep['loadtime'])
    if write:
        if not os.path.exists(BK):
            shutil.copytree(U,BK+r'\__UNILIB')
            os.makedirs(BK+r'\scenes\game_scene\_common',exist_ok=True)
            shutil.copy2(mb,BK+r'\scenes\game_scene\_common\main_blocks.lua')
        for rel,out in OUT.items():
            io.open(os.path.join(U,rel),'w',encoding='utf-8',newline='').write(out)
        io.open(mb,'w',encoding='utf-8',newline='').write(mbo)
        print('written',len(OUT)+1,'files; backup at',BK)
    return OUT

# ---------------- 静态校验 ----------------
import collections
def free_names(s):
    toks=tokenize(lf(s));split_statements(toks)
    code=[t for t in toks if t.t!='comment']
    declared=set();used=set()
    for i,t in enumerate(code):
        if t.t!='name': continue
        prev=code[i-1].v if i>0 else ''
        if prev in('.',':'): continue
        if i+1<len(code) and code[i+1].v=='=' and prev in('{',','): 
            # 表构造里的 key
            j=i-1;d=0
            while j>=0:
                if code[j].v in('}',')',']'): d+=1
                elif code[j].v in('{','(','['):
                    if d==0: break
                    d-=1
                j-=1
            if j>=0 and code[j].v=='{': continue
        used.add(t.v)
    declared=inner_declared(toks)
    for i,t in enumerate(code):
        if t.t=='kw' and t.v=='local' and t.d==0:
            j=i+1
            if code[j].v=='function': j+=1
            while j<len(code) and code[j].t=='name':
                declared.add(code[j].v);j+=1
                if j<len(code) and code[j].v==',': j+=1
                else: break
    return used-declared

def upvalues(s):
    toks=tokenize(lf(s));stmts=split_statements(toks)
    top=set()
    for st in stmts:
        v=[t.v for t in st]
        if v[0]=='local':
            j=1
            if v[1]=='function': j=2
            while j<len(st) and st[j].t=='name':
                top.add(v[j]);j+=1
                if j<len(st) and v[j]==',': j+=1
                else: break
    worst=('',0)
    for st in stmts:
        if st[0].v!='function': continue
        inner=inner_declared(st)
        r=refs(st)-inner
        n=len(r&top)
        if n>worst[1]: worst=(st[1].v,n)
    return len(top),worst

def comments(s):
    return collections.Counter(t.v.strip() for t in tokenize(lf(s)) if t.t=='comment')

def hoist_check(s):
    # 原来"用到在前、local 声明在后"的名字: 原来指向全局, 重排后会指向 local
    toks=tokenize(lf(s));stmts=split_statements(toks)
    first_decl={}
    for i,st in enumerate(stmts):
        v=[t.v for t in st]
        if v[0]=='local':
            j=2 if v[1]=='function' else 1
            while j<len(st) and st[j].t=='name':
                first_decl.setdefault(v[j],i);j+=1
                if j<len(st) and v[j]==',': j+=1
                else: break
    bad=[]
    for i,st in enumerate(stmts):
        for n in refs(st)-inner_declared(st):
            if n in first_decl and first_decl[n]>i: bad.append((n,st[0].line))
    return bad

def validate():
    import contextlib,io as _io
    with contextlib.redirect_stdout(_io.StringIO()): run(write=False)
    ok=True
    for rel,new in OUT.items():
        old=rd(rel)
        co,cn=comments(old),comments(new)
        miss=co-cn; extra=cn-co
        fo,fn=free_names(old),free_names(new)
        newfree=fn-fo; gone=fo-fn
        nloc,worst=upvalues(new)
        hb=hoist_check(old)
        flag=''
        if newfree: flag+=' NEWFREE'
        if nloc>180 or worst[1]>55: flag+=' LIMIT'
        print('%-34s locals=%3d maxup=%2d(%s)%s'%(rel,nloc,worst[1],worst[0],flag))
        if miss: print('    comments missing:',list(miss.items())[:6])
        if extra: print('    comments added:',list(extra.items())[:6])
        if newfree: print('    NEW free names:',sorted(newfree))
        if gone: print('    no longer global:',sorted(gone)[:40])
        if hb: print('    hoist-changed refs:',hb[:10])
