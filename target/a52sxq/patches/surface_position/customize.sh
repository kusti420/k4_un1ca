DECODE_APK "system" "system/framework/framework.jar"
python3 - "$APKTOOL_DIR/system/framework/framework.jar" <<'PYEOF' || ABORT "Unexpected SurfaceView position logging"
from pathlib import Path
import hashlib, re, sys

path, = Path(sys.argv[1]).glob('smali*/android/view/SurfaceView$SurfaceViewPositionUpdateListener.smali')
src = path.read_text()

def digest(text):
    bodies = re.findall(r'^\.method [^\n]+ positionChanged\(.*?^\.end method\n', text, re.M | re.S)
    code = ''.join(l for l in ''.join(bodies).splitlines(True) if l.strip() and not l.strip().startswith('.line'))
    return hashlib.sha256(code.encode()).hexdigest()

if digest(src) == '390a4fe88557869d697e64dfcb0cde34414b2c26bb5c205e2dbef34998d11ff7':
    sys.exit(0)
if digest(src) != '454351a2f47b96ea776d180bd4374cbf0e52cc5dfadaa9307cf455a147427baf':
    raise SystemExit('Unknown positionChanged methods')

# Preserve DEBUG_POSITION and use its original continuation. The format
# register is overwritten by the format string on the enabled path.
new = src
for tag, tmp, fmt, label, count in (
        ('v1', 'v2', '%d updateSurfacePosition RenderWorker', ':cond_0', 2),
        ('v4', 'v5', 'Setting layer crop = ', ':cond_2', 1)):
    prefix = f'    const-string {tag}, "SurfaceView"\n\n'
    rest = f'    const-string {tmp}, "{fmt}'
    if new.count(prefix + rest) != count:
        raise SystemExit('Unexpected SurfaceView log site')
    guard = f"""    const/4 {tmp}, 0x3

    invoke-static {{{tag}, {tmp}}}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result {tmp}

    if-eqz {tmp}, {label}

"""
    new = new.replace(prefix + rest, prefix + guard + rest)
if digest(new) != '390a4fe88557869d697e64dfcb0cde34414b2c26bb5c205e2dbef34998d11ff7':
    raise SystemExit('Unexpected generated positionChanged methods')
path.write_text(new)
PYEOF
