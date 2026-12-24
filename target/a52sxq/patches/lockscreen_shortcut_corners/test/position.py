#!/usr/bin/env python3
"""position.py SUI WORK CUSTOMIZE: runs customize.sh on a small copy of the unpatched SystemUI (SUI: smali_classes2 and
smali_classes3 as apktool decodes them) and then executes the patched smali of the margin methods, of
KeyguardSecBottomAreaView's layout and window methods and of LockShortcutPosition against fakes of the plugin, the
settings provider and the resources. The hooks are then removed one by one: the scenarios must notice each."""
import re, shutil, subprocess, sys
from pathlib import Path

SUI, WORK, CUSTOMIZE = map(Path, sys.argv[1:4])
MOD = Path(__file__).resolve().parent.parent
SB = 'com/android/systemui/statusbar/'
VIEW, KSM, POS = SB + 'phone/KeyguardSecBottomAreaView', SB + 'KeyguardShortcutManager', SB + 'phone/LockShortcutPosition'
FWM = 'com/android/systemui/facewidget/plugin/PluginFaceWidgetManager'
DIMS = VIEW + '$ConfigurationBasedDimensions'
FILES = [VIEW, KSM, DIMS, FWM, SB + 'KeyguardSecAffordanceView',
         'com/android/systemui/plugins/keyguardstatusview/PluginKeyguardStatusView',
         'com/android/systemui/keyguardimage/LeftShortcutImageCreator', 'com/android/systemui/keyguardimage/RightShortcutImageCreator']
KEY = 'sec_ext_lock_shortcut_corners'
DENSITY = 2.625
CORNERS, PLUGIN, STOCK = (42, 26), (78, 61), (81, 63)   # (bottom, side) px: 16/10 dp, the plugin's, 31/24 dp
SIDE, BOTTOM = 0x7e07058f, 0x7e07058e


class Thrown(Exception):
    pass


class Obj:
    def __init__(self, cls, **f):
        self.cls, self.f = cls, f


def tree():
    app = WORK / 'system_ext/priv-app/SystemUI/SystemUI.apk'
    if WORK.exists():
        shutil.rmtree(WORK)
    for name in FILES:
        hits = list(SUI.glob('smali*/' + name + '.smali'))
        assert len(hits) == 1, (name, hits)
        dst = app / hits[0].relative_to(SUI)
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy(hits[0], dst)
    (app / 'smali_classes4').mkdir()
    (app / 'res/values').mkdir(parents=True)
    (app / 'res/values/dimens.xml').write_text('<resources>\n    <dimen name="keyguard_default_shortcut_bottom_margin">31.0dp</dimen>\n'
        '    <dimen name="keyguard_default_shortcut_side_margin">24.0dp</dimen>\n</resources>\n')
    (app / 'res/values/public.xml').write_text('<resources>\n    <public type="dimen" name="keyguard_default_shortcut_bottom_margin" id="0x7e07058e" />\n'
        '    <public type="dimen" name="keyguard_default_shortcut_side_margin" id="0x7e07058f" />\n</resources>\n')
    return app


def customize():
    script = 'DECODE_APK() { :; }; ABORT() { echo "ABORT $*" >&2; exit 1; }; source "%s"' % CUSTOMIZE
    return subprocess.run(['bash', '-c', script], capture_output=True, text=True,
                          env={'PATH': '/usr/bin:/bin', 'APKTOOL_DIR': str(WORK), 'SRC_DIR': str(MOD.parents[3])})


