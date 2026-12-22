"""Generate the updater-script with the real installer/customize.sh and replay its cleanup on plain directories."""
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import zipfile

here = Path(__file__).resolve()
src = Path(os.environ.get('K4_SRC') or here.parents[5])
customize = (src / 'target/a52sxq/installer/customize.sh').read_text()
section = customize[customize.index('# De-Googled variant (target'):]
entry = 'META-INF/com/google/android/updater-script'
FULL = '# --- Start patching dynamic partitions ---'
EARLY = '# --- Before incremental source verification ---'
# where the images ship them (read from the APK manifests, not from customize.sh)
WHERE = {'com.google.android.gms': 'product/apex/com.google.android.gmssystem.prodvic.apex',
         'com.android.vending': 'product/priv-app/Phonesky/Phonesky.apk',
         'com.google.android.apps.photos': 'product/app/Photos/Photos.apk',
         'com.google.android.as': 'product/priv-app/AndroidSystemIntelligence/AndroidSystemIntelligence.apk',
         'com.google.android.gsf': 'system/system/system_ext/priv-app/GoogleServicesFramework/GoogleServicesFramework.apk'}
SHIPPED = list(WHERE)
failed = []


def check(name, ok, detail=''):
    print(('PASS ' if ok else 'FAIL ') + name + ('' if ok else f'  {detail}'))
    if not ok:
        failed.append(name)


def generate(root, incremental=False, disabled=False, new_ships=()):
    """The updater-script a build gets: the real tail of customize.sh over a skeleton of the builder's script."""
    tree = root / 'src'
    (tree / 'target/a52sxq/patches/degoogle').mkdir(parents=True)
    if disabled:
        (tree / 'target/a52sxq/patches/degoogle/disable').touch()
    work = root / 'work'
    (work / 'system/system').mkdir(parents=True)
    (work / 'system/system/build.prop').write_text('ro.build.version.rom_variant=degoogled\n')
    for p in new_ships:
        (work / WHERE[p]).parent.mkdir(parents=True, exist_ok=True)
        (work / WHERE[p]).touch()
    out = root / 'zip'
    (out / entry).parent.mkdir(parents=True)
    lines = [EARLY, '# --- Before incremental cache check ---'] if incremental else []
    lines += [FULL, 'update_dynamic_partitions(package_extract_file("dynamic_partitions_op_list"));']
    for image in ('boot', 'vendor_boot', 'dtbo'):
        (out / f'{image}.img').write_bytes(image.encode())
        lines.append(f'package_extract_file("{image}.img", "/dev/block/bootdevice/by-name/{image}");')
    lines.append('set_progress(1.000000);')
    (out / entry).write_text('\n'.join(lines) + '\n')
    subprocess.run(['bash', '-c', 'set -e\nLOG() { :; }\nLOGE() { echo "$1"; }\nrun() {\n' + section + '\n}\nrun'], check=True,
                   env={**os.environ, 'SRC_DIR': str(tree), 'TARGET_CODENAME': 'a52sxq', 'TMP_DIR': str(out),
                        'WORK_DIR': str(work), 'BUILD_INFO': 'super_partition_size=1'})
    return out, (out / entry).read_text()


