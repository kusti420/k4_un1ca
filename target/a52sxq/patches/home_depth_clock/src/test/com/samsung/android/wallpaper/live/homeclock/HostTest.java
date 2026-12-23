package com.samsung.android.wallpaper.live.homeclock;

import android.content.Context;
import android.content.Intent;
import android.os.Looper;
import android.os.SemSystemProperties;
import android.provider.Settings;
import android.util.Log;

import java.lang.reflect.Field;
import java.util.Map;

/**
 * Host test (src/test/run.sh) of the reload / fingerprint logic and the clock gate, on the real EngineState,
 * ReloadPolicy, HomeDepthClock and DepthClock classes, with fakes (src/test/fakes) for the Android and SpriteWallpaper
 * classes they use. The fake main looper runs on a virtual clock (Looper.advance).
 */
public final class HostTest {
    private static int passed;
    private static int failed;

    public static void main(String[] args) throws Exception {
        policy();
        sharedDefault();
        editorReapplyFresh();
        editorReapplyStaleBuild();
        editorReapplyStaleNeverShown();
        editorCheckOnlyOnScreen();
        editorDonePowerOff();
        editorNoReapplyUnchanged();
        editorNoReapplyChanged();
        previewDuringPendingReload();
        settingsToggles();
        nothingToDoLogRateLimited();
        switchPerUser();
        sharedEngine();
        sharedRebuildWithoutClock();
        sharedDemotedToLockOnly();
        gate();
        keyguardRegistration();
        System.out.println(passed + " passed, " + failed + " failed");
        if (failed > 0) {
            System.exit(1);
        }
    }

    // ---- helpers

    private static void check(String what, boolean ok) {
        if (ok) {
            passed++;
            System.out.println("ok   " + what);
        } else {
            failed++;
            System.out.println("FAIL " + what);
            for (String l : Log.LINES) {
                System.out.println("       " + l);
            }
        }
    }

    @SuppressWarnings("unchecked")
    private static void clearMap(String name) throws Exception {
        Field f = HomeDepthClock.class.getDeclaredField(name);
        f.setAccessible(true);
        ((Map<Object, Object>) f.get(null)).clear();
    }

    private static void reset() throws Exception {
        for (String m : new String[] {"ENGINES", "CLOCKS", "BUILT", "POST_DIM"}) {
            clearMap(m);
        }
        Looper.reset();
        Context.RECEIVERS.clear();
        SemSystemProperties.P.clear();
        Settings.System.S.clear();
        Log.LINES.clear();
        KeyguardWatch.locked = true;
        android.os.PowerManager.interactive = true;
        SemSystemProperties.P.put(HomeDepthClock.PROP, "1");
        saveClock("{\"clockType\":1,\"style\":\"A\"}", "100,200,900,500,1.0,0,");
    }

    private static void saveClock(String item, String rect) {
        Settings.System.S.put(HomeClockItem.KEY, item);
        Settings.System.S.put(HomeClockItem.KEY + "_rect", rect);
        Settings.System.S.put(HomeClockItem.KEY_BUNDLE, "{\"gravity\":3}");
    }

    /** A home-only engine with the clock presenter, created (onCreate) and built (fingerprint recorded). */
    private static f3.a homeEngine() {
        Context c = new Context();
        HomeClockPresenter p = new HomeClockPresenter(c, 1, null);
        f3.a e = new f3.a(p);
        e.ctx = c;
        e.which = 1;
        HomeDepthClock.onCreate(e);
        build(e);
        return e;
    }

    /** What a presenter build records: the fingerprint of the settings as they are now. */
    private static void build(f3.a e) {
        HomeDepthClock.built(e.g, HomeDepthClock.fingerprint(e.ctx));
    }

    private static void reload(boolean fromEditor) {
        Intent i = new Intent(HomeDepthClock.ACTION_RELOAD);
        if (fromEditor) {
            i.putExtra(HomeDepthClock.EXTRA_WALLPAPER_PENDING, true);
        }
        Context.broadcast(i);
    }

