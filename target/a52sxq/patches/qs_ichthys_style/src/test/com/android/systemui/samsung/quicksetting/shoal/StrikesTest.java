package com.android.systemui.samsung.quicksetting.shoal;

/**
 * Host test of ShoalStrikes (run.sh), the crash-loop breaker's counting. Every SystemUI start is modelled as ShoalGuard
 * runs it: the record is read back from its stored text, begin() decides, the new text is stored.
 */
public final class StrikesTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    /** The stored record ("the file"). */
    private static String stored;

    /** A SystemUI start at {@code now} in boot {@code boot}; returns whether the panel was turned off. */
    private static boolean start(long boot, long now) {
        ShoalStrikes s = ShoalStrikes.parse(stored);
        boolean off = s.begin(boot, now);
        if (off) s.clear();
        stored = s.encode();
        return off;
    }

    private static void healthy(long now) {
        ShoalStrikes s = ShoalStrikes.parse(stored);
        s.healthy(now);
        stored = s.encode();
    }

    private static void deliberate(long now) {
        ShoalStrikes s = ShoalStrikes.parse(stored);
        s.deliberate(now);
        stored = s.encode();
    }

    private static void crash(long now) {
        ShoalStrikes s = ShoalStrikes.parse(stored);
        s.crash(now);
        stored = s.encode();
    }

    private static Throwable thrownIn(String cls) {
        RuntimeException e = new RuntimeException("x");
        e.setStackTrace(new StackTraceElement[] {
                new StackTraceElement("android.view.View", "draw", "View.java", 1),
                new StackTraceElement(cls, "onDraw", "F.java", 2)});
        return e;
    }

    public static void main(String[] args) {
        final long H = ShoalStrikes.HEALTHY_MS, W = ShoalStrikes.CRASH_WINDOW_MS;

        // a crash loop at start: three starts die early, the fourth turns the panel off
        stored = null;
        check(!start(7, 1000), "first start goes on");
        check(!start(7, 4000), "second start (one early death) goes on");
        check(!start(7, 7000), "third start (two early deaths) goes on");
        check(start(7, 10000), "fourth start (three early deaths) turns the panel off");
        check(!start(7, 13000), "the record is clean after turning off (the switch can be turned on again)");
        check(ShoalStrikes.parse(stored).early == 0, "no early deaths carried over");

        // a healthy run forgives: two early deaths, a healthy run, two more are not three
        stored = null;
        start(7, 1000);
        start(7, 4000);
        start(7, 7000);
        healthy(7000 + H);
        check(ShoalStrikes.parse(stored).early == 0 && !ShoalStrikes.parse(stored).pending, "healthy clears");
        check(!start(7, 100000), "after a healthy run");
        check(!start(7, 103000), "one early death after a healthy run");
        check(!start(7, 106000), "two early deaths after a healthy run");
        check(start(7, 109000), "three early deaths after a healthy run");

        // the Settings switch's restart is not a strike, however often and however quickly
        stored = null;
        for (int i = 0; i < 10; i++) {
            check(!start(7, 1000 + i * 2000L), "deliberate restart " + i);
            deliberate(1500 + i * 2000L);
        }
        check(ShoalStrikes.parse(stored).early == 0, "deliberate restarts leave no early deaths");
        // ...and it does not forgive either: death, death, switch off/on, death = three
        stored = null;
        start(7, 1000);
        start(7, 4000);
        start(7, 7000);
        deliberate(8000);
        check(ShoalStrikes.parse(stored).early == 2, "a deliberate restart keeps the earlier deaths");
        check(!start(7, 10000), "start after the deliberate restart");
        check(start(7, 13000), "third early death around a deliberate restart");

        // a boot is not a strike: the start that was pending when the phone went down does not count
        stored = null;
        start(7, 1000);
        start(7, 4000);
        start(7, 7000);                                 // two early deaths, the third start pending
        check(!start(8, 9000), "first start of the next boot");
        check(ShoalStrikes.parse(stored).early == 0, "nothing of the last boot counts");
        // the same when boot_count cannot be read (0 both times): the clock going back shows the boot
        stored = null;
        start(0, 500000);
        start(0, 503000);
        start(0, 506000);
        check(!start(0, 9000), "boot seen by the clock");
        check(ShoalStrikes.parse(stored).early == 0, "nothing of the last boot counts (clock)");
        // boots in a row, each with one early death (a reboot loop is not this guard's business)
        stored = null;
        for (int b = 1; b <= 6; b++) check(!start(b, 9000), "boot " + b);

        // crashes in the panel after the healthy mark (the shade opened, a tile view threw): three within the window
        stored = null;
        start(7, 1000);
        healthy(1000 + H);
        crash(60000);
        check(!start(7, 63000), "start after one panel crash");
        healthy(63000 + H);
        crash(120000);
        check(!start(7, 123000), "start after two panel crashes (healthy runs do not forgive them)");
        healthy(123000 + H);
        crash(180000);
        check(start(7, 183000), "start after three panel crashes turns the panel off");
        // a panel crash before the healthy mark is one strike, not two
        stored = null;
        start(7, 1000);
        crash(2000);
        ShoalStrikes s = ShoalStrikes.parse(stored);
        check(!s.pending && s.crashes.size() == 1, "crash takes the pending start");
        check(!start(7, 5000), "start after an early panel crash");
        check(ShoalStrikes.parse(stored).early == 0, "not counted as an early death too");
        // old panel crashes are forgotten
        stored = null;
        start(7, 1000);
        crash(2000);
        start(7, 5000);
        crash(6000);
        check(!start(7, 6000 + W + 1), "two crashes, then one window later");
        check(ShoalStrikes.parse(stored).crashes.isEmpty(), "crashes outside the window dropped");
        crash(7000 + W);
        check(!start(7, 9000 + W), "one fresh crash is one");

        // the record: round trip, and rubbish reads as empty
        s = new ShoalStrikes();
        s.begin(42, 1234);
        s.crash(2000);
        s.crash(3000);
        s.early = 2;
        s.pending = true;
        ShoalStrikes r = ShoalStrikes.parse(s.encode());
        check(r.boot == 42 && r.at == 3000 && r.pending && r.early == 2 && r.crashes.equals(s.crashes),
                "round trip: " + s.encode() + " -> " + r.encode());
        for (String bad : new String[] {null, "", "junk", "boot=x;early=1", "early=99999999999", ";;=;", "crashes=1,a"}) {
            r = ShoalStrikes.parse(bad);
            check(!r.pending && r.early == 0 && r.crashes.isEmpty(), "unreadable record \"" + bad + "\"");
        }
        check(ShoalStrikes.parse("early=7;pending=1").early == ShoalStrikes.LIMIT, "early is capped");
        check(ShoalStrikes.parse("crashes=1,2,3,4,5,6").crashes.size() == ShoalStrikes.LIMIT, "crashes are capped");

        // which exceptions are the panel's
        String pkg = "com.android.systemui.samsung.quicksetting.shoal.";
        check(ShoalStrikes.blames(thrownIn(pkg + "ShoalTileView")), "a Shoal frame");
        check(ShoalStrikes.blames(thrownIn(pkg + "ShoalEditView$1")), "a Shoal inner class frame");
        check(!ShoalStrikes.blames(thrownIn("com.android.systemui.samsung.quicksetting.SecQSPanelCompose")), "Samsung's panel");
        check(!ShoalStrikes.blames(thrownIn("com.android.systemui.samsung.quicksetting.shoalx.Other")), "another package");
        check(ShoalStrikes.blames(new RuntimeException("outer", thrownIn(pkg + "ShoalHeader"))), "a Shoal frame in a cause");
        check(!ShoalStrikes.blames(null), "no exception");
        RuntimeException a = new RuntimeException("a"), b = new RuntimeException("b", a);
        a.setStackTrace(new StackTraceElement[0]);
        b.setStackTrace(new StackTraceElement[0]);
        a.initCause(b);                                 // a cause cycle must end
        check(!ShoalStrikes.blames(a), "cause cycle");

        if (failures > 0) {
            System.out.println("StrikesTest: " + failures + " failure(s)");
            System.exit(1);
        }
        System.out.println("StrikesTest: ok");
    }
}
