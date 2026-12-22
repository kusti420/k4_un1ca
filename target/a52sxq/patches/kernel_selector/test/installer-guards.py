"""Exercise the actual Python installer transforms with optimization on and off."""
from pathlib import Path
import re
import subprocess
import sys
import tempfile

installer = Path(__file__).resolve().parents[3] / 'installer/customize.sh'
keep, cleanup, data = re.findall(r"<< 'PY' \|\| return 1\n(.*?)\nPY\n", installer.read_text(), re.S)
start = '# --- Start patching dynamic partitions ---'
early = '# --- Before incremental source verification ---'
late = '# --- Before incremental cache check ---'
end = 'set_progress(1.000000);'
parts = ('boot', 'vendor_boot', 'dtbo')
writes = [f'package_extract_file("{p}.img", "/dev/block/bootdevice/by-name/{p}");' for p in parts]
keep_args = ['KEEP', 'IDENTIFY', '1', *parts]
data_args = ['run_program("test") == "0" || (', '10643046400']
recover = 'ifelse (block_image_recover("system", "0"), "ok", "fail");'
update = 'assert(update_dynamic_partitions(package_extract_file("dynamic_partitions_op_list")));'
cases = [
    ('early-image', keep, keep_args, [writes[0], start, *writes[1:], end], None),
    ('early-finalize', keep, keep_args, [start, end, *writes], None),
    ('commented-finalize', keep, keep_args, [start, *writes, '# '+end], None),
    ('commented-cleanup', cleanup, ['CLEAN'], ['# '+end], None),
    ('late-guard', data, data_args, [writes[0], start, *writes[1:]], None),
    ('late-super', data, data_args, [update, start, *writes], None),
    ('late-recover', data, data_args, [recover, early, late, start, *writes], None),
    ('inline-guard', data, data_args, ['# missing '+start, *writes], None),
    ('delta-recovery', data, data_args, [early, recover, late, start, update, *writes], 'capacity'),
    ('full', keep, keep_args, [start, *writes, end], 'KEEP'),
    ('delta', keep, keep_args, [early, late, start, *writes, end], 'IDENTIFY'),
    ('missing-end', keep, keep_args, [start, *writes], None),
    ('duplicate-write', keep, keep_args, [start, *writes, writes[0], end], None),
    ('duplicate-start', keep, keep_args, [start, start, *writes, end], None),
    ('repeated-keep', keep, keep_args, [start, 'k4-keep-kernel.sh', *writes, end], None),
    ('unpaired', keep, keep_args, [late, start, *writes, end], None),
    ('reversed', keep, keep_args, [late, early, start, *writes, end], None),
    ('cleanup', cleanup, ['CLEAN'], [end], 'CLEAN'),
    ('missing-cleanup', cleanup, ['CLEAN'], [], None),
    ('preflight', data, data_args, [start, *writes], 'capacity'),
    ('missing-preflight', data, data_args, writes, None),
    ('duplicate-preflight', data, data_args, [early, early, start, *writes], None),
    ('bad-guard', data, ['run_program("test")', '10643046400'], [start, *writes], None),
]
failed = []
with tempfile.TemporaryDirectory() as work:
    root = Path(work)
    path = root/'META-INF/com/google/android/updater-script'
    path.parent.mkdir(parents=True)
    for part in parts:
        (root/(part+'.img')).write_bytes(part.encode())
    for optimization in ([], ['-O']):
        for name, program, args, lines, token in cases:
            original = '\n'.join(lines)
            path.write_text(original)
            run = subprocess.run([sys.executable, *optimization, '-', path, *args],
                                 input=program, capture_output=True, text=True, timeout=10)
            result = path.read_text()
            ok = (run.returncode == 0 and token in result) if token else (
                run.returncode != 0 and result == original)
            print(optimization, name, 'PASS' if ok else 'FAIL')
            if not ok:
                failed.append((name, run.stderr[-200:]))
if failed:
    raise SystemExit(str(failed))