    private static boolean logged(String part) {
        for (String l : Log.LINES) {
            if (l.contains(part)) {
                return true;
            }
        }
        return false;
    }

    private static int count(String part) {
        int n = 0;
        for (String l : Log.LINES) {
            if (l.contains(part)) {
                n++;
            }
        }
        return n;
    }

    // ---- ReloadPolicy alone

    private static void policy() {
        check("fingerprint: null and \"\" differ", !ReloadPolicy.fingerprint((String) null).equals(ReloadPolicy.fingerprint("")));
        check("fingerprint: field boundaries count", !ReloadPolicy.fingerprint("ab", "c").equals(ReloadPolicy.fingerprint("a", "bc")));
        check("fingerprint: same input, same string", ReloadPolicy.fingerprint("a", null, "b").equals(ReloadPolicy.fingerprint("a", null, "b")));
        check("decide: nothing wanted or shown", ReloadPolicy.decide(false, false, null, null) == ReloadPolicy.Action.NONE);
        check("decide: clock to add", ReloadPolicy.decide(true, false, null, "x") == ReloadPolicy.Action.REBUILD);
        check("decide: clock to remove", ReloadPolicy.decide(false, true, "x", null) == ReloadPolicy.Action.REBUILD);
        check("decide: built from the current settings", ReloadPolicy.decide(true, true, "x", "x") == ReloadPolicy.Action.KEEP);
        check("decide: built from other settings", ReloadPolicy.decide(true, true, "x", "y") == ReloadPolicy.Action.REBUILD);
        check("decide: build settings unknown", ReloadPolicy.decide(true, true, null, "y") == ReloadPolicy.Action.REBUILD);
        check("decide: current settings unreadable", ReloadPolicy.decide(true, true, "x", null) == ReloadPolicy.Action.REBUILD);
        check("delay: editor waits, Settings coalesces",
                ReloadPolicy.checkDelay(true) == 6000 && ReloadPolicy.checkDelay(false) == 300);
    }

    private static void sharedDefault() throws Exception {
        reset();
        check("shared: on when the prop is unset", HomeDepthClock.sharedEnabled());
        SemSystemProperties.P.put(HomeDepthClock.PROP + "_shared", "1");
        check("shared: on with 1", HomeDepthClock.sharedEnabled());
        SemSystemProperties.P.put(HomeDepthClock.PROP + "_shared", "0");
        check("shared: off with 0", !HomeDepthClock.sharedEnabled());
        SemSystemProperties.P.put(HomeDepthClock.PROP + "_shared", "false");
        check("shared: off with false", !HomeDepthClock.sharedEnabled());
    }

    // ---- the editor's save (RELOAD with EXTRA_WALLPAPER_PENDING, then the wallpaper apply)

    /** Settings written, RELOAD, then the reapply replaces the sub engine; the new one reads the new settings. */
    private static void editorReapplyFresh() throws Exception {
        reset();
        f3.a old = homeEngine();
        HomeDepthClock.onVisibility(old, false); // the editor covers the home screen
        saveClock("{\"clockType\":1,\"style\":\"B\"}", "100,300,900,600,1.2,0,");
        reload(true);
        Looper.advance(800); // the reapply: old sub engine detached (destroyed), new one created and built
        HomeDepthClock.onDestroy(old);
        f3.a now = homeEngine();
        HomeDepthClock.onVisibility(now, true); // editor closed
        Looper.advance(10_000);
        check("editor, reapply after the write: no rebuild of the old engine", old.stops == 0);
        check("editor, reapply after the write: no rebuild of the new engine", now.stops == 0);
        HomeDepthClock.onDestroy(now);
    }

