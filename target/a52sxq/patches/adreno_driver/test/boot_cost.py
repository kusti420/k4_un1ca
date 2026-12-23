"""External commands of the blocking `gpudrv boot`, and equal results with and without the properties init hands over.

No phone, no mounts: the exec line is the one customize.sh generates, expanded the way init does it; every external
command (getprop / setprop too) is a stub in PATH that records its name. GPUDRV_TEST_SH picks the shell.
"""
import collections
import hashlib
import os
from pathlib import Path
import re
import shutil
import stat
import subprocess
import tempfile
import unittest

GPU = Path(__file__).resolve().parents[1]
UNSET = '__unset__'
TOOLS = ('awk', 'cat', 'chcon', 'chmod', 'chown', 'cmp', 'cp', 'cut', 'df', 'du', 'find', 'fsync', 'grep', 'head',
         'mkdir', 'mount', 'mv', 'od', 'printf', 'rm', 'sed', 'sha1sum', 'sort', 'stat', 'sync', 'touch', 'tr', 'umount')
P = 'persist.sys.gpudrv.'
BUILTINS = '530 762 849 863'


def exec_line():
    """The `gpudrv boot` exec of the generated gpudrv.rc."""
    code = (GPU/'customize.sh').read_text()
    start = code.index('RC="$WORK_DIR/system/system/etc/init/gpudrv.rc"')
    code = code[start:code.index('# init mounts the sets', start)]
    with tempfile.TemporaryDirectory() as tmp:
        etc = Path(tmp)/'system/system/etc/init'
        (etc/'hw').mkdir(parents=True)
        (etc/'hw/init.rc').write_text('on post-fs-data\n    installkey /data\n')
        wrapper = ('set -eu\nGPU_SET_METADATA() { :; }\nABORT() { echo "$*" >&2; exit 1; }\n'
                   'GPU_STOCK_ID=530 GPU_DEFAULT=849 GPU_STOCK=V@0530.0 GPU_SETS="849"\n'
                   'GPU_BINDS_849=lib64/libgsl.so GPU_SQE_849=1 GPU_VK_849=1\n')
        subprocess.run(['bash', '-c', wrapper + code], env=dict(os.environ, WORK_DIR=tmp, MODPATH=str(GPU)),
                       check=True)
        rc = (etc/'gpudrv.rc').read_text()
    lines = [l for l in rc.splitlines() if '/system/bin/gpudrv boot ' in l]
    assert len(lines) == 1, lines
    return lines[0].split()


def init_args(line, props):
    """Arguments of `gpudrv boot` as init passes them: split first, then ${name:-default} expanded per argument."""
    def expand(match):
        name, default = match.group(1), match.group(2)
        if not default:
            raise ValueError('init refuses an empty default: ' + name)
        return props.get(name) or default
    words = line[line.index('/system/bin/gpudrv') + 1:]
    return [re.sub(r'\$\{([^}:]+):-([^}]*)\}', expand, w) for w in words]


def fake_lib(path, version=None):
    path.parent.mkdir(parents=True, exist_ok=True)
    header = bytearray(64)
    header[:7] = b'\x7fELF\x02\x01\x01'
    header[16] = 3
    header[18] = 0xb7
    header[20] = 1
    header[32] = 64
    header[52] = 64
    header[54] = 56
    header[56] = 2
    load = bytearray(56)
    load[0] = 1
    load[32] = load[40] = 0xb0
    dynamic = bytearray(56)
    dynamic[0] = 2
    dynamic[8] = 0xa0
    dynamic[32] = dynamic[40] = 0x10
    text = b'Qualcomm build %s (x)\n' % version.encode() if version else b''
    path.write_bytes(bytes(header + load + dynamic) + text + path.name.encode() + b'\n')


def fake_set(vendor, version):
    for name in ('libGLESv2_adreno.so', 'libEGL_adreno.so', 'libGLESv1_CM_adreno.so', 'eglSubDriverAndroid.so'):
        fake_lib(vendor/'lib64/egl'/name, version if name == 'libGLESv2_adreno.so' else None)
    for name in ('hw/vulkan.adreno.so', 'libgsl.so', 'libllvm-glnext.so'):
        fake_lib(vendor/'lib64'/name)
    (vendor/'firmware').mkdir(exist_ok=True)
    (vendor/'firmware/a660_sqe.fw').write_text('sqe %s\n' % version)


