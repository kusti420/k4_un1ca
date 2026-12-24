"""The "reboot to apply" dialog of Live blur and Vulkan: run the shipped setChecked in both directions.

Both switches compare with what is in effect before the write; a read after it sees the new choice
(FloatingFeatureHooks answers from the property just set, a target's init may copy the Vulkan choice at once).
"""
from pathlib import Path
import sys

UI = (Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).parent.parent) /
      'SecSettings.apk/smali_classes3/com/samsung/android/settings/extended/ui')


def run(name, checked, props, init):
    text = (UI / (name + 'PreferenceController.smali')).read_text()
    body = text.split('.method public setChecked(Z)Z', 1)[1].split('.end method', 1)[0]
    lines = [s.strip() for s in body.splitlines() if s.strip() and not s.strip().startswith(('.line', '.locals', '#'))]
    regs, result, shown, pc = {'p0': 'this', 'p1': int(checked)}, None, False, 0
    for _ in range(len(lines) * 2):
        line = lines[pc]
        pc += 1
        if line.startswith(':'):
            continue
        op, _, rest = line.partition(' ')
        if op.startswith('invoke-'):
            args = [a.strip() for a in rest.split('}')[0].strip('{').split(',') if a.strip()]
            call = rest.split('}, ')[1]
            if '->isOwner(' in call:
                result = 1
            elif 'Boolean;->toString(' in call:
                result = 'true' if regs[args[0]] else 'false'
            elif 'SystemProperties;->set(' in call:
                key, value = regs[args[0]], regs[args[1]]
                props[key] = value
                init(props, key)
            elif 'SystemProperties;->get(' in call:
                result = props.get(regs[args[0]], '')
            elif 'SemFloatingFeature;->getBoolean(' in call:  # hooked: parses the property
                result = int(props.get('persist.sys.native_blur', 'true') == 'true')
            elif 'String;->equals(' in call:
                result = int(regs[args[0]] == regs[args[1]])
            elif 'Dialog;->show(' in call:
                shown = True
            else:
                assert any(x in call for x in ('createRebootDialog', 'SemFloatingFeature;->getInstance')), line
                result = 'object'
        elif op.startswith('move-result'):
            regs[rest] = result
        elif op in ('const-string', 'const/4'):
            register, value = rest.split(', ', 1)
            regs[register] = value.strip('"') if op == 'const-string' else int(value, 0)
        elif op in ('if-eqz', 'if-nez'):
            register, label = rest.split(', ')
            if (not regs[register]) == (op == 'if-eqz'):
                pc = lines.index(label)
        elif op == 'return':
            return shown
        else:
            assert op.startswith(('iget', 'iput')), line
            if op.startswith('iget'):
                register = rest.split(', ')[0]
                regs[register] = 'object' if 'Dialog;' in rest or 'Context;' in rest else None
    raise AssertionError('no return')


def none(props, key):
    pass


def renderer(props, key):
    """a target whose init copies the choice at once (a52sxq did until 2026-12-24, now at boot only)."""
    if key == 'persist.sys.hwui_vulkan':
        props['debug.hwui.renderer'] = 'skiavk' if props[key] == 'true' else 'skiagl'


bad = []
for name, key, init, running in [
        ('LiveBlur', 'persist.sys.native_blur', none, None),
        ('Vulkan', 'persist.sys.hwui_vulkan', renderer, {True: 'skiavk', False: 'skiagl'}),
        ('Vulkan', 'persist.sys.hwui_vulkan', none, {True: 'skiavk', False: ''})]:  # value from boot only
    for before in (False, True):
        for checked in (False, True):
            props = {key: 'true' if before else 'false'}
            if running:
                props['debug.hwui.renderer'] = running[before]
            shown = run(name, checked, props, init)
            if shown != (before != checked) or props[key] != ('true' if checked else 'false'):
                bad.append(f'{name} ({init.__name__}): {before} -> {checked}: dialog {shown}')
if bad:
    sys.exit('reboot dialog:\n  ' + '\n  '.join(bad))
print('reboot dialog: Live blur and Vulkan ask exactly when the choice changes')
