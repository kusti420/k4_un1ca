"""Replay the writer's exit paths against a temporary Preferences and SQLite store."""
from pathlib import Path
import os
import sqlite3
import subprocess
import tempfile

module = Path(__file__).resolve().parents[1]
out = module.parents[3] / "out"
if not out.exists() and not out.is_symlink():
    out = Path.home() / "git/MonsterROM/out"
base = Path(os.environ.get("APKTOOL_DIR", out / "target/a52sxq/apktool"))
print("Settings search replay input", base)
relative = Path("smali/com/android/settings/intelligence/search/indexing")
manager = relative / "DatabaseIndexingManager.smali"
source = base / "system/priv-app/SecSettingsIntelligence/SecSettingsIntelligence.apk" / manager
if not source.is_file():
    raise SystemExit("Missing decoded SecSettingsIntelligence. Set APKTOOL_DIR to the target apktool directory")

with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / manager
    path.parent.mkdir(parents=True)
    path.write_bytes(source.read_bytes())
    # The donor method can already be patched during a repeat run.
    hook = 'python3 "$MODPATH/transaction.py"' in (module / 'customize.sh').read_text()
    if hook:
        cmd = ['python3', module / 'transaction.py', tmp]
        subprocess.run(cmd, check=True)
        first = path.read_bytes()
        subprocess.run(cmd, check=True)
        assert path.read_bytes() == first
        text = path.read_text()
        path.write_text(text.replace('    :goto_4\n', '    :unknown_rollback\n'))
        drift = subprocess.run(cmd, capture_output=True)
        assert drift.returncode and b'ambiguous index' in drift.stderr
    else:
        text = path.read_text()

def method(name):
    return text.split('.method public ' + name + '(', 1)[1].split('.end method', 1)[0]

writer = method('updateDatabase')
caller = method('performIndexing')
gap = caller.split('->updateDatabase(', 1)[1].split('->setIndexed(', 1)[0]
assert '->setTransactionSuccessful()V' in writer
assert '->endTransaction()V' in writer
assert '->isSecSettingsIndexingFailed()Z' in gap

def replay(rows, fault):
    db = sqlite3.connect(':memory:')
    # Reconstruction succeeds. Only the subsequent writable access can fail.
    db.execute('pragma foreign_keys=on')
    db.execute('create table parent(k primary key)')
    db.execute('create table prefs_index(k, ref references parent(k) deferrable initially deferred)')
    prefs = {}
    count = 0
    block = ''
    try:
        if fault == 'open':
            sqlite3.connect('file:absent/db?mode=ro', uri=True)
        db.execute('begin')
        db.executemany('insert into prefs_index(k) values (?)', [(i,) for i in range(rows)])
        count = rows
        if fault == 'write':
            db.execute('insert into nonexistent values (1)')
        if fault == 'commit':
            # SQLite's deferred FK rejects COMMIT without filling the host disk.
            db.execute('insert into prefs_index(ref) values (1)')
        db.commit()
        assert fault is None
    except sqlite3.Error:
        db.rollback()
        if fault == 'open':
            block = writer.split('if-nez v2, :cond_0')[1].split('return v3')[0]
        elif fault == 'write':
            block = writer.split('\n    :goto_4\n')[1].split('goto :goto_3')[0]
        elif fault == 'commit':
            block = writer.split('\n    :catch_2\n')[1].split('goto :goto_5')[0]
        else:
            raise
    if 'const/4 v3, -0x1' in block:
        count = -1
    guarded = ('move-result v13' in gap and 'if-ltz v13, :index_uncommitted' in gap
               and '\n    :index_uncommitted\n' in caller.split('->setIndexed(')[1])
    if not guarded or count >= 0:
        prefs['build'] = True
    assert db.execute('select count(*) from prefs_index').fetchone()[0] == (0 if fault else rows)
    db.close()
    return ('build' in prefs) == (fault is None)

failed = [(n,f) for n in (0, 3) for f in (None, 'open', 'write', 'commit') if not replay(n,f)]
assert not failed, failed
print('Index transaction replay passed all 8 cases')
assert hook, "missing customization hook"
