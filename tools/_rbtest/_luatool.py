
import io,re,os
B=r'H:\_love\BLAZBLUE_STRIVE'
U=B+r'\__UNILIB'
KW=re.compile(r'[A-Za-z_]\w*')
def block_end(s,pos):
    i=pos; n=len(s); depth=0
    while i<n:
        c=s[i]
        if s.startswith('--',i):
            m=re.match(r'--\[(=*)\[',s[i:i+20])
            if m: j=s.find(']'+m.group(1)+']',i); i=j+len(m.group(1))+2; continue
            j=s.find('\n',i); i=n if j<0 else j; continue
        if c in '"\'':
            j=i+1
            while s[j]!=c:
                if s[j]=='\\': j+=1
                j+=1
            i=j+1; continue
        if c=='[':
            m=re.match(r'\[(=*)\[',s[i:i+20])
            if m: j=s.find(']'+m.group(1)+']',i); i=j+len(m.group(1))+2; continue
        if c.isalpha() or c=='_':
            m=KW.match(s,i); w=m.group(0)
            if i>0 and s[i-1] in '.:': i=m.end(); continue
            if w in ('function','if','do','repeat'): depth+=1
            elif w in ('end','until'):
                depth-=1
                if depth==0: return m.end()
            i=m.end(); continue
        i+=1
    raise Exception('no end')
def delblock(s,marker,with_comments=True):
    pos=s.find(marker); assert pos>=0, marker
    pos=s.rfind('\n',0,pos)+1
    first=marker.split()[0]
    kw=s.find(first if first in ('function','for','if','do') else 'function',pos)
    e=block_end(s,kw)
    if e<len(s) and s[e]=='\n': e+=1
    st=pos
    if with_comments:
        while True:
            p=s.rfind('\n',0,st-1)+1
            if p<st and s[p:st].lstrip().startswith('--'): st=p
            else: break
    return s[:st]+s[e:]
def rep(s,a,b,count=1):
    assert s.count(a)>=1,(a[:70],)
    return s.replace(a,b) if count==0 else s.replace(a,b,count)
rd=lambda p: io.open(p,encoding='utf-8').read()
def wr(p,s): io.open(p,'w',encoding='utf-8',newline='').write(s)
