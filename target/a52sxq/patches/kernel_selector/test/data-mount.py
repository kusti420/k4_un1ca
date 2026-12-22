"""Replay recovery's data checks without accessing a device or changing mounts."""
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

src = Path(__file__).resolve().parents[5]
installer = src / 'target/a52sxq/installer/customize.sh'
updater = src / 'prebuilts/bootable/deprecated-ota/updater'
entry = 'META-INF/com/google/android/updater-script'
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
        guard = generated.split('run_program("/system/bin/sh", "-c", "test -b')[0]
        assert 'E3011' in guard and 'save the recovery log' in guard
        assert 'E3010' in guard and '# ---' not in guard and 'package_extract' not in guard
        for name, mounted, mounts, expected in (
            ('missing', False, '', 'E3010'),
            ('writable', True, 'dev /data f2fs rw,nosuid 0 0', 'PROCEED'),
            ('read-only', True, 'dev /data ext4 ro,relatime 0 0', 'E3011'),
            ('missing-record', True, '', 'E3011'),
            ('ambiguous', True, 'dev /data ext4 rw 0 0\ndev /data ext4 ro 0 0', 'E3011'),
            ('unknown', True, 'dev /data ext4 nosuid 0 0', 'E3011'),
            ('nested', True, 'dev /data/media ext4 rw 0 0', 'E3011'),
            ('other', True, 'dev /other ext4 rw 0 0\ndev /data f2fs ro 0 0', 'E3011'),
            ('temporary', True, 'tmpfs /data tmpfs rw,nosuid 0 0', 'E3011'),
            ('proc', True, 'proc /data proc rw,nosuid 0 0', 'E3011'),
            ('sysfs', True, 'sysfs /data sysfs rw,nosuid 0 0', 'E3011'),
            ('devtmpfs', True, 'devtmpfs /data devtmpfs rw,nosuid 0 0', 'E3011'),
            ('ramdisk', True, 'none /data ramfs rw 0 0', 'E3011'),
            ('overmounted', True, 'dev /data f2fs rw 0 0\ntmpfs /data tmpfs rw 0 0', 'E3011'),
            ('stacked', True, 'dev /data f2fs rw 0 0\ndev2 /data ext4 rw 0 0', 'E3011'),
            ('mapped', True, '/dev/block/dm-3 /data f2fs rw 0 0\ntmpfs /data/local tmpfs rw 0 0', 'PROCEED'),
            ('flags', True, 'dev /data ext4 nosuid,rw,nodev 0 0', 'PROCEED'),
        ):
            (root / 'mounts').write_text(mounts + '\n')
            replay = guard.replace('is_mounted("/data")', '"yes"' if mounted else '""')
            replay = replay.replace('/system/bin/sh', sys.argv[1] if len(sys.argv) > 1 else '/bin/sh').replace('/proc/mounts', 'mounts')
            with zipfile.ZipFile(root / 'test.zip', 'w') as archive:
                archive.writestr(entry, replay + 'ui_print("PROCEED");')
            run = subprocess.run(['qemu-aarch64', updater, '3', '1', 'test.zip'], cwd=root,
                                 stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=8)
            assert expected.encode() in run.stdout and (run.returncode == 0) == (expected == 'PROCEED'), (name, run.stdout)
            print('delta' if incremental else 'full', name, expected, 'PASS')