    /** The reapply built the new engine before the write landed: it gets the RELOAD and rebuilds once shown. */
    private static void editorReapplyStaleBuild() throws Exception {
        reset();
        f3.a old = homeEngine();
        HomeDepthClock.onVisibility(old, false);
        HomeDepthClock.onDestroy(old);
        f3.a now = homeEngine(); // built from style A
        HomeDepthClock.onVisibility(now, false);
        saveClock("{\"clockType\":1,\"style\":\"B\"}", "100,300,900,600,1.2,0,");
        reload(true);
        Looper.advance(1000);
        check("editor, stale new engine: nothing while the editor is still in front", now.stops == 0);
        HomeDepthClock.onVisibility(now, true);
        Looper.advance(0);
        check("editor, stale new engine: rebuilt when shown", now.stops == 1);
        check("editor, stale new engine: log says the settings changed", logged("settings changed since the build"));
        Looper.advance(10_000);
        check("editor, stale new engine: rebuilt once only", now.stops == 1);
        HomeDepthClock.onDestroy(now);
    }

    private static void editorReapplyStaleNeverShown() throws Exception {
        reset();
        f3.a e = homeEngine();
        HomeDepthClock.onVisibility(e, false);
        saveClock("{\"clockType\":2}", "1,2,3,4,1.0,0,");
        reload(true);
        Looper.advance(60_000);
        check("editor, never shown: no rebuild while hidden (stays pending)", e.stops == 0);
        check("editor, never shown: says it waits", logged("not on screen (visible=false"));
        HomeDepthClock.onVisibility(e, true);
        Looper.advance(0);
        check("editor, never shown: rebuilt once shown", e.stops == 1);
        HomeDepthClock.onDestroy(e);
    }

    /** The editor's check never rebuilds while the display is OFF / AOD, nor on the lock screen; then it runs. */
    private static void editorCheckOnlyOnScreen() throws Exception {
        reset();
        f3.a e = homeEngine();
        HomeDepthClock.onVisibility(e, false);
        saveClock("{\"clockType\":2}", "1,2,3,4,1.0,0,");
        reload(true);
        e.display = B2.a.OFF; // power pressed from the editor
        Looper.advance(6100);
        check("on screen: no rebuild with the display OFF at 6 s", e.stops == 0);
        e.display = B2.a.AOD_WITH_WALLPAPER;
        HomeDepthClock.onVisibility(e, true); // visible, but on the AOD
        Looper.advance(30_000);
        check("on screen: no rebuild while visible on the AOD", e.stops == 0);
        e.display = B2.a.ON;
        Looper.advance(6100); // next 6 s look
        check("on screen: rebuilt at the next look once the display is ON", e.stops == 1);
        HomeDepthClock.onDestroy(e);

        // polling is bounded: 10 looks, then only becoming visible re-arms it
        reset();
        e = homeEngine();
        saveClock("{\"clockType\":2}", "1,2,3,4,1.0,0,");
        e.display = B2.a.AOD_WITH_WALLPAPER;
        HomeDepthClock.onVisibility(e, true);
        reload(true);
        Looper.advance(30 * 60_000L);
        int left = 0;
        for (Object[] m : queue()) {
            left++;
        }
        check("on screen: polling stops after 10 looks (nothing queued)", left == 0 && e.stops == 0);
        e.display = B2.a.ON;
        HomeDepthClock.onVisibility(e, false);
        HomeDepthClock.onVisibility(e, true);
        Looper.advance(0);
        check("on screen: becoming visible again re-arms it", e.stops == 1);
        HomeDepthClock.onDestroy(e);

        // a Settings RELOAD during the editor's wait keeps the editor's terms (no 300 ms rebuild before the apply)
        reset();
        e = homeEngine();
        HomeDepthClock.onVisibility(e, false);
        saveClock("{\"clockType\":2}", "1,2,3,4,1.0,0,");
        reload(true);
        Looper.advance(100);
        reload(false);
        Looper.advance(10_000);
        check("on screen: a Settings RELOAD does not cut the editor's wait", e.stops == 0);
        HomeDepthClock.onVisibility(e, true);
        Looper.advance(0);
        check("on screen: ... and the check runs when shown", e.stops == 1);
        HomeDepthClock.onDestroy(e);
    }

