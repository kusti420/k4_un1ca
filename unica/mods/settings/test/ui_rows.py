#!/usr/bin/env python3
# Samsung's Preference (SeslPreference, onBindViewHolder) paints the title of a row that is enabled, not selectable and
# has a summary in the summary's grey, so an information row looks disabled. No titled row may be selectable="false".
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
bad, rows = [], 0
for page in sorted((ROOT / 'SecSettings.apk/res/xml').glob('*.xml')):
    for tag in re.findall(r'<[A-Za-z][^<>]*>', page.read_text()):
        if 'android:title=' in tag:
            rows += 1
            if 'android:selectable="false"' in tag:
                bad.append('%s: %s' % (page.name, re.search(r'android:key="([^"]+)"', tag).group(1)))
for src in sorted((ROOT / 'src/com').rglob('*.java')):
    if 'setSelectable(false)' in src.read_text():
        bad.append(src.name + ': setSelectable(false)')
if bad:
    sys.exit('rows that will look disabled: ' + ', '.join(bad))

# American spelling in the English texts a user can see (resource values and Java literals outside logs and comments)
BRITISH = re.compile(r'(?i)colou?r(?<=our)|favourite|behaviour|neighbour|licence|catalogue|\bcentre|\bgrey|cancelled|'
                     r'(organi|recogni|customi|minimi|initiali|synchroni|optimi|authori|analy)s(e|ed|es|ing|ation)\b')
hits = []
for res in ('strings.xml', 'arrays.xml'):
    f = ROOT / 'SecSettings.apk/res/values' / res
    if f.exists():
        hits += [f.name + ': ' + t for t in re.findall(r'>([^<>]+)<', f.read_text()) if BRITISH.search(t)]
for src in sorted((ROOT / 'src/com').rglob('*.java')):
    for line in src.read_text().splitlines():
        code = line.strip()
        if code.startswith(('//', '*', '/*')) or 'Log.' in code:
            continue
        hits += [src.name + ': ' + t for t in re.findall(r'"((?:[^"\\]|\\.)*)"', code) if BRITISH.search(t)]
if hits:
    sys.exit('British spelling in visible text:\n' + '\n'.join(hits))
print('%d titled rows look enabled; visible English texts use American spelling' % rows)
