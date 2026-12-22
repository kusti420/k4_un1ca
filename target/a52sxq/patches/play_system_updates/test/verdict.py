"""Run the actual verdict block against synthetic loader and update evidence."""
from pathlib import Path
import os
import subprocess
import tempfile

script = (Path(__file__).resolve().parents[1] / 'mainline_diag').read_text()
body = script[script.index('K612VB='):script.index('> "$T/verdict.txt"')].rsplit("printf", 1)[0]
fixture = """
T=$PWD
CAP=$PWD
getprop() { echo "$MODE"; }
dumpsys() { echo 'ChangeId(365139289; enabled)'; }
g() { :; }
STATE=failed
TETH_IN=1
CAP_VER=373041100
TETH_VER=373511120
ERR='APEX activation failed.'
if [ "$REASON" != activation ]; then ERR='crashing native process: netd'; fi
"""
cases = [
    ('1','activation','', 'APEX loader', 'WARNING:'),
    ('1','activation','extra', 'APEX loader', 'WARNING:'),
    ('','activation','extra', 'maps the ROM lacks', 'APEX loader'),
    ('','activation','', 'Local Network Protection', 'APEX loader'),
    ('1','native','', 'netd', 'Tethering needs newer'),
    ('','mismatch','', 'loader object', 'defines BPF maps'),
    ('1','mismatch','', 'loader object', 'defines BPF maps'),
    ('','pins','', 'missing BPF maps', 'loader object'),
    ('','unknown','', 'unverified version 374099999', 'loader object'),
    # A missing staged version stays unknown; the active version is never substituted.
    ('','unknown-nover','', 'unverified version ? on 5.4', '373041100'),
    ('','wrong-version','', 'cause is unconfirmed', 'unverified version'),
    ('','wrong-loader','', 'cause is unconfirmed', 'loader object'),
    ('','wrong-pins','', 'cause is unconfirmed', 'missing BPF maps'),
    ('','multiple','', 'cause is unconfirmed', 'unverified version'),
    ('','duplicate','', 'cause is unconfirmed', 'loader object'),
    ('','other','', 'cause is unconfirmed', 'missing BPF maps'),
    ('','stale','', 'netd', 'loader object'),
]
loader = 'Tethering 374099999: a52_netd.o differs from the verified loader object'
pins = 'the updated Tethering defines BPF maps a52_netd.374099999.o does not create: extra'
unknown = 'updated Tethering 374099999 is not a version this ROM build knows'
messages = {
    'mismatch': [loader], 'pins': [pins], 'unknown': [unknown], 'unknown-nover': [unknown],
    'wrong-version': [unknown.replace('374099999', '373511120')],
    'wrong-loader': [loader.replace('374099999', '373511120')],
    'wrong-pins': [pins.replace('374099999', '373511120')],
    'multiple': [loader, unknown], 'duplicate': [loader, loader], 'other': ['unrecognized error'],
}
failed = 0
with tempfile.TemporaryDirectory() as tmp:
    for mode, reason, missing, want, avoid in cases:
        requests = messages.get(reason, messages['mismatch'])
        Path(tmp,'failed_staged_boot_kmsg.txt').write_text(''.join(
            'tethering_gate: '+msg+', asking apexd to revert\n' for msg in requests))
        env = dict(os.environ, MODE=mode, REASON=reason, ROOT='1', LIVE_MISSING=missing,
                   CAP_FRESH=str(int(reason in messages)),
                   GATE_VER='' if reason == 'unknown-nover' else '374099999')
        out = subprocess.check_output(['sh','-c',fixture+body],env=env,cwd=tmp,text=True)
        passed = want in out and avoid not in out and "crash-looped" not in out and "prime suspect" not in out
        failed += not passed
        print('PASS' if passed else 'FAIL',mode or 'legacy',reason,missing)
if failed:
    raise SystemExit(f'{failed} failed')
