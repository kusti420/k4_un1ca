"""Replay the selector build against a staged work_dir without writing to it."""
from pathlib import Path
import hashlib
import os
import re
import subprocess
import sys
import tempfile

module = Path(__file__).resolve().parents[1]
stage = Path(sys.argv[1]).resolve()
source = (module / 'customize.sh').read_text().split('# init mounts the sets')[0]
wrapper = r'''
set -eu
ABORT() { echo "$*" >&2; exit 42; }
LOG() { :; }
LOGE() { echo "$*" >&2; }
# A fault that never reached its file proves nothing: record each one.
planted() { echo "$FAULT" >> "$PLANTED"; }
EVAL() {
    if [[ $FAULT == stale-selector && $1 == *"cp -f "* && $1 == *system/system/bin/gpudrv* ]]; then
        planted
        return 0
    fi
    eval "$1"
    if [[ $FAULT == corrupt && $1 == *"cp -a "* && $1 == *v849/egl/libGLESv2_adreno.so* ]]; then
        printf x >> "$WORK_DIR/vendor/gpudrv/v849/egl/libGLESv2_adreno.so"
        planted
    fi
}
find() {
    if [[ $FAULT == scan && $PWD == */v849/vendor && $1 == . ]]; then planted; return 7; fi
    if [[ $FAULT == dirs && $PWD == */gpudrv/v849 && $1 == . ]]; then planted; return 7; fi
    command find "$@"
}
'''
utils = (module.parents[3]/'scripts/utils/common_utils.sh').read_text()
for name in ('_CHECK_NON_EMPTY_PARAM', 'IS_VALID_PARTITION_NAME', '_HANDLE_SPECIAL_CHARS', 'SET_METADATA'):
    start = utils.index('\n'+name+'()\n')
    wrapper += utils[start:utils.index('\n}', start)+2]+'\n'
# The real SET_METADATA runs first, then its finished result is damaged on disk.
# This does not depend on how SET_METADATA writes the two files.
wrapper += r'''
eval "REAL_$(declare -f SET_METADATA)"
SET_METADATA() {
    REAL_SET_METADATA "$@" || return 1
    local file key
    case "$FAULT:$1:$2" in
        truncated-rc:system:system/etc/init/gpudrv.rc)
            sed -i '$d' "$RC"
            planted
            return ;;
        drop-mode:vendor:gpudrv/v849/lib64/libkcl.so)
            file=$WORK_DIR/configs/fs_config-vendor
            key='vendor/gpudrv/v849/lib64/libkcl.so ' ;;
        drop-label:system:system/bin/gpudrv)
            file=$WORK_DIR/configs/file_context-system
            key='/system/bin/gpudrv ' ;;
        double-label:vendor:gpudrv/v849/lib64/libkcl.so)
            file=$WORK_DIR/configs/file_context-vendor
            key='/vendor/gpudrv/v849/lib64/libkcl\.so ' ;;
        *) return 0 ;;
    esac
    [[ $(grep -cF -- "$key" "$file") == 1 ]] || { echo "no single row '$key' to damage" >&2; exit 3; }
    if [[ $FAULT == double-label ]]; then
        grep -F -- "$key" "$file" > "$PLANTED.row"
        cat "$PLANTED.row" >> "$file"
    else
        grep -vF -- "$key" "$file" > "$PLANTED.rows"
        cat "$PLANTED.rows" > "$file"
    fi
    planted
}
'''


def metadata(path):
    return sorted(line for line in path.read_text().splitlines() if '/gpudrv' in line.split(' ')[0])


targets = {'vulkan': Path('vendor/lib64/hw/vulkan.adreno.so'),
           'sqe': Path('vendor/firmware/a660_sqe.fw')}
