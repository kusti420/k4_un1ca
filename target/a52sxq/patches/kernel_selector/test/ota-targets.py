"""Replay pre-write partition checks with disposable files and duplicate destinations."""
import itertools
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

src = Path(__file__).resolve().parents[5]
installer = src / 'target/a52sxq/installer/customize.sh'
updater = src / 'prebuilts/bootable/deprecated-ota/updater'
entry = 'META-INF/com/google/android/updater-script'
failed = []
with tempfile.TemporaryDirectory() as work:
    root = Path(work)
    script = root / entry
    script.parent.mkdir(parents=True)
    for incremental in (False, True):
        lines = ['# --- Before incremental source verification ---'] if incremental else []
        lines.append('# --- Start patching dynamic partitions ---')
        for part in ('boot', 'vendor_boot', 'dtbo'):
            (root / (part + '.img')).write_bytes(part.encode())
            lines.append(f'package_extract_file("{part}.img", "/dev/block/bootdevice/by-name/{part}");')
        script.write_text('\n'.join(lines))
        subprocess.run(['bash', '-ec', '''TMP_DIR=$1
BUILD_INFO=super_partition_size=10643046400
source <(sed -n '/^DATA_CHECK_EDIFY=/,/^unset DATA_CHECK_EDIFY/p' "$2")
''', 'test', work, installer], check=True)
        generated = script.read_text()
        checks = [line for line in generated.split(lines[0])[0].splitlines()
                  if '"capacity"' in line or '"identity"' in line]
        assert len(checks) >= 4
        replay = '\n'.join(checks).replace('/system/bin/sh', sys.argv[1] if len(sys.argv)>1 else '/bin/sh')
        replay = replay.replace('/dev/block/bootdevice/by-name/', '').replace('/dev/block/by-name/', '')
        replay = replay.replace('test -b ', 'test -c ')
        assert '/dev/' not in replay and 'package_extract' not in replay
        with zipfile.ZipFile(root/'test.zip', 'w') as archive:
            archive.writestr(entry, replay+'\nui_print("READY");')
        blockdev = root/'blockdev'
        blockdev.write_text('#!/bin/sh\necho 10643046400\n')
        blockdev.chmod(0o755)
        targets = ('super', 'boot', 'vendor_boot', 'dtbo')
        for pair in [None, *itertools.combinations(targets, 2)]:
            for name, node in zip(targets, ('null', 'full', 'zero', 'random')):
                path = root/name
                path.unlink(missing_ok=True)
                path.symlink_to(Path('/dev') / node)
            if pair:
                first, second = pair
                (root/second).unlink()
                (root/second).symlink_to(root/first)
            run = subprocess.run(['qemu-aarch64', updater, '3', '1', 'test.zip'], cwd=root,
                                 env=dict(os.environ, PATH=work+':'+os.environ['PATH']),
                                 stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=15)
            allow = pair is None
            ok = (run.returncode == 0) == allow and (b'READY' in run.stdout) == allow
            if not allow:
                ok = ok and b'distinct partition' in run.stdout
            print('delta' if incremental else 'full', pair, 'PASS' if ok else 'FAIL')
            if not ok:
                failed.append((pair, run.stdout[-240:]))
assert not failed, failed[:1]
