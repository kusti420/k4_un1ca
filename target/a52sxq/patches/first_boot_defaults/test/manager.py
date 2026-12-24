"""Run the real SecManagerRepair against a small package manager: the manager updates itself past the kernel."""
from pathlib import Path
import hashlib
import subprocess
import tempfile
import zipfile

here = Path(__file__).resolve().parent
src = here.parent / 'src/com/samsung/android/server/util'
S = {}
# The signer of the APK this ROM ships, read from the APK itself
rom = here.parents[4] / 'prebuilts/kernel/bone-machine/ReSukiSU_v4.2.0-rc3_35222-arm64-v8a-release.apk'


def signer(path):
    d = path.read_bytes()
    eocd = d.rindex(b'PK\x05\x06')
    end = int.from_bytes(d[eocd + 16:eocd + 20], 'little')
    assert d[end - 16:end] == b'APK Sig Block 42'
    pos = end - 24 - (int.from_bytes(d[end - 24:end - 16], 'little') - 24) + 0
    def cut(b):     # one length-prefixed piece
        n = int.from_bytes(b[:4], 'little')
        return b[4:4 + n], b[4 + n:]
    while pos < end - 24:
        n = int.from_bytes(d[pos:pos + 8], 'little')
        if int.from_bytes(d[pos + 8:pos + 12], 'little') == 0x7109871a:     # v2 scheme
            one = cut(cut(d[pos + 12:pos + 8 + n])[0])[0]
            _, rest = cut(cut(one)[0])                      # signed data: digests, certificates
            return hashlib.sha256(cut(cut(rest)[0])[0]).hexdigest()
        pos += 8 + n
    raise AssertionError('no v2 signature')


CERT = signer(rom)
S['android.content.BroadcastReceiver'] = 'public abstract class BroadcastReceiver { public abstract void onReceive(Context c, Intent i); }'
S['android.content.Context'] = '''public class Context { public static final int RECEIVER_NOT_EXPORTED = 4;
  public android.content.pm.PackageManager pm = new android.content.pm.PackageManager();
  public android.app.NotificationManager nm = new android.app.NotificationManager();
  public android.content.pm.PackageManager getPackageManager() { return pm; }
  public String getPackageName() { return "android"; } public String getAttributionTag() { return null; }
  public <T> T getSystemService(Class<T> c) { return c.cast(nm); }
  public Intent registerReceiver(BroadcastReceiver r, IntentFilter f, String p, android.os.Handler h, int flags) { return null; } }'''
S['android.content.Intent'] = '''public class Intent { public static final String ACTION_PACKAGE_ADDED = "added"; String a; public int status; public Intent(String a) { this.a = a; }
  public String getAction() { return a; } public Intent setPackage(String p) { return this; }
  public int getIntExtra(String k, int d) { return status; } public String getStringExtra(String k) { return null; } }'''
S['android.content.IntentFilter'] = 'public class IntentFilter { public IntentFilter(String a) {} public void addDataScheme(String s) {} public void addDataSchemeSpecificPart(String s, int t) {} }'
S['android.content.IIntentReceiver'] = 'public interface IIntentReceiver {}'
S['android.content.IIntentSender'] = '''public interface IIntentSender { abstract class Stub implements IIntentSender {
  public abstract void send(int c, Intent i, String t, android.os.IBinder w, IIntentReceiver r, String p, android.os.Bundle o); } }'''
S['android.content.IntentSender'] = 'public class IntentSender { public IIntentSender target; public IntentSender(IIntentSender t) { target = t; } }'
S['android.content.pm.ApplicationInfo'] = 'public class ApplicationInfo { public boolean enabled = true; public String sourceDir; public String[] splitSourceDirs; }'
S['android.content.pm.PackageInfo'] = 'public class PackageInfo { public ApplicationInfo applicationInfo; public long lastUpdateTime, version; public long getLongVersionCode() { return version; } }'
S['android.content.pm.PackageManager'] = '''public class PackageManager { public static class NameNotFoundException extends Exception {}
  public static final int CERT_INPUT_SHA256 = 1; public String signer = CERT; public boolean hasSigningCertificate(String p, byte[] c, int t) { return t == 1 && java.util.HexFormat.of().formatHex(c).equals(signer); }
  public PackageInfo info; public PackageInstaller installer = new PackageInstaller();
  public PackageInfo getPackageInfo(String p, int f) throws NameNotFoundException { if (info == null) throw new NameNotFoundException(); return info; }
  public ApplicationInfo getApplicationInfo(String p, int f) throws NameNotFoundException { return getPackageInfo(p, f).applicationInfo; }
  public PackageInstaller getPackageInstaller() { return installer; } }'''