    /**
     * Plan 3a' as seen on the device (9.3.75, devtest_9375/1_homeclock/homeclock_live.log): Done, then the power key
     * at once. The display state SpriteWallpaper reports is cached and still says ON for ~1 s after the power key, and
     * the editor closing in that time shows the home engine behind the screen-off fade: no rebuild then, only once
     * home is really on screen again.
     */
    private static void editorDonePowerOff() throws Exception {
        reset();
        f3.a e = homeEngine();
        HomeDepthClock.onVisibility(e, false); // 11:34:03 editor opened over home
        saveClock("{\"clockType\":2}", "1,2,3,4,1.0,0,"); // 11:34:33.329 "home apply: clock on"
        reload(true); // 11:34:33.330 "reload from the editor (which=5): checked when shown, or in 6000 ms"
        Looper.advance(400);
        android.os.PowerManager.interactive = false; // ~11:34:33.7 power key: going to sleep, display state still ON
        Looper.advance(850); // 11:34:34.551 "home editor closed"
        HomeDepthClock.onVisibility(e, true); // ~11:34:34.9 home engine shown behind the screen-off fade
        Looper.advance(0);
        check("Done + power off: no rebuild while going to sleep (display state still ON)", e.stops == 0);
        check("Done + power off: says it waits (interactive=false)",
                logged("not on screen (visible=true, display=ON, interactive=false, keyguard=false)"));
        Looper.advance(500);
        e.display = B2.a.AOD_WITH_WALLPAPER; // the AOD is shown: the engine is hidden
        HomeDepthClock.onVisibility(e, false);
        Looper.advance(10_000); // past the 6 s look
        check("Done + power off: no rebuild on the AOD after 6 s", e.stops == 0);
        android.os.PowerManager.interactive = true; // power key: awake, lock screen (the home engine stays hidden)
        e.display = B2.a.ON;
        Looper.advance(2000);
        check("Done + power off: no rebuild on the lock screen", e.stops == 0);
        HomeDepthClock.onVisibility(e, true); // unlocked: home shown
        Looper.advance(0);
        check("Done + power off: rebuilt once home is shown", e.stops == 1 && count("rebuilding the engine") == 1);
        check("Done + power off: the wait was logged once", count("not on screen") == 1);
        HomeDepthClock.onDestroy(e);

        // off and on again before the AOD (still visible, no visibility change): the next 6 s look runs it
        reset();
        e = homeEngine();
        HomeDepthClock.onVisibility(e, false);
        saveClock("{\"clockType\":2}", "1,2,3,4,1.0,0,");
        reload(true);
        Looper.advance(400);
        android.os.PowerManager.interactive = false;
        HomeDepthClock.onVisibility(e, true);
        Looper.advance(1000);
        check("power off and on during the fade: no rebuild while not interactive", e.stops == 0);
        android.os.PowerManager.interactive = true;
        Looper.advance(6000);
        check("power off and on during the fade: rebuilt at the next look", e.stops == 1);
        HomeDepthClock.onDestroy(e);
    }

    @SuppressWarnings("unchecked")
    private static java.util.List<Object[]> queue() throws Exception {
        Field f = Looper.class.getDeclaredField("queue");
        f.setAccessible(true);
        return (java.util.List<Object[]>) f.get(Looper.getMainLooper());
    }

    /** Apply with nothing of the clock changed and no new engine: no rebuild. */
    private static void editorNoReapplyUnchanged() throws Exception {
        reset();
        f3.a e = homeEngine();
        HomeDepthClock.onVisibility(e, false);
        saveClock("{\"clockType\":1,\"style\":\"A\"}", "100,200,900,500,1.0,0,"); // same values written again
        reload(true);
        HomeDepthClock.onVisibility(e, true);
        Looper.advance(10_000);
        check("editor, unchanged clock: no rebuild", e.stops == 0);
        check("editor, unchanged clock: logged as up to date", logged("clock already built from the current settings"));
        HomeDepthClock.onDestroy(e);
    }

