# Game Booster's performance monitor (FPS/CPU/GPU overlay) is created lazily: in the field the window was added
# ~2.5 s after SGM's focus-in and ~1.2 s after its focus-out (2026-12-06, blackhole -> soulbrowser), so it never
# got removed and stayed above other apps. Before creating it, ask SGM whether a game is still in the foreground
# (the app's own SemGameManager.isForegroundGame() wrapper) and skip creation if not. The next focus-in creates it.
GAMETOOLS="system/priv-app/GameTools_Dream/GameTools_Dream.apk"
DECODE_APK "system" "$GAMETOOLS"
python3 - "$APKTOOL_DIR/$GAMETOOLS" << 'PYEOF' || ABORT "Failed to patch the Game Booster performance monitor"
import glob, sys
A = sys.argv[1]
# Verify the CPU reduction before modifying any files.
cpu_path = A + "/smali/va/f1.smali"
cpu = open(cpu_path).read()
cpu_key = '    invoke-static {v8, v10}, Ldf/o;->X0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;\n\n    move-result-object v8'
cpu_call = '\n\n    invoke-static {v8}, Lva/f1;->skipGpuNaNs(Ljava/util/List;)Ljava/util/List;\n    move-result-object v8'
if cpu.count(cpu_key) != 1:
    raise SystemExit("Unexpected CPU sort")
prefix, suffix = cpu.split(cpu_key)
def ops(text):
    return [l.strip() for l in text.splitlines() if l.strip()]
if ops(prefix)[-6:] != [
    'invoke-virtual {v0}, Lcom/samsung/android/game/gametools/domain/responses/GameHealthResponse;->b()Ljava/util/List;',
    'move-result-object v8', 'check-cast v8, Ljava/lang/Iterable;',
    'const-string v9, "<this>"',
    'invoke-static {v8, v9}, Lsf/i;->e(Ljava/lang/Object;Ljava/lang/String;)V',
    'sget-object v10, Lff/a;->n:Lff/a;']:
    raise SystemExit("Unexpected CPU source or comparator")
cpu_patched = ops(suffix)[:2] == ops(cpu_call)
if cpu.count('invoke-static {v8}, Lva/f1;->skipGpuNaNs') != int(cpu_patched):
    raise SystemExit("Unexpected CPU filter placement")
if ops(suffix)[2 * cpu_patched:][:8] != [
    'check-cast v8, Ljava/lang/Iterable;', 'const/4 v14, 0x5',
    'invoke-static {v8, v14}, Ldf/o;->Y0(Ljava/lang/Iterable;I)Ljava/util/List;',
    'move-result-object v8', 'check-cast v8, Ljava/lang/Iterable;',
    'move-wide/from16 v16, v12',
    'invoke-static {v8}, Ldf/o;->u0(Ljava/lang/Iterable;)D', 'move-result-wide v12']:
    raise SystemExit("Unexpected CPU top-five average")
def find(needle):
    hits = [f for f in glob.glob(A + "/smali*/**/*.smali", recursive=True) if needle in open(f, errors="ignore").read()]
    assert len(hits) == 1, (needle, hits)
    return hits[0]
mon = find('const-string v0, "GameBooster PerformanceMonitor"')
fg = find("Lcom/samsung/android/game/SemGameManager;->isForegroundGame()Z")
fg_cls = "L" + fg.split("/smali", 1)[1].split("/", 1)[1][:-len(".smali")] + ";"
s = open(fg).read()
i = s.index("SemGameManager;->isForegroundGame()Z")
hdr = s.rfind(".method ", 0, i); line = s[hdr:s.index("\n", hdr)]
assert line.startswith(".method public static ") and line.endswith("()Z"), line
fg_ref = fg_cls + "->" + line.split()[-1]
s = open(mon).read()
head = "\n".join(l for l in s.splitlines() if l.startswith(".method public final i(Landroid/view/ContextThemeWrapper;)V"))
assert head, "monitor create method"
old = head + "\n    .locals 13\n"
guard = old + "\n    invoke-static {}, %s\n\n    move-result v0\n\n    if-nez v0, :k4_game_in_front\n\n    return-void\n\n    :k4_game_in_front\n" % fg_ref
import re
body = s.split(head, 1)[1].split(".end method", 1)[0]
pattern = re.escape(guard[len(head):]).replace(":k4_game_in_front", r"(:[A-Za-z0-9_]+)", 1).replace(":k4_game_in_front", r"\1")
if re.match(pattern, body):
    print("  - already patched")
else:
    assert "k4_game_in_front" not in body and fg_ref not in body, "unexpected monitor guard"
    assert s.count(old) == 1, "monitor create method header"
    open(mon, "w").write(s.replace(old, guard, 1))
    print("  - performance monitor only created while a game is in front (%s)" % fg_ref)