class Vm:
    """Just enough of Dalvik for the methods above; anything it does not know stops the test."""
    def __init__(self, app, drop=None):
        self.methods, self.static = {}, {}
        for name in (VIEW, KSM, POS):
            for path in app.glob('smali*/' + name + '.smali'):
                text = path.read_text()
                if drop:
                    text = text.replace(drop, '#')
                for m in re.finditer(r'^\.method ([^\n]*?)(\S+\(\S*\)\S+)\n(.*?)^\.end method', text, re.M | re.S):
                    self.methods[name, m[2]] = 'static' in m[1].split(), [l.strip() for l in m[3].split('\n') if l.strip()]
        self.static['L%s;->sState:I' % POS] = -1
        self.static['L%s;->sWatching:I' % POS] = 0
        self.user, self.values, self.watch, self.broken, self.no_watch, self.nest = 0, {}, [], False, False, 0
        self.res = Obj('Resources')
        text = (app / 'res/values/dimens.xml').read_text()
        self.dimen = {rid: int(float(re.search(r'shortcut_%s_margin">([0-9.]+)dp' % side, text)[1]) * DENSITY + 0.5)
                      for rid, side in ((SIDE, 'side'), (BOTTOM, 'bottom'))}
        self.context = Obj('Context')
        self.plugin = Obj('Plugin')
        self.fwm = Obj(FWM, mFaceWidgetPlugin=self.plugin, mSysuiContext=self.context)
        self.ksm = Obj(KSM, isNowBarVisible=False)
        self.dims = Obj(DIMS, shortcutBottomMargin=0, shortcutSideMargin=0, indicationAreaSideMargin=0)
        flow = Obj('Flow', value=self.dims)
        self.view = Obj(VIEW, isKeyguardVisible=True, isNowBarVisible=False, isPluginLockOverlayView=False, shortcutPosition=None,
                        configurationBasedDimensions=flow, **{'shortcutManager$delegate': Obj('Lazy', value=self.ksm),
                        'mDisplay$delegate': Obj('Lazy', value=Obj('Display')), 'displayMetrics$delegate': Obj('Lazy', value=Obj('Metrics')),
                        'disposableHandle': None})
        self.flow, self.layouts = flow, 0

    def call(self, cls, sig, args):
        key = cls, sig
        if key in self.methods and not sig.startswith(('updateIndicationDimensions', 'getShortcutIconSizeValue', 'getFaceWidgetManager')):
            return self.run(key, args)
        return self.extern(cls, sig, args)

    def extern(self, cls, sig, a):
        name = sig.split('(')[0]
        if name == 'getIntForUser':
            assert a[1] == KEY and a[3] == -2, a
            if self.broken:
                raise Thrown('SecurityException')
            return self.values.get(self.user, a[2])
        if name == 'registerContentObserver':
            if self.no_watch:
                raise Thrown('SecurityException')
            assert a[1] == KEY and a[4] == -1 and a[3] not in self.watch
            self.watch.append(a[3]); return None
        if name == 'unregisterContentObserver':
            self.watch.remove(a[1]); return None
        if name == 'getUriFor': return a[0]
        if name in ('getContext', 'currentApplication', 'getContentResolver'): return self.context
        if name == 'getResources': return self.res
        if name == 'getDisplayMetrics': return Obj('Metrics', density=DENSITY)
        if name == 'getDimensionPixelSize': return self.dimen[a[1]]
        if name == 'getFaceWidgetManager': return self.fwm
        if name == 'getShortcutIconSizeValue': return 131
        if name == 'getKeyguardShortcutBottomMargin': return 78.75
        if name == 'getKeyguardShortcutSideMargin': return 61.56
        if name == 'getValue': return a[0].f['value']
        if name == 'copy$default': return Obj(DIMS, **a[0].f)
        if name == 'updateState':
            a[0].f['value'] = a[2]; self.layouts += 1; return 1
        if name == 'updateIndicationDimensions':   # stock: the hint text starts from the side margin of the buttons
            a[1].f['indicationAreaSideMargin'] = a[1].f['shortcutSideMargin']; return None
        if name in ('<init>', 'append', 'toString', 'd', 'w', 'getRealMetrics', 'getMainLooper', 'setClipChildren', 'setClipToPadding',
                    'onAttachedToWindow', 'onDetachedFromWindow', 'repeatWhenAttached$default'):
            return a[0] if name == 'append' else None
        raise AssertionError('not faked: %s->%s' % (cls, sig))

    def run(self, key, args):
        static, code = self.methods[key]
        locals_ = int(next(l for l in code if l.startswith('.locals')).split()[1])
        r = {'p%d' % i: v for i, v in enumerate(args)}
        labels = {l: i for i, l in enumerate(code) if l.startswith(':')}
        catches = [(labels[m[1]], labels[m[2]], m[3]) for l in code for m in [re.match(r'\.catch \S+ \{(\S+) \.\. (\S+)\} (\S+)', l)] if m]
        pc, result, error, steps = 0, None, None, 0
        self.nest += 1
        assert self.nest < 12, 'the layout calls itself'
        while True:
            steps += 1
            assert steps < 2000, 'loop'
            line = code[pc]
            here, pc = pc, pc + 1
            if line[0] in '.:#':
                continue
            op, _, rest = line.partition(' ')
            rest = rest.split('    #')[0]
            arg = [x.strip() for x in rest.split(',')] if op != 'const-string' and op != 'const-string/jumbo' else rest.split(', ', 1)
            for x in arg[:2]:
                assert not re.fullmatch(r'v\d+', x) or int(x[1:]) < locals_, line
            try:
                if op.startswith('invoke'):
                    regs, target = re.match(r'\{(.*?)\}, (.*)', rest).groups()
                    cls, sig = re.match(r'L([^;]+);->(.*)', target).groups()
                    values = [r[x.strip()] for x in regs.split(',') if x.strip()]
                    assert op.startswith('invoke-static') or values[0] is not None, 'null: ' + line
                    result = self.extern(cls, sig, values) if op.startswith('invoke-super') else self.call(cls, sig, values)
                elif op.startswith('move-result'): r[arg[0]] = result
                elif op == 'move-exception': r[arg[0]] = error
                elif op.startswith('move'): r[arg[0]] = r[arg[1]]
                elif op.startswith('const-string'): r[arg[0]] = arg[1][1:-1]
                elif op == 'const/high16' or op.startswith('const') and 'class' not in op:
                    v = int(arg[1], 16); r[arg[0]] = {0x41800000: 16.0, 0x41200000: 10.0, 0x3f000000: 0.5}.get(v, v)
                elif op == 'const-class': r[arg[0]] = arg[1]
                elif op == 'new-instance': r[arg[0]] = Obj(arg[1][1:-1], mRegistered=0)
                elif op == 'check-cast': pass
                elif op.startswith('iget'): r[arg[0]] = r[arg[1]].f[arg[2].split('->')[1].split(':')[0]]
                elif op.startswith('iput'): r[arg[1]].f[arg[2].split('->')[1].split(':')[0]] = r[arg[0]]
                elif op.startswith('sget'): r[arg[0]] = self.static[arg[1]]
                elif op.startswith('sput'): self.static[arg[1]] = r[arg[0]]
                elif op == 'int-to-float': r[arg[0]] = float(r[arg[1]])
                elif op == 'float-to-int': assert isinstance(r[arg[1]], float), line; r[arg[0]] = int(r[arg[1]])
                elif op.startswith('mul-float'): r[arg[0]] = r[arg[-2]] * r[arg[-1]]
                elif op.startswith('add-float'): r[arg[0]] = r[arg[-2]] + r[arg[-1]]
                elif op == 'add-int/2addr': r[arg[0]] += r[arg[1]]
                elif op == 'add-int/lit8': r[arg[0]] = r[arg[1]] + int(arg[2], 16)
                elif op in ('goto', 'goto/16'): pc = labels[arg[0]]
                elif re.fullmatch(r'if-\w\wz', op):
                    v = r[arg[0]]; zero = v is None or not isinstance(v, (Obj, str)) and v == 0
                    if {'if-eqz': zero, 'if-nez': not zero}[op]: pc = labels[arg[1]]
                elif op in ('if-eq', 'if-ne'):
                    if (r[arg[0]] == r[arg[1]]) == (op == 'if-eq'): pc = labels[arg[2]]
                elif op.startswith('return'):
                    self.nest -= 1
                    return None if op == 'return-void' else r[arg[0]]
                else: raise AssertionError('not known: ' + line)
            except Thrown as e:
                target = next((t for a, b, t in catches if a <= here < b), None)
                if target is None:
                    self.nest -= 1
                    raise
                error, pc = e, labels[target]

    # what the phone does
    def on(self, name, *args):
        sig = next(s for c, s in self.methods if c == VIEW and s.startswith(name + '('))
        return self.run((VIEW, sig), [self.view, *args])
    def write(self, value, user=0, tell=True):
        self.values[user] = value
        for o in list(self.watch) if tell else ():
            self.run((POS, 'onChange(Z)V'), [o, 0])
    def bottom(self):
        return self.run((KSM, 'getShortcutBottomMargin(Z)I'), [self.ksm, 0])
    def shown(self):
        d = self.flow.f['value'].f
        return d['shortcutBottomMargin'], d['shortcutSideMargin']
    def hint(self):
        return self.flow.f['value'].f['indicationAreaSideMargin']


