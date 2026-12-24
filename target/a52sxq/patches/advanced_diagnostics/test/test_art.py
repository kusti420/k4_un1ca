#!/usr/bin/env python3
"""Host test of the export's compiler status lines (K4Art), real source against a fake dumpsys.
Run under fair-run 1 1. K4_ART_FIXTURES=DIR also reads saved dumps of real phones."""
import os
from pathlib import Path
import subprocess
import tempfile

SRC = Path(__file__).resolve().parents[1] / 'src/settings/K4Art.java'
PKG = 'com.samsung.android.settings.extended.ui'
STUBS = {
    'android/content/Context': 'package android.content; public class Context {'
        ' public android.content.pm.PackageManager getPackageManager(){return new android.content.pm.PackageManager();} }',
    'android/content/pm/PackageManager': '''package android.content.pm;
public class PackageManager {
    public java.util.List<PackageInfo> getInstalledPackages(int flags) {
        try {
            java.util.List<PackageInfo> out = new java.util.ArrayList<>();
            for (String line : java.nio.file.Files.readAllLines(java.nio.file.Paths.get(System.getProperty("installed")))) {
                if (line.equals("!denied")) throw new SecurityException("PRIVATE com.planted.secretapp");
                String[] f = line.split(" ");
                PackageInfo p = new PackageInfo(); p.packageName = f[0];
                p.applicationInfo = new ApplicationInfo(); p.applicationInfo.flags = f[1].equals("s") ? 1 : 0;
                out.add(p);
            }
            return out;
        } catch (java.io.IOException e) { throw new RuntimeException(e); }
    }
}''',
    'android/content/pm/PackageInfo': 'package android.content.pm; public class PackageInfo { public String packageName; public ApplicationInfo applicationInfo; }',
    'android/content/pm/ApplicationInfo': 'package android.content.pm; public class ApplicationInfo { public static final int FLAG_SYSTEM=1; public int flags; }',
}
CHECK = f'''package {PKG};
public class Check {{ public static void main(String[] a) {{
    K4Art.boxMillis = Long.parseLong(a[1]);
    System.out.print(K4Art.summary(new android.content.Context(), new java.io.File(a[0])));
}} }}
'''
KEYS = ('art_systemui', 'art_launcher', 'art_settings', 'art_system_apps', 'art_user_apps')
UNKNOWN = ''.join(k + '=unknown\n' for k in KEYS)


def counts(**n):
    return ','.join(f'{w}:{n.get(w.replace("-", "_"), 0)}'
                    for w in ('verify', 'speed-profile', 'speed', 'run-from-apk', 'other', 'unknown'))


def block(name, *files):
    out = f'  [{name}]\n'
    for path, status in files:
        out += (f'    path: {path}\n      arm: [status=speed] [reason=x]\n'
                f'      arm64: [status={status}] [reason=x] [primary-abi]\n        [location is x]\n')
    return out


HEALTHY = 'Dexopt state:\n' + ''.join((
    block('android'),
    block('com.android.settings', ('/system/priv-app/S/S.apk', 'speed-profile')),
    # base counts, the split does not
    block('com.android.systemui', ('/system_ext/priv-app/U/U.apk', 'speed'), ('/system_ext/priv-app/U/split.apk', 'verify')),
    # an updated system app: the copy in use, still a system app
    block('com.google.updated', ('/data/app/~~a==/com.google.updated-1/base.apk', 'verify')),
    block('com.overlay', ('/vendor/overlay/o.apk', 'unknown')),
    block('com.planted.secretapp', ('/data/app/~~b==/com.planted.secretapp-2/base.apk', 'run-from-apk-fallback')),
    '    known secondary dex files:\n      /data/user_de/0/x.apk (public)\n'
    '        arm64: [status=speed] [reason=x] [primary-abi]\n',
    block('com.sec.android.app.launcher', ('/system/priv-app/L/L.apk', 'speed-profile')),
    block('zz.last', ('/data/app/~~c==/zz.last-3/base.apk', 'space-profile')),
))
INSTALLED = ''.join(f'{n} {k}\n' for n, k in (
    ('android', 's'), ('com.android.settings', 's'), ('com.android.systemui', 's'), ('com.google.updated', 's'),
    ('com.overlay', 's'), ('com.planted.secretapp', 'u'), ('com.sec.android.app.launcher', 's'), ('zz.last', 'u')))
WANT = ('art_systemui=speed\nart_launcher=speed-profile\nart_settings=speed-profile\n'
        f'art_system_apps={counts(verify=1, speed_profile=2, speed=1, unknown=1)}\n'
        f'art_user_apps={counts(run_from_apk=1, other=1)}\n')


