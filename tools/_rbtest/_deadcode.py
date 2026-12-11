# 死代码扫描(只读): 顶层函数 / 文件级 local / UNILIB 导出项 / 文件
# 规则:
#   - 引用 = 名字 token(不在 . : 之后, 不是表构造的 key) + 字符串字面量里正好等于这个名字
#   - 从"顶层非函数代码"出发做可达性: 只被死函数引用的函数也算死(传递)
#   - 名字可能是拼出来的(字符串 .. 变量)时单独列为"可能动态调用", 不算死
import io,re,os,glob,collections
B=r'H:\_love\BLAZBLUE_STRIVE'
exec(open(B+r'\tools\_rbtest\_luarefactor.py',encoding='utf-8').read())
SKIP=('design_document','_refactor_backup','\\tools\\','\\.git\\')
THIRD={'dkjson.lua','lovebird.lua','lume.lua','lurker.lua'}
files=[f for f in glob.glob(B+r'\**\*.lua',recursive=True) if not any(k in f for k in SKIP)]
rel=lambda f:f[len(B)+1:]

defs={}          # key -> dict(file,line,kind)
refs=collections.defaultdict(set)   # owner -> set(target names, raw)
root_refs=set()
strings=collections.Counter(); frags=set(); fields=set()
file_locals={}
exports=[]       # (file,key,value_name)
writes=collections.defaultdict(set)
def strip_str(v): 
    return v[1:-1] if v[0] in '"\'' else re.sub(r'^\[=*\[|\]=*\]$','',v)

for f in files:
    r=rel(f)
    s=io.open(f,encoding='utf-8',errors='replace').read().replace('\r\n','\n')
    try: toks=[t for t in tokenize(s) if t.t!='comment']
    except Exception as e: print('TOKENIZE FAIL',r,e); continue
    third=os.path.basename(f) in THIRD
    # 第一遍: 深度 / 顶层 local
    depth=0;br=0;D=[]
    for t in toks:
        D.append((depth,br))
        if t.t=='kw':
            if t.v in OPEN: depth+=1
            elif t.v in CLOSE: depth-=1
        elif t.t=='op':
            if t.v in '({[': br+=1
            elif t.v in ')}]': br-=1
    locs=set()
    for i,t in enumerate(toks):
        if t.t=='kw' and t.v=='local' and D[i]==(0,0):
            j=i+1
            if toks[j].v=='function': j+=1
            while j<len(toks) and toks[j].t=='name':
                locs.add(toks[j].v); j+=1
                if j<len(toks) and toks[j].v==',': j+=1
                else: break
    file_locals[r]=locs
    decl_pos=set()
    for i,t in enumerate(toks):
        if t.t=='kw' and t.v=='local':
            j=i+1
            if toks[j].v=='function': j+=1
            while j<len(toks) and toks[j].t=='name':
                decl_pos.add(j); j+=1
                if j<len(toks) and toks[j].v==',': j+=1
                else: break
    def key(name): return (r,name) if name in locs else name
    # 第二遍: 顶层函数定义区间
    owner_at=[None]*len(toks); i=0
    while i<len(toks):
        t=toks[i]; d=D[i]
        name=None;start=None
        if d==(0,0):
            if t.v=='function' and i+2<len(toks) and toks[i+1].t=='name' and toks[i+2].v=='(':
                name=toks[i+1].v;start=i;fpos=i
            elif t.v=='local' and toks[i+1].v=='function':
                name=toks[i+2].v;start=i;fpos=i+1
            elif t.t=='name' and i+2<len(toks) and toks[i+1].v=='=' and toks[i+2].v=='function' and (i==0 or toks[i-1].v not in('.',':',',')):
                name=t.v;start=i;fpos=i+2
            elif t.v=='local' and toks[i+1].t=='name' and i+3<len(toks) and toks[i+2].v=='=' and toks[i+3].v=='function':
                name=toks[i+1].v;start=i;fpos=i+3
        if name:
            # 找 function 对应的 end
            dd=0;j=fpos
            while True:
                if toks[j].t=='kw':
                    if toks[j].v in OPEN: dd+=1
                    elif toks[j].v in CLOSE:
                        dd-=1
                        if dd==0: break
                j+=1
            k=key(name)
            if not third:
                defs.setdefault(k,dict(file=r,line=t.line,local=isinstance(k,tuple),name=name))
            for q in range(start,j+1): owner_at[q]=k
            owner_at[start]=('DEF',)  # 定义处的名字本身不算引用
            for q in range(start,fpos+1):
                if toks[q].t=='name' and toks[q].v==name: owner_at[q]=('DEF',)
            i=j+1;continue
        i+=1
    # 第三遍: 引用
    for i,t in enumerate(toks):
        own=owner_at[i]
        if own==('DEF',): continue
        prev=toks[i-1].v if i>0 else ''
        nxt=toks[i+1].v if i+1<len(toks) else ''
        if t.t=='name':
            if prev in('.',':'): fields.add(t.v); continue
            if nxt=='=' and prev in('{',',') and D[i][1]>0: fields.add(t.v); continue
            if i in decl_pos: continue
            if nxt=='=' and D[i][1]==0:
                writes[key(t.v)].add(r); continue
            tgt=key(t.v)
            (refs[own] if own else root_refs).add(tgt)
        elif t.t=='str':
            v=strip_str(t.v)
            if prev=='[' : fields.add(v)
            if re.fullmatch(r'[A-Za-z_]\w*',v):
                strings[v]+=1
                (refs[own] if own else root_refs).add(v)
                (refs[own] if own else root_refs).add((r,v))
            if prev=='..' or nxt=='..':
                if len(v)>=6: frags.add(v)
    # UNILIB 导出表: return { key = value } / local X = {...} return X
    if r.startswith('__UNILIB') and not third:
        m=re.search(r'\n(?:local (\w+) = \{\n(.*?)\n\}\n(?:.*\n)*?return \1|return \{\n(.*?)\n\})\s*$',s,re.S)
        body=(m.group(2) or m.group(3)) if m else ''
        for mm in re.finditer(r'^    (\w+) = ([\w\.]+),?\s*(?:--.*)?$',body,re.M):
            exports.append((r,mm.group(1),mm.group(2)))

