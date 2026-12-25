"""Offline ZIP fixtures. No phone state, JVM, or host tool checkout required."""
import subprocess
import sys
import tempfile
import unittest
import warnings
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
HEADER = 'K4REPORT v1\n'
PRIVATE = 'R5CTA9TESTZ'
SCHEMA = 'revision\tr0[014]\nfamily\tBXX|BZT|NKS\nbit\t[25B]\nslots\t[12]\n'


class Triage(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.script = self.root / 'triage.py'
        self.script.write_bytes((ROOT / 'triage.py').read_bytes())
        (self.root / 'device.tsv').write_text(SCHEMA)

    def report(self, name, data, extra=None):
        path = self.root / name
        with warnings.catch_warnings(), zipfile.ZipFile(path, 'w', zipfile.ZIP_DEFLATED) as z:
            warnings.simplefilter('ignore', UserWarning)
            z.writestr('summary.txt', HEADER + data)
            if extra:
                z.writestr(*extra)
        return str(path)

    def cli(self, code, *args):
        p = subprocess.run([sys.executable, '-B', self.script, *args],
                           capture_output=True, text=True, timeout=5)
        self.assertEqual(p.returncode, code, p)
        self.assertNotIn(PRIVATE, p.stdout + p.stderr)
        self.assertNotIn('Traceback', p.stderr)
        return p.stdout

    def test_compare(self):
        def sample(name, rev, family, bit, slots):
            return self.report(name, f'rom_commit={PRIVATE}\ndevice.revision={rev}\n'
                               f'device.family={family}\ndevice.bit={bit}\ndevice.slots={slots}\n',
                               ('events_previous.txt', PRIVATE))
        a = sample(PRIVATE, 'r01', 'BZT', 'B', 2)
        b = sample('b', 'r00', 'BXX', 5, 2)
        c = sample('c', 'r04', 'NKS', 2, 1)
        out = self.cli(0, a, '--lab', 'broken='+b, '--lab', 'd6a3t='+c)
        self.assertTrue(out.startswith('Device facts'))
        for literal in ('revision=r01', 'broken', 'd6a3t', 'family=BXX',
                        'bit=B', 'slots=1', 'revision=r04'):
            self.assertIn(literal, out)
        self.assertEqual(out.count('slots=2'), 1)
        self.cli(2, a, '--lab', PRIVATE+'='+c)
        self.cli(2, a, '--lab', 'broken='+b, '--lab', 'broken='+c)

    def test_missing_is_not_equivalence(self):
        a = self.report('a', 'device.family=unknown\n')
        out = self.cli(2, a, '--lab', 'white='+a)
        self.assertIn('unknown', out)
        self.assertIn('INCOMPLETE', out)
        self.assertNotIn('same', out)
        self.cli(2, self.report('old', 'rom_release=9.3.231\n'))

    def test_boot_markers(self):
        data = 'device.revision=r01\ndevice.family=BZT\ndevice.bit=B\ndevice.slots=2\n'
        boot = 'boot_device_capture=current\n' + data.replace('device.', 'boot_device_')
        out = self.cli(0, self.report('a', data, ('boot.txt', boot)))
        self.assertIn('Current boot', out)
        self.assertIn('Compared 4/4', out)
        for marker in ('unknown', 'not_captured'):
            out = self.cli(2, self.report('a', data, ('boot.txt', boot +
                            'previous_boot_device_capture=' + marker + '\n')))
            self.assertIn('Previous boot', out)
            self.assertIn('INCOMPLETE', out)

    def test_real_schema_and_boot(self):
        (self.root / 'device.tsv').write_bytes((ROOT / 'device.tsv').read_bytes())
        data = 'device.board_revision=1\ndevice.firmware_family=BZT\ndevice.bit=B\n'
        boot = ('boot_device_capture=last_recorded\nboot_device_board_revision=4\n'
                'previous_boot_device_capture=previous_recorded\nprevious_boot_device_board_revision=0\n')
        out = self.cli(2, self.report('a', data, ('boot.txt', boot)))
        for text in ('Last recorded boot', 'Previous recorded boot', 'board_revision=4',
                     'board_revision=0', 'firmware_family=BZT'):
            self.assertIn(text, out)
        for bad in (boot + 'boot_device_capture=current\n',
                    boot.replace('last_recorded', 'not_captured'), boot.replace('=4', '='+PRIVATE)):
            self.assertFalse(self.cli(2, self.report('a', data, ('boot.txt', bad))))

    def test_retired_field(self):
        old = 'device.revision=r01\ndevice.family=BZT\ndevice.bit=B\ndevice.slots=2\ndevice.param_byte0='
        out = self.cli(0, self.report('old', old + 'unknown\n'), '--lab', 'white=' + self.report('new', old[:old.rindex('device.')]))
        self.assertIn('Compared 4/4', out)
        self.assertNotIn('param_byte0', out)
        self.assertFalse(self.cli(2, self.report('bad', old + PRIVATE + '\n')))

    def test_reject(self):
        valid = 'device.family=BXX\n'
        for line in ('device.family=NKS', 'device.bit', 'device.serial='+PRIVATE,
                     'device.bit=123456789012345', 'device.bit=+12025550129',
                     'device.bit='+PRIVATE, 'device.revision=r01\x1b', 'device.family='):
            with self.subTest(line=line):
                self.assertFalse(self.cli(2, self.report('bad', valid+line+'\n')))
        for name in ('summary.txt', '../summary.txt'):
            self.assertFalse(self.cli(2, self.report('dup', valid, (name, PRIVATE))))
        self.assertFalse(self.cli(2, self.report('huge', 'x'*2000001)))
        self.cli(2, PRIVATE)
        Path(self.root / PRIVATE).write_bytes(b'bad zip')
        self.cli(2, str(self.root / PRIVATE))


if __name__ == '__main__':
    sys.stderr = sys.stdout
    unittest.main()
