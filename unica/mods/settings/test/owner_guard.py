"""Who may change device-wide settings from the K4 pages: only user 0.

Runs the shipped smali of every controller, fragment and activity of this module (found by scanning,
not listed) in a small interpreter whose only known input is the calling user. For any other user no
entry point may reach a write, and every controlled row must report itself disabled. Branches the
interpreter cannot decide are followed both ways, so "no write reached" holds for every phone state.

    owner_guard.py [settings module dir]
"""
from pathlib import Path
import re
import sys
import xml.etree.ElementTree as ET

ROOT = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).parent.parent).resolve()
APK = ROOT / 'SecSettings.apk'
PKG = 'com/samsung/android/settings/'
OWNER, OTHERS = 0, (10, 150)  # second user or guest; a profile of user 0 (Secure Folder, work)
DISABLED_FOR_USER = 4

# Writes that stay the caller's own: the only ones another user may reach.
PER_USER = {
    'extended/ui/DrawerIconPreferenceController': {'PackageManager.setComponentEnabledSetting'},
    'extended/ui/ForceMaxRefreshRatePreferenceController': {'Settings$System.putFloat'},
    # patch modules: an overlay of the caller's own user (OverlayManager, myUserHandle) ...
    'display/controller/PureBlackPreferenceController': {'OverlayManager.setEnabled'},
    # ... the caller's own Secure/System quick panel options (its one device property row is refused to others)
    'extended/ui/ShoalQsOptionController': {'Settings$Secure.putString', 'Settings$System.putString'},
    # ... and the caller's own Settings.System
    'extended/ui/SlimRecentsSettingController': {'Settings$System.putString'},
}
# Activities gated by a field that only the owner's onCreate fills (the interpreter does not follow fields):
# the named method is exempt, onCreate and every other entry point are still checked.
FIELD_GATED = {
    # onCreate returns before building the capture switch unless myUid() is 1000; onResume asks only with it
    'extended/ui/K4DiagnosticsActivity': 'onResume()V',
}
# Rows another user sees exactly as the owner does: read-only information, or the per-user writes above.
SHOWN_TO_ALL = {
    'extended/ROMVersionPreferenceController', 'extended/DeviceNamePreferenceController',
    'extended/ui/DrawerIconPreferenceController', 'extended/ui/ForceMaxRefreshRatePreferenceController',
    # owner, or the legacy refresh rate row above is still there to switch off
    'extended/system/SystemSettingsPreferenceController',
    'display/controller/PureBlackPreferenceController', 'extended/ui/ShoalQsOptionController',
}

# Overlay switches that hand their write to a thread they start on themselves: the owner's write is in run()
OWN_THREAD = {'display/controller/PureBlackPreferenceController', 'extended/ui/OneUi6VolumeController'}

SINKS = [(re.compile(c), re.compile(m)) for c, m in [
    (r'android/os/(Sem)?SystemProperties', r'set'),
    (r'android/provider/Settings\$(Global|System|Secure)', r'put.*'),
    (r'android/content/pm/(IPackageManager|PackageManager)', r'set(Component|Application).*'),
    (r'android/os/(I)?PowerManager', r'reboot|shutdown'),
    (r'android/app/(I)?ActivityManager', r'forceStop.*|clearApplicationUserData'),
    (r'android/content/om/(IOverlayManager|OverlayManager)', r'set(Enabled|HighestPriority|Priority).*'),
    (r'android/view/(I)?WindowManager.*', r'(set|clear)Forced.*'),
    (r'com/samsung/android/core/compat/HideAppListUtils', r'updateSelection'),
    (r'java/io/File', r'delete|mkdirs?|createNewFile|renameTo|set(Readable|Writable|Executable|LastModified)'),
    (r'java/io/(FileOutputStream|FileWriter|RandomAccessFile)', r'<init>'),
    (r'java/nio/file/Files', r'(write|delete|copy|move|create|newOutputStream).*'),
    (r'android/system/Os', r'chmod|chown|rename|remove|symlink|mkdir|setxattr'),
    (r'android/content/ContentResolver', r'insert|update|delete|call'),
    (r'android/content/Context', r'sendBroadcast.*|start(Foreground)?Service.*'),
    (r'android/os/RecoverySystem', r'.*'),
    (r'java/lang/reflect/Method', r'invoke'),
    (r'java/lang/(Runtime|ProcessBuilder)', r'exec|<init>|start'),
]]