# Each fault must be stopped by its own check, not by whichever check fails first.
faults = {
    'vulkan': 'missing regular bind target /vendor/lib64/hw/vulkan.adreno.so',
    'sqe': 'missing regular bind target /vendor/firmware/a660_sqe.fw',
    'sqe-dir': 'missing regular bind target /vendor/firmware/a660_sqe.fw',
    'stale-selector': 'staged selector differs from source',
    'truncated-rc': 'staged init rules differ from generated rules',
    'drop-mode': 'incomplete or conflicting metadata for vendor/gpudrv/v849/lib64/libkcl.so',
    'drop-label': 'incomplete or conflicting metadata for system/bin/gpudrv',
    'double-label': 'incomplete or conflicting metadata for vendor/gpudrv/v849/lib64/libkcl.so',
    'missing': 'expected one stock label for /vendor/lib64/libkcl.so',
    'duplicate': 'expected one stock label for /vendor/lib64/libkcl.so',
    'scan': 'cannot enumerate v849',
    'corrupt': 'v849 copy mismatch for lib64/egl/libGLESv2_adreno.so',
    'dirs': 'cannot enumerate staged directories for v849',
    'healthy': None,
}
# The other faults are in the input tree built below.
runtime = {'stale-selector', 'truncated-rc', 'drop-mode', 'drop-label', 'double-label', 'scan', 'corrupt', 'dirs'}
for fault, message in faults.items():
    with tempfile.TemporaryDirectory() as tmp, tempfile.TemporaryDirectory() as notes:
        planted = Path(notes)/'planted'
        root = Path(tmp)
        for directory in ('vendor/gpudrv', 'system/system/etc/init/hw', 'system/system/bin'):
            (root / directory).mkdir(parents=True)
        for entry in ('vendor/lib64', 'vendor/etc', 'vendor/firmware'):
            # Shadow only the parent directories of the missing input.
            # Never mutate a file through a link into shared staging.
            target = targets.get(fault.removesuffix('-dir'))
            if target and Path(entry) in target.parents:
                directory = Path(entry)
                while directory != target:
                    (root/directory).mkdir()
                    for child in (stage/directory).iterdir():
                        relative = child.relative_to(stage)
                        if relative != target and relative not in target.parents:
                            (root/relative).symlink_to(child)
                    directory = directory / target.relative_to(directory).parts[0]
                if fault.endswith('-dir'):
                    (root/target).mkdir()
            else:
                (root / entry).symlink_to(stage / entry)
        (root/'configs').mkdir()
        for partition in ('system', 'vendor'):
            for kind in ('fs_config', 'file_context'):
                config = Path('configs') / f'{kind}-{partition}'
                rows = (stage/config).read_text().splitlines()
                rows = [line for line in rows if '/gpudrv' not in line.split(' ')[0]]
                if config.name == 'file_context-vendor':
                    key = r'/vendor/lib64/libkcl\.so '
                    if fault == 'missing':
                        rows = [line for line in rows if not line.startswith(key)]
                    if fault == 'duplicate':
                        rows.append(key+'u:object_r:same_process_hal_file:s0')
                (root/config).write_text('\n'.join(rows)+'\n')
        init = Path('system/system/etc/init/hw/init.rc')
        (root / init).write_bytes((stage / init).read_bytes())
        if fault == 'stale-selector':
            (root/'system/system/bin/gpudrv').write_text('# stale selector\n')
        result = subprocess.run(['bash'], input=wrapper+source, text=True, stderr=subprocess.PIPE,
                                env=dict(os.environ, WORK_DIR=tmp, MODPATH=str(module), FAULT=fault,
                                         PLANTED=str(planted)))
        print(fault, result.returncode, result.stderr.strip(), flush=True)
        assert planted.exists() == (fault in runtime), f'{fault}: fault not planted as intended'
        if message:
            assert result.returncode == 42, fault
            # Only the set that reaches the fault first is left open.
            last = result.stderr.strip().splitlines()[-1]
            assert re.fullmatch(r'adreno_driver: (v\d+(_\d+)* )?'+re.escape(message), last), fault
            continue
        result.check_returncode()
        for config in (root/'configs').iterdir():
            actual = metadata(config)
            assert actual and actual == metadata(stage/'configs'/config.name), config.name
            print(config.name, len(actual), 'matched')
        assert (root/'system/system/bin/gpudrv').read_bytes() == (module/'gpudrv').read_bytes()
        rc = (root/'system/system/etc/init/gpudrv.rc').read_text()
        mounts = [line.split() for line in rc.splitlines() if line.startswith('    mount none ')]
        staged_rc = (stage/'system/system/etc/init/gpudrv.rc').read_text()
        assert mounts and mounts == [line.split() for line in staged_rc.splitlines()
                                     if line.startswith('    mount none ')]
        for _, _, src, dst, mode in mounts:
            source_path, target_path = root/src[1:], root/dst[1:]
            assert mode == 'bind'
            check = Path.is_dir if dst == '/vendor/lib64/egl' else Path.is_file
            assert check(source_path) and check(target_path), (src, dst)
        files = [f.relative_to(root) for f in (root/'vendor/gpudrv').rglob('*') if f.is_file()]
        for entry in files:
            with (root/entry).open('rb') as built, (stage/entry).open('rb') as existing:
                assert hashlib.file_digest(built, 'sha256').digest() == hashlib.file_digest(
                    existing, 'sha256').digest(), entry
        print(len(files), 'staged vendor files identical')
        print(len(mounts), 'bind directives verified')
