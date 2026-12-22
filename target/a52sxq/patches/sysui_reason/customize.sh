# Samsung sends an integer reason on screen off. The String accessor
# returns null after logging a ClassCastException on the SystemUI thread.
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk"
python3 - "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk" <<'PYEOF' || ABORT "Unexpected SystemUI reason receiver"
from pathlib import Path
import re, sys

edits = []
for name, dst in [('globalactions/GlobalActionsDialogLite$7', 'p1'),
                  ('statusbar/phone/CentralSurfacesImpl$7', 'p2')]:
    path, = Path(sys.argv[1]).glob('smali*/com/android/systemui/' + name + '.smali')
    src = path.read_text()
    method, = re.finditer(r'^\.method public final onReceive\(Landroid/content/Context;Landroid/content/Intent;\)V\n.*?^\.end method$', src, re.M | re.S)
    code = method.group()
    key = 'p1' if dst == 'p1' else 'v0'
    old = f'''    const-string/jumbo {key}, "reason"

    invoke-virtual {{p2, {key}}}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object {dst}'''
    # CentralSurfaces only needs the reason for CLOSE_SYSTEM_DIALOGS.
    # Its other branch overwrites p2 with SCREEN_OFF before reading it.
    if dst == 'p2':
        branch, = re.findall(r'    if-eqz v0, :cond_\w+\n\n', code[:code.index('->closeRemoteInputs')])
        if 'const-string p2, "android.intent.action.SCREEN_OFF"' not in code:
            raise SystemExit('Missing screen off branch')
        if branch + old in code and code.count(old) == 1:
            continue
        if branch+'    iget-object p1, p0,' not in code or code.count(old) != 1 or old+'\n\n    const-string v0, "android.intent.action.CLOSE_SYSTEM_DIALOGS"' not in code:
            raise SystemExit('Unexpected dialog reason')
        code = code.replace(old+'\n\n','').replace(branch,branch+old+'\n\n',1)
    else:
        # The global actions handler can consume a string on either action.
        # Return null for absent or non-string values, as getStringExtra did.
        new = """    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :k4_reason_ready

    const-string/jumbo v0, "reason"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Ljava/lang/String;

    if-nez v0, :k4_reason_ready

    const/4 p1, 0x0

    :k4_reason_ready
    check-cast p1, Ljava/lang/String;"""
        if new in code and old not in code:
            continue
        if code.count(old) != 1 or old+'\n\n    const-string p2, "globalactions"' not in code:
            raise SystemExit('Unexpected global actions reason')
        code = code.replace(old,new)
    edits.append((path, src[:method.start()]+code+src[method.end():]))
for path, text in edits:
    path.write_text(text)
print('  - Updated %d SystemUI reason readers' % len(edits))
PYEOF
