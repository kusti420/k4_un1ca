#!/usr/bin/env bash
# Replay the post-icon-match decision from the smali template or an emitted QsOpenFrames.smali.
set -euo pipefail
python3 -I - "${1:-$(dirname "$0")/../customize.sh}" <<'PY'
from pathlib import Path
import sys

supplier = Path(sys.argv[1]).read_text().split('.method private static supplier(', 1)[1].split('.end method', 1)[0]
assert 'iget-object v7, v7,' in supplier and 'iget-object v8, p1,' in supplier
tail = supplier.rsplit('->f$1:Landroid/graphics/drawable/Drawable;', 1)[1].split(':record\n    const/4', 1)[0]
code = [s for line in tail.splitlines() if (s := line.split('#')[0].strip())]


def reuse(old, fresh):
    # All earlier guards match, including package, resource ID, context and configuration.
    regs = {'v7': old, 'v8': fresh}
    pc = 0
    for _ in range(len(code)):
        op = code[pc]
        pc += 1
        if op == 'return-object v0':
            return True
        if op.startswith(':'):
            continue
        if op.startswith('invoke-virtual '):
            reg = op.split('{')[1].split('}')[0]
            assert op.endswith('Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;')
            result = regs[reg].state
        elif op.startswith('move-result-object '):
            regs[op.split()[1]] = result
        else:
            branch, *args, label = op.replace(',', '').split()
            assert branch in ('if-eq', 'if-ne', 'if-eqz', 'if-nez'), op
            right = None if branch.endswith('z') else regs[args[1]]
            if (regs[args[0]] is right) == branch.startswith('if-eq'):
                if label == ':record':
                    return False
                pc = code.index(label)
    raise AssertionError(code)


class Drawable:
    def __init__(self, state):
        self.state = state


picture = object()
old = Drawable(picture)
cases = [
    ('same drawable', old, old, True),
    ('resource cache hit', old, Drawable(picture), True),
    ('package update, same resource ID, changed artwork', old, Drawable(object()), False),
    ('unknown states', Drawable(None), Drawable(None), False),
    ('lost state', old, Drawable(None), False),
    ('gained state', Drawable(None), old, False),
    ('missing icon', None, None, True),
    ('load failed', old, None, False),
    ('load recovered', None, old, False),
]
for name, previous, current, expected in cases:
    assert reuse(previous, current) == expected, name
print(f'CustomTile supplier replay passed {len(cases)} cases')
PY
