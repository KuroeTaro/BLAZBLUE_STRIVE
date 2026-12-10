# __UNILIB 结构重排工具(一次性重构用)
# 每个文件整理成: 头注释 -> 依赖(local x = require, 按名字) -> local 声明(按名字)
#                 -> 实际赋值(函数定义/字面量初值, 按名字) -> 加载时执行(保持原顺序) -> 组件返回(按 key)
import io,re,os,bisect

KW=set('and break do else elseif end false for function goto if in local nil not or repeat return then true until while'.split())
NAME_RE=re.compile(r'[A-Za-z_]\w*')
NUM_RE=re.compile(r'0[xX][0-9a-fA-F]+(?:ULL|LL)?|(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?(?:ULL|LL)?')
OPS2=('..','==','~=','<=','>=','::')

class Tok:
    __slots__=('t','v','a','b','line','eline','d','br')
    def __repr__(self): return '%s:%r@%d'%(self.t,self.v,self.line)

def tokenize(s):
    nl=[i for i,c in enumerate(s) if c=='\n']
    def lineof(p): return bisect.bisect_right(nl,p-1)+1
    toks=[];i=0;n=len(s)
    def add(t,a,b):
        k=Tok();k.t=t;k.v=s[a:b];k.a=a;k.b=b;k.line=lineof(a);k.eline=lineof(b-1);k.d=0;k.br=0;toks.append(k)
    while i<n:
        c=s[i]
        if c in ' \t\r\n\f\v': i+=1;continue
        if s.startswith('--',i):
            m=re.match(r'--\[(=*)\[',s[i:i+80])
            if m:
                cl=']'+m.group(1)+']';j=s.find(cl,i+len(m.group(0)))
                if j<0: raise SyntaxError('unclosed long comment line %d'%lineof(i))
                j+=len(cl)
            else:
                j=s.find('\n',i);j=n if j<0 else j
            add('comment',i,j);i=j;continue
        if c=='"' or c=="'":
            j=i+1
            while True:
                if j>=n: raise SyntaxError('unclosed string line %d'%lineof(i))
                d=s[j]
                if d=='\\': j+=2;continue
                if d=='\n': raise SyntaxError('newline in string line %d'%lineof(i))
                if d==c: break
                j+=1
            add('str',i,j+1);i=j+1;continue
        if c=='[':
            m=re.match(r'\[(=*)\[',s[i:i+80])
            if m:
                cl=']'+m.group(1)+']';j=s.find(cl,i+len(m.group(0)))
                if j<0: raise SyntaxError('unclosed long string line %d'%lineof(i))
                add('str',i,j+len(cl));i=j+len(cl);continue
        if c.isalpha() or c=='_':
            m=NAME_RE.match(s,i);add('kw' if m.group(0) in KW else 'name',i,m.end());i=m.end();continue
        if c.isdigit() or (c=='.' and i+1<n and s[i+1].isdigit()):
            m=NUM_RE.match(s,i);add('num',i,m.end());i=m.end();continue
        if s.startswith('...',i): add('op',i,i+3);i+=3;continue
        if s[i:i+2] in OPS2: add('op',i,i+2);i+=2;continue
        add('op',i,i+1);i+=1
    return toks

OPEN={'function','if','do','repeat'};CLOSE={'end','until'}
CONT_PREV={'=',',','..','and','or','+','-','*','/','%','^','(','{','[','not','local','return','<','>','<=','>=','==','~=','#','.',':','then','else','elseif','in','do','function','while','until','for','repeat'}
CONT_NEXT={'and','or','..','+','-','*','/','%','^',')','}',']','.',':','==','~=','<=','>=','<','>','=',',','(','[','then','do','in','#','not'}

