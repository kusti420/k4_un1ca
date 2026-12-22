"""Small file-backed OTA checks. Never access a real partition or mount."""
import hashlib
import os
from pathlib import Path
import subprocess
import tempfile
import zipfile

helper = Path(__file__).resolve().parents[1] / 'twrp/rootfree-ota.sh'
# Real .215 partition lengths are multiples of the recovery dd block size.
size = 1024 * 1024
original = b'O' * size
parts = ['vendor_boot', 'dtbo', 'boot']


def sha(data):
    return hashlib.sha256(data).hexdigest()


def exercise(root, fault):
    tmp = root/'tmp'
    cache = root/'cache/recovery'
    dev = root/'dev/block/by-name'
    for folder in (tmp, cache, dev):
        folder.mkdir(parents=True)
    (root/'sync').write_text('#!/bin/sh\nexit 0\n')
    (root/'sync').chmod(0o755)
    files = [dev/p for p in parts]
    for f in files:
        f.write_bytes(original)
    candidate = tmp/'k4-rootfree.zip'
    restore = tmp/'k4-rooted-restore.zip'
    restore.write_bytes(b'restore')
    manifest = root/'conf'
    rows = ['[5.4]', 'sha256='+sha(b'restore'), '[5.4-rootfree]']
    with zipfile.ZipFile(candidate, 'w') as z:
        for i, part in enumerate(parts):
            blob = bytes([65+i])*size
            z.writestr(part+'.img', blob)
            rows.extend([part+'_sha256='+sha(blob), part+'_size='+str(size)])
    rows.append('sha256='+sha(candidate.read_bytes()))
    manifest.write_text('\n'.join(rows)+'\n')
    rollback = root/'cache/kernel-5.4-restore.zip'
    journal = cache/'k4-rootfree-ota.pending'
    env = dict(os.environ, K4_KEEP_TESTMODE='1', K4_KEEP_TEST_ROOT=str(root),
               PATH=str(root)+':'+os.environ['PATH'])
    def run(action):
        result = subprocess.run(['sh', helper, action, manifest, *['/dev/block/by-name/'+p for p in parts]],
                              env=env, capture_output=True, timeout=30)
        if result.returncode and fault == "clean":
            print(result.stderr.decode()[-900:])
        return result.returncode
    if fault in ('data-stage-link','data-stage-damage','data-stage-ok'):
        dst = root/'data/ota_package/kernel-5.4-restore.zip'
        dst.parent.mkdir(parents=True)
        dst.write_bytes(b'previous')
        replacement = dst.with_name(dst.name+'.rootfree-next')
        if fault == 'data-stage-link':
            replacement.symlink_to(restore)
    partial = cache/'k4-rootfree-next-restore.zip.part'
    if fault == 'partial-link':
        partial.symlink_to(cache/'absent')
    if fault == 'partial-directory':
        partial.mkdir()
    if fault == 'partial-hardlink':
        rollback.write_bytes(b'previous')
        partial.hardlink_to(rollback)
    if fault == 'rollback-link':
        rollback.symlink_to(cache/'absent')
    if fault == 'journal-link':
        (cache/'k4-rootfree-ota.pending.part').symlink_to(cache/'absent')
    if fault == 'rollback-directory':
        rollback.mkdir()
    if fault == 'journal-directory':
        journal.mkdir()
    if fault == 'next-directory':
        (cache/'k4-rootfree-next-restore.zip').mkdir()
    if fault == 'invalid-existing':
        journal.write_bytes(b'5.4-rootfree')
    if fault == 'lost-publication':
        (root/'mv').write_text('#!/bin/sh\ncase "$3" in *.pending) exit 0;; esac\nexec /bin/mv "$@"\n')
        (root/'mv').chmod(0o755)
    if fault == 'legacy-full':
        legacy = cache / rollback.name
        legacy.write_bytes(restore.read_bytes())
        inode = legacy.stat().st_ino
        (root/'cp').write_text('#!/bin/sh\nexit 1\n')
        (root/'cp').chmod(0o755)
        return (run('prepare') == 0 and legacy.stat().st_ino == inode
                and run('write') == 0 and not journal.exists()
                and rollback.is_file() and rollback.stat().st_ino == inode
                and rollback.read_bytes() == restore.read_bytes())
    if fault in ('same-build', 'old-build', 'changed-after-prepare'):
        # The previous successful install retired its marker. There is room
        # for another marker, but not a second complete rollback package.
        prior = b'older' if fault == 'old-build' else restore.read_bytes()
        rollback.write_bytes(prior)
        inode = rollback.stat().st_ino
        (root/'cp').write_text('#!/bin/sh\nexit 1\n')
        (root/'cp').chmod(0o755)
        rc = run('prepare')
        assert rollback.stat().st_ino == inode and rollback.read_bytes() == prior
        assert all(f.read_bytes() == original for f in files)
        if fault == 'old-build':
            return rc != 0 and not journal.exists()
        if rc != 0 or not journal.is_file() or (cache/'k4-rootfree-next-restore.zip').exists():
            return False
        if fault == 'changed-after-prepare':
            rollback.write_bytes(b'damaged')
            return run('write') != 0 and journal.is_file() and all(f.read_bytes() == original for f in files)
        return (run('write') == 0 and not journal.exists() and rollback.stat().st_ino == inode
                and rollback.read_bytes() == prior
                and all(f.read_bytes() == bytes([65+i])*size for i,f in enumerate(files)))
    rc = run('prepare')
    if fault == 'aftermath':
        # No /data restore. Model RecoverySystem.handleAftermath before
        # Settings can regenerate anything, and check the documented rollback path directly.
        assert rc == 0 and run('write') == 0 and not journal.exists()
        assert rollback.read_bytes() == restore.read_bytes()
        for entry in cache.iterdir():
            if not entry.name.startswith('last_'):
                entry.unlink()
        return rollback.is_file() and rollback.read_bytes() == restore.read_bytes()
    if fault == 'partial-hardlink':
        assert rollback.read_bytes()==b'previous' and not partial.exists()
        fault = 'clean'
    if fault == 'data-stage-link':
        return rc != 0 and not journal.exists() and dst.read_bytes()==b'previous' and all(f.read_bytes()==original for f in files)
    if fault in ('data-stage-damage','data-stage-ok'):
        assert rc == 0 and replacement.read_bytes()==b'restore' and dst.read_bytes()==b'previous'
        (root/'cp').write_text('#!/bin/sh\nexit 1\n')
        (root/'cp').chmod(0o755)
        if fault == 'data-stage-damage':
            replacement.write_bytes(b'bad')
            return run('write') != 0 and dst.read_bytes()==b'previous' and all(f.read_bytes()==original for f in files)
        return run('write') == 0 and dst.read_bytes()==b'restore' and not replacement.exists() and not journal.exists()
    if fault == 'invalid-existing':
        return rc != 0 and journal.read_bytes()==b'5.4-rootfree' and all(f.read_bytes()==original for f in files)
    if fault == 'lost-publication':
        assert rc != 0 and not journal.exists() and all(f.read_bytes()==original for f in files)
        (root/'mv').unlink()
        rc = run('prepare')
        fault = 'clean'
    if fault.endswith(('-directory','-link')) and fault != 'late-directory':
        return rc != 0 and not (cache/'absent').exists() and all(f.read_bytes()==original for f in files)
    assert rc == 0
    if fault in ('published-wrong','published-damaged','pending-damaged'):
        pending = cache/'k4-rootfree-next-restore.zip'
        pending.rename(rollback)
        if fault == 'published-wrong':
            rollback.write_bytes(b'wrong version')
        elif fault == 'published-damaged':
            assert run('prepare') == 0 and not pending.exists()
            rollback.write_bytes(b'damaged after retry preparation')
        else:
            pending.write_bytes(b'bad replacement')
        return run('write') != 0 and journal.is_file() and all(f.read_bytes()==original for f in files)
    if fault in ('cache-full','data-full','cache-damaged','cache-linked'):
        # No room for a second rollback copy. Never fill the host filesystem.
        (root/'cp').write_text('#!/bin/sh\nexit 1\n')
        (root/'cp').chmod(0o755)
        staged = cache/'k4-rootfree-next-restore.zip'
        if fault == 'data-full':
            dst = root/'data/ota_package/kernel-5.4-restore.zip'
            dst.parent.mkdir(parents=True)
            dst.write_bytes(restore.read_bytes())
        else:
            rollback.write_bytes(b'previous')
            if fault == 'cache-damaged':
                staged.write_bytes(b'wrong')
            if fault == 'cache-linked':
                staged.unlink()
                staged.symlink_to(restore)
            rc = run('prepare')
            assert rollback.read_bytes()==b'previous' and journal.is_file()
            if fault != 'cache-full':
                return rc != 0 and all(f.read_bytes()==original for f in files)
            if rc != 0:
                return False
        fault = 'clean'
    if fault == 'sync-error':
        (root/'sync').write_text('#!/bin/sh\nexit 1\n')
    if fault == 'ignored-removal':
        (root/'rm').write_text('#!/bin/sh\nexit 0\n')
        (root/'rm').chmod(0o755)
    if fault == 'no-newline':
        journal.write_bytes(b'5.4-rootfree')
    if fault == 'extra-newline':
        journal.write_bytes(b'5.4-rootfree\n\n')
    if fault == 'stale-journal':
        journal.write_text('other')
    if fault == 'pipe-journal':
        journal.unlink()
        os.mkfifo(journal)
    if fault in ('rollback-read', 'boot-read', 'boot-no-output'):
        target = files[-1] if fault.startswith('boot-') else cache/'k4-rootfree-next-restore.zip'
        checksum = root/'sha256sum'
        emit = '' if fault == 'boot-no-output' else 'command "$REAL_SHA" "$@"'
        env['REAL_SHA'] = subprocess.check_output(['sh','-c','command -v sha256sum'], text=True).strip()
        checksum.write_text(f"""#!/bin/sh
if [ "$1" = "{target}" ]; then
    {emit}
    exit 1
fi
exec "$REAL_SHA" "$@"
""")
        checksum.chmod(0o755)
        rc = run('write')
        if rc == 0 or not journal.is_file() or any(f.read_bytes() != original for f in files):
            return False
        checksum.unlink()
        fault = 'clean'
    if fault in ('mixed-retry', 'already-written'):
        ready = (1,) if fault == 'mixed-retry' else (0, 1, 2)
        for i in ready:
            files[i].write_bytes(bytes([65+i])*size)
        copies = root/'copies'
        copies.touch()
        writer = root/'dd'
        writer.write_text(f"""#!/bin/sh
echo "${{2##*/}}" >> "{copies}"
exec /usr/bin/dd "$@"
""")
        writer.chmod(0o755)
        rc = run('write')
        return (rc == 0 and not journal.exists() and rollback.read_bytes()==b'restore'
                and copies.read_text().splitlines() == [p for i,p in enumerate(parts) if i not in ready]
                and all(f.read_bytes()==bytes([65+i])*size for i,f in enumerate(files)))
    if fault in ('same-device', 'same-symlink'):
        # Boot and vendor_boot have equal capacity on A528B. Size alone
        # cannot establish that recovery resolved distinct destinations.
        files[-1].unlink()
        if fault == 'same-symlink':
            files[-1].symlink_to(files[0])
        else:
            files[-1].hardlink_to(files[0])
        rc = run('write')
        print(fault, 'write', rc, 'pending', journal.exists())
        if rc == 0 or not journal.exists() or any(f.read_bytes() != original for f in files):
            return False
        files[-1].unlink()
        files[-1].write_bytes(original)
        fault = 'clean'
    if fault == 'manifest-offline':
        # The manifest was readable at preflight but disappears after the
        # first write. The remaining reads must use the verified snapshot.
        writer = root/'dd'
        env['REAL_DD'] = subprocess.check_output(['sh','-c','command -v dd'], text=True).strip()
        writer.write_text(f"""#!/bin/sh
"$REAL_DD" "$@" || exit 1
if [ -f "{manifest}" ]; then mv "{manifest}" "{manifest}.offline"; fi
""")
        writer.chmod(0o755)
        rc = run('write')
        print('after manifest loss', rc, [f.read_bytes()[:1] for f in files])
        return (rc == 0 and not manifest.exists() and not journal.exists()
                and rollback.read_bytes() == b'restore'
                and all(f.read_bytes()==bytes([65+i])*size for i,f in enumerate(files)))
    if fault == 'late-directory':
        rollback.mkdir()
    if fault == 'missing':
        files[-1].unlink()
    if fault == 'resized':
        files[-1].write_bytes(b'old')
    if fault == 'swapped':
        parts.reverse()
    try:
        rc = run('write')
    finally:
        if fault == 'swapped':
            parts.reverse()
    if fault in ('sync-error','ignored-removal'):
        assert rc != 0 and journal.read_bytes()==b'5.4-rootfree\n' and rollback.read_bytes()==b'restore'
        if fault == 'sync-error':
            (root/'sync').write_text('#!/bin/sh\nexit 0\n')
        else:
            (root/'rm').unlink()
        assert run('prepare') == 0
        rc = run('write')
        fault = 'clean'
    if fault == 'clean':
        return (rc == 0 and rollback.read_bytes()==b'restore' and not journal.exists()
                and all(f.read_bytes()==bytes([65+i])*size for i,f in enumerate(files)))
    return rc != 0 and (journal.is_file() or journal.is_fifo()) and all(f.read_bytes()==original for f in files[:2])


failed = []
for case in ['aftermath','legacy-full','same-device','same-symlink','manifest-offline','same-build','old-build','changed-after-prepare','mixed-retry','already-written','rollback-read','boot-read','boot-no-output','clean','partial-link','partial-directory','partial-hardlink','data-stage-link','data-stage-damage','data-stage-ok','published-wrong','published-damaged','pending-damaged','invalid-existing','cache-full','data-full','cache-damaged','cache-linked','rollback-link','journal-link','rollback-directory','journal-directory','next-directory','late-directory','missing','resized','swapped','stale-journal','pipe-journal','lost-publication','sync-error','ignored-removal','no-newline','extra-newline']:
    with tempfile.TemporaryDirectory() as td:
        ok = exercise(Path(td),case)
    print(case,'PASS' if ok else 'FAIL')
    if not ok:
        failed.append(case)
if failed:
    raise SystemExit(1)