    /** The tester's case: position/scale changed, the engine is not replaced: rebuilt as soon as home shows. */
    private static void editorNoReapplyChanged() throws Exception {
        reset();
        f3.a e = homeEngine();
        HomeDepthClock.onVisibility(e, false);
        saveClock("{\"clockType\":1,\"style\":\"A\"}", "100,250,900,550,1.4,0,");
        reload(true);
        Looper.advance(300);
        HomeDepthClock.onVisibility(e, true);
        Looper.advance(0);
        check("editor, clock moved, same engine: rebuilt when home shows", e.stops == 1);
        HomeDepthClock.onDestroy(e);
    }

    /** A preview (or any other) home engine created meanwhile no longer cancels the real engine's check. */
    private static void previewDuringPendingReload() throws Exception {
        reset();
        f3.a home = homeEngine();
        HomeDepthClock.onVisibility(home, false);
        saveClock("{\"clockType\":1,\"style\":\"C\"}", "100,200,900,500,1.0,0,");
        reload(true);
        f3.a preview = homeEngine(); // e.g. Wallpaper and style's home preview, built from the new settings
        preview.preview = true;
        HomeDepthClock.onVisibility(preview, true);
        Looper.advance(2000);
        HomeDepthClock.onVisibility(home, true);
        Looper.advance(0);
        check("preview created during the wait: real engine still rebuilt", home.stops == 1);
        check("preview created during the wait: the fresh preview is not rebuilt", preview.stops == 0);
        HomeDepthClock.onDestroy(home);
        HomeDepthClock.onDestroy(preview);
    }

    // ---- Settings (RELOAD without the extra)

    private static void settingsToggles() throws Exception {
        reset();
        f3.a e = homeEngine();
        HomeDepthClock.onVisibility(e, true);
        reload(false);
        Looper.advance(400);
        check("settings, nothing changed: no rebuild", e.stops == 0);
        SemSystemProperties.P.put(HomeDepthClock.PROP + "_color", "accent");
        reload(false);
        reload(false); // coalesced
        Looper.advance(400);
        check("settings, plain clock colour changed: one rebuild", e.stops == 1);
        build(e); // the rebuilt engine
        SemSystemProperties.P.put(HomeDepthClock.PROP, "0");
        reload(false);
        Looper.advance(400);
        check("settings, switch off: clock removed", e.stops == 2);
        HomeDepthClock.onDestroy(e);

        // switch on while the engine has the stock presenter (no clock)
        Context c = new Context();
        f3.a stock = new f3.a(new h3.f(c, 1, null));
        stock.ctx = c;
        HomeDepthClock.onCreate(stock);
        SemSystemProperties.P.put(HomeDepthClock.PROP, "1");
        reload(false);
        Looper.advance(400);
        check("settings, switch on: clock added", stock.stops == 1);
        HomeDepthClock.onDestroy(stock);
    }

    /** The property is the owner's switch; a second user or guest has a setting of their own, off by default. */
    private static void switchPerUser() throws Exception {
        String on = "sec_ext_home_clock_on";
        try {
            for (int user : new int[] {0, 10}) {
                for (String prop : new String[] {"", "0", "1"}) {
                    for (String own : new String[] {null, "0", "1"}) {
                        reset();
                        android.os.Process.uid = user * 100000 + 10123;
                        SemSystemProperties.P.put(HomeDepthClock.PROP, prop);
                        if (own != null) Settings.System.S.put(on, own);
                        boolean want = "1".equals(user == 0 ? prop : own);
                        Context c = new Context();
                        h3.f stock = new h3.f(c, 1, null);
                        check("user " + user + ", property '" + prop + "', own " + own + ": clock " + want,
                                (HomeDepthClock.presenter(stock, c, 1, null) != stock) == want);
                    }
                }
            }
            // the second user's own switch is part of what a clock was built from
            Context c = new Context();
            Settings.System.S.put(on, "1");
            String was = HomeDepthClock.fingerprint(c);
            SemSystemProperties.P.put(HomeDepthClock.PROP, "0");
            check("second user: the owner's switch changes nothing", was.equals(HomeDepthClock.fingerprint(c)));
            Settings.System.S.put(on, "0");
            check("second user: the own switch counts", !was.equals(HomeDepthClock.fingerprint(c)));
        } finally {
            android.os.Process.uid = 10123;
        }
    }

