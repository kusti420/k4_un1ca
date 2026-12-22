"""Run the shipped rollback package matcher on LF, CRLF and CRCRLF dumps (#10662)."""
from pathlib import Path
import itertools
import os
import subprocess
import tempfile

script = (Path(__file__).resolve().parents[1] / 'mainline_diag').read_text()
start = script.index("""awk '{ sub(/\\r+$/, "") }""")
body = script[start:script.index('>> "$T/names.tsv"', start)] + '> "$T/names.tsv"'
failed = 0
with tempfile.TemporaryDirectory() as tmp:
    for rollback, apex in itertools.product(['', '\r', '\r\r'], repeat=2):
        Path(tmp, 'names_rollback.txt').write_bytes(
            '  -originalSessionId: 10\n  -packages:\n    com.android.tethering 12 -> 11\n    com.example.app 6 -> 5\n'
            .replace('\n', rollback + '\n').encode())
        Path(tmp, 'names_apex.txt').write_bytes(('package:com.android.tethering' + apex + '\n').encode())
        subprocess.run(['sh', '-c', body], env=dict(os.environ, T=tmp), check=True)
        got = Path(tmp, 'names.tsv').read_text()
        passed = got == '10\tcom.android.tethering\n'
        failed += not passed
        print('PASS' if passed else 'FAIL', 'rollback CR', len(rollback), 'apex CR', len(apex), repr(got))
if failed:
    raise SystemExit(f'{failed} failed')
