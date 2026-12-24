#!/usr/bin/env bash
# Execute the actual generator against a small vendor, then replay both init files.
set -eu
cd "$(dirname "$0")/.."
WORK_DIR=$(mktemp -d)
trap 'rm -r "$WORK_DIR"' EXIT
mkdir -p "$WORK_DIR/system/system/etc/init" "$WORK_DIR/vendor"
cat > "$WORK_DIR/vendor/build.prop" <<'PROPS'
persist.vendor.cne.feature=0
persist.bluetooth.a2dp_offload.disabled=false
persist.bluetooth.a2dp_offload.cap=sbc-aac
PROPS
LOG_STEP_IN() { :; }
LOG_STEP_OUT() { :; }
LOG() { :; }
SET_PROP() { :; }
SET_METADATA() { :; }
ABORT() { echo "$*" >&2; exit 1; }
source ./customize.sh
python3 - "$WORK_DIR/system/system/etc/init/a52sxq_vendor_props.rc" ../kernel_6x_mode/a52sxq_kernel_6x.rc <<'PY'
import re, sys
from pathlib import Path
key = 'persist.bluetooth.a2dp_offload.disabled'
actions = []
for path in sys.argv[1:]:
    for line in Path(path).read_text().splitlines():
        if line.startswith('on '):
            trigger = line[3:].split(' && ')
        if line.startswith('    setprop '):
            _, name, value = line.split()
            actions.append((trigger,name,value))

def boot(kernel, stored, choice=None):
    state = {'ro.boot.a52sxq.k612vb': kernel}
    def event(event):
        def match(cond):
            if not cond.startswith('property:'):
                return cond == event
            k,v = cond[9:].split('=',1)
            return (v=='*' and k in state) or state.get(k,'')==v
        for conds,name,value in actions:
            if not any(c==event or c.startswith('property:'+event+'=') for c in conds):
                continue
            if all(map(match,conds)):
                state[name] = re.sub(r'\$\{([^}:]+)(?::-(.*?))?\}',
                    lambda m: state.get(m[1]) or m[2] or '',value)
    event('init')
    assert state[key] == ('true' if kernel else 'false')
    state.update(stored)
    state['ro.persistent_properties.ready']='true'
    event('ro.persistent_properties.ready')
    actual = state[key]
    state['sys.boot_completed']='1'
    event('sys.boot_completed')
    if choice is not None:
        state[key]=choice
        event(key)
    stored.update({k:v for k,v in state.items() if k.startswith('persist.')})
    return actual

for legacy in ({},{key:'true'},{key:'false'}):
    saved=legacy.copy()
    assert boot('',saved,'true')=='false'
    assert boot('',saved)=='true', '5.4 software choice reset at reboot'
    assert boot('1',saved,'false')=='true'
    assert boot('1',saved)=='true'
    assert boot('',saved,'false')=='true'
    assert boot('',saved)=='false'
    assert boot('1',saved)=='true'
    assert boot('',saved)=='false', '6.x software requirement leaked into 5.4'

# The 6.x test override: off unless set, survives a reboot, and never reaches 5.4.
for legacy in ({},{key:'true'},{key:'false'}):
    saved=legacy.copy()
    assert boot('1',saved)=='true', 'offload on 6.x without the override'
    saved['persist.sys.a2dp_6x_disabled']='false'
    assert boot('1',saved)=='false', '6.x override ignored'
    assert boot('1',saved)=='false', '6.x override lost at reboot'
    assert boot('',saved,'true')=='false'
    assert boot('',saved)=='true', '6.x override reached 5.4'
    assert boot('1',saved)=='false', '5.4 choice reached 6.x'
    saved['persist.sys.a2dp_6x_disabled']=''
    assert boot('1',saved)=='true', '6.x override not cleared'
print('5.4 choices, 6.x override and legacy migration passed')
PY
