#!/usr/bin/env python3
"""log_room: the rc sets the sizes on an untouched phone, does nothing when a size was chosen, and the build stops without logd's support."""
import pathlib, re, subprocess, tempfile
M = pathlib.Path(__file__).resolve().parents[1]
rc = [l.strip() for l in (M / 'log_room.rc').read_text().split('\n') if l.strip() and not l.startswith('#')]
assert rc[0].startswith('on ') and len([l for l in rc if l.startswith('on ')]) == 1
cond = re.findall(r'property:([\w.]+)=("[^"]*"|\S+)', rc[0]); assert len(cond) == 6, cond


def fires(props): return all(props.get(k, '') == v.strip('"') for k, v in cond)


ready = {'ro.persistent_properties.ready': 'true'}
assert fires(ready); assert not fires({})
for k in ('', '.main', '.system', '.radio', '.events'): assert not fires({**ready, 'persist.logd.size' + k: '65536'}), k   # the user's choice stays
sizes = dict(re.match(r'setprop ro\.logd\.size\.(\w+) (\d+)M$', l).groups() for l in rc[1:-1]); assert rc[-1] == 'start logd-reinit'
now = {'main': 5, 'system': 2, 'radio': .5, 'events': .5}   # MiB, `logcat -g` of 9.3.223 and 9.3.230
assert set(sizes) == set(now) and all(float(sizes[k]) > now[k] for k in now); more = sum(float(sizes[k]) - now[k] for k in now); assert more <= 16, more


def build(logd, svc):
    with tempfile.TemporaryDirectory() as d:
        w = pathlib.Path(d) / 'w/system/system'; (w / 'bin').mkdir(parents=True); (w / 'etc/init').mkdir(parents=True); (w / 'bin/logd').write_text(logd); (w / 'etc/init/logd.rc').write_text(svc)
        r = subprocess.run(['bash', '-c', 'ABORT() { echo "$1"; exit 9; }; SET_METADATA() { :; }; . "%s"' % (M / 'customize.sh')], env={'PATH': '/usr/bin:/bin', 'WORK_DIR': d + '/w', 'SRC_DIR': str(M.parents[3])}, capture_output=True, text=True)
        return r.returncode, (w / 'etc/init/log_room.rc').exists()


assert build('x ro.logd.size. x', 'service logd-reinit /system/bin/logd --reinit\n') == (0, True)
assert build('nothing', 'service logd-reinit /system/bin/logd --reinit\n') == (9, False); assert build('x ro.logd.size. x', 'service logd /system/bin/logd\n') == (9, False)
print('OK, at most %.1f MiB more memory' % more)