    private static void nothingToDoLogRateLimited() throws Exception {
        reset();
        SemSystemProperties.P.put(HomeDepthClock.PROP, "0");
        Context c = new Context();
        f3.a e = new f3.a(new h3.f(c, 1, null));
        e.ctx = c;
        HomeDepthClock.onCreate(e);
        String line = "reload (which=1, enabled=false, shared=true): no clock wanted or shown, nothing to rebuild (switch off)";
        reload(false);
        Looper.advance(400);
        check("no clock wanted: says why", count(line) == 1 && e.stops == 0);
        for (int i = 0; i < 5; i++) {
            reload(false);
            Looper.advance(400);
        }
        check("no clock wanted: not repeated within a minute", count(line) == 1);
        Looper.advance(61_000);
        reload(false);
        Looper.advance(400);
        check("no clock wanted: logged again after a minute", count(line) == 2);
        HomeDepthClock.onDestroy(e);
    }

    // ---- shared home+lock engine (h3.b with the gated clock)

    private static final class TestClock extends DepthClock {
        TestClock(Context c, h3.a owner, boolean gated) {
            super(c, "test", null, owner, gated);
        }

        @Override
        String text() {
            return "12:00";
        }

        @Override
        public void a(android.graphics.Canvas canvas) {
            lastDrawn = expected();
        }
    }

    private static f3.a sharedEngine(Context c) {
        h3.b p = new h3.b(c, 7, 0, null);
        f3.a e = new f3.a(p);
        e.ctx = c;
        e.which = 7;
        HomeDepthClock.onCreate(e);
        String fp = HomeDepthClock.fingerprint(c);
        HomeDepthClock.setClock(p, new TestClock(c, p, true));
        HomeDepthClock.built(p, fp);
        return e;
    }

    private static void sharedEngine() throws Exception {
        reset();
        Context c = new Context();
        f3.a e = sharedEngine(c);
        reload(false);
        Looper.advance(400);
        check("shared, nothing changed: no rebuild", e.stops == 0);
        saveClock("{\"clockType\":3}", "1,2,3,4,1.0,0,");
        reload(true);
        HomeDepthClock.onVisibility(e, true); // shown as the lock screen (keyguard locked)
        Looper.advance(30_000);
        check("shared, clock style changed: not rebuilt on the lock screen", e.stops == 0);
        KeyguardWatch.locked = false; // unlock: KeyguardWatch's listener calls redrawIfStale(.., true) on every state
        for (EngineState st : HomeDepthClock.states()) {
            st.redrawIfStale("keyguard gone", true);
        }
        Looper.advance(0);
        check("shared, clock style changed: rebuilt as the keyguard goes away", e.stops == 1);
        HomeDepthClock.onDestroy(e);

        reset();
        e = sharedEngine(c);
        SemSystemProperties.P.put(HomeDepthClock.PROP + "_shared", "0");
        reload(false);
        Looper.advance(400);
        check("shared, turned off with _shared=0: clock removed", e.stops == 1);
        HomeDepthClock.onDestroy(e);

        // a shared engine with the stock flatten presenter (no AOD-fullscreen display flag) never gets a clock
        reset();
        f3.a flat = new f3.a(new h3.f(c, 3, null));
        flat.ctx = c;
        flat.which = 3;
        HomeDepthClock.onCreate(flat);
        reload(false);
        Looper.advance(400);
        check("shared with a presenter that takes no clock: not rebuilt", flat.stops == 0);
        HomeDepthClock.onDestroy(flat);
    }

