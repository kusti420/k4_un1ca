"""Replay the final cache cleanup in a disposable recovery tree."""
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

src = Path(__file__).resolve().parents[5]
updater = src / 'prebuilts/bootable/deprecated-ota/updater'
block = (src / 'target/a52sxq/installer/install-end.edify').read_text()
art = 'misc/apexdata/com.android.art/dalvik-cache/arm64'
overlay = 'resource-cache'
# Replay the generated script, including the shared preflight mount predicate.
with tempfile.TemporaryDirectory() as work:
    root = Path(work)
    entry = root / 'META-INF/com/google/android/updater-script'
    entry.parent.mkdir(parents=True)
    lines = ['# --- Start patching dynamic partitions ---']
    for part in ('boot', 'vendor_boot', 'dtbo'):
        (root / (part + '.img')).write_bytes(part.encode())
        lines.append(f'package_extract_file("{part}.img", "/dev/block/bootdevice/by-name/{part}");')
    entry.write_text('\n'.join(lines) + '\n# cleanup\n' + block + '\nset_progress(1.000000);\n')
    subprocess.run(['bash', '-ec', """
TMP_DIR=$1
SRC_DIR=$1
TARGET_CODENAME=a52sxq
LOG() { :; }
BUILD_INFO=super_partition_size=10643046400
WORK_DIR=$1/work
mkdir -p "$WORK_DIR/system/system"
echo ro.build.version.rom_variant=degoogled > "$WORK_DIR/system/system/build.prop"
source <(sed -n '/^# De-Googled variant/,/^unset DATA_CHECK_EDIFY/p' "$2")
""", 'test', work, src / 'target/a52sxq/installer/customize.sh'], check=True)
    block = entry.read_text().split('# cleanup\n')[1]
    assert 'package_extract' not in block
    assert block.count('if is_mounted("/data") && run_program(') == 2
    # Observe the optional cleanup branch without executing package removals.
    block = '\n'.join('  ui_print("PACKAGE_CLEANUP");' if '"apply"' in line else line
                      for line in block.splitlines())
    assert 'rm -rf' not in block and 'PACKAGE_CLEANUP' in block
unsafe = {
    'temporary': 'tmpfs /data tmpfs rw 0 0',
    'read-only': 'dev /data ext4 ro 0 0',
    'stacked': 'dev /data f2fs rw 0 0\ndev2 /data ext4 rw 0 0',
    'lost-record': '',
}
failures = []
for case in ('normal', 'absent', 'lost-mount', 'art-failure', 'overlay-failure', 'both-failed', *unsafe):
    with tempfile.TemporaryDirectory() as work:
        root = Path(work)
        (root / 'mounts').write_text(unsafe.get(case, 'dev /data f2fs rw 0 0') + '\n')
        script = block.replace('is_mounted("/data")', '""' if case == 'lost-mount' else '"yes"')
        script = script.replace('/data/', str(root) + '/').replace('/system/bin/sh', sys.argv[1] if len(sys.argv) > 1 else '/bin/sh')
        script = script.replace('/proc/mounts', 'mounts')
        assert '/data/' not in script
        for path, label in ((art, 'art'), (overlay, 'overlay')):
            cache = root / path
            if case != 'absent':
                cache.mkdir(parents=True)
                (cache / 'old').write_text('stale')
            if case in (label + '-failure', 'both-failed'):
                call = f'delete_recursive("{cache}");'
                assert call in script
                script = script.replace(call, 'ui_print("Simulated cleanup failure");')
        script += '\nui_print("CONTINUE_KERNEL_HANDOFF");\n'
        with zipfile.ZipFile(root / 'test.zip', 'w') as archive:
            archive.writestr('META-INF/com/google/android/updater-script', script)
        run = subprocess.run(['qemu-aarch64', updater, '3', '1', 'test.zip'], cwd=root,
                             stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=10)
        assert run.returncode == 0 and b'CONTINUE_KERNEL_HANDOFF' in run.stdout, run.stdout
        for path, label in ((art, 'art'), (overlay, 'overlay')):
            remains = case in unsafe or case in (label + '-failure', 'both-failed', 'lost-mount')
            assert (root / path / 'old').exists() == remains, run.stdout
        for label in ('ART', 'overlay'):
            expected = case in (label.lower() + '-failure', 'both-failed')
            assert (f'WARNING: {label} cache'.encode() in run.stdout) == expected, run.stdout
        warned = b'ui_print WARNING:' in run.stdout
        assert (b'PACKAGE_CLEANUP' in run.stdout) == (case not in unsafe and case != 'lost-mount'), run.stdout
        print(case, 'warning', warned)
        if warned != (case not in ('normal', 'absent')):
            failures.append(case)
assert not failures, failures
