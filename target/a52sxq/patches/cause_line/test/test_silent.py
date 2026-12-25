#!/usr/bin/env python3
"""silent.py finds planted silent failures and leaves speaking ones alone."""
import pathlib, subprocess, sys, tempfile
HERE = pathlib.Path(__file__).resolve().parent
JAVA = '''class A { void a() {
 try { x(); } catch (Exception e) { return; }
 try { x(); } catch (Exception e) { Log.w("A", "x failed", e); }
 try { x(); } catch (Exception e) { /* already closed: nothing to do */ }
 try { x(); } catch (Exception e) { last = e; }
%s} }'''
SH = '''#!/system/bin/sh
a || { log -t me "a failed: $?"; exit 1; }
one
two
three
four
b || exit 3
%s'''
with tempfile.TemporaryDirectory() as d:
    d = pathlib.Path(d); (d / 'root/m/src').mkdir(parents=True); known = d / 'known.tsv'
    def put(j, s): (d / 'root/m/src/A.java').write_text(JAVA % j); (d / 'root/m/job').write_text(SH % s)
    def run(*a):
        r = subprocess.run([sys.executable, HERE / 'silent.py', '--root', d / 'root', '--known', known, *a], capture_output=True, text=True); return r.returncode, r.stdout
    put('', ''); r, out = run(); assert r == 1 and out.count('PROBLEM') == 2, out                       # one per language, the speaking ones quiet
    run('--write'); r, out = run(); assert r == 0, out
    put(' try { x(); } catch (Exception e) { return; }\n', ''); r, out = run(); assert r == 1 and out.count('PROBLEM') == 1, out   # one more of a known text
    put('', 'five\nsix\nseven\neight\n[ -f /x ] || return 7\n'); r, out = run(); assert r == 1 and 'return 7' in out, out
    put('', ''); r, out = run(); assert r == 0, out
    rows = pathlib.Path(known).read_text().splitlines(); pathlib.Path(known).write_text('\n'.join(l + '\tquiet\tasked again later' for l in rows) + '\n')
    r, out = run(); assert r == 0 and 'unjudged: 0' in out, out
    run('--write'); assert pathlib.Path(known).read_text().count('\tquiet\tasked again later') == len(rows), 'a renewal lost the verdicts'
    put(' try { x(); } catch (Exception e) { return; }\n', ''); run('--write'); r, out = run(); assert r == 0 and 'unjudged: 0' not in out, out   # grown: judge again
    (d / 'empty').mkdir(); r = subprocess.run([sys.executable, HERE / 'silent.py', '--root', d / 'empty', '--known', known], capture_output=True, text=True); assert r.returncode == 2, r.stdout
print('OK')