# An empty GPU sample list produces NaN. N(F)I throws on NaN, dropping
# the whole update including valid RAM and FPS. Match CPU's zero fallback.
health = find('updateGameHealth: raw data: fpsList=')
s = open(health).read()
anchor = '    new-instance v14, Lya/n;'
assert s.count(anchor) == 1, 'unexpected GameHealth constructor'
guard = """    cmpl-float v7, v3, v3
    if-eqz v7, :k4_gpu_valid
    const/4 v3, 0x0

    :k4_gpu_valid
"""
lines = [line.strip() for line in s.splitlines() if line.strip() and not line.strip().startswith(('.line ', '#'))]
pos = lines.index(anchor.strip())
window = lines[pos-4:pos]
patched = len(window) == 4 and window[0] == 'cmpl-float v7, v3, v3'
if patched:
    label = window[-1]
    assert re.fullmatch(':[A-Za-z0-9_]+', label)
    assert window[1:3] == ['if-eqz v7, ' + label, 'const/4 v3, 0x0'], 'partial GPU patch'
    method = s.split(anchor)[0].rsplit('.method ', 1)[1] + s.split(anchor)[1].split('.end method', 1)[0]
    assert re.findall(':[A-Za-z0-9_]+', method).count(label) == 2, 'shared GPU branch'
    del lines[pos-4:pos]
    if lines[pos-6:pos-4] == ['invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z','move-result v9']:
        del lines[pos-6:pos-4]
else:
    assert ':k4_gpu_valid' not in s, 'partial GPU patch'
# v7 is scratch only because float-to-int overwrites it before use.
ops = lines
i = ops.index(anchor.strip())
assert ops[i-1:i+5] == [
    'move v3, v14', anchor.strip(), 'invoke-static {v11}, Luf/a;->N(F)I',
    'move-result v16', 'float-to-int v7, v8', 'invoke-static {v3}, Luf/a;->N(F)I'
], 'unexpected GameHealth register use'
key='    invoke-static {v12, v10}, Ldf/o;->X0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;\n\n    move-result-object v9'
call='\n\n    invoke-static {v9}, Lva/f1;->skipGpuNaNs(Ljava/util/List;)Ljava/util/List;\n    move-result-object v9'
helper='\n.method private static skipGpuNaNs(Ljava/util/List;)Ljava/util/List;\n    .locals 3\n    invoke-interface {p0}, Ljava/util/List;->size()I\n    move-result v0\n    const/4 v1, 0x0\n    :scan\n    if-ge v1, v0, :done\n    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;\n    move-result-object v2\n    check-cast v2, Ljava/lang/Number;\n    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F\n    move-result v2\n    cmpl-float v2, v2, v2\n    if-eqz v2, :done\n    add-int/lit8 v1, v1, 0x1\n    goto :scan\n    :done\n    if-eqz v1, :return\n    invoke-interface {p0, v1, v0}, Ljava/util/List;->subList(II)Ljava/util/List;\n    move-result-object p0\n    :return\n    return-object p0\n.end method\n'
assert s.count(key)==1, 'unexpected GPU sort'
def canonical(block):
    labels={}
    text='\n'.join(line.strip() for line in block.splitlines() if line.strip())
    return re.sub(r':[a-zA-Z0-9_]+',lambda m:labels.setdefault(m[0],':L'+str(len(labels))),text)
if 'skipGpuNaNs' in s:
    assert s.count('skipGpuNaNs')==2+s.count('invoke-static {v8}, Lva/f1;->skipGpuNaNs'), 'partial GPU filter'
    header='.method private static skipGpuNaNs'
    start=s.index(header)
    end=s.index('.end method',start)+len('.end method')
    assert canonical(s[start:end])==canonical(helper), 'unexpected GPU helper'
    assert canonical(s.split(key)[1]).startswith(canonical(call)+'\ncheck-cast v9, Ljava/lang/Iterable;'), 'unexpected filter placement'
else:
    assert s.split(key)[1].lstrip().startswith('check-cast v9, Ljava/lang/Iterable;')
    s=s.replace(key,key+call)+helper
# The helper assumes descending order, followed by take(2) and average.
prior, tail = s.split(key)
prior = prior.rsplit('.method ',1)[1]
assert canonical(prior).splitlines()[-4:] == ['invoke-virtual {v0}, Lcom/samsung/android/game/gametools/domain/responses/GameHealthResponse;->e()Ljava/util/List;', 'move-result-object v12', 'check-cast v12, Ljava/lang/Iterable;', 'invoke-static {v12, v9}, Lsf/i;->e(Ljava/lang/Object;Ljava/lang/String;)V'], 'GPU input changed'
assert re.findall(r'^    [^ ]+ v5, .*$', prior, re.M)[-1:] == ['    const/4 v5, 0x2'], 'GPU count changed'
assert re.findall(r'^    [^ ]+ v10, .*$', prior, re.M)[-1:] == ['    sget-object v10, Lff/a;->n:Lff/a;'], 'GPU comparator changed'
reduction = canonical(tail).split(canonical(call),1)[1].strip().splitlines()
assert reduction[:6] == ['check-cast v9, Ljava/lang/Iterable;',
 'invoke-static {v9, v5}, Ldf/o;->Y0(Ljava/lang/Iterable;I)Ljava/util/List;',
 'move-result-object v9', 'check-cast v9, Ljava/lang/Iterable;',
 'invoke-static {v9}, Ldf/o;->u0(Ljava/lang/Iterable;)D','move-result-wide v9'], 'GPU reduction changed'
