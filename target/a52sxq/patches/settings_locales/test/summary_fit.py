#!/usr/bin/env python3
"""A preference summary is cut after 10 lines (sesl_preference). At the largest text size (360dp wide, row with a
switch) about 190 characters fit there, 225 in English, 110 in Japanese and Chinese. Every summary we ship is measured:
the English texts keys.py collects and every translation that is installed into SecSettings.

    summary_fit.py [REPO]
"""
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

sys.dont_write_bytecode = True
import keys  # noqa: E402

repo = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[5]
LIMIT = {'en': 225, 'ja': 110, 'zh': 110}
# Too long by this count and not changed here: status banner texts of the kernel selector (KernelPreferenceController),
# which has another owner. Whether the banner cuts them was not measured. An entry that fits again must leave the list.
OPEN = {(lang, 'sec_ext_kernel_not_kept_summary') for lang in ('ar', 'de', 'es', 'fr', 'ja', 'ru', 'tr')} | \
       {(lang, 'sec_ext_kernel_reverted_summary') for lang in ('de', 'es', 'fr', 'ru', 'tr')}

texts = {('en', name): value for name, value in keys.collect(repo)[0].items()}
for base in [keys.ME + 'res'] + [base for base, installed in keys.XML_DIRS.items() if installed]:
    for path in sorted((repo / base).glob('values-*/*.xml')):
        for node in ET.parse(path).getroot().findall('string'):
            texts[path.parent.name[7:], node.get('name')] = ''.join(node.itertext())
# Advanced diagnostics keeps its translations in a table of its script.
rel = keys.P + 'advanced_diagnostics/apply.py'
table = keys.variables([(repo / rel).read_text()], ('ENTRY_STRINGS',), rel)['ENTRY_STRINGS']
for suffix, (_, summary) in table.items():
    if suffix:
        texts[suffix[1:], 'k4_diagnostics_summary'] = summary

rows = {key: value for key, value in texts.items() if 'summary' in key[1]}
bad, known = [], set()
for (lang, name), value in sorted(rows.items()):
    shown = re.sub(r'\\(.)', r'\1', value).strip('"')
    limit = LIMIT.get(lang.split('-')[0], 190)
    if len(shown) > limit and (lang, name) in OPEN:
        known.add((lang, name))
        print('OPEN %s %s: %d characters, %d fit' % (lang, name, len(shown), limit))
    elif len(shown) > limit:
        bad.append('%s %s: %d characters, %d fit' % (lang, name, len(shown), limit))
if repo == Path(__file__).resolve().parents[5]:
    bad += ['%s %s: listed as open, but it fits or is gone' % key for key in sorted(OPEN - known)]
for line in bad:
    print('FAIL', line)
languages = {lang for lang, _ in rows}
assert {'en', *keys.LANGS} <= languages, 'a language without summaries: %s' % sorted(languages)
print('summary fit: %d summaries in %d languages, %d too long' % (len(rows), len(languages), len(bad)))
sys.exit(1 if bad else 0)