def split_statements(toks):
    code=[t for t in toks if t.t!='comment']
    stmts=[];cur=[];depth=0;br=0;prev=None
    for t in code:
        if cur and depth==0 and br==0 and t.line!=prev.eline \
           and not (prev.t in('op','kw') and prev.v in CONT_PREV) \
           and not (t.t in('op','kw') and t.v in CONT_NEXT):
            stmts.append(cur);cur=[]
        t.d=depth;t.br=br
        cur.append(t)
        if t.t=='kw':
            if t.v in OPEN: depth+=1
            elif t.v in CLOSE: depth-=1
        elif t.t=='op':
            if t.v in('(','{','['): br+=1
            elif t.v in(')','}',']'): br-=1
        prev=t
    if cur: stmts.append(cur)
    if depth!=0 or br!=0: raise SyntaxError('unbalanced depth=%d br=%d'%(depth,br))
    for st in stmts:
        for k,t in enumerate(st):
            if k>0 and t.d==0 and t.br==0 and t.t=='kw' and t.v in('local','function') and st[k-1].v not in('=','(',',','local','return'):
                raise SyntaxError('two statements on one line? line %d'%t.line)
    return stmts

def layout(s,toks,stmts):
    lines=s.split('\n')
    spans=[(st[0].line,st[-1].eline) for st in stmts]
    for (a1,b1),(a2,b2) in zip(spans,spans[1:]):
        if a2<=b1: raise SyntaxError('statements share line %d'%b1)
    comment_lines=set()
    for t in toks:
        if t.t=='comment': comment_lines.update(range(t.line,t.eline+1))
    covered=set()
    for a,b in spans: covered.update(range(a,b+1))
    for k,l in enumerate(lines,1):
        if k not in covered and l.strip()!='' and k not in comment_lines:
            raise SyntaxError('stray code line %d: %s'%(k,l))
    pre=[[] for _ in stmts]
    first=spans[0][0] if spans else len(lines)+1
    head=lines[:first-1]
    if '' in [h.strip() for h in head]:
        cut=[h.strip() for h in head].index('')
        header=head[:cut]; rest=[h for h in head[cut:] if h.strip()!='']
        if stmts: pre[0]=rest
        else: header=head
    else:
        header=head
    for i in range(1,len(stmts)):
        pre[i]=[l for l in lines[spans[i-1][1]:spans[i][0]-1] if l.strip()!='']
    trailing=[l for l in lines[spans[-1][1]:] if l.strip()!=''] if stmts else []
    texts=['\n'.join(lines[a-1:b]) for a,b in spans]
    return header,pre,texts,trailing

def refs(val):
    out=set()
    for i,t in enumerate(val):
        if t.t!='name': continue
        if i>0 and val[i-1].v in('.',':'): continue
        if i+1<len(val) and val[i+1].v=='=' and i>0 and val[i-1].v in('{',','): continue
        out.add(t.v)
    return out

def classify(st,text):
    v=[t.v for t in st]
    def is_name(i): return i<len(st) and st[i].t=='name'
    if v[0]=='local' and len(v)>2 and v[1]=='function' and is_name(2):
        return dict(kind='func',name=v[2],text=re.sub(r'^local\s+function\b','function',text,1),was_local=True)
    if v[0]=='function' and is_name(1):
        j=1;parts=[v[1]];sep=None
        while j+2<len(v) and v[j+1] in('.',':') and is_name(j+2):
            sep=v[j+1];parts.append(v[j+2]);j+=2
        if len(parts)==1: return dict(kind='func',name=parts[0],text=text,was_local=False)
        return dict(kind='method',tbl=parts[0],name='.'.join(parts),text=text)
    if v[0]=='local':
        j=1;names=[]
        while is_name(j):
            names.append(v[j]);j+=1
            if j<len(v) and v[j]==',': j+=1
            else: break
        if j>=len(v): return dict(kind='decl',names=names,text=text)
        if v[j]=='=':
            val=st[j+1:]
            if len(names)>1: return dict(kind='stmt',decl=names,text=re.sub(r'^local\s+','',text,1))
            nm=names[0]
            if len(val)==4 and val[0].v=='require' and val[1].v=='(' and val[2].t=='str' and val[3].v==')':
                return dict(kind='dep',name=nm,text=text)
            return dict(kind='var',name=nm,val=val,text=re.sub(r'^local\s+','',text,1),orig=text,
                        empty_table=(len(val)==2 and val[0].v=='{' and val[1].v=='}'))
        raise SyntaxError('weird local line %d'%st[0].line)
    if st[0].t=='name' and len(v)>2 and v[1]=='=':
        return dict(kind='assign',name=v[0],val=st[2:],text=text)
    if v[0]=='return': return dict(kind='return',text=text,toks=st)
    return dict(kind='stmt',text=text)