class Method:
    def __init__(self, header, lines):
        self.flags = header.split()[1:-1]
        self.sig = header.split()[-1]
        self.code, self.labels, ranges = [], {}, []
        skip = None
        for line in (raw.strip() for raw in lines):
            if skip:
                skip = None if line == skip else skip
            elif line.startswith(('.annotation', '.packed-switch', '.sparse-switch', '.array-data', '.param')):
                end = '.end ' + line.split()[0][1:]
                if not line.startswith('.param') or any(r.strip() == end for r in lines):
                    skip = None if line.startswith('.param') else end
            elif line.startswith('.catch'):
                ranges.append(re.search(r'\{(\S+) \.\. (\S+)\} (\S+)', line).groups())
            elif line.startswith(':'):
                self.labels[line] = len(self.code)
            elif line and not line.startswith(('#', '.')):
                self.code.append(line)
        self.catches = [(self.labels[a], self.labels[b], self.labels[h]) for a, b, h in ranges]
        self.switches = [n for n in self.labels if n.startswith((':pswitch_', ':sswitch_'))
                         and '_data' not in n]


class Class:
    def __init__(self, path):
        text = path.read_text()
        self.name = re.search(r'^\.class .*?L([^;]+);', text, re.M).group(1)
        self.sup = re.search(r'^\.super L([^;]+);', text, re.M).group(1)
        self.interfaces = re.findall(r'^\.implements L([^;]+);', text, re.M)
        self.methods = {m.sig: m for m in (Method(h, b.splitlines()) for h, b in
                        re.findall(r'^(\.method[^\n]*)\n(.*?)^\.end method', text, re.S | re.M))}


CLASSES = {c.name: c for c in map(Class, APK.glob('smali*/**/*.smali'))}

# Every other patch module that ships Settings classes (found by scanning): their controllers run by the same rules.
REPO = ROOT.parents[2]
for tree in ('target/*/patches', 'platform/*/patches', 'unica/patches', 'unica/mods'):
    for path in sorted(REPO.glob(tree + '/**/*.smali')):
        if path.is_relative_to(ROOT) or not re.search(r'^\.class .*?L' + PKG, path.read_text(), re.M):
            continue
        cls = Class(path)
        if cls.name in CLASSES:
            sys.exit(f'owner guard: {cls.name} is shipped twice, also by {path.relative_to(REPO)}')
        CLASSES[cls.name] = cls


class Result:
    def __init__(self):
        self.writes, self.returns = set(), set()


