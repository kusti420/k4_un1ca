"""Reuse RGB storage only for SurfaceView's own locked transaction."""
import hashlib,re,sys
from pathlib import Path
src,=Path(sys.argv[1]).glob('smali*/android/view/SurfaceView.smali')
text=src.read_text()
tx='Landroid/view/SurfaceControl$Transaction;'
view='Landroid/view/SurfaceView;'
name='updateBackgroundColor('+tx+')'+tx
helper='applyBackgroundRgb('+tx+'[F)'+tx
field='.field private blacklist mLockedBackgroundRgb:[F'
anchor='.field blacklist mBackgroundColor:I'
invoke='    invoke-direct {p0, v3}, '+view+'->'+name
orig='.method private blacklist '+name+'\n    .locals 5\n'
alloc='    const/4 v1, 0x3\n\n    new-array v1, v1, [F'
newcall='''    iget-object v2, p0, Landroid/view/SurfaceView;->mLockedBackgroundRgb:[F

    if-nez v2, :k4_rgb_ready

    const/4 v2, 0x3
    new-array v2, v2, [F
    iput-object v2, p0, Landroid/view/SurfaceView;->mLockedBackgroundRgb:[F

    :k4_rgb_ready
    invoke-direct {p0, v3, v2}, '''+view+'->'+helper
# The public resize setter accepts an arbitrary Transaction subclass. Never
# expose the internal array to it, even when called on the same thread.
wrapper='.method private blacklist '+name+'''
    .locals 1

    const/4 v0, 0x3
    new-array v0, v0, [F
    invoke-direct {p0, p1, v0}, '''+view+'->'+helper+'''
    return-object p1
.end method

.method private blacklist '''+helper+'\n    .locals 5\n'
def one(s,a,b):
    if s.count(a)!=1:raise SystemExit('Unexpected SurfaceView: '+a[:65])
    return s.replace(a,b)
def method(s,n):
    m,=re.findall(r'^\.method [^\n]* '+re.escape(n)+r'\(.*?^\.end method$',s,re.M|re.S)
    return m
def digest(s):
    return hashlib.sha256(''.join(i.strip() for i in s.splitlines() if not i.strip().startswith('.line')).encode()).hexdigest()

# Checked .212 and .218. performSurfaceTransaction holds mSurfaceLock;
# v2 is dead between the visibility call and the subsequent branch.
locked=method(text,'performSurfaceTransaction')
rgb=method(text,'updateBackgroundColor')
if 'mLockedBackgroundRgb' in text or 'applyBackgroundRgb' in text:
    if (text.count(field)==1 and text.count('mLockedBackgroundRgb')==3
            and digest(locked)=='1b14d13419f4d9219fd12b45114384fbfea9542adcd19916794213dbeacb9c56'
            and digest(rgb)=='6b38ada577d627884ebbabc894cb51fe085087adb808085f904d5224475c6316'
            and digest(method(text,'applyBackgroundRgb'))=='71ee84199359657fa7397d447e6c9f65cde451c83bb2678219b8cd5a99ced6fa'):
        sys.exit(0)
    raise SystemExit('Partial RGB patch')
update=method(text,'updateSurface')
if (digest(locked)!='98dca2dd9c96fc39b3dd5663b9b58880af112d7c97574973be52f9b3ab5203c3'
        or digest(rgb)!='e1bcc14ee109cfa5f463d7c2bd61be535aaaffa85f5382f06908f9ac1e6271f2'
        or text.count('->performSurfaceTransaction(')!=1
        or 'new-instance v12, '+tx not in update
        or 'invoke-direct/range {v1 .. v12}, '+view+'->performSurfaceTransaction(' not in update
        or text.count('->'+name)!=2 or 'invoke-direct {p0, p1}, '+view+'->'+name not in text):
    raise SystemExit('Unexpected transaction path')
changed=one(one(rgb,orig,wrapper),alloc,'    move-object v1, p2')
src.write_text(one(one(one(text,anchor,anchor+'\n\n'+field),invoke,newcall),rgb,changed))
