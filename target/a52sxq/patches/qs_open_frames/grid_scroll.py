#!/usr/bin/env python3
"""Patch only the QS tile grid snapshotFlow predicate for #10284."""
import re
import sys
from pathlib import Path

owner = ('com/android/systemui/samsung/quicksetting/ui/panel/'
         'QuickSettingTileGridKt$QuickSettingTileGrid$4$1$$ExternalSyntheticLambda0')
scroll = 'Landroidx/compose/foundation/ScrollState;'
original = 'invoke-virtual {v0}, ' + scroll + '->getCanScrollForward()Z'
patched = 'invoke-static {v0}, L' + owner + ';->gridCanScroll10284(' + scroll + ')Z'
# Always read both snapshot observables. The remaining distance may be small
# on a long panel, so only exempt grids whose entire range fits in two pixels.
helper = f""".method private static gridCanScroll10284({scroll})Z
    .locals 3

    invoke-virtual {{p0}}, {scroll}->getCanScrollForward()Z
    move-result v0
    invoke-virtual {{p0}}, {scroll}->getMaxValue()I
    move-result v1
    const/4 v2, 0x2
    if-gt v1, v2, :keep_forward
    const/4 v0, 0x0

    :keep_forward
    return v0
.end method
"""

def require(ok, message):
    if not ok:
        raise SystemExit(message)

def main(root):
    paths = list(root.glob('smali*/' + owner + '.smali'))
    require(len(paths) == 1, f'Expected one decoded QS lambda, found {len(paths)}')
    path = paths[0]
    source = path.read_text()
    require(re.search(r'^\.class .* L' + re.escape(owner) + r';$', source, re.M),
            'Wrong lambda class')
    methods = list(re.finditer(r'^\.method [^\n]* invoke\(\)Ljava/lang/Object;\n.*?^\.end method$', source, re.M | re.S))
    require(len(methods) == 1, 'Expected one invoke() method')
    method = methods[0]
    code = [s.strip() for s in method.group().splitlines()
            if s.strip() and not s.strip().startswith(('.', '#'))]
    done = 'gridCanScroll10284' in source
    call = patched if done else original
    require(len(code) == 25 and code[0] in [
        f'iget-object v0, {reg}, L{owner};->f$0:{scroll}' for reg in ('p0','v3')]
        and code[4:7] == [call, 'move-result v0',
                          'invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;']
        and code[-5] in ['filled-new-array {v0, v1, v2, ' + reg + '}, [Ljava/lang/Boolean;'
                         for reg in ('p0','v3')]
        and method.group().count(call) == 1, 'Unexpected QS snapshotFlow instructions')
    if done:
        require(source.count('gridCanScroll10284') == 2 and source.endswith(helper),
                'Incomplete or altered #10284 helper')
        print('Already patched', path)
        return
    updated = source[:method.start()] + method.group().replace(original, patched) + source[method.end():]
    path.write_text(updated + '\n' + helper)
    print('Patched', path)

if __name__ == '__main__':
    require(len(sys.argv) == 2, 'Usage: grid_scroll.py DECODED_SYSTEMUI_ROOT')
    main(Path(sys.argv[1]))