    /** A later build of the same h3.b that ends without a clock leaves no orphan clock or fingerprint behind. */
    private static void sharedRebuildWithoutClock() throws Exception {
        reset();
        Context c = new Context();
        f3.a e = sharedEngine(c);
        h3.a p = e.g;
        SemSystemProperties.P.put(HomeDepthClock.PROP + "_shared", "0"); // flipped, no RELOAD yet
        HomeDepthClock.afterBuild(p);                                      // h3.a.e again (surface change)
        check("shared rebuild without a clock: old clock entry cleared", HomeDepthClock.clockOf(e) == null);
        check("shared rebuild without a clock: old fingerprint cleared", HomeDepthClock.builtFrom(p) == null);
        p.e = null;                                                        // and the "no presenter data" return
        SemSystemProperties.P.remove(HomeDepthClock.PROP + "_shared");
        HomeDepthClock.setClock(p, new TestClock(c, p, true));
        HomeDepthClock.afterBuild(p);
        check("shared rebuild, no presenter data: old clock entry cleared", HomeDepthClock.clockOf(e) == null);
        HomeDepthClock.onDestroy(e);
    }

    /** 7 -> 6 (new home wallpaper, the shared one stays on the lock screen): a pending check never rebuilds it. */
    private static void sharedDemotedToLockOnly() throws Exception {
        reset();
        Context c = new Context();
        f3.a e = sharedEngine(c);
        HomeDepthClock.onVisibility(e, false); // the editor is in front
        saveClock("{\"clockType\":4}", "1,2,3,4,1.0,0,");
        reload(true);
        e.which = 6;
        KeyguardWatch.locked = true;
        HomeDepthClock.onVisibility(e, true);  // shown as the lock screen
        Looper.advance(10_000);
        check("7->6: lock-only engine not rebuilt by the editor's check", e.stops == 0);
        check("7->6: says why", logged("nothing to rebuild (not a home screen wallpaper)"));
        reload(false);
        Looper.advance(400);
        check("7->6: nor by a Settings RELOAD", e.stops == 0);
        HomeDepthClock.onDestroy(e);
    }

    /** Exercise the process-wide listener last. The earlier gate cases set the cached state directly. */
    private static void keyguardRegistration() throws Exception {
        reset();
        java.util.ArrayDeque<Runnable> callbacks = new java.util.ArrayDeque<>();
        Context c = new Context() {
            @Override public java.util.concurrent.Executor getMainExecutor() { return callbacks::add; }
        };
        f3.a e = sharedEngine(c);
        DepthClock clock = HomeDepthClock.clockOf(e);
        check("watch: no service", !KeyguardWatch.ensure(c) && !clock.showing());

        android.app.KeyguardManager km = new android.app.KeyguardManager();
        c.keyguard = km;
        km.failAdd = km.failRemove = true;
        for (int i = 1; i <= 3; i++) {
            boolean ready = KeyguardWatch.ensure(c);
            km.push(true);
            check("watch: no clock after failed registration " + i, !ready && !clock.showing());
            check("watch: local listener cleaned up " + i,
                    km.size() == 0 && km.adds == i && km.removes == i && km.reads == 0);
            km.push(false);
        }

        km.failAdd = km.failRemove = false;
        km.failRead = true;
        check("watch: failed initial read", !KeyguardWatch.ensure(c) && !clock.showing());
        check("watch: failed read removes registration", !km.connected && km.size() == 0 && km.reads == 1);
        Runnable stale = km.queued;
        km.failRead = false;
        km.locked = true;
        check("watch: recover while locked", KeyguardWatch.ensure(c) && !clock.showing() && km.connected);
        if (stale != null) stale.run();
        check("watch: ignore queued unlock from previous attempt", stale != null && !clock.showing());
        check("watch: reuse successful registration", KeyguardWatch.ensure(c) && km.size() == 1
                && km.adds == 5 && km.removes == 4 && km.reads == 2);
        km.push(false);
        callbacks.remove().run();
        check("watch: show on unlock", clock.showing());
        km.push(true);
        callbacks.remove().run();
        check("watch: hide again on lock", !clock.showing());
        km.push(false);
        km.push(true);
        HomeDepthClock.onDestroy(e);
        f3.a replacement = sharedEngine(c);
        DepthClock current = HomeDepthClock.clockOf(replacement);
        check("watch: two pending transitions", callbacks.size() == 2 && !current.showing());
        callbacks.remove().run();
        check("watch: queued unlock after relock stays hidden", km.locked && !current.showing());
        callbacks.remove().run();
        check("watch: relock delivered", !current.showing());

        km.failRead = true;
        for (int i = 1; i <= 2; i++) {
            km.push(false);
            callbacks.remove().run();
            check("watch: unavailable unlock read " + i, !current.showing());
            int reads = km.reads;
            km.push(true);
            callbacks.remove().run();
            check("watch: lock needs no query " + i, km.reads == reads && !current.showing());
        }
        km.failRead = false;
        km.push(false);
        callbacks.remove().run();
        check("watch: genuine unlock recovers", current.showing() && callbacks.isEmpty()
                && km.size() == 1 && km.adds == 5 && km.removes == 4);
        HomeDepthClock.onDestroy(replacement);
    }