def scenarios(app, drop=None):
    fails = []
    def check(what, got, want):
        if got != want:
            fails.append('%s: %s, want %s' % (what, got, want))
    vm = lambda: Vm(app, drop)
    for plugin in (True, False):
        samsung = PLUGIN if plugin else STOCK
        note = 'plugin' if plugin else 'no plugin'
        for value, want in ((None, CORNERS), (1, CORNERS), (7, CORNERS), (0, samsung)):
            for attached in (True, False):
                v = vm()
                if not plugin: v.fwm.f['mFaceWidgetPlugin'] = None
                if value is not None: v.values[0] = value
                if attached: v.on('onAttachedToWindow')
                v.on('updateLayout')
                check('%s, value %s, attached %s' % (note, value, attached), (v.shown(), v.hint(), v.bottom()), (want, want[1], want[0]))
        v = vm()                                                    # changed while the lock screen is shown
        if not plugin: v.fwm.f['mFaceWidgetPlugin'] = None
        v.on('onAttachedToWindow'); v.on('updateLayout')
        for value, want in ((0, samsung), (1, CORNERS), (0, samsung)):
            v.write(value)
            check('%s, changed to %d while shown' % (note, value), (v.shown(), v.hint()), (want, want[1]))
        n = v.layouts; v.write(0); v.write(1, user=10)
        check('same value or another user: no layout', v.layouts, n)
        v.view.f['isKeyguardVisible'] = False                       # changed while hidden: the hint text too
        v.write(1)
        check(note + ', changed while hidden', (v.shown(), v.hint()), (CORNERS, CORNERS[1]))
        for visible in (True, False):                               # stock calls updateLayout() from onUserSwitchComplete
            v = vm()
            if not plugin: v.fwm.f['mFaceWidgetPlugin'] = None
            v.values = {0: 0, 10: 1}
            v.on('onAttachedToWindow'); v.on('updateLayout'); v.view.f['isKeyguardVisible'] = visible
            for user, want in ((10, CORNERS), (0, samsung), (11, CORNERS)):
                v.user = user; v.on('updateLayout')
                check('%s, user %d, visible %s' % (note, user, visible), (v.shown(), v.hint()), (want, want[1]))
    v = vm(); v.values[0] = 0; v.broken = True                      # the setting cannot be read
    v.on('onAttachedToWindow'); v.on('updateLayout')
    check('unreadable', v.shown(), CORNERS)
    v = vm(); v.values[0] = 0; v.no_watch = True                    # no observer: every layout reads
    v.on('onAttachedToWindow'); v.on('updateLayout'); check('no observer', v.shown(), PLUGIN)
    v.values[0] = 1; v.on('updateLayout'); check('no observer, changed', v.shown(), CORNERS); v.on('onDetachedFromWindow')
    v = vm(); v.on('onAttachedToWindow'); v.on('updateLayout')      # window comes and goes
    check('one observer', len(v.watch), 1); v.on('onAttachedToWindow'); check('still one observer', len(v.watch), 1)
    v.on('onDetachedFromWindow'); check('observer gone', len(v.watch), 0); v.on('onDetachedFromWindow')
    v.write(0); check('no view: the setting itself', v.bottom(), PLUGIN[0])
    v.on('onAttachedToWindow'); check('back after a change', (v.shown(), len(v.watch)), (PLUGIN, 1))
    return fails