S['android.content.pm.PackageInstaller'] = '''public class PackageInstaller { public static final String EXTRA_STATUS = "s", EXTRA_STATUS_MESSAGE = "m";
  public static final int STATUS_SUCCESS = 0, STATUS_FAILURE = 1;
  public static class SessionParams { public static final int MODE_FULL_INSTALL = 1; public int sessionFlags; public boolean downgrade;
    public SessionParams(int m) {} public void setAppPackageName(String p) {} public void setRequestDowngrade(boolean b) { downgrade = b; } }
  public static class Session implements AutoCloseable { public java.io.ByteArrayOutputStream data = new java.io.ByteArrayOutputStream(); public android.content.IntentSender sender;
    public java.io.OutputStream openWrite(String n, long o, long l) { return data; } public void fsync(java.io.OutputStream o) {}
    public void commit(android.content.IntentSender s) { sender = s; } public void close() {} }
  public SessionParams params; public Session session; public int sessions;
  public int createSession(SessionParams p) { params = p; session = new Session(); return ++sessions; }
  public Session openSession(int i) { return session; } public void abandonSession(int i) {} }'''
S['android.app.Notification'] = '''public class Notification { public static final int VISIBILITY_SECRET = -1; public String text; public android.app.PendingIntent tap;
  public static class BigTextStyle { public BigTextStyle bigText(String s) { return this; } }
  public static class Builder { Notification n = new Notification(); public Builder(android.content.Context c, String ch) {}
    public Builder setSmallIcon(int i) { return this; } public Builder setContentTitle(String s) { return this; } public Builder setContentText(String s) { n.text = s; return this; }
    public Builder setStyle(BigTextStyle s) { return this; } public Builder setOnlyAlertOnce(boolean b) { return this; } public Builder setAutoCancel(boolean b) { return this; }
    public Builder setVisibility(int v) { return this; } public Builder setContentIntent(android.app.PendingIntent p) { n.tap = p; return this; } public Notification build() { return n; } } }'''
S['android.app.NotificationChannel'] = 'public class NotificationChannel { public NotificationChannel(String i, String n, int p) {} }'
S['android.app.NotificationManager'] = '''public class NotificationManager { public static final int IMPORTANCE_DEFAULT = 3; public Notification last;
  public void createNotificationChannel(NotificationChannel c) {} public void notify(String t, int i, Notification n) { last = n; } }'''
S['android.app.PendingIntent'] = '''public class PendingIntent { public static final int FLAG_IMMUTABLE = 1; public android.content.Intent intent;
  public static PendingIntent getBroadcast(android.content.Context c, int r, android.content.Intent i, int f) { PendingIntent p = new PendingIntent(); p.intent = i; return p; } }'''
S['android.R'] = 'public class R { public static class drawable { public static final int stat_sys_warning = 1; } }'
S['android.os.Build'] = 'public class Build { public static class VERSION { public static String INCREMENTAL = "9.3.244"; } }'
S['android.os.Bundle'] = 'public class Bundle {}'
S['android.os.IBinder'] = 'public interface IBinder {}'
S['android.os.Handler'] = 'public class Handler { public Handler(Object l) {} public boolean post(Runnable r) { return true; } }'
S['android.os.HandlerThread'] = 'public class HandlerThread { public HandlerThread(String n) {} public void start() {} public Object getLooper() { return this; } }'
S['android.os.SystemProperties'] = '''public class SystemProperties { public static java.util.Map<String,String> p = new java.util.HashMap<>();
  public static String get(String k, String d) { return p.getOrDefault(k, d); } public static int getInt(String k, int d) { return p.containsKey(k) ? Integer.parseInt(p.get(k)) : d; }
  public static void set(String k, String v) { p.put(k, v); } }'''
S['android.util.Slog'] = '''public class Slog { public static int i(String t, String m) { return 0; } public static int w(String t, String m) { return 0; }
  public static int w(String t, String m, Throwable e) { throw new AssertionError(m, e); } }'''