class Run:
    """One calling user. Values are ints or str constants; anything else is unknown (absent)."""

    def __init__(self, user):
        self.user, self.memo = user, {}

    def resolve(self, cls, sig):
        while cls in CLASSES:
            if sig in CLASSES[cls].methods:
                return cls
            cls = CLASSES[cls].sup
        return None

    def method(self, cls, sig):
        key = cls, sig
        if key in self.memo:
            return self.memo[key]
        result = self.memo[key] = Result()
        m = CLASSES[cls].methods[sig]
        if not m.code:
            return result
        states, work = {0: {}}, [0]

        def flow(to, state):
            old = states.get(to)
            new = dict(state) if old is None else {k: v for k, v in old.items() if state.get(k) == v}
            if new != old:
                states[to] = new
                work.append(to)

        while work:
            pc = work.pop()
            if pc >= len(m.code):
                continue  # alignment nop in front of switch data
            line, state = m.code[pc], dict(states[pc])
            op, _, rest = line.partition(' ')
            for start, end, handler in m.catches:
                if start <= pc < end:
                    flow(handler, state)
            first = rest.split(',')[0].strip()
            if op.startswith('invoke-'):
                state.pop('result', None)
                value = self.invoke(op, line, state, result)
                if value is not None:
                    state['result'] = value
            elif op.startswith('move-result'):
                state.pop(first, None)
                if 'result' in state:
                    state[first] = state.pop('result')
            elif op.startswith('const'):
                operand = rest.split(', ', 1)[1]
                state.pop(first, None)
                if op.startswith('const-string'):
                    state[first] = operand.strip('"')
                elif re.fullmatch(r'-?0x[0-9a-f]+L?', operand):
                    state[first] = int(operand.rstrip('L'), 16)
            elif op.startswith('return'):
                result.returns.add(None if op == 'return-void' else state.get(first))
                continue
            elif op == 'throw':
                continue
            elif op.startswith('goto'):
                flow(m.labels[rest], state)
                continue
            elif op.startswith('if-'):
                args = [a.strip() for a in rest.split(',')]
                values = [state.get(a) for a in args[:-1]]
                if op.endswith('z'):
                    values.append(0)
                taken = None
                if all(isinstance(v, int) for v in values):
                    a, b = values
                    taken = {'eq': a == b, 'ne': a != b, 'lt': a < b, 'ge': a >= b,
                             'gt': a > b, 'le': a <= b}[op[3:5]]
                if taken is not False:
                    flow(m.labels[args[-1]], state)
                if taken is not True:
                    flow(pc + 1, state)
                continue
            elif op in ('packed-switch', 'sparse-switch'):
                for label in m.switches:
                    flow(m.labels[label], state)
            elif op.startswith('new-instance'):
                state.pop(first, None)
                self.created(re.search(r'L([^;]+);', rest).group(1), result)
            elif not op.startswith(('iput', 'sput', 'aput', 'monitor', 'check-cast', 'fill-array', 'nop')):
                state.pop(first, None)
                if op.startswith('move') and ', ' in rest:
                    source = rest.split(', ')[1]
                    if source in state:
                        state[first] = state[source]
            flow(pc + 1, state)
        return result

    def created(self, name, result):
        """A lambda or listener handed to the framework can be called any time afterwards."""
        cls = CLASSES.get(name)
        if not cls or '$' not in name or not any(i not in CLASSES for i in cls.interfaces + [cls.sup]
                                                 if i != 'java/lang/Object'):
            return
        for sig in cls.methods:
            if '<init>' not in sig:
                result.writes |= self.method(name, sig).writes

    def invoke(self, op, line, state, result):
        match = re.search(r'\{([^}]*)\}, \[*L?([^;]+);?->([^(]+)(\(.*)$', line)
        regs, cls, name, proto = match.groups()
        sig = name + proto
        if name == 'getUserId' and cls in ('android/content/Context', 'android/content/ContentResolver'):
            return self.user
        if name == 'isSystemUser' and cls == 'android/os/UserManager':
            return int(self.user == OWNER)
        if name == 'myUid' and cls == 'android/os/Process':
            return self.user * 100000 + 1000  # Settings runs as the system uid of its user
        targets = []
        if op.startswith('invoke-interface') and cls in CLASSES:
            targets = [c.name for c in CLASSES.values() if cls in c.interfaces and sig in c.methods]
        elif self.resolve(cls, sig):
            targets = [self.resolve(cls, sig)]
        returns = set()
        for target in targets:
            called = self.method(target, sig)
            result.writes |= called.writes
            returns |= called.returns
        if targets:
            return next(iter(returns)) if len(returns) == 1 else None
        for owner, method in SINKS:
            if owner.fullmatch(cls) and method.fullmatch(name):
                # ContentResolver.call is also how a setting is read
                args = [a.strip() for a in regs.split(',')]
                if name == 'call' and any(str(state.get(a, '')).startswith('GET_') for a in args):
                    continue
                result.writes.add(cls.rsplit('/', 1)[1] + '.' + name)
        return None


def kind(name):
    """Controller, fragment or activity, by what it extends."""
    while name:
        if re.search(r'(PreferenceController|Fragment|Activity)$', name.split('$')[0] if '$' in name else name):
            return True
        name = CLASSES[name].sup if name in CLASSES else None
    return False


def short(name):
    return name.removeprefix(PKG)


