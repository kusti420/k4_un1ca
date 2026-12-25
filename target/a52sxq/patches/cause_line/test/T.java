package org.ichthys.cause;
import java.io.File; import java.nio.file.*; import android.app.ApplicationExitInfo;
public class T {
    static int bad;
    static void eq(String what, Object want, Object got) { if (!want.equals(got)) { bad++; System.out.println("RED " + what + "\n  want " + want + "\n  got  " + got); } }
    public static void main(String[] a) throws Exception {
        if (a.length > 1) { // judge input: print the line of one record
            StringBuilder s = new StringBuilder(Files.readString(Path.of(a[1]))); File f = a.length > 2 ? new File(a[2]) : null;
            if (a[0].equals("tombstone")) Dump.tombstone(new File(a[1])); else if (a[0].equals("ril")) ril(s.toString().trim()); else Dump.entry(a[0], s, f);
            return;
        }
        for (String l : Files.readAllLines(Path.of(a[0], "clean.tsv"))) { String[] c = l.split("\t", -1); eq("clean " + c[0], c[1], Cause.clean(c[0], false)); }
        eq("time kept", "2026-12-25T09:14:03Z", Cause.clean("2026-12-25T09:14:03Z", true));
        eq("null", "unknown", Cause.clean(null, false));
        eq("cut", 120, Cause.clean("x".repeat(500), false).length());
        String l = Cause.line("a", "b", "c", "d", "e", -1, null, "s");
        eq("line", "K4CAUSE action=a step=b expected=c got=d waiting_on=e since=unknown last_good=unknown src=s", l);
        long h = 3_700_000_000_000L, n = System.nanoTime();
        eq("first", true, Cause.allowed("x", "y", "z", n)); eq("repeat", false, Cause.allowed("x", "y", "z", n + 1)); eq("later", true, Cause.allowed("x", "y", "z", n + 700_000_000_000L));
        int ok = 0; for (int i = 0; i < 100; i++) if (Cause.allowed("many", "" + i, "z", n + 2)) ok++; eq("cap", 18, ok);
        eq("next hour", true, Cause.allowed("many", "new", "z", n + h));
        eq("null line harmless", "ok", say());
        Cause.exit(new ApplicationExitInfo(0, 400), 3); Cause.exit(new ApplicationExitInfo(3, 100), 3); Cause.exit(new ApplicationExitInfo(0, 100), 13); // silent: cached, repeated, other reason
        review();
        System.out.println("--- one low memory line:"); Cause.exit(new ApplicationExitInfo(0, 100), 3);
        System.out.println(bad == 0 ? "OK" : "FAILED " + bad); System.exit(bad == 0 ? 0 : 1);
    }
    static String say() { Dump.entry(null, null, null); Dump.tombstone(new File("/nonexistent")); ril(null); Cause.exit(null, 3); return "ok"; }
    static void ril(String f) { try { java.lang.reflect.Method m = Class.forName("org.ichthys.cause.RilCause").getDeclaredMethod("logCause", String.class); m.setAccessible(true); m.invoke(null, f); } catch (Exception e) { throw new RuntimeException(e); } }
    static String out(Runnable r) { java.io.PrintStream o = System.out; java.io.ByteArrayOutputStream b = new java.io.ByteArrayOutputStream(); System.setOut(new java.io.PrintStream(b)); try { r.run(); } finally { System.setOut(o); } return b.toString().trim(); }
    static File put(Path d, String name, String text, long age) throws Exception { Path p = Files.createDirectories(d).resolve(name); Files.writeString(p, text); p.toFile().setLastModified(System.currentTimeMillis() - age); return p.toFile(); }
    static void has(String what, String part, String got) { eq(what, true, got.contains(part)); if (!got.contains(part)) System.out.println("  line " + got); }
    /** Found by the review: each one was red before its fix. */
    static void review() throws Exception {
        Path d = Files.createTempDirectory("k4cause."); eq("C++ scope is no address", "AEC::Fade::run", Cause.clean("AEC::Fade::run", false)); eq("IPv6", "to_#ip", Cause.clean("to fe80::12:ab", false));
        // the header crash_dump writes on this phone: with ppid
        String tomb = "*** ***\nCmdline: /vendor/bin/hw/cam@4.0-service_64\npid: 2173, ppid: 1, tid: 4285, name: provider@4.0-se  >>> /vendor/bin/hw/cam@4.0-service_64 <<<\nuid: 1047\nsignal 11 (SIGSEGV), code 1 (SEGV_MAPERR), fault addr 0x18 (read)\n\nbacktrace:\n      #00 pc 00000000003bc030  /vendor/lib64/hw/com.x.override.so (Usecase::Release(Info const*)+176) (BuildId: 6b)\n";
        File now = put(d, "tombstone_01", tomb, 0), old = put(d, "tombstone_02", tomb.replace("cam@", "old@"), 3_600_000);
        has("native crash with ppid", "step=cam@4.0-service_64/provider@4.0-se/com.x.override.so(Usecase::Release", out(() -> Dump.tombstone(now)));
        File hal = put(d, "tombstone_03", tomb.replace("cam@", "vendor.samsung.hardware.camera.provider@").replace("Usecase::Release(", "SecUsecaseSingleAuto::(anonymous namespace)::ReleaseRdiBuffer("), 0);
        has("long HAL name keeps the function", "step=vendor.samsung.hardware.camera.provider@4.0-service_64/com.x.override.so(SecUsecaseSingleAuto::ReleaseRdiBuffer) ", out(() -> Dump.tombstone(hal)));
        eq("old tombstone at boot", "", out(() -> Dump.tombstone(old)));
        String head = "Process: system_server\nSubject: Blocked in handler on i/o thread (android.io) for 60s, Blocked in monitor a.b.Pm on foreground thread (android.fg) for 60s\n\n";
        String dump = "Cmd line: system_server\n\n\"android.io\" prio=5 tid=16 Native\n  at android.os.MessageQueue.nativePollOnce(Native method)\n\n\"android.fg\" prio=5 tid=14 Blocked\n  at a.b.Pm.monitor(Pm.java:1)\n  - waiting to lock <0x0a> (a a.b.PmLock) held by thread 4999\n\n----- end 1 -----\n";
        File t = put(d, "trace", dump, 0); has("blocked thread before an idle one", "step=system_server/android.fg expected=monitor:Pm_answer got=blocked_on_lock:PmLock waiting_on=unknown", out(() -> Dump.entry("system_server_watchdog", new StringBuilder(head), t)));
        java.lang.reflect.Field f = null; try { f = Class.forName("org.ichthys.cause.Dump$P").getDeclaredField("budgetNs"); f.setAccessible(true); } catch (ReflectiveOperationException e) { eq("a time limit for the dump", "present", "none"); }
        if (f != null) { f.setLong(null, 0); has("out of time: unknown, no guess", "step=system_server/main expected=handler_answer got=unknown waiting_on=unknown", out(() -> Dump.entry("system_server_watchdog", new StringBuilder("Process: system_server\nSubject: Blocked in handler on main thread (main) for 60s\n\n"), t))); }
    }
}
