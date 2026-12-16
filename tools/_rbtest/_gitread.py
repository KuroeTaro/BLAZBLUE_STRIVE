# 只读 git 对象(不调用 git 进程): get(sha) / path_blob(commit, "a/b.lua")
import os,zlib,struct,glob
G=r'H:\_love\BLAZBLUE_STRIVE\.git'
_packs=[]
for _idx in glob.glob(G+r'\objects\pack\*.idx'):
    d=open(_idx,'rb').read()
    fan=struct.unpack('>256I',d[8:8+1024]); n=fan[-1]
    shas=[d[1032+i*20:1052+i*20] for i in range(n)]
    o32=1032+n*20+n*4; offs=list(struct.unpack('>%dI'%n,d[o32:o32+4*n])); o64=o32+4*n
    for i,o in enumerate(offs):
        if o&0x80000000:
            j=o&0x7fffffff; offs[i]=struct.unpack('>Q',d[o64+8*j:o64+8*j+8])[0]
    _packs.append((_idx[:-4]+'.pack',dict(zip(shas,offs))))
def _delta(base,delta):
    i=0
    def varint():
        nonlocal i; r=0;s=0
        while True:
            b=delta[i];i+=1;r|=(b&0x7f)<<s;s+=7
            if not b&0x80: return r
    varint();varint();out=bytearray()
    while i<len(delta):
        op=delta[i];i+=1
        if op&0x80:
            off=0;sz=0
            for k in range(4):
                if op&(1<<k): off|=delta[i]<<(8*k);i+=1
            for k in range(3):
                if op&(1<<(4+k)): sz|=delta[i]<<(8*k);i+=1
            if sz==0: sz=0x10000
            out+=base[off:off+sz]
        else: out+=delta[i:i+op];i+=op
    return bytes(out)
_T={1:'commit',2:'tree',3:'blob',4:'tag'}
def _read(path,off):
    f=open(path,'rb'); f.seek(off); b=f.read(1)[0]; t=(b>>4)&7
    while b&0x80: b=f.read(1)[0]
    base=None
    if t==6:
        b=f.read(1)[0]; bo=b&0x7f
        while b&0x80: b=f.read(1)[0]; bo=((bo+1)<<7)|(b&0x7f)
        base=('ofs',off-bo)
    elif t==7: base=('ref',f.read(20).hex())
    d=zlib.decompressobj(); out=b''
    while not d.eof:
        c=f.read(65536)
        if not c: break
        out+=d.decompress(c)
    f.close()
    if base is None: return _T[t],out
    bt,bd=_read(path,base[1]) if base[0]=='ofs' else get(base[1])
    return bt,_delta(bd,out)
def get(sha):
    p=os.path.join(G,'objects',sha[:2],sha[2:])
    if os.path.exists(p):
        raw=zlib.decompress(open(p,'rb').read()); h,_,body=raw.partition(b'\0'); return h.split()[0].decode(),body
    key=bytes.fromhex(sha)
    for path,m in _packs:
        if key in m: return _read(path,m[key])
    raise KeyError(sha)
def tree_entries(sha):
    t,d=get(sha); i=0; out={}
    while i<len(d):
        sp=d.index(b' ',i); nul=d.index(b'\0',sp)
        out[d[sp+1:nul].decode('utf-8','replace')]=(d[i:sp],d[nul+1:nul+21].hex()); i=nul+21
    return out
def path_blob(commit,path):
    t,c=get(commit); tree=c.split(b'\n')[0].split()[1].decode()
    for part in path.split('/'):
        tree=tree_entries(tree)[part][1]
    return get(tree)[1].decode('utf-8','replace')