screens = {c for c in CLASSES if '$' not in c.rsplit('/', 1)[1] and kind(c)}
rows = {}  # controller class -> XML rows that name it
for xml in sorted((APK / 'res/xml').glob('*.xml')):
    for found in re.findall(r'settings:controller="(com\.samsung[^"]+)"', xml.read_text()):
        rows.setdefault(found.replace('.', '/'), set()).add(xml.name)

errors = []
for name in sorted(set(rows) - screens):
    errors.append(f'{short(name)}: named in {sorted(rows[name])} but not found in the module smali')

owner = Run(OWNER)
used = {}
for user in OTHERS:
    run = Run(user)
    for name in sorted(screens):
        for sig, m in CLASSES[name].methods.items():
            if 'private' in m.flags or ('synthetic' in m.flags and 'bridge' not in m.flags):
                continue  # private and javac lambda bodies: reached through whoever calls or creates them
            if FIELD_GATED.get(short(name)) == sig:
                continue
            writes = run.method(name, sig).writes
            allowed = PER_USER.get(short(name), set())
            used.setdefault(short(name), set()).update(writes & allowed)
            if writes - allowed:
                errors.append(f'{short(name)}.{sig.split("(")[0]}: user {user} reaches {sorted(writes - allowed)}')
    for name in sorted(screens):
        if not name.endswith('PreferenceController') or short(name) in SHOWN_TO_ALL:
            continue
        methods = CLASSES[name].methods
        status = 'getAvailabilityStatus()I'
        if status in methods:
            got = run.method(name, status).returns
            if got != {DISABLED_FOR_USER}:
                errors.append(f'{short(name)}: user {user} availability {got}, want disabled for user')
        for sig in ('isControllable()Z', 'setChecked(Z)Z'):
            # no override of isControllable is the framework's "false"
            if sig in methods and 'synthetic' not in methods[sig].flags:
                got = run.method(name, sig).returns
                if got != {0}:
                    errors.append(f'{short(name)}.{sig}: user {user} gets {got}, want false')

# The owner still gets every control: not disabled, and the switch still writes.
for name in sorted(screens):
    methods = CLASSES[name].methods
    if 'getAvailabilityStatus()I' in methods:
        got = owner.method(name, 'getAvailabilityStatus()I').returns
        if DISABLED_FOR_USER in got:
            errors.append(f'{short(name)}: the owner can be refused ({got})')
    own_thread = short(name) in OWN_THREAD and 'run()V' in methods
    if 'setChecked(Z)Z' in methods and not (owner.method(name, 'setChecked(Z)Z').writes
                                            or own_thread and owner.method(name, 'run()V').writes):
        errors.append(f'{short(name)}: the owner\'s switch writes nothing')
for name, writes in PER_USER.items():
    if used.get(name, set()) != writes:
        errors.append(f'{name}: stale per-user exemption {sorted(writes)}')

# The updater installs for the whole phone: both rows that open it are the owner's.
for name in ('sec_ext_top_settings.xml', 'sec_top_level_settings.xml'):
    text = (APK / 'res/xml' / name).read_text()
    updaters = [row for row in re.findall(r'<[\w.]*Preference [^>]*>\s*<intent [^>]*>', text) if 'com.android.systemupdater' in row]
    if len(updaters) != 1 or 'extended.OwnerOnlyPreferenceController"' not in updaters[0]:
        errors.append(f'{name}: the Software update row is shown to every user')

# Group headers and separators of pages another user can open must go with their rows.
ns = '{http://schemas.android.com/apk/res/android}'
for xml in sorted((APK / 'res/xml').glob('sec_ext_*.xml')):
    for element in ET.parse(xml).getroot().iter():
        if element.tag.endswith('PreferenceCategory') and len(element):
            if '{http://schemas.android.com/apk/res-auto}controller' not in element.attrib:
                errors.append(f'{xml.name}: category {element.get(ns + "key")} would stay empty')

if errors:
    sys.exit('owner guard:\n  ' + '\n  '.join(sorted(set(errors))))
writers = sum(1 for n in screens if any(owner.method(n, s).writes for s in CLASSES[n].methods))
print(f'owner guard: {len(screens)} controllers, fragments and activities scanned, {writers} write something; '
      f'users {", ".join(map(str, OTHERS))} reach only the {len(PER_USER)} per-user writes')