class Phone:
    def __init__(self, root, out, script):
        self.root, self.out, self.script = root, out, script
        for d in ('data/app', 'data/apex/active', 'tmp', 'dev/block/mapper', 'bin'):
            (root / d).mkdir(parents=True, exist_ok=True)
        # mount: the "block device" is a directory, its content appears on the mount point
        (root / 'mounts').touch()
        self.tool('mount', '[ "$2" = erofs ] || exit 1\nfor a; do d=$m; m=$a; done\ncp -a "$d/." "$m/" && '
                  'echo "dev $m erofs ro 0 0" >> %s/mounts' % root)
        self.tool('umount', 'rm -rf "$1" && mkdir "$1"')
        self.tool('getprop', ':')
        self.tool('sync', ':')
        self.session = 0

    def tool(self, name, body):
        (self.root / 'bin' / name).write_text('#!/bin/sh\n' + body + '\n')
        (self.root / 'bin' / name).chmod(0o755)

    def system(self, kind):
        mapper = self.root / 'dev/block/mapper'
        for part in ('product', 'system'):
            if (mapper / part).exists():
                shutil.rmtree(mapper / part)
        if kind == 'absent':
            return
        for part in ('product', 'system'):
            (mapper / part).mkdir()
        if kind == 'broken':
            return
        files = ['product/etc/build.prop', 'system/system/build.prop']
        files += {'google': [WHERE[p] for p in SHIPPED],
                  'google-no-photos': [WHERE[p] for p in SHIPPED if p != 'com.google.android.apps.photos'],
                  'stock': ['product/priv-app/GmsCore/GmsCore.apk', 'product/priv-app/Phonesky/Phonesky.apk'],
                  'microg-rom': ['product/priv-app/GmsCore/GmsCore.apk'],
                  'degoogled': []}[kind]
        for f in files:
            (mapper / f).parent.mkdir(parents=True, exist_ok=True)
            (mapper / f).touch()

    def install(self, *packages):
        """What Android does: every installed copy gets a new random directory."""
        made = []
        for p in packages:
            self.session += 1
            d = self.root / f'data/app/~~s{self.session}==/{p}-r{self.session}=='
            d.mkdir(parents=True)
            (d / 'base.apk').touch()
            made.append(d)
        return made

    def apex(self, version):
        f = self.root / f'data/apex/active/com.google.android.gmssystem@{version}.apex'
        f.touch()
        return f

    def calls(self, part):
        words = re.compile(r'run_program\("/system/bin/sh",\s*(.*?)\)(?=\s*(?:==|;))', re.S)
        for m in words.finditer(part):
            args = re.findall(r'"((?:[^"\\]|\\.)*)"', m[1])
            if re.search(r'com\.google|degoogle', ' '.join(args)):
                yield args

    def local(self, text):
        return re.sub(r'(?<![\w.}])/(data|tmp|dev/block)(?=[/\s"\'*;]|$)', lambda m: f'{self.root}/{m[1]}', text,
                      flags=re.M).replace('/proc/mounts', f'{self.root}/mounts')

    def sh(self, args):
        if args[0] == '-c':
            argv = ['sh', '-c', self.local(args[1].replace('\\$', '$'))]
        else:
            for name, to in re.findall(r'package_extract_file\("([^"]+)", "(/tmp/k4-degoogle[^"]*)"\)', self.script):
                (self.root / to[1:]).write_text(self.local((self.out / name).read_text())
                                                 if name.endswith('.sh') else (self.out / name).read_text())
            argv = ['sh', self.local(args[0]), *[self.local(a) for a in args[1:]]]
        return subprocess.run(argv, env={**os.environ, 'PATH': f'{self.root}/bin:{os.environ["PATH"]}'}).returncode

    def flash(self, stop_before_end=False, data=True):
        """One install: what runs before the first write, the write, then (unless it stops) what runs after."""
        if not data:
            return []
        first = self.script.index('update_dynamic_partitions(')
        codes = [self.sh(a) for a in self.calls(self.script[:first])]
        self.system('degoogled')
        if not stop_before_end:
            codes += [self.sh(a) for a in self.calls(self.script[first:])]
        return codes

    def state(self):
        f = self.root / 'tmp/k4-degoogle.prop'
        return f.read_text().strip() if f.exists() else ''

    def record(self):
        return (self.root / 'data/k4-degoogle-cleanup.list').exists()


