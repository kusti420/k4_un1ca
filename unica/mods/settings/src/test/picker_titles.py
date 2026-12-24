#!/usr/bin/env python3
"""Both ROM-built app lists hand their picker to PickerTitles, in the source-built smali that ships."""
from pathlib import Path
import sys

smali = Path(__file__).resolve().parents[2] / 'SecSettings.apk/smali_classes3/com/samsung/android/settings/extended'
helper = 'Lcom/samsung/android/settings/extended/picker/PickerTitles;'
call = f'invoke-static {{p2}}, {helper}->wrap(Landroidx/recyclerview/widget/RecyclerView;)V'
errors = []
for name in ('hma/HideMyApplistFragment', 'spoof/HideDeveloperStatusFragment'):
    text = (smali / f'{name}.smali').read_text()
    stored = text.find('->mAppPickerView:Landroidx/picker/widget/SeslAppPickerListView;', text.find('check-cast p2, Landroidx/picker/widget/SeslAppPickerListView;'))
    # right after the list is found, before apps are submitted to it
    if text.count(call) != 1 or not 0 <= stored < text.find(call) < text.find('->setAppListOrder(I)V'):
        errors.append(f'{name}: app names are cut to one line (no PickerTitles.wrap on the picker)')
built = smali / 'picker/PickerTitles.smali'
if not built.is_file() or f'.class public final {helper}' not in built.read_text():
    errors.append('PickerTitles.smali is not built (src/build.sh)')
if errors:
    sys.exit('; '.join(errors))
print('picker titles: OK')
