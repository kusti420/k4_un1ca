#!/usr/bin/env bash
set -eu
# every controller, fragment and activity: only the owner changes device-wide settings
python3 "$(dirname "$0")/owner_guard.py"
python3 "$(dirname "$0")/reboot_dialog.py"
python3 "$(dirname "$0")/ui_rows.py"
python3 "$(dirname "$0")/values.py"
python3 "$(dirname "$0")/empty_groups.py"
python3 "$(dirname "$0")/page_cost.py"
python3 "$(dirname "$0")/switch_readers_test.py"
cd "$(dirname "$0")/../SecSettings.apk/smali_classes3/com/samsung/android/settings/extended"
python3 - <<'PY'
from pathlib import Path
import re
for name,key in [('spoof/HideDeveloperStatus','hide_dev'), ('hma/HideMyApplist','hma')]:
    for suffix,count in [('Fragment',1), ('PreferenceController',3)]:
        src = Path(name+suffix+'.smali').read_text()
        reads = re.findall(r'"sec_ext_'+key+r'"\s+const/4 (v\d), (0x\d)\s+invoke-static \{[^}]+, \1\}, [^ ]+;->getInt\(', src)
        assert len(reads)==count and all(x=='0x1' for _,x in reads), (name,suffix,reads)
        assert src.count('ProfileSwitch;->write(')==1 and '->putInt(' not in src, name
        if key=='hide_dev':
            # v1 doubles as the boolean accumulator. Explicit zero must still render off.
            assert src.count('move-result p0\n\n    const/4 v1, 0x0' if count==3 else
                             'move-result p2\n\n    const/4 v1, 0x0') >= (2 if count==3 else 1)
s=Path('ProfileSwitch.smali').read_text()
pos=0
for part in ['->getUsers()', '->iterator()', ':next', '->hasNext()', '->next()', 'UserInfo;->id:I',
             '{v0, p1, p2, v2}', '->putIntForUser(', 'and-int/2addr', 'goto :next', 'return v3']:
    pos=s.index(part,pos)+len(part)
# All four controls use the system context. A secondary profile must neither see
# a usable toggle nor be able to write its ineffective per-user copy via Cube.
for name,key in [('pm/AppDowngrade','sec_ext_allow_downgrade'),('wm/SecureScreenshot','sec_ext_secure_ss'),
                 ('wm/CaptureDetection','sec_ext_ss_detection'), ('pm/AppTargetSDKBypass','sec_ext_allow_sdkbypass')]:
    src=Path(name+'PreferenceController.smali').read_text()
    cls=src.splitlines()[0].split()[-1]
    def body(method):
        lines=src.split('.method public '+method+'\n',1)[1].split('.end method',1)[0].splitlines()
        return [s.strip() for s in lines if s.strip() and not s.strip().startswith(('#','.locals'))]
    context='iget-object p0, p0, Lcom/android/settingslib/core/AbstractPreferenceController;->mContext:Landroid/content/Context;'
    resolver='invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;'
    assert body('getAvailabilityStatus()I')==[
        context, 'invoke-static {p0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z',
        'move-result v0','if-eqz v0, :disabled','const/4 v0, 0x0','return v0',
        ':disabled','const/4 v0, 0x4','return v0'],name
    guard=['invoke-virtual {p0}, '+cls+'->getAvailabilityStatus()I','move-result v0',
           'if-eqz v0, :owner','const/4 v0, 0x0','return v0',':owner']
    assert body('isControllable()Z')==guard+['const/4 p0, 0x1','return p0'],name
    assert body('setChecked(Z)Z')==guard+[
        context,resolver,'move-result-object p0','const-string v0, "'+key+'"',
        'invoke-static {p0, v0, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z',
        'move-result p0','return p0'],name
print('Both switches: 8 default reads, 4 writers, all user IDs and aggregate result checked')
PY
# framework hooks: answers and needless lookups, run from the smali in the patches
PYTHONDONTWRITEBYTECODE=1 python3 ../../../../../../../test/hooks.py ../../../../../../..
