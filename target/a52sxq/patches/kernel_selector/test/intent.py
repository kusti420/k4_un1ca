"""Simulate standalone TWRP cache operations in a private directory."""
from pathlib import Path
import tempfile
import subprocess
import os

script = Path(__file__).resolve().parents[1]/'twrp/verify.sh'
with tempfile.TemporaryDirectory() as d:
    root = Path(d)
    cache = root/'cache/recovery'
    cache.mkdir(parents=True)
    marker = cache/'k4-rootfree-ota.pending'
    env = dict(os.environ, K4_KEEP_TEST_ROOT=d, K4_KSEL_TESTMODE='1', PATH=d+':'+os.environ['PATH'])

    def mock(tool, body):
        path = root/tool
        path.write_text('#!/bin/sh\n'+body+'\n')
        path.chmod(0o755)

    def run(mode, ok):
        r = subprocess.run(['sh',script,mode],env=env,capture_output=True,timeout=10)
        assert (r.returncode==0)==ok,(mode,ok,r.returncode,r.stderr)
        assert not list(cache.glob('k4-rootfree-intent.*'))

    mock('sync','exit 0')
    marker.mkdir()
    run('remember-rootfree',False)
    run('check-intent',False)
    run('clear-intent',False)
    marker.rmdir()
    marker.symlink_to(cache/'missing')
    run('remember-rootfree',False)
    run('check-intent',False)
    run('clear-intent',False)
    marker.unlink()
    run('check-intent',True)
    run('clear-intent',True)
    mock('mv','exit 0')
    run('remember-rootfree',False)
    (root/'mv').unlink()
    run('remember-rootfree',True)
    assert marker.read_text()=='5.4-rootfree\n'
    run('check-intent',True)
    mock('rm','exit 0')
    run('clear-intent',False)
    assert marker.exists()
    (root/'rm').unlink()
    run('clear-intent',True)
    assert not marker.exists()
    mock('sync','exit 1')
    run('remember-rootfree',False)
    run('clear-intent',False)
    print('PASS standalone marker publication, retention, retirement and failure handling')

    # The next OTA consumes the marker byte-for-byte, including its newline.
    # Simulate incomplete publication at sync and replay that exact preflight.
    (root/'dev/block/by-name').mkdir(parents=True)
    (root/'dev/block/by-name/param').write_bytes(b'\x01')
    (root/'boot').write_text('Linux version 5.4.0 (builder)')
    (root/'vendor_boot').write_text('vb')
    conf = root/'kernels.conf'
    conf.write_text('[5.4-rootfree]\nenabled=1\npackage=test.zip\nsha256=test\n')
    env['K4_KEEP_TESTMODE'] = '1'
    failed = []
    for case, suffix in [('truncated', ''), ('extra', r'\n\n'), ('retry', r'\n')]:
        mock('sync', f"printf '5.4-rootfree{suffix}' > \"{marker}\"")
        writer = subprocess.run(['sh', script, 'remember-rootfree'], env=env, timeout=10)
        reader = subprocess.run(['sh', script.with_name('keep-kernel.sh'), 'preflight',
                                 conf, '/boot', '/vendor_boot'], env=env, timeout=10)
        print(case, 'writer', writer.returncode, 'preflight', reader.returncode)
        # a damaged marker no longer stops the install (owner 2026-12-19): the ROM's own 5.4 over this 5.4
        if (writer.returncode, reader.returncode) != ((0, 0) if case == 'retry' else (1, 0)):
            failed.append(case)
        elif case != 'retry' and (root/'tmp/k4-kernel-mode.prop').read_text() != 'mode=legacy\n':
            failed.append(case + ' mode')
    assert not failed, failed
    assert (root/'tmp/k4-kernel-mode.prop').read_text() == 'mode=rootfree\n'