class Phone:
    """A fake root, the properties of one boot after the other, and the commands of the last boot."""

    def __init__(self, tmp, script=GPU/'gpudrv', tool=None):
        self.tmp = Path(tmp)
        self.root = self.tmp/'root'
        self.script = script
        self.props = {'ro.gpudrv.drivers': BUILTINS, 'ro.gpudrv.default': '849'}
        vnd = self.root/'vendor'
        fake_set(vnd, 'V@0530.0')
        (vnd/'etc/permissions').mkdir(parents=True)
        (vnd/'etc/permissions/android.hardware.vulkan.version-1_1.xml').write_text('1_1\n')
        (vnd/'gpudrv').mkdir()
        (vnd/'gpudrv/vulkan.version-1_3.xml').write_text(
            '<feature name="android.hardware.vulkan.version" version="4206592" />\n')
        (self.root/'data/adb/ksu').mkdir(parents=True)
        for d in ('store', 'incoming'):
            (self.root/'data/gpudrv'/d).mkdir(parents=True)
        self.propdir = self.tmp/'props'
        self.log = self.tmp/'commands'
        self.stubs = self.tmp/'stubs'
        self.stubs.mkdir()
        bash = shutil.which('bash')
        for name in TOOLS:
            # the system's own binary, not a wrapper found in PATH (a wrapper that looks its tool up again would loop)
            real = tool(name) if tool else shutil.which(name, path='/usr/bin:/bin')
            body = 'exec %s "$@"\n' % real if real else 'exit 127\n'
            self.stub(name, bash, body)
        cat = shutil.which('cat')
        self.stub('getprop', bash, '[ ! -f "$PROPDIR/$1" ] || %s "$PROPDIR/$1"\n' % cat)
        self.stub('setprop', bash, 'printf "%s\\n" "$2" > "$PROPDIR/$1"\necho "$1=$2" >> "$PROPDIR.writes"\n')

    def stub(self, name, bash, body):
        path = self.stubs/name
        path.write_text('#!%s\necho %s >> "$COMMANDS"\n%s' % (bash, name, body))
        path.chmod(0o755)

    def module(self, ident, version):
        path = self.root/'data/adb/modules'/ident
        fake_set(path/'system/vendor', version)
        for f in path.rglob('*'):
            os.utime(f, (1700000000, 1700000000))

    def boot(self, args=True, umask=0o077):
        """One boot: the volatile properties are gone, init latches its own, then runs the exec."""
        for name in [n for n in self.props if n.startswith('sys.')]:
            if name != 'sys.gpudrv.why':
                del self.props[name]
        return self.run(args, umask)

    def run(self, args=True, umask=0o077):
        shutil.rmtree(self.propdir, ignore_errors=True)
        self.propdir.mkdir()
        for name, value in self.props.items():
            (self.propdir/name).write_text(value + '\n')
        writes = Path(str(self.propdir) + '.writes')
        writes.write_text('')
        self.log.write_text('')
        (self.tmp/'mounts').write_text('')
        words = init_args(exec_line.cached, self.props)
        if not args:
            words = words[:2]
        env = dict(os.environ, PATH=str(self.stubs), PROPDIR=str(self.propdir), COMMANDS=str(self.log),
                   GPUDRV_ROOT=str(self.root), GPUDRV_FAKEMOUNT=str(self.tmp/'mounts'), GPUDRV_NOLABEL='1',
                   GPUDRV_KMSG=str(self.tmp/'kmsg'))
        env.pop('GPUDRV_PROPFILE', None)
        shell = shutil.which(os.environ.get('GPUDRV_TEST_SH', 'bash'))
        proc = subprocess.run([shell, str(self.script), *words], env=env, umask=umask, timeout=120,
                              capture_output=True, text=True, cwd='/')
        for f in self.propdir.iterdir():
            self.props[f.name] = f.read_text().rstrip('\n')
        self.commands = collections.Counter(self.log.read_text().split())
        return proc

    def state(self, proc):
        """Everything a boot decides or leaves behind (the fake root's own path aside)."""
        def plain(data):
            return data.replace(str(self.tmp).encode(), b'T')
        files = {}
        for f in sorted((self.root/'data').rglob('*')):
            mode = stat.S_IMODE(f.lstat().st_mode)
            data = b'' if f.is_dir() else plain(f.read_bytes())
            name = str(f.relative_to(self.root))
            # source_stamp hashes inode numbers and change times
            if f.name == 'source_stamp':
                data = b'%d' % len(data)
            files[name] = (mode, data)
        return dict(files=files, code=proc.returncode, out=plain(proc.stdout.encode()),
                    err=plain(proc.stderr.encode()), writes=Path(str(self.propdir) + '.writes').read_text(),
                    mounts=plain((self.tmp/'mounts').read_bytes()), props=dict(self.props))


