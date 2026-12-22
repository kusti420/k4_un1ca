"""Replay cache cleanup from the OTA shell and both packaged writers in private fixtures."""
import hashlib
from pathlib import Path
import subprocess
import tempfile
import zipfile

src = Path(__file__).resolve().parents[1]
ota = (src/'twrp/keep-kernel.sh').read_text()
parts = ('boot', 'vendor_boot', 'dtbo')
failures = total = 0


def body(script, name):
    start = script.index('\n'+name+'() {')
    return script[start:script.index('\n}', start)+2]+'\n'


def fixture(root, name):
    path = root/name
    path.mkdir()
    (path/'info.txt').write_text('kernel: Linux version 5.4.302\nformat: pack\n')
    rows = []
    for part in parts:
        (path/(part+'.img.a52pack')).write_text(part)
        rows.append(hashlib.sha256(part.encode()).hexdigest()+'  '+part+'.img\n')
    (path/'SHA256SUMS').write_text(''.join(rows))
    return path


for variant in ('6.12','6.12-susfs'):
    with zipfile.ZipFile(next((src/'prebuilt'/variant).glob('*.zip'))) as z:
        writer = z.read('META-INF/com/google/android/update-binary').decode()
    for old, new in [('20261220-100000','20261221-100000'), ('20261220-100000','20261219-100000'),
                     ('backup','20261221-100000'), ('backup-9','backup-10')]:
        for case in ('abort','no-new','damaged','missing','complete'):
            with tempfile.TemporaryDirectory() as tmp:
                cache = Path(tmp)/'cache'
                root = cache/'a52s-k612-backup'
                root.mkdir(parents=True)
                previous = fixture(root, old)
                latest = fixture(root, new)
                unrelated = root/'other'
                unrelated.mkdir()
                (unrelated/'info.txt').touch()
                outside = Path(tmp)/'external'
                fixture(Path(tmp),'external')
                (root/'backup-33').symlink_to(outside)
                if 'prune_backups "' in ota:
                    subprocess.run(['sh','-c','CACHE=$1\nlog() { :; }\n'+body(ota,'prune_backups')+
                                    'prune_backups a52s-k612-backup','test',str(cache)],check=True)
                prior = all(p.is_dir() for p in (previous,latest))
                success = case=='complete'
                if case != 'abort':
                    fresh = latest if case=='no-new' else fixture(root,'20251111-100000')
                    if case=='damaged':
                        (fresh/'boot.img.a52pack').write_text('bad')
                    if case=='missing':
                        (fresh/'SHA256SUMS').unlink()
                    if '\ncommit_cache_backup() {' in writer:
                        assert '\nPHASE=done\ncommit_cache_backup\n' in writer
                        assert (src/'twrp/cache-backup.sh').read_text() in writer
                        assert writer.count('NEW_CACHE_SET=') == 2
                        assert '\nNEW_CACHE_SET=""\n' in writer
                        assert 'BK_OK=1\n\t\t[ "$loc" = /cache ] && NEW_CACHE_SET=$d' in body(writer,'do_backup_ak')
                        helpers = writer[writer.index('\nset_sha()'):writer.index('\nbk_write()')]
                        script = helpers+body(writer,'commit_cache_backup').replace('/cache/',str(cache)+'/')
                        subprocess.run(['sh','-c',script+r"""
set -f
W=$1 LOG=$1/log BK_DIR=$2 NEW_CACHE_SET=$3 BK_OK=1 MODE=ak
PARTS="boot vendor_boot dtbo"
for p in $PARTS; do digest=$(printf %s "$p"|sha256sum); eval "CUR_$p=\${digest%% *}"; done
ak() { digest=$(sha256sum < "$2") || return 1; echo "sha256=${digest%% *}"; }
kv() { sed -n "s/^$1=//p" "$2"; }
log() { :; }
commit_cache_backup
""",'test',tmp,str(fresh),'' if case=='no-new' else str(fresh)],check=True)
                        assert fresh.is_dir()
                ok = (prior and previous.exists()!=success and latest.exists()!=success and
                      unrelated.exists() and outside.exists() and (root/'backup-33').is_symlink())
                total += 1
                if not ok:
                    print('FAIL',variant,old,new,case)
                    failures += 1
print(total,'checks',failures,'failed')
raise SystemExit(bool(failures))
