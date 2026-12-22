#!/usr/bin/env python3
"""The power menu's confirm line follows the phone's language: the class looks the string up, power_menu.sh adds it
in every language the Abyss app has, and a second run changes nothing. usage: confirm_locale.py [patches/abyss]"""
import re
import sys
import tempfile
from pathlib import Path
from xml.dom import minidom

mod = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).resolve().parents[1])
smali = (mod / 'power_menu/AbyssPowerMenuAction.smali').read_text()
set_ = re.search(r'(\S+)\s+move-result-object (v\d+)\s+invoke-virtual \{v\d+, \2\}, [^\n]*->setDescription', smali)
assert set_ and 'confirmText()' in set_[1], 'the confirm line is not looked up: fixed English text'
assert '"k4_abyss_power_menu_confirm"' in smali, 'no string lookup'

langs = sorted(p.name[6:] for p in (mod / 'app/res').glob('values*') if p.name != 'values-night')
sh = (mod / 'power_menu.sh').read_text()
step = sh[sh.index('# ---- confirm line'):sh.index('# ---- SystemUI holds the entry app')]
with tempfile.TemporaryDirectory() as t:
    files = [Path(t, 'res/values' + q, 'strings.xml') for q in langs]
    for f in files:
        f.parent.mkdir(parents=True)
        f.write_text('<?xml version="1.0" encoding="utf-8"?>\n<resources>\n    <string name="a">b</string>\n</resources>\n')
    exec(step, {'root': t})
    first = [f.read_text() for f in files]
    exec(step, {'root': t})
    assert first == [f.read_text() for f in files], 'a second run changes the files'
    texts = []
    for q, f in zip(langs, files):
        v = [e.firstChild.data for e in minidom.parse(str(f)).getElementsByTagName('string')
             if e.getAttribute('name') == 'k4_abyss_power_menu_confirm']
        assert len(v) == 1, 'values%s: %d confirm lines' % (q, len(v))
        texts += v
    assert len(set(texts)) == len(langs), 'a language repeats another one'
print('power menu confirm line: %d languages' % len(langs))