def inner_declared(toks):
    # 所有函数内部声明的名字(参数 / local / for 变量), 不含顶层声明
    code=[t for t in toks if t.t!='comment']
    out=set()
    for i,t in enumerate(code):
        if t.t!='kw': continue
        if t.v=='function':
            j=i+1
            while j<len(code) and code[j].v!='(': j+=1
            j+=1
            while j<len(code) and code[j].v!=')':
                if code[j].t=='name': out.add(code[j].v)
                j+=1
        elif t.v=='local' and t.d>0:
            j=i+1
            if j<len(code) and code[j].v=='function': j+=1
            while j<len(code) and code[j].t=='name':
                out.add(code[j].v);j+=1
                if j<len(code) and code[j].v==',': j+=1
                else: break
        elif t.v=='for':
            j=i+1
            while j<len(code) and code[j].t=='name':
                out.add(code[j].v);j+=1
                if j<len(code) and code[j].v==',': j+=1
                else: break
    return out

def apply_edits(s,edits):
    for a,b,r in sorted(edits,reverse=True): s=s[:a]+r+s[b:]
    return s

def replace_path(s,path,repl):
    # path: ['UNILIB','match','state'] 后面必须跟 '.'; repl='' 时连同后面的 '.' 一起删
    toks=tokenize(s);split_statements(toks)
    code=[t for t in toks if t.t!='comment']
    edits=[]
    for i,t in enumerate(code):
        if t.t!='name' or t.v!=path[0] or (i>0 and code[i-1].v in('.',':')): continue
        j=i;ok=True
        for p in path[1:]:
            if j+2<len(code) and code[j+1].v=='.' and code[j+2].v==p: j+=2
            else: ok=False;break
        if not ok or j+1>=len(code) or code[j+1].v not in('.',):
            continue
        if repl=='': edits.append((t.a,code[j+1].b,''))
        else: edits.append((t.a,code[j].b,repl))
    return apply_edits(s,edits),len(edits)

def dissolve(s,T):
    # 把模块表 T 的 T.y 函数 / 常量变成 local y; 返回新文本和导出名
    toks=tokenize(s);stmts=split_statements(toks)
    names=set();same=set()
    for st in stmts:
        v=[t.v for t in st]
        if v[0]=='function' and len(v)>4 and v[1]==T and v[2]=='.' and st[3].t=='name' and v[4]=='(':
            names.add(v[3])
        if st[0].t=='name' and v[0]==T and len(v)>3 and v[1]=='.' and st[2].t=='name' and v[3]=='=':
            if len(v)==5 and v[4]==v[2]: same.add(v[2])
            else: names.add(v[2])
    allnames=names|same
    code=[t for t in toks if t.t!='comment']
    others=set();edits=[];colon=0
    for i,t in enumerate(code):
        if t.t=='name' and t.v==T and not(i>0 and code[i-1].v in('.',':')) and i+2<len(code):
            if code[i+1].v==':': colon+=1
            if code[i+1].v=='.':
                f=code[i+2].v
                if f in allnames: edits.append((t.a,code[i+2].b,f))
                else: others.add(f)
    shadow=inner_declared(toks)&allnames
    return apply_edits(s,edits),allnames,same,others,shadow,colon

