#!/usr/bin/env python3
"""Rows and pages of our Settings: what they show and what they hold on to.
- the summary of a picker with two apps names both of them (not one of them twice);
- the boot sound player exists only once the sound is played: controllers are also built for every search index run,
  where nobody calls onDestroy to release it;
- the wallpaper behind the logo is loaded by LogoBackground, not on the main thread in onResume."""
import re
import sys
from pathlib import Path

EXT = Path(__file__).resolve().parent.parent / 'SecSettings.apk/smali_classes3/com/samsung/android/settings/extended'
bad = []


def method(name, head):
    text = (EXT / (name + '.smali')).read_text()
    return re.search(r'^\.method [^\n]*' + re.escape(head) + r'.*?^\.end method', text, re.M | re.S).group(0)


for name in ('spoof/HideDeveloperStatusPreferenceController', 'hma/HideMyApplistPreferenceController'):
    registers, picked = {}, []
    lines = method(name, 'getSummary()').splitlines()
    start = next(i for i, l in enumerate(lines) if '"camera_flash_notification_2_apps"' in l)
    for i, line in enumerate(lines):
        const = re.match(r'\s*const/4 (\w+), (-?0x\w+)', line)
        if const:
            registers[const.group(1)] = int(const.group(2), 16)
        get = re.match(r'\s*invoke-interface \{\w+, (\w+)\}, Ljava/util/List;->get\(I\)', line)
        if get and i > start:
            picked.append(registers.get(get.group(1)))
    if picked != [0, 1]:
        bad.append('%s: two chosen apps show list entries %s' % (name, picked))

boot = 'ui/BootSoundPreferenceController'
if 'MediaPlayer' in method(boot, 'constructor <init>'):
    bad.append(boot + ': every controller, also one built for search, opens the sound file')
play = method(boot, 'playPowerOnSound(Z)V')
if '->createMediaPlayer()V' not in play:
    bad.append(boot + ': the sound is never opened')
elif play.index('if-eqz p1') > play.index('->createMediaPlayer()V'):
    bad.append(boot + ': switching the sound off opens it')

if 'WallpaperManager' in (EXT / 'ExtendedSettingsFragment.smali').read_text():
    bad.append('ExtendedSettingsFragment: decodes the wallpaper on the main thread')
if bad:
    sys.exit('page cost:\n' + '\n'.join(bad))
print('page cost: two-app summaries, boot sound player and logo background OK')
