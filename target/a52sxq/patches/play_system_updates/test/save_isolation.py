"""Run mainline_diag with fixed time and separate package/log payloads."""
from pathlib import Path
import re
import subprocess
import tempfile

diag = (Path(__file__).resolve().parents[1] / 'mainline_diag').read_text()
stubs = r'''
date() { echo "$STAMP"; }
id() { echo 2000; }
pm() { echo 'package:com.android.tethering versionCode:371021120'; }
getprop() { echo "$TAG"; }
logcat() { echo "apexd $TAG"; }
dumpsys() { echo "$TAG"; }
'''
stamp = '20261217-203300'
with tempfile.TemporaryDirectory() as tmp:
    base = Path(tmp)
    output = base / 'out'
    output.mkdir()
    assert '/data/local/tmp/' in diag
    script = stubs + diag.replace('/data/local/tmp', str(output))

    def launch(tag, *args, clock=stamp, fail=False):
        fixture = base / tag
        fixture.write_text('Active install sessions:\n  Session 42:\n'
                           f'    appPackageName={tag} params.isStaged=true committedMillis=12345678\n'
                           'Historical install sessions:\n')
        prefix = 'mktemp() { return 1; }\n' if fail else ''
        return subprocess.Popen(['sh', '-c', prefix + script, 'mainline_diag', *args],
                                text=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                                env={'PATH': '/usr/bin:/bin', 'TAG': tag, 'STAMP': clock,
                                     'MLDIAG_DUMPSYS_FILE': str(fixture)})

    def finish(process):
        stdout, stderr = process.communicate(timeout=20)
        assert process.returncode == 0, (stdout, stderr)
        return stdout

    def saved(process):
        text = finish(process)
        line, = re.findall(r'^saved: .*$', text, re.M)
        path = Path(line.split()[1])
        assert line == f'saved: {path}  (adb pull {path})'
        assert path.parent == output and path.is_dir()
        return path

    def check(path, tag):
        assert (path / 'sessions.txt').read_bytes() == (base / tag).read_bytes(), tag
        assert (path / 'logcat.txt').read_text() == f'apexd {tag}\n'
        assert (path / 'rollback.txt').read_text() == tag + '\n'
        assert (path / 'verdict.txt').stat().st_size > 0
        assert tag in (path / 'details.txt').read_text()

    first = saved(launch('first', '-s'))
    check(first, 'first')
    later = saved(launch('later', '-s', clock='20261217-203301'))
    assert later != first
    check(later, 'later')
    check(first, 'first')
    second = saved(launch('second', '-s'))
    assert first != second, 'same-second capture reused the first save directory'
    check(second, 'second')
    check(first, 'first')

    # Hold the clock constant with an older timestamp-only directory in place.
    legacy = output / ('mainline_diag-' + stamp)
    legacy.mkdir(exist_ok=True)
    (legacy / 'sessions.txt').write_text('previous capture')
    pending = [launch(tag, '-s') for tag in ('left', 'right')]
    left, right = map(saved, pending)
    assert len({first, later, second, legacy, left, right}) == 6
    check(left, 'left')
    check(right, 'right')
    assert (legacy / 'sessions.txt').read_text() == 'previous capture'

    before = set(output.iterdir())
    brief = finish(launch('brief'))
    verbose = finish(launch('verbose', '-v'))
    assert len(brief.splitlines()) == 1 and '== build:' in verbose
    assert 'saved:' not in brief + verbose
    failed = launch('failure', '-s', fail=True)
    stdout, stderr = failed.communicate(timeout=20)
    assert failed.returncode != 0 and 'cannot create' in stdout + stderr
    assert 'saved:' not in stdout and set(output.iterdir()) == before
    print('PASS mainline_diag separate sequential and concurrent saves, legacy data, cleanup and allocation failure')