TEST = '''package com.samsung.android.server.util;
import android.content.*; import android.content.pm.*; import android.os.SystemProperties; import java.nio.file.*;
public class ManagerFlowTest {
    static Context c; static SecManagerRepair r; static String dir; static long clock;
    static void yes(boolean b, String what) { if (!b) { System.out.println("FAIL " + what); System.exit(1); } }
    static void boot() throws Exception { var k = SecManagerRepair.class.getDeclaredConstructor(Context.class); k.setAccessible(true); r = k.newInstance(c); c.nm.last = null; r.run(); }
    static void install(long version, String apk) { PackageInfo i = new PackageInfo(); i.version = version; i.lastUpdateTime = ++clock;
        i.applicationInfo = new ApplicationInfo(); i.applicationInfo.sourceDir = dir + "/data/app/~~x/com.resukisu.resukisu-" + apk + "/base.apk"; c.pm.info = i; }
    static void added() { r.onReceive(c, new Intent(Intent.ACTION_PACKAGE_ADDED)); }
    /** The session ends: PackageManager replaces the package, then reports. */
    static void finish(boolean ok) throws Exception {
        PackageInstaller pi = c.pm.installer; Intent i = new Intent("status"); i.status = ok ? 0 : 1;
        if (ok) { yes(java.util.Arrays.equals(pi.session.data.toByteArray(), Files.readAllBytes(Paths.get(dir, "rom.apk"))), "not the ROM's APK");
            yes(pi.params.downgrade, "no downgrade asked"); install(35222, "u5"); added(); }
        ((IIntentSender.Stub) pi.session.sender.target).send(0, i, null, null, null, null, null); }
    static int sessions() { return c.pm.installer.sessions; }
    public static void main(String[] a) throws Exception {
        dir = a[0]; c = new Context();
        boot(); yes(sessions() == 0, "installs a manager the user removed");
        install(35341, "u7"); boot(); yes(sessions() == 0 && c.nm.last == null, "acts without KernelSU");
        SystemProperties.p.put("sys.k4.ksu_uapi", "5");
        install(35222, "u5"); boot(); yes(sessions() == 0 && c.nm.last == null, "touches a fitting manager");
        install(35341, "u7"); String was = SystemProperties.get("sys.k4.ksu_manager", ""); long fits = clock - 1; added(); yes(sessions() == 1, "update past the kernel: root stays lost");
        yes(was.equals("" + fits), "update hint default not started");
        added(); yes(sessions() == 1, "second session while the first runs");
        finish(false); yes(c.nm.last.tap != null, "failed restore offers no way back"); yes(c.pm.info.version == 35341, "state after failure");
        boot(); yes(sessions() == 2, "failed restore not tried again after a restart");
        finish(true); yes(c.nm.last != null && c.nm.last.tap == null, "not told"); yes(sessions() == 2, "loop");
        install(35341, "u7"); added(); yes(sessions() == 2 && c.nm.last.tap != null, "user's second install: must stay, with a way back");
        boot(); yes(sessions() == 2 && c.nm.last.tap != null, "restart: must stay");
        r.onReceive(c, c.nm.last.tap.intent); yes(sessions() == 3, "tap does nothing"); finish(true);
        install(35341, "u7"); android.os.Build.VERSION.INCREMENTAL = "9.3.245"; boot(); yes(sessions() == 4, "broken user after a ROM update"); finish(true);
        SystemProperties.p.put("sys.k4.ksu_uapi", "7"); install(35341, "u7"); boot(); yes(sessions() == 4 && c.nm.last == null, "UAPI 7 kernel: fits");
        SystemProperties.p.put("sys.k4.ksu_uapi", "5"); install(35343, "u7"); c.pm.info.applicationInfo.enabled = false; boot();
        yes(sessions() == 4 && c.nm.last == null, "switches a manager the user disabled back on");
        var texts = SecManagerRepair.class.getDeclaredMethod("text"); texts.setAccessible(true); java.util.Set<String> seen = new java.util.HashSet<>();
        for (String l : "en ar de es fr ja ru tr".split(" ")) { java.util.Locale.setDefault(java.util.Locale.forLanguageTag(l)); String[] t = (String[]) texts.invoke(null); yes(t.length == 4 && seen.add(t[1]), "no text of its own: " + l); }
        c.pm.signer = "00"; SystemProperties.p.put("sys.k4.ksu_uapi", "5"); SystemProperties.p.remove("sys.k4.ksu_manager"); install(35342, "u7"); boot(); added();
        yes(sessions() == 4 && c.nm.last == null, "acts on an app of another signer"); yes(!SystemProperties.p.containsKey("sys.k4.ksu_manager"), "ksu_fit started as root for an app of another signer");
        r.onReceive(c, new Intent("com.samsung.android.server.util.RESTORE_KSU_MANAGER")); yes(sessions() == 4, "tap acts on an app of another signer");
        System.out.println("SecManagerRepair flow: ok");
    }
}'''


def apk(path, uapi):
    path.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(path, 'w') as z:
        z.writestr('lib/arm64-v8a/libksud.so', b'\x7fELF v (uapi: %d)\0' % uapi)


with tempfile.TemporaryDirectory() as t:
    t = Path(t)
    files = []
    def put(name, text):
        p = t / 'src' / (name.replace('.', '/') + '.java')
        p.parent.mkdir(parents=True, exist_ok=True)
        text = text.replace('= CERT;', '= "%s";' % CERT)
        p.write_text(text, encoding='utf-8')
        files.append(str(p))
    for name, text in S.items():
        put(name, 'package %s;\n%s' % (name.rsplit('.', 1)[0], text))
    for name in ('SecManagerRepair', 'SecManagerPathRule', 'SecManagerFitRule'):
        text = (src / (name + '.java')).read_text(encoding='utf-8')
        for old, new in (('"/system/preload/ReSukiSU/base.apk"', '"%s/rom.apk"' % t), ('DATA_APP = "/data/app"', 'DATA_APP = "%s/data/app"' % t)):
            text = text.replace(old, new)
        put('com.samsung.android.server.util.' + name, text)
    put('com.samsung.android.server.util.ManagerFlowTest', TEST)
    apk(t / 'rom.apk', 5)
    for u in (5, 7):
        apk(t / ('data/app/~~x/com.resukisu.resukisu-u%d/base.apk' % u), u)
    subprocess.run(['javac', '-nowarn', '-d', str(t / 'cls'), *files], check=True)
    subprocess.run(['java', '-cp', str(t / 'cls'), 'com.samsung.android.server.util.ManagerFlowTest', str(t)], check=True)
