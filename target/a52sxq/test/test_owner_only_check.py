#!/usr/bin/env python3
"""post_mods.d/owner_only_check.py on small fixtures: red without the class or the method, green with both."""
from pathlib import Path
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent.parent
CHECK = HERE / 'post_mods.d/owner_only_check.py'
CLS = 'com/samsung/android/settings/extended/OwnerOnly'
CALLER = f'.class public La/Row;\n    invoke-static {{v0}}, L{CLS};->isOwner(Landroid/content/Context;)Z\n'
OWNER = f'.class public final L{CLS};\n.method public static isOwner(Landroid/content/Context;)Z\n.end method\n'


def run(owner):
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        (root / 'smali/a').mkdir(parents=True)
        (root / 'smali/a/Row.smali').write_text(CALLER)
        if owner is not None:
            dst = root / f'smali_classes2/{CLS}.smali'
            dst.parent.mkdir(parents=True)
            dst.write_text(owner)
        return subprocess.run([sys.executable, CHECK, root], capture_output=True, text=True)


assert 'calls OwnerOnly' not in run(OWNER).stderr and run(OWNER).returncode == 0, run(OWNER).stderr
missing = run(None)
assert missing.returncode and '0 times' in missing.stderr, missing
renamed = run(OWNER.replace('isOwner', 'other'))
assert renamed.returncode and 'does not have' in renamed.stderr, renamed
assert 'post_mods.d/owner_only_check.py' in (HERE / 'post_mods.sh').read_text(), 'post_mods.sh does not run the check'
print('owner_only_check: ok (class missing and method missing stop the build)')