if not patched:
    s=s.replace(anchor, guard + anchor)
if not cpu_patched:
    s=s.replace(cpu_key, cpu_key+cpu_call)
if s!=open(health).read():
    open(health,'w').write(s)

from pathlib import Path
import sys
root=Path(sys.argv[1])/'smali'
pending={}
def present(source, snippet):
 # apktool reassigns branch labels, escapes the dash and inserts blank lines.
 def normalize(block):
  return '\n'.join(l.strip() for l in block.splitlines() if l.strip()).replace(r'"\u2014"', '"—"')
 pattern = re.escape(normalize(snippet))
 for label in set(re.findall(r':k4_\w+', snippet)):
  name = label[1:]
  pattern = pattern.replace(label, '(?P<'+name+'>:' + ('goto' if name=='k4_gpu_text' else 'cond') + '_[0-9a-f]+)', 1)
  pattern = pattern.replace(label, '(?P='+name+')')
 return len(re.findall('^'+pattern+'$', normalize(source), re.M)) == 1

def edit(name,*pairs):
 p=root/(name+'.smali')
 s=pending.get(p,p.read_text())
 for old,new in pairs:
  if s.count(new)==1 or present(s,new):
   continue
  if s.count(old)!=1 or (field in s and name!="ya/n") or (name=="zb/h0" and ":k4_numeric_gpu" in s and old==text):
   raise SystemExit("Unexpected partial patch: "+name)
  s=s.replace(old,new)
 pending[p]=s
field='Lya/n;->gpuMissing:Z'
anchor='    :cond_5\n    iget p0, p0, Lya/n;->e:I'
edit('ya/n',('.field public final e:I','.field public final e:I\n\n.field public gpuMissing:Z'),
(anchor,'''    :cond_5
    iget-boolean v1, p0, Lya/n;->gpuMissing:Z
    iget-boolean v3, p1, Lya/n;->gpuMissing:Z
    if-eq v1, v3, :k4_same_availability
    return v2
    :k4_same_availability
    iget p0, p0, Lya/n;->e:I'''))
# v9 is dead after the log message. Set before publishing to StateFlow.
ctor='    invoke-direct/range {v14 .. v19}, Lya/n;-><init>(FIIII)V'
edit('va/f1',('    cmpl-float v7, v3, v3','    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z\n    move-result v9\n    cmpl-float v7, v3, v3'),(ctor,ctor+'\n    iput-boolean v9, v14, '+field))
seed='    invoke-direct/range {v0 .. v5}, Lya/n;-><init>(FIIII)V'
edit('va/g1',(seed,seed+'\n    const/4 v1, 0x1\n    iput-boolean v1, v0, '+field+'\n    const/4 v1, 0x0'))
# Limit the negative marker to the floating text model, leaving chart data intact.
gpu='    iget v3, p1, Lya/n;->d:I'
edit('xb/j0',(gpu,gpu+'''
    iget-boolean v1, p1, Lya/n;->gpuMissing:Z
    if-eqz v1, :k4_has_gpu
    const/4 v3, -0x1
    :k4_has_gpu
    iget v1, p1, Lya/n;->b:I'''))
text='    iget v1, p1, Lfc/d2;->c:I\n\n    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;\n\n    move-result-object v1'
edit('zb/h0',(text,text.split('\n')[0]+'''
    if-gez v1, :k4_numeric_gpu
    const-string v1, "—"
    goto :k4_gpu_text
    :k4_numeric_gpu
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    :k4_gpu_text'''))
# The GPU view exists before the first state emission. Identify it by its label.
import xml.etree.ElementTree as ET
labels=[n.attrib['id'] for n in ET.parse(root.parent/'res/values/public.xml').getroot()
        if n.get('type')=='string' and n.get('name')=='FLOATING_PERFORMANCE_MONITOR_GPU']
assert len(labels)==1
source=(root/'zb/h0.smali').read_text()
gpu_init,=[m.split('.end method')[0] for m in source.split('.method ') if 'const v1, '+labels[0]+'\n' in m.split('.end method')[0]]
default='const-string p1, "0"'
assert gpu_init.count(r'const-string p1, "\u2014"')+gpu_init.count(default)+gpu_init.count('const-string p1, "—"')==1 and 'Lza/i;->c:' in gpu_init
edit('zb/h0',(gpu_init,gpu_init.replace(default,'const-string p1, "—"')))

for path,body in pending.items():
 if path.read_text()!=body:
  path.write_text(body)
PYEOF
