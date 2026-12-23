#!/usr/bin/env python3
"""What the kernel dialog in Settings says about each kernel: no test-phase text,
and the manifest line and the English string are one text (the other languages: settings_locales/test)."""
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

repo = Path(__file__).resolve().parents[5]
conf = (Path(__file__).resolve().parents[1] / 'kernels.conf').read_text()
strings = {n.get('name'): ''.join(n.itertext()) for n in
           ET.parse(repo / 'unica/mods/settings/SecSettings.apk/res/values/strings.xml').getroot().findall('string')}
entries = {}
for block in re.split(r'(?m)^(?=\[)', conf)[1:]:
    name = block[1:block.index(']')]
    entries[name] = dict(l.split('=', 1) for l in block.splitlines() if '=' in l and not l.startswith('#'))
bad = []
for name, e in entries.items():
    if e.get('enabled') != '1':
        continue
    note = e.get('notes', '')
    if strings.get('sec_ext_kernel_notes_' + re.sub('[.-]', '_', name)) != note or not note:
        bad.append('%s: the note and its string differ' % name)
    if re.search(r'hours|one boot|one test phone|not yet tested|next kernel update', note, re.I):
        bad.append('%s: test-phase text in the note' % name)
assert sum(e.get('default') == '1' for e in entries.values()) == 1
for line in bad:
    print('FAIL', line)
print('kernel notes: %d kernels, %d problems' % (len(entries), len(bad)))
sys.exit(1 if bad else 0)