    // ---- DepthClock.showing

    private static void gate() throws Exception {
        reset();
        Context c = new Context();
        h3.b p = new h3.b(c, 7, 0, null);
        f3.a e = new f3.a(p);
        e.ctx = c;
        e.which = 7;
        HomeDepthClock.onCreate(e);
        TestClock gated = new TestClock(c, p, true);
        check("gate: keyguard state unknown -> hidden", !gated.showing());
        KeyguardWatch.locked = false;
        check("gate: keyguard gone, display ON -> shown", gated.showing());
        for (B2.a s : new B2.a[] {B2.a.NONE, B2.a.OFF, B2.a.AOD_WITH_WALLPAPER, B2.a.AOD_WITHOUT_WALLPAPER}) {
            e.display = s;
            check("gate: display " + s + " -> hidden", !gated.showing());
        }
        e.display = B2.a.ON;
        KeyguardWatch.locked = true;
        check("gate: keyguard shown -> hidden", !gated.showing());
        KeyguardWatch.locked = false;
        e.preview = true;
        check("gate: preview engine -> hidden", !gated.showing());
        e.preview = false;
        e.which = 6; // lock-only now (a new home wallpaper was set)
        check("gate: engine without the home flag -> hidden", !gated.showing());
        e.which = 7;
        TestClock orphan = new TestClock(c, new h3.b(c, 7, 0, null), true);
        check("gate: engine not found -> hidden", !orphan.showing());
        check("gate: expected() is empty while hidden", "".equals(orphan.expected()));
        HomeDepthClock.onDestroy(e);

        HomeClockPresenter hp = new HomeClockPresenter(c, 1, null);
        f3.a home = new f3.a(hp);
        home.ctx = c;
        home.which = 1;
        HomeDepthClock.onCreate(home);
        TestClock plain = new TestClock(c, hp, false);
        KeyguardWatch.locked = true;
        check("home-only: shown while the engine is home-only (keyguard not consulted)", plain.showing());
        home.preview = true;
        check("home-only: hidden in a preview engine", !plain.showing());
        home.preview = false;
        home.which = 3;
        check("home-only: hidden once the engine also shows the lock screen", !plain.showing());
        home.which = 2;
        check("home-only: hidden on a lock-only engine", !plain.showing());
        HomeDepthClock.onDestroy(home);
        check("home-only: engine not found -> shown (presenter made for home-only engines only)", plain.showing());
    }
}
