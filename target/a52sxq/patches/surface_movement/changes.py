"""Skip the long Changes summary only on routine attached movement."""
from pathlib import Path
import re,sys,hashlib
file, = Path(sys.argv[1]).glob('smali*/android/view/SurfaceView.smali')
src = file.read_text()
body, = re.findall(r'^\.method [^\n]+ updateSurface\(\)V\n.*?^\.end method\n', src, re.M | re.S)
def digest(method):
    code = ''.join(l for l in method.splitlines(True) if l.strip() and not l.strip().startswith('.line'))
    return hashlib.sha256(code.encode()).hexdigest()
if digest(body) == 'f497a654c2ed0255ba9c05a14c7a1482a0a0bc1b6c87c1b956b723cf029f7a6b':
    sys.exit(0)
if digest(body) != 'd1603c2474f74ed744cf88328088a8b13ef7997df1c946a2572ee2245cee2abb':
    raise SystemExit('Unknown updateSurface register layout')
# Check position last, after every structural reason for entering the
# transaction. Only the position-only case may take the new shortcut.
# The existing :cond_1a copies v3/v4/DEBUG into v26/v29/v20.
anchor = '    if-eqz v14, :cond_3d'
guard = """    if-nez v14, :cond_17

    if-eqz v21, :cond_3d

    const-string v2, "SurfaceView"

    const/4 v15, 0x3

    invoke-static {v2, v15}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v15

    if-nez v15, :cond_17

    sget-boolean v15, Landroid/view/SurfaceView;->DEBUG:Z

    goto/16 :cond_1a"""
new = body.replace('    if-nez v21, :cond_17\n\n', '').replace(anchor,guard)
if digest(new) != 'f497a654c2ed0255ba9c05a14c7a1482a0a0bc1b6c87c1b956b723cf029f7a6b':
    raise SystemExit('Unexpected movement guard')
file.write_text(src.replace(body,new))
