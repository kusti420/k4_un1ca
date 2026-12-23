"""Replay the generated keep step with the packaged updater and temporary files only."""
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

k = Path(__file__).resolve().parents[1]
conf, updater = (Path(arg).resolve() for arg in sys.argv[1:])
raw = subprocess.check_output(['bash', '-c',
    'source "$1/lib.sh"; KSEL_KEEP_EDIFY "$2" test /dev/block/boot /dev/block/vendor_boot /dev/block/dtbo',
    'test', k, conf], text=True)
lines = []
for line in raw.splitlines():
    if 'package_extract_file' in line and '.img"' in line:
        line = 'ui_print("FALLBACK");'
    lines.append(line.replace('/system/bin/sh', '/bin/sh').replace('/tmp/k4-keep-', '').replace('/tmp/k4-', ''))
script = '\n'.join(lines)
assert '/dev/' not in script and '/tmp/' not in script
entries = {
    'kernel.sh': 'echo "$1" >> calls\nexit 0\n',
    'kernels.conf': conf.read_text(),
    'kernel.prop': 'keep=\nstate=none\nresult=\n',
}
failed = []
for mode, target in [('ok', '')] + [(mode, name) for name in entries for mode in ('missing','blocked')]:
    with tempfile.TemporaryDirectory() as td:
        d = Path(td)
        (d/'calls').touch()
        with zipfile.ZipFile(d/'test.zip', 'w') as z:
            z.writestr('META-INF/com/google/android/updater-script', script)
            for name, body in entries.items():
                dest = d/name
                if mode == 'blocked' and name == target:
                    dest.mkdir()
                else:
                    dest.write_text('echo stale >> calls\n')
                if mode != 'missing' or name != target:
                    z.writestr('kernels/'+('' if name == 'kernels.conf' else 'keep-')+name, body)
        result = subprocess.run(['qemu-aarch64', updater, '3', '1', 'test.zip'], cwd=d,
            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=10)
        calls = (d/'calls').read_text().splitlines()
        ok = (result.returncode == 0 and calls == (['probe'] if mode == 'ok' else [])
              and (b'ui_print WARNING: kernel selection failed.' in result.stdout) == (mode != 'ok')
              and b'FALLBACK' not in result.stdout)
        print(mode, target, calls, 'PASS' if ok else 'FAIL')
        if not ok:
            failed.append((mode, target))
if failed:
    raise SystemExit(1)

# Exercise the successful extraction path, including stale success after a failed installer.
# Every kernel the ROM zip can install over its own images. The default (6.12-susfs since 9.3.230) has no install
# block: the ROM zip's images are that kernel, so keep=<default> must not run install (checked below).
sections, cur = {}, None
for line in conf.read_text().splitlines():
    if line.startswith('[') and line.endswith(']'):
        cur = sections.setdefault(line[1:-1], {})
    elif cur is not None and '=' in line and not line.startswith('#'):
        k, v = line.split('=', 1); cur.setdefault(k, v)
default = [i for i, e in sections.items() if e.get('default') == '1']
variants = [i for i, e in sections.items() if e.get('enabled') == '1' and e.get('default') != '1'
            and i != '5.4-rootfree' and e.get('package') and i in ('6.12', '6.12-susfs', '5.4')]
assert variants, sections.keys()
for dflt in default:
    with tempfile.TemporaryDirectory() as td:
        d = Path(td)
        with zipfile.ZipFile(d/'test.zip', 'w') as z:
            z.writestr('META-INF/com/google/android/updater-script', script)
            z.writestr('kernels/keep-kernel.sh', 'echo "$1" >> calls\nexit 0\n')
            z.writestr('kernels/kernels.conf', conf.read_text())
            z.writestr('kernels/keep-kernel.prop', f'keep={dflt}\nresult=kept\n')
        result = subprocess.run(['qemu-aarch64', updater, '3', '1', 'test.zip'], cwd=d,
            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=10)
        assert result.returncode == 0 and (d/'calls').read_text().splitlines() == ['probe'], result.stdout[-600:]
        print('default', dflt, 'no install PASS')
for variant in variants:
    # restore: exit of restore-installed (the kernel installed before the update put back, else the default)
    for probe, install, answer, expected, restore in (
        (1, 0, 'kept', 'warning', 1), (0, 1, 'kept', 'fallback', 1),
        (0, 0, 'failed', 'fallback', 1), (0, 0, 'kept', 'kept', 1),
        (0, 1, 'kept', 'restored', 0), (0, 0, 'failed', 'restored', 0),
    ):
        with tempfile.TemporaryDirectory() as td:
            d = Path(td)
            mock = (f'echo "$1" >> calls\nif [ "$1" = probe ]; then exit {probe}; fi\n'
                    f'if [ "$1" = restore-installed ]; then exit {restore}; fi\n'
                    f'exit {install}\n')
            with zipfile.ZipFile(d/'test.zip', 'w') as z:
                z.writestr('META-INF/com/google/android/updater-script', script)
                z.writestr('kernels/keep-kernel.sh', mock)
                z.writestr('kernels/kernels.conf', conf.read_text())
                z.writestr('kernels/keep-kernel.prop', f'keep={variant}\nresult={answer}\n')
            result = subprocess.run(['qemu-aarch64', updater, '3', '1', 'test.zip'], cwd=d,
                stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=10)
            out = result.stdout
            assert result.returncode == 0, out[-600:]
            assert (d/'calls').read_text().splitlines() == (['probe'] if probe else ['probe','install'] +
                (['restore-installed'] if expected in ('fallback', 'restored') else []))
            if expected == 'kept':
                # The packaged updater itself always reports the empty script result.
                assert [line for line in out.splitlines() if line.startswith(b'ui_print ')] == [
                    b'ui_print script succeeded: result was []'], out
            assert out.count(f'ui_print WARNING: {variant} not installed.'.encode()) == int(
                expected in ('fallback', 'restored'))
            assert (b'ui_print WARNING: kernel selection failed.' in out) == (expected == 'warning')
            assert out.count(b'ui_print FALLBACK') == (3 if expected == 'fallback' else 0)
            print(variant, probe, install, answer, expected, restore, 'PASS')
