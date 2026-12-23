"""Exercise the actual init generator and shell entry points without a phone or mounts."""
import itertools
import os
from pathlib import Path
import subprocess
import tempfile
import unittest

PATCHES = Path(__file__).resolve().parents[2]
GPU = PATCHES / 'adreno_driver'
META = PATCHES / 'ksu_metamodule'
MODE = 'property:ro.gpudrv.rootfree=0'


class RootFreeBoot(unittest.TestCase):
    def test_driver_and_module_data(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for name in ('data/gpudrv/store/m_test/egl/libGLESv2_adreno.so',
                         'data/gpudrv/incoming/u_next/ready', 'data/gpudrv/drivers',
                         'data/adb/modules_update/test/module.prop', 'data/adb/ksud',
                         'data/adb/modules/test/system/vendor/lib64/egl/libEGL_adreno.so'):
                path = root/name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_bytes(b'preserve '+name.encode())
            prop = root/'properties'
            env = dict(os.environ, GPUDRV_ROOT=tmp, GPUDRV_PROPFILE=str(prop),
                       GPUDRV_FAKEMOUNT=str(root/'mounts'), GPUDRV_KMSG=str(root/'kmsg'),
                       METAMOD_ROOT=tmp, METAMOD_PROPFILE=str(prop), METAMOD_KMSG=str(root/'kmsg'))
            def state():
                return {p.relative_to(root): p.read_bytes() if p.is_file() else None
                        for p in root.rglob('*')}
            for trial in ('ok','pending','testing'):
                prop.write_text(f'ro.boot.a52sxq.rootfree=1\npersist.sys.gpudrv.driver=m_test\n'
                                f'persist.sys.gpudrv.trial={trial}\npersist.sys.gpudrv.reset=1\n'
                                'persist.sys.metamodule=1\n')
                before = state()
                for binary,args in [(GPU/'gpudrv',['boot','V@0530.0']), (GPU/'gpudrv',['guard']),
                                    (GPU/'gpudrv',['settle','0']), (META/'metamod',['gate']),
                                    (META/'metamod',['apply']), (META/'metamod',['import'])]:
                    subprocess.run(['sh', binary, *args], env=env, check=True, timeout=5)
                self.assertEqual(state(), before)

    def test_init_actions(self):
        code = (GPU/'customize.sh').read_text()
        start = code.index('RC="$WORK_DIR/system/system/etc/init/gpudrv.rc"')
        code = code[start:code.index('# init mounts the sets', start)]
        wrapper = '''set -eu
GPU_SET_METADATA() { :; }
ABORT() { echo "$*" >&2; exit 1; }
GPU_STOCK_ID=530 GPU_DEFAULT=849 GPU_STOCK=V@0530.0 GPU_SETS="849 863"
GPU_BINDS_849=lib64/libgsl.so GPU_SQE_849=1 GPU_VK_849=1
GPU_BINDS_863=lib64/libgsl.so GPU_SQE_863=1 GPU_VK_863=1
'''
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            init = root/'system/system/etc/init/hw/init.rc'
            init.parent.mkdir(parents=True)
            rc = init.parents[1]/'gpudrv.rc'
            stock_init = 'on post-fs-data\n    installkey /data\n'
            exec_line = '    exec u:r:ksu:s0 root root -- /system/bin/timeout 20 /system/bin/sh /system/bin/gpudrv guard\n'
            for initial in (stock_init, stock_init+'\non post-fs-data\n'+exec_line):
                init.write_text(initial)
                for _ in range(2):
                    subprocess.run(['bash','-c',wrapper+code],env=dict(os.environ,WORK_DIR=tmp),check=True)
                    self.assertTrue(init.read_text().endswith('on post-fs-data && '+MODE+'\n'+exec_line))
                text = rc.read_text()
                self.assertIn('on early-init\n    setprop ro.gpudrv.rootfree ${ro.boot.a52sxq.rootfree:-0}',text)
                # A shutdown must have all the independent pieces of evidence.
                # This also ensures that a property change alone never records a retry.
                armed = [line for line in text.splitlines() if line.startswith('on shutdown ')]
                requests = ['1userrequested', '0userrequested', '1recovery', '1recovery-update']
                self.assertEqual(len(armed), len(requests))
                marker = '    setprop persist.sys.gpudrv.clean_restart ${sys.gpudrv.active}'
                for line, request in zip(armed, requests):
                    self.assertCountEqual(line.split(' && '), [
                        'on shutdown', MODE, 'property:sys.shutdown.requested='+request,
                        'property:sys.system_server.start_count=1', 'property:sys.boot_completed=1',
                        'property:persist.sys.gpudrv.trial=testing', 'property:sys.gpudrv.can_retry=1'])
                    self.assertIn(line+'\n'+marker+'\n', text)
                self.assertEqual(text.count('setprop persist.sys.gpudrv.clean_restart '), len(requests))
                # Replay early-boot actions against the pre-trigger values.
                for safe, reset, ready in itertools.product(('0', '1', ''), ('0', '1', ''), ('849', '863', '530', 'user', '')):
                    for driver, trial in (('849','pending'), ('849','ok'), ('863','pending'), ('863','ok'), ('m_test','pending'), ('849','testing')):
                        props = {'ro.gpudrv.rootfree':'0', 'persist.sys.gpudrv.driver':driver,
                                 'persist.sys.gpudrv.trial':trial}
                        if ready == 'user' and driver == 'm_test':
                            props['sys.gpudrv.user_trial'] = '1'
                        elif ready:
                            props['sys.gpudrv.builtin'] = ready
                        latch = '    setprop sys.gpudrv.safemode ${persist.sys.safemode:-0}'
                        self.assertLess(text.index(latch), text.index('/system/bin/gpudrv boot '))
                        props['sys.gpudrv.safemode'] = safe or '0'
                        reset_latch = '    setprop sys.gpudrv.resetboot ${persist.sys.gpudrv.reset:-0}'
                        if reset_latch in text:
                            self.assertLess(text.index(reset_latch), text.index('/system/bin/gpudrv boot '))
                            props['sys.gpudrv.resetboot'] = reset or '0'
                        allow_trial = safe != '1' and reset != '1'
                        commands = []
                        active = False
                        for line in text.splitlines():
                            if line.startswith('on '):
                                parts = line.split(' && ')
                                active = parts[0] == 'on early-boot' and all(
                                    props.get(key) == value for key, value in
                                    (part.removeprefix('property:').split('=',1) for part in parts[1:]))
                            elif active and line.startswith('    '):
                                commands.append(line.strip())
                        self.assertEqual(any(c.startswith('mount ') for c in commands),
                                         allow_trial and ready == driver and trial != 'testing')
                        self.assertEqual('setprop persist.sys.gpudrv.deferred all' in commands, trial == 'testing')
                        self.assertEqual('setprop persist.sys.gpudrv.trial failed' in commands, trial == 'testing')
                        self.assertEqual('setprop persist.sys.gpudrv.trial testing' in commands,
                                         allow_trial and trial == 'pending' and
                                         (ready == driver or (ready == 'user' and driver == 'm_test')))
                trigger=None
                counts={'mount':0,'advances':0,'settle':0}
                for line in text.splitlines():
                    if line.startswith('on '): trigger=line
                    elif line.startswith('service '): trigger=None
                    elif trigger and line.startswith('    '):
                        cmd=line.strip()
                        if cmd.startswith('setprop ro.gpudrv.rootfree'): continue
                        if cmd.startswith('setprop sys.gpudrv.active ${'):
                            self.assertEqual(cmd,'setprop sys.gpudrv.active ${sys.gpudrv.user_active:-530}')
                            continue
                        self.assertIn(MODE,trigger,(trigger,cmd))
                        counts['mount']+=cmd.startswith('mount ')
                        counts['advances']+=cmd.startswith('setprop persist.sys.gpudrv.')
                        counts['settle']+=cmd=='start gpudrv_settle'
                self.assertGreater(counts['mount'],8)
                self.assertGreater(counts['advances'],2)
                self.assertEqual(counts['settle'],1)


if __name__ == '__main__':
    unittest.main()
