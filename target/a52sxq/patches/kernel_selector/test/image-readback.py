"""Exercise generated image readbacks in the packaged ARM updater, without partition writes."""
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

src = Path(__file__).resolve().parents[5]
installer = src/'target/a52sxq/installer/customize.sh'
updater = src/'prebuilts/bootable/deprecated-ota/updater'
parts = ('boot', 'vendor_boot', 'dtbo')
super_size = 10643046400
with tempfile.TemporaryDirectory() as td:
    d = Path(td)
    entry = 'META-INF/com/google/android/updater-script'
    script = d/entry
    script.parent.mkdir(parents=True)
    lines = ['# --- Start patching dynamic partitions ---', 'ui_print("SUPER_STARTED");']
    for part in parts:
        (d/(part+'.img')).write_bytes(part.encode() * 1000)
        lines.append(f'package_extract_file("{part}.img", "/dev/block/bootdevice/by-name/{part}");')
    script.write_text('\n'.join(lines)+'\n')
    subprocess.run(['bash','-ec', """TMP_DIR=$1
BUILD_INFO=super_partition_size=$3
source <(sed -n '/^DATA_CHECK_EDIFY=/,/^unset DATA_CHECK_EDIFY/p' "$2")
""", 'check', td, installer, str(super_size)], check=True)
    shell = sys.argv[1] if len(sys.argv) > 1 else '/bin/bash'
    preflight = script.read_text().split('# --- Start patching dynamic partitions ---')[0]
    guard, = [line for line in preflight.splitlines() if 'Recovery cannot verify' in line]
    assert '/dev/' not in guard
    for cmd, expected in ((shell, True), ('/bin/false', False)):
        with zipfile.ZipFile(d/'test.zip', 'w') as archive:
            archive.writestr(entry, guard.replace('/system/bin/sh', cmd) + '\nui_print("READY");')
        run = subprocess.run(['qemu-aarch64', updater, '3', '1', 'test.zip'], cwd=d,
                             stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=15)
        assert (run.returncode == 0) == expected and (b'READY' in run.stdout) == expected, run.stdout
        print('shell', cmd, 'PASS')
    checks = [line for line in script.read_text().splitlines() if '"readback"' in line]
    assert len(checks) == len(parts)
    for tool in ('head', 'sha256sum'):
        path = d/tool
        path.write_text(f'#!/bin/sh\n"$TOOLS/{tool}" "$@" || exit 1\n[ "$FAULT" != {tool} ]\n')
        path.chmod(0o755)
    failures = []
    for part, check in zip(parts, checks):
        replay = check.replace('/system/bin/sh', shell).replace('/dev/block/bootdevice/by-name/', '')
        assert 'package_extract' not in replay and '/dev/' not in replay and f'"{part}"' in replay
        with zipfile.ZipFile(d/'test.zip', 'w') as archive:
            archive.writestr(entry, replay + '\nui_print("VERIFIED");')
        data = (d/(part+'.img')).read_bytes()
        for case in ('exact', 'padded', 'short', 'corrupt', 'head', 'sha256sum'):
            (d/part).write_bytes({'padded': data+b'old', 'short': data[:-1],
                                  'corrupt': b'!'+data[1:]}.get(case, data))
            env = dict(os.environ, PATH=td+':'+os.environ['PATH'], FAULT=case,
                       TOOLS=os.environ.get('READBACK_TOOLS', '/usr/bin'))
            run = subprocess.run(['qemu-aarch64', updater, '3', '1', 'test.zip'], cwd=d, env=env,
                                 stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=15)
            allow = case in ('exact', 'padded')
            ok = (run.returncode == 0) == allow and (b'VERIFIED' in run.stdout) == allow
            if not allow:
                ok = ok and f'Failed to verify {part}'.encode() in run.stdout
            print(part, case, 'PASS' if ok else 'FAIL')
            if not ok:
                failures.append((part, case, run.stdout[-240:]))
    if failures:
        raise SystemExit(str(failures[0]))