def parse_ctor(toks,open_tok,close_tok,s):
    inner=[t for t in toks if t.a>=open_tok.b and t.b<=close_tok.a]
    entries=[];cur=dict(lead=[],code=[],trail=None,cl=-1);depth=0;br=0
    for t in inner:
        if t.t=='comment':
            if depth==0 and br==0 and not cur['code']:
                if entries and entries[-1]['cl']==t.line and entries[-1]['trail'] is None: entries[-1]['trail']=t.v
                else: cur['lead'].append(t.v)
            else: cur['code'].append(t)
            continue
        if depth==0 and br==0 and t.t=='op' and t.v in(',',';'):
            cur['cl']=t.line;entries.append(cur);cur=dict(lead=[],code=[],trail=None,cl=-1);continue
        cur['code'].append(t)
        if t.t=='kw':
            if t.v in OPEN: depth+=1
            elif t.v in CLOSE: depth-=1
        elif t.t=='op':
            if t.v in('(','{','['): br+=1
            elif t.v in(')','}',']'): br-=1
    left=[]
    if cur['code']: entries.append(cur)
    else: left=cur['lead']
    out=[]
    for e in entries:
        c=e['code']
        while c and c[-1].t=='comment':
            e['trail']=(c[-1].v+((' '+e['trail']) if e['trail'] else ''));c=c[:-1]
        key=c[0].v if (len(c)>1 and c[0].t=='name' and c[1].v=='=') else s[c[0].a:c[-1].b]
        out.append(dict(key=key,lead=e['lead'],code=s[c[0].a:c[-1].b],trail=e['trail']))
    return out,left

def emit_entries(entries):
    res=[]
    for e in sorted(entries,key=lambda e:(e['key'].lower(),e['key'])):
        for c in e['lead']: res.append('    '+c)
        res.append('    '+e['code']+','+((' '+e['trail']) if e.get('trail') else ''))
    return res

