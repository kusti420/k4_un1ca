#!/usr/bin/env bash
# The renderer choice: run the shipped customize.sh, then replay init's order (as in dmesg: zygote-start, the zygote,
# property triggers enabled, later taps in Settings) over the rc files that land in the ROM.
set -eu
H="$(cd "$(dirname "$0")/.." && pwd)"
SETTINGS="$H/../../../../unica/mods/settings"
T="$(mktemp -d)"
trap 'rm -r "$T"' EXIT
export WORK_DIR="$T/work"
mkdir -p "$WORK_DIR/vendor" "$WORK_DIR/system/system/etc/init"
printf 'ro.hardware.vulkan=adreno\nro.hwui.use_vulkan=\n' > "$WORK_DIR/vendor/build.prop"
cp "$SETTINGS/system/etc/init/vulkan.rc" "$WORK_DIR/system/system/etc/init/"
SET_PROP() { echo "$2=$3" >> "$WORK_DIR/$1/system/build.prop"; }
SET_METADATA() { [ -f "$WORK_DIR/system/$2" ]; }
LOG() { :; }
ABORT() { echo "$*" >&2; exit 1; }
. "$H/customize.sh"
python3 - "$WORK_DIR" << 'PY'
import sys
from pathlib import Path
work = Path(sys.argv[1])
build = dict(l.split('=', 1) for l in (work / 'system/system/build.prop').read_text().splitlines())
actions = []
for rc in sorted((work / 'system/system/etc/init').glob('*.rc')):
    for line in rc.read_text().splitlines():
        line = line.strip()
        if line.startswith('on '):
            conditions = line[3:].split(' && ')
            event = [c for c in conditions if not c.startswith('property:')]
            props = dict(c[9:].split('=', 1) for c in conditions if c.startswith('property:'))
            actions.append((event[0] if event else None, props, []))
        elif line and not line.startswith('#'):
            op, key, value = line.split()
            assert op == 'setprop', line
            actions[-1][2].append((key, value))


class Phone:
    def __init__(self, stored):
        self.p = {**build, **stored}  # /data/property is loaded in post-fs-data
        self.triggers = False
        self.run('zygote-start')
        self.zygote = self.p.get('debug.hwui.renderer', '')
        self.triggers = True
        for a in actions:
            if a[0] is None:
                self.apply(a)

    def apply(self, action):
        if all(self.p.get(k) == v for k, v in action[1].items()):
            for k, v in action[2]:
                self.set(k, v)

    def run(self, event):
        for a in [a for a in actions if a[0] == event and all(self.p.get(k) == v for k, v in a[1].items())]:
            self.apply(a)

    def set(self, key, value):
        if self.p.get(key) == value:
            return
        self.p[key] = value
        if self.triggers:
            for a in actions:
                if a[0] is None and key in a[1]:
                    self.apply(a)


KEY, bad = 'persist.sys.hwui_vulkan', []
def check(what, got, want):
    if got != want:
        bad.append(f'{what}: got {got!r}, want {want!r}')


check('vendor build.prop', 'ro.hwui.use_vulkan' in (work / 'vendor/build.prop').read_text(), False)
for name, stored, want in [('clean install', {}, 'skiagl'), ('stored off', {KEY: 'false'}, 'skiagl'),
                           ('stored on', {KEY: 'true'}, 'skiavk')]:
    phone = Phone(stored)
    check(f'{name}: when the zygote starts', phone.zygote, want)
    check(f'{name}: after boot', phone.p['debug.hwui.renderer'], want)
    for tap in ('true', 'false', 'true'):
        phone.set(KEY, tap)
        check(f'{name}: tapped {tap}, not restarted', phone.p['debug.hwui.renderer'], want)
        check(f'{name}: tapped {tap}, restarted', Phone({KEY: phone.p[KEY]}).zygote,
              'skiavk' if tap == 'true' else 'skiagl')
if bad:
    sys.exit('renderer choice:\n  ' + '\n  '.join(bad))
print('renderer choice: set before the zygote needs it, one renderer until the restart')
PY
