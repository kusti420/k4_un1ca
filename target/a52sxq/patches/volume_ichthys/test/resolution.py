"""11717. Offline matrix or read-only capture during an owner-operated panel show.
After a hub lease, run with --capture LAB_SERIAL once per resolution while the
collapsed portrait slider is visible. Keep plugin and slider position unchanged.
No volume key injection, raw dumps on disk, serial output or settings writes.
"""
import argparse
import re
import subprocess
from pathlib import Path

TITLES = ('VolumeDialog', 'VolumePanelWindow', 'VolumeStarStandardWindow')


def panel(raw):
    found = []
    for section in re.split(r'(?m)^\s*Window #\d+ Window\{', raw)[1:]:
        title = section.partition('}')[0].split()[-1:]
        if not title or title[0] not in TITLES:
            continue
        if not re.search(r'\bisOnScreen=true\b', section):
            continue
        point = re.search(r'mAttrs=\{[^\n]*?\((-?\d+),(-?\d+)\)', section)
        frame = re.search(r'\bframe=\[(-?\d+),(-?\d+)\]\[(-?\d+),(-?\d+)\]', section)
        if point and frame and 'mDisplayId=0 ' in section:
            found.append((title[0], int(point[2]), int(frame[2]), int(frame[4])))
    if len(found) != 1:
        raise ValueError('need one visible collapsed volume window on display 0')
    return found[0]


def capture(serial):
    if serial not in ('PHONE_B_SERIAL', 'PHONE_D_SERIAL'):
        raise ValueError('leased One UI lab only')
    def read(*args):
        return subprocess.check_output(['adb', '-s', serial, 'shell', *args],
                                       stderr=subprocess.DEVNULL, timeout=8, text=True)
    def metrics():
        size = re.findall(r'(?:Physical|Override) size: (\d+)x(\d+)', read('wm', 'size'))
        density = re.findall(r'(?:Physical|Override) density: (\d+)', read('wm', 'density'))
        if not size or not density or int(size[-1][0]) >= int(size[-1][1]):
            raise ValueError('need portrait size and density')
        return (*size[-1], density[-1])
    before = metrics()
    window = panel(read('dumpsys', 'window', 'windows'))
    if before != metrics():
        raise ValueError('metrics changed during capture')
    print('width height dpi owner y frameTop frameBottom')
    print(*before, *window)


def plugin(root):
    # Reject changed plugin control flow before modelling a saved pixel value.
    def code(path):
        return [s.strip() for s in (root/path).read_text().splitlines()
                if s.strip() and not s.strip().startswith('.line')]
    store = code('e5/h0.smali')
    start = store.index('.method public c(I)V')
    write = store[start:store.index('.end method', start)]
    assert 'const-string v0, "VolumeStarYLocation"' in write
    assert any('invoke-interface {p0, v0, p1}' in s and '->putInt(' in s for s in write)
    show = code('n5/h.smali')
    start = show.index('sget-object v10, Ls3/f0;->VOLUME_PANEL_Y:Ls3/f0;')
    end = show.index('iput v10, v1, Landroid/view/WindowManager$LayoutParams;->y:I', start)
    path = show[start:end]
    assert 'if-ne v3, v6, :cond_53' in path and 'if-eq v10, v8, :cond_55' in path
    assert 'goto :goto_32' in path and path[-1] == ':goto_32'
    # Portrait skips the landscape ratio, normal display skips the override.
    assert path[path.index(':cond_53'):path.index(':cond_53')+3] == [
        ':cond_53', 'iget-boolean v3, v8, Ln5/h;->k:Z', 'if-eqz v3, :cond_54']
    assert path[path.index(':cond_54'):path.index(':cond_55')] == [
        ':cond_54', 'const/4 v8, -0x1', 'if-eq v10, v8, :cond_55', 'goto :goto_32']
    print('VolumeStar custom portrait Y, excluding special display and -1 default')


def matrix(saved):
    # Compare window offsets, excluding elevation padding and system insets.
    sizes = [(h,d) for h in (1200,1600,2400) for d in (225,300,450)]
    # A 500 px custom anchor plus 18 dp shadow gives the visible top of the pill.
    # This is a synthetic illustration, not a recovered tester preference.
    for h, dpi in ((1200, 225), (1600, 300), (2400, 450)):
        y = 500 if saved else round(500 * h / 2400)
        print(h, dpi, 'example top fraction', round((y + round(18*dpi/160))/h, 3))
    failures = 0
    for old, od in sizes:
        for new, nd in sizes:
            old_y = round(old * .21)
            expected = round(old_y * new / old)
            observed = old_y if saved else round(new * .21)
            failures += abs(observed - expected) > 1
    print(f'{failures}/{len(sizes)**2} position mismatches including same-size controls')
    return failures


if __name__ == '__main__':
    args = argparse.ArgumentParser()
    group = args.add_mutually_exclusive_group()
    group.add_argument('--capture')
    group.add_argument('--plugin-smali', type=Path)
    group.add_argument('--proportional-control', action='store_true')
    opt = args.parse_args()
    if not __debug__:
        raise SystemExit('assertions required')
    if opt.capture is None and opt.plugin_smali is None and not opt.proportional_control:
        # Legacy px anchors drift on all six height changes at every density pair.
        assert matrix(True) == 6 * 9
        assert matrix(False) == 0
        print('NOT TESTED: no ROM code ran, only this file\'s own arithmetic; the volume position needs '
              '--plugin-smali DIR (decoded plugin) or resolution_scaling/test/run.sh')
    elif opt.capture is not None:
        try:
            capture(opt.capture)
        except (ValueError, OSError, subprocess.SubprocessError):
            raise SystemExit('INCOMPLETE: require one stable visible panel on a leased portrait lab')
    else:
        if opt.plugin_smali:
            plugin(opt.plugin_smali)
        raise SystemExit(int(bool(matrix(bool(opt.plugin_smali)))))
