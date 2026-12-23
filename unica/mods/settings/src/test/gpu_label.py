#!/usr/bin/env python3
"""An added or module GPU driver is worded in the phone's language wherever Settings shows its name."""
from pathlib import Path
import re
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[5]
GPU = ROOT / 'unica/mods/settings/src/com/samsung/android/settings/display/gpudriver'
KEYS = ('sec_ext_gpu_driver_added_name', 'sec_ext_gpu_driver_module_name')


def strings(path):
    return {n.get('name'): n.text for n in ET.parse(path).getroot()}


default = strings(ROOT / 'unica/mods/settings/SecSettings.apk/res/values/strings.xml')
for key in KEYS:
    assert key in default, ('no string', key)
for lang in ('ar', 'de', 'es', 'fr', 'in', 'ja', 'ru', 'tr'):
    own = strings(ROOT / f'target/a52sxq/patches/settings_locales/res/values-{lang}/a52sxq_labels.xml')
    for key in KEYS:
        # French says "module" too.
        assert own.get(key) and (own[key] != default[key] or (lang, key) == ('fr', KEYS[1])), (lang, 'English', key)
activity = (GPU / 'GpuDriverActivity.java').read_text()
assert not re.search(r'\.label\b(?!\()', activity), 'the stored English label is shown as it is'
assert activity.count('addedLabel(') == activity.count('GpuDriverPreferenceController.display('), 'untranslated label'
assert 'return display(context, e.kind, e.label);' in (GPU / 'GpuDriverPreferenceController.java').read_text()
print('GPU driver names are translated')
