"""Everything the renderer needs, once, in its cache: Robolectric, the ROM's fonts, an APK with the app's real resources."""
import hashlib, shutil, subprocess, sys, zipfile
from pathlib import Path

cache, rom, apk, pkg, sdk = map(str, sys.argv[1:])
cache, rom, apk, sdk = Path(cache), Path(rom), Path(apk), Path(sdk)
for need in (rom / 'etc/fonts.xml', apk):
    if not need.exists():
        sys.exit(f'viewshot: {need} is missing (K4_TREE needs a finished build)')

maven = cache / 'maven'
if not (maven / 'done').exists():
    maven.mkdir(parents=True, exist_ok=True)
    (maven / 'settings.gradle').write_text("rootProject.name='viewshot'\n")
    (maven / 'build.gradle').write_text('''plugins { id 'java' }
repositories { google(); mavenCentral() }
configurations { fw { transitive=false } }
dependencies {
  implementation 'org.robolectric:robolectric:4.18.1'
  implementation 'junit:junit:4.13.2'
  fw 'org.robolectric:android-all-instrumented:17-robolectric-16653203-i7'
}
tasks.register('libs', Copy) { from configurations.runtimeClasspath; into 'libs' }
tasks.register('fwk', Copy) { from configurations.fw; into 'fw' }
''')
    subprocess.run(['gradle', '--no-daemon', '--max-workers=2', '-q', 'libs', 'fwk'], cwd=maven, check=True, stdout=sys.stderr)
    (maven / 'done').write_text('')

def stamp(*files):
    return hashlib.sha256(''.join(f'{f}{f.stat().st_size}{f.stat().st_mtime_ns}' for f in files).encode()).hexdigest()[:12]

# Robolectric's runtime with the ROM's fonts in place of its own, so that every width is the phone's
runtime = next(maven.glob('libs/nativeruntime-dist-compat-*.jar'))
fonts = cache / f'runtime-{stamp(rom / "etc/fonts.xml", runtime)}.jar'
if not fonts.exists():
    part = fonts.with_suffix('.part')
    with zipfile.ZipFile(runtime) as src, zipfile.ZipFile(part, 'w', zipfile.ZIP_STORED) as dst:
        for i in src.infolist():
            if not i.filename.startswith('fonts/') and ('native/' not in i.filename or 'linux/x86_64' in i.filename):
                dst.writestr(i.filename, b'' if i.is_dir() else src.read(i))
        dst.writestr('fonts/', b'')
        dst.write(rom / 'etc/fonts.xml', 'fonts/fonts.xml')
        for f in sorted((rom / 'fonts').iterdir()):
            dst.write(f, 'fonts/' + f.name)
    part.rename(fonts)

# the app's compiled resources behind a manifest of our own (its real one names classes that are not here)
work = cache / f'res-{pkg}-{stamp(apk)}'
res = work / 'res.apk'
if not res.exists():
    work.mkdir(exist_ok=True)
    (work / 'AndroidManifest.xml').write_text(
        f'<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="{pkg}">\n'
        '<uses-sdk android:minSdkVersion="35" android:targetSdkVersion="36"/><application/></manifest>\n')
    tools = sorted((sdk / 'build-tools').iterdir())[-1]
    jar = sorted((sdk / 'platforms').glob('android-*'))[-1] / 'android.jar'
    subprocess.run([tools / 'aapt2', 'link', '-I', jar, '--manifest', work / 'AndroidManifest.xml', '-o', work / 'base.apk'], check=True)
    part = work / 'res.part'
    with zipfile.ZipFile(work / 'base.apk') as m, zipfile.ZipFile(apk) as a, zipfile.ZipFile(part, 'w', zipfile.ZIP_STORED) as dst:
        dst.writestr('AndroidManifest.xml', m.read('AndroidManifest.xml'))
        for i in a.infolist():
            if i.filename == 'resources.arsc' or i.filename.startswith('res/'):
                dst.writestr(i.filename, a.read(i))
    part.rename(res)

for aar in maven.glob('libs/*.aar'):          # java only takes the jar inside
    jar = aar.with_name(aar.stem + '-classes.jar')
    if not jar.exists():
        with zipfile.ZipFile(aar) as z:
            jar.write_bytes(z.read('classes.jar'))

libs = [str(fonts)] + [str(p) for p in sorted(maven.glob('libs/*.jar')) if p.name != runtime.name]
print(f"LIBS='{':'.join(libs)}'")
print(f"FW_DIR='{maven / 'fw'}'")
print(f"RES_APK='{res}'")
print(f"MANIFEST='{work / 'AndroidManifest.xml'}'")