def main():
    with tempfile.TemporaryDirectory() as directory:
        tmp = Path(directory)
        sources = []
        for name, body in {**STUBS, PKG.replace('.', '/') + '/Check': CHECK}.items():
            path = tmp / 'src' / (name + '.java')
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(body)
            sources.append(str(path))
        subprocess.run(['javac', '--release', '11', '-d', str(tmp / 'out'), *sources, str(SRC)], check=True, timeout=120)
        dumpsys = tmp / 'root/system/bin/dumpsys'
        dumpsys.parent.mkdir(parents=True)

        def run(dump, installed=INSTALLED, script=None, box=20000):
            (tmp / 'dump').write_text(dump)
            (tmp / 'installed').write_text(installed)
            dumpsys.write_text('#!/bin/sh\n' + (script or f'[ "$*" = "-t 8 package dexopt" ] && exec cat "{tmp}/dump"'))
            dumpsys.chmod(0o755)
            out = subprocess.run(['java', f'-Dinstalled={tmp}/installed', '-cp', str(tmp / 'out'), PKG + '.Check',
                                  str(tmp / 'root'), str(box)], check=True, capture_output=True, text=True, timeout=60).stdout
            assert 'planted' not in out and 'zz.last' not in out, out
            return out

        def expect(want, *args, **kwargs):
            got = run(*args, **kwargs)
            assert got == want, f'{args[0][-200:]!r}\n{got}\nwanted\n{want}'

        expect(WANT, HEALTHY)
        for tail in ('\nPackage Usage Scores:\n  com.android.settings - 1.0\n\nCurrent GC: X\n',
                     '\nSPEG state:\n  Event #1: [a.b]\n'):
            expect(WANT, HEALTHY + tail)
        # no primary-ABI line on the base: neither a split nor a secondary dex file stands in for it
        base = '    path: /system/priv-app/L/L.apk\n      arm: [status=speed] [reason=x]\n'
        for later in ('    path: /system/priv-app/L/split.apk\n', '    known secondary dex files:\n      /data/x.apk\n'):
            got = run('Dexopt state:\n' + block('android', ('/system/a.apk', 'verify'))
                      + '  [com.sec.android.app.launcher]\n' + base + later
                      + '        arm64: [status=speed] [reason=x] [primary-abi]\n' + block('zz.last'))
            assert 'art_launcher=unknown\n' in got and 'speed:0' in got, got
        # cut in the middle of a package: mid line, and on a line end before the last package
        middle = HEALTHY.index('com.planted.secretapp-2') + 10
        expect(UNKNOWN, HEALTHY[:middle])
        expect(UNKNOWN, HEALTHY[:HEALTHY.index('\n', middle) + 1])
        for marker in ("*** SERVICE 'package' DUMP TIMEOUT (8000ms) EXPIRED ***",
                       'Error dumping service info status_t: FAILED_TRANSACTION package'):
            expect(UNKNOWN, HEALTHY + marker + '\n')
        # refused
        expect(UNKNOWN, 'Permission Denial: can\'t dump PackageManager from from pid=1, uid=1000\n')
        expect(UNKNOWN, HEALTHY, script=f'cat "{tmp}/dump"; exit 20')
        expect(UNKNOWN, HEALTHY, installed='!denied\n')
        # missing source, empty, too large, late
        expect(UNKNOWN, HEALTHY, script='exit 0')
        expect(UNKNOWN, 'Dexopt state:\n' + block('zz.last'))
        expect(UNKNOWN, HEALTHY + 'x' * (8 * 1024 * 1024) + '\n')
        expect(UNKNOWN, HEALTHY, script=f'cat "{tmp}/dump"; exec sleep 30', box=1500)
        dumpsys.unlink()
        (tmp / 'root/system/bin').rmdir()
        out = subprocess.run(['java', f'-Dinstalled={tmp}/installed', '-cp', str(tmp / 'out'), PKG + '.Check',
                              str(tmp / 'root'), '20000'], check=True, capture_output=True, text=True, timeout=60).stdout
        assert out == UNKNOWN, out
        dumpsys.parent.mkdir()

        saved = os.environ.get('K4_ART_FIXTURES')
        for name, want in (('art-good-223.txt', ('speed', 'speed-profile', 'speed-profile')),
                           ('art-lost-1212.txt', ('verify', 'verify', 'run-from-apk'))) if saved else ():
            # saved as "pm art dump": the same text without the service's heading and indent
            text = 'Dexopt state:\n' + ''.join('  ' + line + '\n' for line in (Path(saved) / name).read_text().splitlines())
            names = [line.strip()[1:-1] for line in text.splitlines() if line.startswith('  [') and line.endswith(']')]
            got = run(text, ''.join(f'{n} s\n' for n in names))
            assert got.splitlines()[:3] == [f'{k}={v}' for k, v in zip(KEYS, want)], got
            print(name + ':\n' + got, end='')
    print('K4Art: status, limits and privacy pass')


if __name__ == '__main__':
    main()