app = tree()
run = customize()
assert run.returncode == 0, run.stderr
bad = scenarios(app)
if bad:
    sys.exit('FAIL (%d)\n  ' % len(bad) + '\n  '.join(bad))
print('positions, live change, user switch, unreadable setting, detach: ok')
H = 'invoke-static {p0'
for hook in (H + '}, L%s;->attach(L%s;)V' % (POS, VIEW), H + '}, L%s;->detach(L%s;)V' % (POS, VIEW), H + ', v1}, L%s;->refresh(L%s;L%s;)V' % (POS, VIEW, DIMS)):
    try:
        found = scenarios(app, hook)
    except AssertionError as e:
        found = [str(e)]
    assert found, 'nothing notices that this hook is missing: ' + hook
print('each of the three hooks is needed: ok')
before = {p: p.read_bytes() for p in app.rglob('*') if p.is_file()}
assert customize().returncode == 0 and before == {p: p.read_bytes() for p in app.rglob('*') if p.is_file()}, 'a second run changes the result'
dimens = (app / 'res/values/dimens.xml').read_text()
assert '31.0dp' in dimens and '24.0dp' in dimens, "Samsung's dimensions changed"
for name in FILES:                                                   # every anchor stops the build when it is gone
    if name in (DIMS, FWM, FILES[5]): continue
    app = tree()
    path = next(app.glob('smali*/' + name + '.smali'))
    path.write_text(path.read_text().replace('getDimensionPixelSize', 'getOther').replace('updateShortcutDimensions', 'updateOther'))
    before = {p: p.read_bytes() for p in app.rglob('*') if p.is_file()}
    assert customize().returncode and before == {p: p.read_bytes() for p in app.rglob('*') if p.is_file()}, name + ': a lost anchor goes unnoticed'
app = tree()
customize()
print('second run, dimensions, lost anchors: ok')
