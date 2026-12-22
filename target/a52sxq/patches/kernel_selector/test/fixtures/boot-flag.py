"""Exercise the ROM and both standalone installer formats on ordinary files."""
from pathlib import Path
import os
import subprocess
import sys
import tempfile
import zipfile

selector = Path(__file__).resolve().parents[2]
errors = []
with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    (root/'tmp').mkdir()
    # Force the soft fallback path before the kernel can be identified.
    (root/'data/ota_package/kernel-switch.state').mkdir(parents=True)
    param = root/'dev/block/by-name/param'
    param.parent.mkdir(parents=True)
    (root/'param').symlink_to(param)
    conf = root/'manifest'
    conf.touch()
    sync = root/'sync'
    sync.write_text('#!/bin/sh\nexit 0\n')
    sync.chmod(0o755)
    env = dict(os.environ, K4_KEEP_TESTMODE='1', K4_KSEL_TESTMODE='1',
               K4_KEEP_TEST_ROOT=tmp, PATH=tmp+':'+os.environ['PATH'])
    keep = ['sh', selector/'twrp/keep-kernel.sh']
    readers = {'ROM': keep+['normal-boot', conf],
               'package': ['sh', selector/'twrp/verify.sh', 'normal-boot']}
    for variant in ('6.12', '6.12-susfs'):
        archive, = (selector/'prebuilt'/variant).glob('*.zip')
        with zipfile.ZipFile(archive) as z:
            source = z.read('META-INF/com/google/android/update-binary').decode()
        script = root/variant
        body = 'PARAM_NODE=$1\nLOG=/dev/null\n'
        body += 'checked_param() { echo "$PARAM_NODE"; }\nui_print() { :; }\n'
        for name in ('boot_flag', 'param_normal'):
            marker = '\n'+name+'() {'
            assert source.count(marker) == 1
            body += marker+source.split(marker)[1].split('\n}', 1)[0]+'\n}\n'
        script.write_text(body+'param_normal\n')
        readers[variant] = ['sh', script, param]

    def check(label, command, byte, expected, final):
        param.write_bytes(byte+b'tail' if byte else b'')
        rc = subprocess.run(command, env=env, stdout=subprocess.PIPE,
                            stderr=subprocess.PIPE, timeout=5).returncode
        if (rc == 0) != expected or param.read_bytes() != (final+b'tail' if byte else b''):
            errors.append((label, byte.hex(), rc, param.read_bytes()))

    values = range(256) if '--all' in sys.argv else (0, 1, 2, 3, 7, 255)
    for byte in [b'']+[bytes([v]) for v in values]:
        valid = byte in (b'\0', b'\1', b'\2')
        for label, command in readers.items():
            check(label, command, byte, valid, b'\1' if byte == b'\2' else byte)
        check('preflight', ['sh', selector/'twrp/verify.sh', 'check-boot-flag'], byte, valid, byte)
        check('ROM fallback', keep+['preflight', conf, '/absent', '/absent'], byte, valid, byte)
    for substitute in ('exit 1', 'printf "\\001" > "$K4_KEEP_TEST_ROOT/param"'):
        sync.write_text('#!/bin/sh\n'+substitute+'\n')
        for label, command in readers.items():
            param.write_bytes(b'\0')
            if subprocess.run(command, env=env, capture_output=True, timeout=5).returncode == 0:
                errors.append((label, 'accepted failed sync or changed readback'))
if errors:
    sys.exit(f'{len(errors)} boot flag errors: {errors[:10]}')
