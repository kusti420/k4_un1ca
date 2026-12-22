"""Use temporary files for a standalone 6.12 switch and the following OTA preflight."""
import os
from pathlib import Path
import struct
import subprocess
import tempfile
import zipfile

k = Path(__file__).resolve().parents[1]
entry = "META-INF/com/google/android/update-binary"


def exercise(script, case):
    start = script.index('checked_param() {')
    pre = script[start:script.index('case $MODE in', start)]
    post = script[script.index('param_normal() {', start):script.index('PHASE=done', start)]
    with tempfile.TemporaryDirectory() as td:
        root = Path(td)
        cache = root/'cache/recovery'
        cache.mkdir(parents=True)
        marker = cache/'k4-rootfree-ota.pending'
        marker.write_text('5.4-rootfree\n')
        if case == 'absent':
            marker.unlink()
        if case == 'invalid':
            marker.write_text('unexpected\n')
        (root/'param').write_bytes(b'\x02abc')
        (root/'mounts').write_text('device /cache ext4 rw 0 0\n')
        dev = root/'dev/block/by-name'
        dev.mkdir(parents=True)
        (dev/'param').hardlink_to(root/'param')
        # Complete images: keep-kernel.sh rejects raw banners and short or headerless partitions.
        banner = b'Linux version 6.12.81-4k-gabc (builder) #1'
        boot = bytearray(8192)
        struct.pack_into('<8sI28xI', boot, 0, b'ANDROID!', len(banner), 3)
        boot[4096:4096+len(banner)] = banner
        (root/'boot').write_bytes(boot)
        vendor = bytearray(8192)
        struct.pack_into('<8sII', vendor, 0, b'VNDRBOOT', 3, 4096)
        struct.pack_into('<II', vendor, 2096, 2112, 4096)
        (root/'vendor_boot').write_bytes(vendor)
        (root/'conf').write_text((k/'kernels.conf').read_text() +
            '\n[5.4-rootfree]\nenabled=1\npackage=kernel-5.4-rootfree.zip\nsha256=fixture\n')

        def preflight(expected):
            result = subprocess.run(['sh',str(k/'twrp/keep-kernel.sh'),'preflight',
                'conf','/boot','/vendor_boot'],cwd=root,capture_output=True,text=True,
                env=dict(os.environ,K4_KEEP_TESTMODE='1',K4_KEEP_TEST_ROOT=td),timeout=15)
            assert result.returncode == 0,(case,result.stderr)
            assert (root/'tmp/k4-kernel-mode.prop').read_text() == 'mode='+expected+'\n',case

        if case == 'success':
            preflight('rootfree')
        stub = """
MODE=ak
MOUNTS=$PWD/mounts
LOG=$PWD/log
ui_print() { :; }
abort() { echo "$*"; exit 1; }
is_blk() { [ -f "$1" ]; }
find_part() { echo param; }
sync() { :; }
mount() {
    [ "$CASE" = mounted ] || return 1
    echo "device /cache ext4 rw 0 0" > "$MOUNTS"
}
rm() { if [ "$CASE" = ignored ]; then return 0; fi; command rm "$@"; }
"""
        if case in ('unmounted','mounted'):
            (root/'mounts').write_text('')
        inject = 'echo dispatched $OWN_MOUNTS\n'
        if case == 'interrupted':
            inject += 'exit 1\n'
        if case == 'replaced':
            inject += 'mv cache/recovery/k4-rootfree-ota.pending original; cp original cache/recovery/k4-rootfree-ota.pending\n'
        body = (pre+inject+post).replace('/cache/recovery/',str(cache)+'/')
        env = dict(os.environ, CASE=case, K4_ROM_BOOT_TARGET='outer' if case=='nested' else '')
        r = subprocess.run(['sh','-c',stub+body],env=env,cwd=root,capture_output=True,text=True,timeout=10)
        ok = case in ('success','nested','absent','mounted')
        assert (r.returncode==0)==ok,(case,r.stdout,r.stderr)
        assert ('dispatched' in r.stdout)==(case not in ('invalid','unmounted')),case
        assert ('dispatched /cache' in r.stdout) == (case == 'mounted'),case
        assert marker.exists()==(case not in ('success','absent','mounted')),case
        assert (root/'param').read_bytes()==(b'\1abc' if case in ('success','absent','mounted') else b'\2abc'),case
        if case in ('success','absent','mounted'):
            preflight('legacy')
        elif case in ('interrupted','nested','replaced','ignored'):
            preflight('rootfree')


for flavor in ('6.12','6.12-susfs'):
    with zipfile.ZipFile(next((k/'prebuilt'/flavor).glob('*.zip'))) as z:
        script = z.read(entry).decode()
    for case in ('success','nested','absent','interrupted','invalid','unmounted','replaced','ignored','mounted'):
        exercise(script,case)
    print(flavor,'nine standalone and nested marker checks passed')