# 可达性
live=set(); stack=list(root_refs)
while stack:
    k=stack.pop()
    if k in live: continue
    live.add(k)
    stack.extend(refs.get(k,()))
def maybe_dynamic(name):
    return [fr for fr in frags if (name.startswith(fr) or name.endswith(fr)) and fr!=name]
dead=collections.defaultdict(list); dyn=collections.defaultdict(list)
for k,d in defs.items():
    if k in live: continue
    direct=any(k in v for o,v in refs.items() if o!=k) or k in root_refs
    md=maybe_dynamic(d['name'])
    (dyn if md else dead)[d['file']].append((d['line'],d['name'],'local' if d['local'] else 'global','只被死代码引用' if direct else '零引用',md[:2]))
# 文件级非函数 local 从未使用
unused_locals=collections.defaultdict(list)
for f in files:
    r=rel(f)
    if os.path.basename(f) in THIRD: continue
    for n in file_locals.get(r,()):
        k=(r,n)
        if k in defs: continue
        if k not in root_refs and not any(k in v for v in refs.values()):
            unused_locals[r].append(n)
# 导出项没人用
unused_exports=[(r,k,v) for r,k,v in exports if k not in fields]
out=[]
P=out.append
P('# 死代码扫描结果\n')
for r in sorted(dead):
    P('## '+r)
    for x in sorted(dead[r]): P('  L%-6d %-6s %-55s %s'%(x[0],x[2],x[1],x[3]))
P('\n# 可能是拼名字动态调用(不算死, 需人工确认)')
for r in sorted(dyn):
    for x in sorted(dyn[r]): P('  %s L%d %s  <- %s'%(r,x[0],x[1],x[4]))
P('\n# 文件级 local 从未使用')
for r in sorted(unused_locals): P('  %s: %s'%(r,', '.join(sorted(unused_locals[r]))))
P('\n# UNILIB 导出项从未以 .key 访问')
for x in unused_exports: P('  %s: %s = %s'%x)
P('\n# 只写不读的全局变量(非函数; 可能被 _G 前缀扫描 / 字符串取用, 需人工确认)')
allread=set(root_refs)|set().union(*refs.values())
for k,rs in sorted(writes.items(),key=lambda x:str(x[0])):
    if isinstance(k,tuple) or k in defs or k in allread: continue
    if any(os.path.basename(x) in THIRD for x in rs): continue
    P('  %-55s 写于 %s'%(k,', '.join(sorted(rs))[:120]))
P('\n# 只写不读的文件级 local')
for k,rs in sorted(writes.items(),key=lambda x:str(x[0])):
    if not isinstance(k,tuple) or k in defs or k in allread: continue
    if os.path.basename(k[0]) in THIRD: continue
    P('  %s: %s'%k)
txt='\n'.join(out)
io.open(B+r'\tools\_rbtest\deadcode_report.txt','w',encoding='utf-8').write(txt)
print(txt)