with tempfile.TemporaryDirectory() as temp:
    temp = Path(temp)
    out, script = generate(temp / 'build')
    n = 0

    def phone(kind):
        global n
        n += 1
        p = Phone(temp / f'phone{n}', out, script)
        p.system(kind)
        return p

    for kind, shipped, apexed in (('google', SHIPPED, True),
                                  ('stock', ['com.google.android.gms', 'com.android.vending'], False),
                                  ('google-no-photos', [p for p in SHIPPED if 'photos' not in p], True),
                                  ('microg-rom', ['com.google.android.gms'], False)):
        p = phone(kind)
        copies = dict(zip(SHIPPED, p.install(*SHIPPED)))
        own, apex = p.install('org.example.keep', 'com.google.android.as.other'), p.apex(1)
        p.flash()
        for name, d in copies.items():
            check(f'{kind}: {name} {"shipped, removed" if name in shipped else "not shipped, kept"}',
                  d.exists() != (name in shipped))
        check(f'{kind}: other apps kept, data apex follows the shipped apex, no record left',
              all(d.exists() for d in own) and apex.exists() != apexed and not p.record())
        mine = p.install('com.google.android.gms', 'com.google.android.apps.photos')
        p.flash()
        check(f'{kind}: the next de-Googled update keeps microG and Photos', all(d.exists() for d in mine))

    # Google -> de-Googled -> Google -> de-Googled: each switch acts only on what the replaced image shipped
    p = phone('google-no-photos')
    updated = p.install('com.google.android.gms', 'com.android.vending')
    photos = p.install('com.google.android.apps.photos')[0]
    p.flash()
    check('switch 1 removes the Google copies, keeps the sideloaded Photos',
          not any(d.exists() for d in updated) and photos.exists())
    microg = p.install('com.google.android.gms')[0]
    for _ in range(2):
        p.flash()
    check('phase 1: microG and Photos survive de-Googled updates', microg.exists() and photos.exists())
    shutil.rmtree(microg, ignore_errors=True)  # the Google build brings its own GMS; Play updates it, Photos too
    p.system('google')
    updated = p.install('com.google.android.gms', 'com.google.android.apps.photos', 'com.android.vending')
    p.flash()
    check('switch 2 removes what that Google image shipped', not any(d.exists() for d in updated))
    mine = p.install('com.google.android.gms', 'com.google.android.apps.photos')
    p.flash()
    check('phase 2: microG and Photos survive de-Googled updates', all(d.exists() for d in mine))

    # a Google build has no cleanup step: a record left by a stopped flash survives it and must stay harmless
    p = phone('google')
    p.install('com.google.android.gms')
    p.flash(stop_before_end=True)
    check('stopped flash leaves a record', p.record())
    shutil.rmtree(p.root / 'data/app', ignore_errors=True)  # Google build flashed, user back and forth; all new directories
    p.system('degoogled')
    mine = p.install('com.google.android.gms', 'com.google.android.apps.photos')
    p.flash()
    check('a stale record left across a Google build is not trusted for new copies',
          all(d.exists() for d in mine) and not p.record())

    p = phone('google')
    old = p.install('com.google.android.gms', 'com.google.android.gsf')
    p.flash(stop_before_end=True)
    (p.root / 'dev/block/mapper/product').rename(p.root / 'new-product')
    p.system('google')  # product already new and empty, system still the old one
    shutil.rmtree(p.root / 'dev/block/mapper/product')
    (p.root / 'new-product').rename(p.root / 'dev/block/mapper/product')
    p.flash()
    check('retry over a half-written system keeps the first decision', not any(d.exists() for d in old))

    kept_out, keeps = generate(temp / 'keeps', new_ships=['com.android.vending'])
    p = Phone(temp / 'keeps-phone', kept_out, keeps)
    p.system('google')
    vending, gms = p.install('com.android.vending', 'com.google.android.gms')
    p.flash()
    check('a package the new image still ships keeps its copy', vending.exists() and not gms.exists())

    for kind in ('degoogled', 'broken', 'absent'):
        p = phone(kind)
        mine = p.install(*SHIPPED)
        p.flash()
        check(f'installed system {kind}: keeps the user apps', all(d.exists() for d in mine))
        if kind in ('broken', 'absent'):
            check(f'installed system {kind}: reported as unknown', p.state() == 'state=unknown', p.state())

    p = phone('google')
    old = p.install(*SHIPPED)
    p.flash(stop_before_end=True)
    check('stopped flash has deleted nothing yet', all(d.exists() for d in old))
    p.flash()
    check('retry over the new system still removes', not any(d.exists() for d in old) and not p.record())
    mine = p.install('com.google.android.gms')
    p.flash()
    check('update after the retry keeps microG', all(d.exists() for d in mine))

    p = phone('google')
    old = p.install('com.google.android.gms')
    p.flash(stop_before_end=True)
    p.system('broken')
    p.flash()
    check('retry with an unreadable half-written system still removes', not old[0].exists())

    p = phone('google')
    p.install('com.google.android.gms')
    p.flash(stop_before_end=True)
    p.system('google')  # back on a Google build, which updated its packages
    shutil.rmtree(p.root / 'data/app', ignore_errors=True)
    newer = p.install('com.google.android.gms')
    p.flash()
    check('a stale record over a Google system: its current copies go', not newer[0].exists())

    p = phone('google')
    old = p.install('com.google.android.gms')
    p.flash(data=False)
    check('/data not mounted: nothing touched', old[0].exists() and not p.record())
    calls = re.findall(r'^.*k4-degoogle\.sh.*$', script, re.M)
    guards = [line for line in script.splitlines() if line.startswith('if is_mounted("/data") && run_program(')]
    check('every cleanup call sits behind the writable /data guard', len(guards) == 2 and len(calls) == 3,
          (len(guards), len(calls)))

    p = phone('google')
    p.install('com.google.android.gms')
    p.tool('umount', 'exit 1')  # stays mounted
    check('a product partition that stays mounted stops the flash', any(p.flash(stop_before_end=True)))

    p = phone('google')
    p.install('com.google.android.gms')
    p.tool('mv', 'exit 1')
    check('a record that cannot be written stops the flash', any(p.flash(stop_before_end=True)))

    p = phone('google')
    p.install('com.google.android.gms')
    (p.root / 'data/k4-degoogle-cleanup.list.all').mkdir()  # the scan cannot be written, as on a full /data
    p.tool('umount', 'echo "$1" >> %s/umounts; rm -rf "$1" && mkdir "$1"' % p.root)
    check('a scan that cannot be written stops the flash', any(p.flash(stop_before_end=True)))
    released = (p.root / 'umounts').read_text().split() if (p.root / 'umounts').exists() else []
    check('and releases the installed partitions, or no retry in this recovery session can resize them',
          sorted(Path(m).name for m in released) == ['product', 'system'], released)

    _, incremental = generate(temp / 'delta', incremental=True)
    for name, text, start in (('full', script, FULL), ('incremental', incremental, EARLY)):
        check(f'{name}: plan is before any write, apply after the last',
              -1 < text.find(start) < text.find('"plan"') < text.find('update_dynamic_partitions(')
              < text.rfind('package_extract_file("dtbo.img"') < text.find('"apply"'))

    # The real recovery updater parses the whole script before it runs any of it.
    updater = src / 'prebuilts/bootable/deprecated-ota/updater'
    if shutil.which('qemu-aarch64'):
        for name, text in (('full', script), ('incremental', incremental)):
            z = temp / f'{name}.zip'
            with zipfile.ZipFile(z, 'w') as archive:
                archive.writestr(entry, f'if "a" == "b" then\n{text}\nendif;\nui_print("PARSED");')
            run = subprocess.run(['qemu-aarch64', updater, '3', '1', str(z)], cwd=temp, timeout=30,
                                 stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
            check(f'{name}: the recovery updater parses the script', run.returncode == 0 and b'PARSED' in run.stdout,
                  run.stdout[-300:])
    else:
        print('SKIPPED PART: qemu-aarch64 missing, updater-script not parsed')

    out3, plain = generate(temp / 'google-build', disabled=True)
    check('Google build: no cleanup in the script or the zip',
          'degoogle' not in plain and '/data/app' not in plain and not (out3 / 'degoogle').exists())

print('degoogle cleanup:', f'{len(failed)} FAILED' if failed else 'all passed')
raise SystemExit(1 if failed else 0)