exec_line.cached = exec_line()


def selected(driver, trial='ok', **more):
    def setup(phone):
        phone.props.update({P + 'driver': driver, P + 'trial': trial})
        phone.props.update({k.replace('_DOT_', '.'): v for k, v in more.items()})
    return setup


def with_props(*steps):
    def setup(phone):
        for step in steps:
            step(phone)
    return setup


def prop(name, value):
    return lambda phone: phone.props.__setitem__(name, value)


def module(phone):
    phone.module('turnip', 'V@0615.0')


def added(phone):
    d = phone.root/'data/gpudrv/incoming/u_zip1'
    fake_set(d, 'V@0777.0')
    (d/'info').write_text('name=My \\n zip  1\n')
    (d/'ready').write_text('')
    for f in d.rglob('*'):
        os.utime(f, (1700000000, 1700000000))


def hidden(phone):
    module(phone)
    (phone.root/'data/gpudrv/incoming/m_x_00000000.hide').write_text('')


def mounted(phone):
    module(phone)
    shutil.copy(phone.root/'data/adb/modules/turnip/system/vendor/lib64/egl/libGLESv2_adreno.so',
                phone.root/'vendor/lib64/egl/libGLESv2_adreno.so')


def flashed(phone):
    fake_lib(phone.root/'vendor/lib64/egl/libGLESv2_adreno.so', 'V@0700.0')


def mslot(ident):
    return 'm_%s_%s' % (ident[:30], hashlib.sha1(ident.encode()).hexdigest()[:8])


# name -> (setup, boots). The first boot of each starts without a log and a list, like a new install.
CASES = {
    'first boot, nothing stored': (lambda phone: None, 2),
    'stock driver': (selected('530'), 2),
    'built-in active': (selected('849'), 2),
    'built-in pending': (selected('762', 'pending'), 2),
    'built-in rollback': (selected('849', 'testing'), 2),
    'unfinished rollback': (selected('849', 'failed'), 2),
    'failed trial, no selection': (prop(P + 'trial', 'failed'), 1),
    'unknown built-in': (selected('999'), 1),
    'unknown trial value': (selected('849', 'bogus'), 1),
    'stock driver on trial': (selected('530', 'pending'), 1),
    'user restart retry': (selected('849', 'testing', **{P + 'clean_restart': '849',
                                                         'sys.gpudrv.why': 'reboot,userrequested'}), 2),
    'crash is no retry': (selected('849', 'testing', **{P + 'clean_restart': '849',
                                                        'sys.gpudrv.why': 'kernel_panic'}), 1),
    'reset': (selected('849', 'ok', **{P + 'reset': '1', P + 'failed': '863', P + 'prev': '762'}), 2),
    'safe mode': (selected('849', 'pending', **{'persist.sys.safemode': '1'}), 1),
    'safe mode, failed boot': (selected('849', 'testing', **{'persist.sys.safemode': '1'}), 1),
    'cleared records': (selected('849', 'ok', **{P + 'failed': 'none', P + 'prev': 'none'}), 1),
    'module imported, active': (module, 3),
    'module pending rollback': (with_props(module, selected(mslot('turnip'), 'testing')), 2),
    'module reset': (with_props(module, selected(mslot('turnip'), 'ok', **{P + 'reset': '1'})), 2),
    'module safe mode': (with_props(module, prop('persist.sys.safemode', '1')), 1),
    'module already mounted': (mounted, 2),
    'hide request': (hidden, 2),
    'added driver': (added, 3),
    'added driver missing': (selected('u_gone'), 1),
    'module gone': (selected('m_gone_12345678', 'ok', **{P + 'prev': '849'}), 1),
    'flashed into vendor': (flashed, 2),
    'rootfree': (selected('849', 'testing', **{'ro.boot.a52sxq.rootfree': '1'}), 1),
    'already scanned': (with_props(selected('849'), prop('sys.gpudrv.scan', '1')), 1),
}


