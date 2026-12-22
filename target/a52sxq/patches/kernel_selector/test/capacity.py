"""Replay generated pre-write checks with fixture files and simulated blockdev output."""
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

src = Path(__file__).resolve().parents[5]
installer = src/'target/a52sxq/installer/customize.sh'
updater = src/'prebuilts/bootable/deprecated-ota/updater'
stock = Path(sys.argv[1]).resolve()
parts = ('boot', 'vendor_boot', 'dtbo')
super_size = 10643046400
with tempfile.TemporaryDirectory() as td:
    d = Path(td)
    entry = 'META-INF/com/google/android/updater-script'
    script = d/entry
    script.parent.mkdir(parents=True)
    lines = ['# --- Start patching dynamic partitions ---', 'ui_print("SUPER_STARTED");']
    for part in parts:
        (d/(part+'.img')).symlink_to(stock/(part+'.img'))
        lines.append(f'package_extract_file("{part}.img", "/dev/block/bootdevice/by-name/{part}");')
    script.write_text('\n'.join(lines)+'\n')
    subprocess.run(['bash','-ec', """TMP_DIR=$1
BUILD_INFO=super_partition_size=$3
source <(sed -n '/^DATA_CHECK_EDIFY=/,/^unset DATA_CHECK_EDIFY/p' "$2")
""", 'check', td, installer, str(super_size)], check=True)
    checks = [line for line in script.read_text().splitlines() if '"capacity"' in line or 'SUPER_STARTED' in line]
    replay = '\n'.join(checks).replace('/system/bin/sh',sys.argv[2] if len(sys.argv) > 2 else '/bin/sh').replace('/dev/block/bootdevice/by-name/','').replace('/dev/block/by-name/','').replace('test -b ', 'test -f ')
    assert '/dev/' not in replay and 'package_extract' not in replay
    with zipfile.ZipFile(d/'test.zip','w') as z:
        z.writestr(entry,replay)
    (d/'blockdev').write_text('#!/bin/sh\n[ "$1" = --getsize64 ] || exit 1\ncat "$2"\n[ "$2" != "$DENY" ]\n')
    (d/'blockdev').chmod(0o755)
    failed = []
    for case in ('exact','larger','short','missing','invalid','empty','error','wrap','large','overflow','maximum','expression'):
        for part in (*parts, 'super'):
            (d/'super').write_text(str(super_size))
            for p in parts:
                n = (d/(p+'.img')).stat().st_size
                (d/p).write_text(str(n))
            n = int((d/part).read_text())
            if case == 'missing':
                (d/part).unlink()
            else:
                (d/part).write_text(dict(exact=str(n),larger=str(n+4096),short=str(n-1),
                                         wrap=str(n-2**32 if n>2**32 else n+2**32-1),
                                         large=str(n+2**31), overflow=str(2**63), maximum=str(2**63-1),
                                         expression=str(n)+'+1', invalid='unknown',empty='',error=str(n))[case])
            r = subprocess.run(['qemu-aarch64',updater,'3','1','test.zip'],cwd=d,
                env=dict(os.environ,DENY=part if case == 'error' else '',PATH=td+':/usr/bin:/bin'),stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=8)
            allow = case in ('exact','larger','large','maximum') or (case == 'wrap' and part != 'super')
            ok = (r.returncode==0)==allow and (b'SUPER_STARTED' in r.stdout)==allow
            if not allow:
                ok = ok and ('capacity of '+part).encode() in r.stdout
            print(part,case,'PASS' if ok else 'FAIL')
            if not ok:
                failed.append((part,case,r.stdout[-180:]))
    if failed:
        raise SystemExit(str(failed[:1]))