def restructure(s,extra_locals=(),drop=None,force_return=None,return_extra=(),before_return=(),
                decl_comments_to_header=True,keep_return_name=None):
    crlf='\r\n' in s; s=s.replace('\r\n','\n')
    endnl=s.endswith('\n')
    toks=tokenize(s);stmts=split_statements(toks)
    header,pre,texts,trailing=layout(s,toks,stmts)
    items=[]
    for i,(st,tx) in enumerate(zip(stmts,texts)):
        c=classify(st,tx);c['pre']=pre[i];c['order']=i;c['toks']=c.get('toks',st);items.append(c)
    report=dict(dropped=[],made_local=[],global_writes=[],moved=[],late_deps=[],dup=[],decl_comments=[],loadtime=[])
    if drop:
        keep=[]
        for c in items:
            if drop(c): report['dropped'].append(c['text'].split('\n')[0])
            else: keep.append(c)
        items=keep
    classes={c['tbl'] for c in items if c['kind']=='method'}
    # 返回段
    ret=None
    if force_return is not None:
        items=[c for c in items if c['kind']!='return']
        ret=('anon',None,[dict(key=n,lead=[],code='%s = %s'%(n,n),trail=None) for n in force_return],[], [])
    elif items and items[-1]['kind']=='return':
        r=items.pop();rt=r['toks']
        if len(rt)==2 and rt[1].t=='name':
            X=rt[1].v
            idx=[k for k,c in enumerate(items) if c['kind']=='var' and c['name']==X]
            if idx and X not in classes and items[idx[-1]]['val'][0].v=='{' and items[idx[-1]]['val'][-1].v=='}':
                tv=items.pop(idx[-1])
                ents,left=parse_ctor(toks,tv['val'][0],tv['val'][-1],s)
                ret=('named',X,ents,tv['pre']+r['pre'],left)
            else:
                ret=('plain',X,r,r['pre'],[])
        elif len(rt)>1 and rt[1].v=='{' and rt[-1].v=='}':
            ents,left=parse_ctor(toks,rt[1],rt[-1],s)
            ret=('anon',None,ents,r['pre'],left)
        else:
            ret=('raw',None,r,r['pre'],[])
    # local 集合
    depnames={c['name'] for c in items if c['kind']=='dep'}
    locs=set(extra_locals)
    for c in items:
        k=c['kind']
        if k=='decl': locs.update(c['names'])
        elif k in('var','dep'): locs.add(c['name'])
        elif k=='func':
            locs.add(c['name'])
            if not c['was_local'] and c['name'] not in set(extra_locals) and \
               not any(d['kind']=='decl' and c['name'] in d['names'] for d in items):
                report['made_local'].append(c['name'])
        elif k=='stmt' and c.get('decl'): locs.update(c['decl'])
    first_load=None
    deps=[];decl_names=set();class_text={};assigns=[];loads=[]
    seen_fn={}
    for c in items:
        k=c['kind']
        if k=='dep':
            deps.append(c)
            if first_load is not None: report['late_deps'].append(c['name'])
        elif k=='decl':
            decl_names.update(c['names'])
            if c['pre']:
                report['decl_comments'].append((c['names'][0],c['pre']))
        elif k in('func','method'):
            if k=='func': decl_names.add(c['name'])
            if c['name'] in seen_fn: report['dup'].append(c['name'])
            seen_fn[c['name']]=1
            assigns.append(c)
        elif k in('var','assign'):
            if k=='assign' and c['name'] not in locs:
                report['global_writes'].append(c['text'].split('\n')[0]);c['kind']='stmt'
                loads.append(c)
                if first_load is None: first_load=c['order']
                continue
            nm=c['name']
            if k=='var': decl_names.add(nm)
            if k=='var' and nm in classes:
                if not c['empty_table']: raise SyntaxError('class table with initializer: '+nm)
                class_text[nm]=c
                continue
            dep_refs=refs(c['val'])&(locs-depnames-classes-{nm})
            if dep_refs:
                loads.append(c)
                if first_load is None: first_load=c['order']
            else:
                assigns.append(c)
                if first_load is not None: report['moved'].append(nm)
        elif k=='stmt':
            if c.get('decl'): decl_names.update(c['decl'])
            if re.match(r'^[A-Za-z_]\w*\s*=',c['text']) and not c.get('decl'):
                report['global_writes'].append(c['text'].split('\n')[0])
            loads.append(c)
            if first_load is None: first_load=c['order']
        else:
            raise SyntaxError('unexpected '+k)
    report['loadtime']=[c['text'].split('\n')[0][:90] for c in loads]
    out=list(header)
    decl_pre=[]
    for nm,p in report['decl_comments']:
        if decl_comments_to_header: decl_pre+=p
    out+=decl_pre
    def put(c,text=None):
        out.extend(c['pre']);out.append(c['text'] if text is None else text)
    for c in sorted(deps,key=lambda c:(c['name'].lower(),c['name'])): put(c)
    for nm in sorted(decl_names|set(extra_locals),key=lambda n:(n.lower(),n)):
        if nm in depnames: continue
        if nm in class_text: put(class_text[nm],class_text[nm]['orig'])
        else: out.append('local '+nm)
    def akey(c): return (c['name'].lower(),c['name'],c['order'])
    for c in sorted(assigns,key=akey): put(c)
    for c in loads: put(c)
    if ret:
        kind=ret[0]
        if kind in('named','anon'):
            ents=list(ret[2])+[dict(key=k,lead=[],code=v,trail=None) for k,v in return_extra]
            out.extend(ret[3])
            name=keep_return_name or ret[1]
            if kind=='named' or keep_return_name:
                out.append('local %s = {'%name);out+=emit_entries(ents);out+=['    '+l for l in ret[4]];out.append('}')
                out+=list(before_return);out.append('return '+name)
            else:
                out+=list(before_return)
                out.append('return {');out+=emit_entries(ents);out+=['    '+l for l in ret[4]];out.append('}')
        else:
            out.extend(ret[3]);out+=list(before_return);out.append(ret[2]['text'])
    out+=trailing
    res='\n'.join(out)+('\n' if endnl else '')
    if crlf: res=res.replace('\n','\r\n')
    return res,report

def balance(s):
    toks=tokenize(s.replace('\r\n','\n'));split_statements(toks)
    return True