def boots(name, script=GPU/'gpudrv', args=True, tool=None):
    """State and command counts of every boot of a case."""
    setup, count = CASES[name]
    with tempfile.TemporaryDirectory() as tmp:
        phone = Phone(tmp, script, tool)
        setup(phone)
        result = []
        for n in range(count):
            # "already scanned" keeps its volatile properties
            proc = phone.run(args) if name == 'already scanned' else phone.boot(args)
            # a boot that stops early would compare equal to itself
            assert proc.returncode == 0, (name, proc.stderr)
            result.append((phone.state(proc), phone.commands))
        return result


class BootCost(unittest.TestCase):
    maxDiff = None

    def test_common_boot(self):
        """Every ordinary boot: no getprop, only what a shell cannot do itself."""
        for name, expected in (('built-in active', {'setprop': 8, 'mv': 2, 'chmod': 2, 'grep': 2}),
                               ('stock driver', {'setprop': 7, 'mv': 2, 'chmod': 2, 'grep': 1})):
            state, commands = boots(name)[1]
            self.assertEqual(state['code'], 0, state['err'])
            self.assertIn(b'done: selected', state['files']['data/gpudrv/boot.log'][1])
            self.assertEqual(dict(commands), expected, name)
        self.assertEqual(dict(boots('rootfree')[0][1]), {})

    def test_cases_reach_their_path(self):
        """The fixtures really import, mount and roll back (an early failure would compare equal to itself)."""
        turnip = mslot('turnip')
        for name, boot, line in (
                ('module imported, active', 0, '%s: imported V@0615.0 from module turnip' % turnip),
                ('module imported, active', 1, '%s: mounted (V@0615.0)' % turnip),
                ('added driver', 0, 'u_zip1: added V@0777.0'),
                ('added driver', 1, 'done: selected 849'),
                ('module pending rollback', 0, 'never settled'),
                ('module already mounted', 0, 'already mounted over /vendor'),
                ('built-in rollback', 0, 'previous boot with 849 never settled'),
                ('user restart retry', 0, 'retry once'),
                ('flashed into vendor', 0, '/vendor has V@0700.0'),
                ('safe mode', 0, 'safe mode: deferring')):
            with self.subTest(name, boot=boot):
                self.assertIn(line.encode(), boots(name)[boot][0]['files']['data/gpudrv/boot.log'][1])

    def test_same_result_without_arguments(self):
        """Handed over or read with getprop: same files, property writes, mounts, log and exit code."""
        for name in CASES:
            with self.subTest(name):
                handed = [state for state, _ in boots(name)]
                read = [state for state, _ in boots(name, args=False)]
                self.assertEqual(handed, read)

    def test_arguments_match_the_script(self):
        words = exec_line.cached
        handed = [w.split('=')[0] for w in words[words.index('boot') + 2:]]
        script = (GPU/'gpudrv').read_text()
        body = script[script.index('cache_args() {'):script.index('gpc() {')]
        self.assertEqual(sorted(handed), sorted(re.findall(r'([a-z0-9_.]+)=\*', body)))
        for word in words[words.index('boot') + 2:]:
            name = word.split('=')[0]
            self.assertEqual(word, '%s=${%s:-%s}' % (name, name, UNSET))


if __name__ == '__main__':
    unittest.main(verbosity=2)
