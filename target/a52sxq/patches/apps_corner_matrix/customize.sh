DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk"
python3 - "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" <<'PYEOF' || ABORT "Unexpected Settings corner matrix code"
from pathlib import Path
import sys, hashlib
path, = Path(sys.argv[1]).glob('smali*/androidx/appcompat/util/SeslRoundedCorner$SeslRoundedChunkingDrawable.smali')
text = path.read_text()
start = text.index('.method public final draw(Landroid/graphics/Canvas;)V')
end = text.index('.end method', start)
body = text[start:end]
digest = lambda s: hashlib.sha256(s.encode()).hexdigest()
outputs = {'63505ed21cc2851e28c026167805ff6d46357482ef085f88a1cf938815b5ccf8': 'b63d6202750f93a6542704e9a42f9635078a6ad5b401db45ec0db379b9da3a56', 'ceb476643419924a41e612057baef66ad70bc3ff1e7f1139d420d373754b9a8e': '26248f357253484fb588d4223490c3ccade18d95fb6650828a15a6637cf10b86', '94e15cd0e75743b1620d584b39e179433a9b6eed5f65b074bdd8db1b5fa97d90': 'd3f9710d36f51c1e18dfaca50f7e5651155e71e8514f9451d770d0856ce63809'}
if digest(body) in outputs.values():
    sys.exit(0)
if digest(body) not in outputs:
    raise SystemExit('Unknown corner draw implementation')
# All three setters replace the matrix. Preserve each individual Path.transform
# so intermediate rounding and transform order remain unchanged.
allocation = '    new-instance v3, Landroid/graphics/Matrix;\n\n    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V\n\n'
before, scale, rotation, translation = body.split(allocation)
updated = before + allocation + scale + rotation + translation
if digest(updated) != outputs[digest(body)]:
    raise SystemExit('Unexpected matrix edit')
path.write_text(text[:start] + updated + text[end:])
PYEOF
