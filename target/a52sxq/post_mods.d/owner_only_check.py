#!/usr/bin/env python3
"""Stops the build when a SecSettings class calls OwnerOnly and the class or the method is not there.

The controllers of the target patches are installed (and their members checked) before unica/mods adds
com.samsung.android.settings.extended.OwnerOnly, so those checks skip it and this one, run at the end, covers it:
a missing class would only show as a crash of the Settings page on the phone.

    owner_only_check.py <decoded SecSettings.apk dir>
"""
from pathlib import Path
import re
import sys

CLS = 'com/samsung/android/settings/extended/OwnerOnly'
root = Path(sys.argv[1])
if not root.is_dir():
    sys.exit(f'owner_only_check: {root} is not a decoded apk')
calls, found = {}, []
for path in root.glob('smali*/**/*.smali'):
    text = path.read_text()
    if path.relative_to(root).as_posix().split('/', 1)[1] == CLS + '.smali':
        found.append(text)
    for sig in re.findall(r'^\s*invoke-static(?:/range)? \{[^}]*\}, L' + CLS + r';->(\S+)', text, re.M):
        calls.setdefault(sig, path.stem)
for sig, caller in sorted(calls.items()):
    if len(found) != 1:
        sys.exit(f'owner_only_check: {caller} calls {CLS}, which is in this SecSettings {len(found)} times')
    if not re.search(r'^\.method public static (final )?' + re.escape(sig) + '$', found[0], re.M):
        sys.exit(f'owner_only_check: {caller} calls {CLS}->{sig}, which the class does not have')
print(f'owner_only_check: {len(calls)} OwnerOnly method(s) called, all present')
