package com.samsung.android.server.util;

import android.content.ContentResolver;
import android.content.Context;
import android.os.SystemProperties;
import android.util.Slog;

import java.io.File;
import java.util.Arrays;

public final class BootTest {
    private static final File PENDING = new File("system/setup_defaults_v1.pending");
    private static final File DIR = PENDING.getParentFile();
    private static final File V2 = new File(DIR, "setup_defaults_v2.pending");
    private static final File V3 = new File(DIR, "setup_defaults_v3.pending");
    private static Context context;
    private static ContentResolver resolver;
    private static int checks;
    private static String scenario;

    private static void check(boolean condition, String reason) {
        if (!condition) throw new AssertionError(scenario + ": " + reason);
        checks++;
    }

    private static void reset(String mode) {
        scenario = mode;
        check(!PENDING.exists() && !V2.exists() && !V3.exists(), "leaked pending file");
        context = new Context();
        resolver = context.getContentResolver();
        resolver.mode = mode;
        SystemProperties.level = SystemProperties.block = 0;
        SystemProperties.commits.clear();
        SystemProperties.props.clear();
        SecManagerRepair.starts = Slog.applied = 0;
    }

    private static void boot() {
        int starts = SecManagerRepair.starts;
        int users = SecUserSettings.starts;
        SecFirstBootDefaults.apply(context);
        check(SecManagerRepair.starts == starts + 1, "per-boot work skipped");
        check(SecUserSettings.starts == users + 1, "later users not followed");
    }

    private static void selectionMigration() throws Exception {
        String expected = "example.app,com.resukisu.resukisu";
        for (String mode : new String[]{"get-null", "get-empty", "get-type", "delete-null",
                "delete-empty", "delete-type", "delete-zero", "lost-reply", "profile", "verify-null"}) {
            reset(mode);
            SystemProperties.level = 3;
            resolver.selection = "example.app";
            boot();
            boolean readFailure = mode.startsWith("get-");
            if (readFailure) {
                check(resolver.deletes == 0 && SecHmaMigration.load() == null, "mutated after bad read");
            } else {
                check(expected.equals(SecHmaMigration.load()), "selection not copied");
            }
            if (readFailure || mode.startsWith("delete-"))
                check("example.app".equals(resolver.selection), "lost source");
            check(SystemProperties.level == 3, "committed despite ambiguous provider result");
            resolver.mode = "";
            boot();
            check(SystemProperties.level == 4 && resolver.selection == null, "retry incomplete");
            check(expected.equals(SecHmaMigration.load()), "retry lost selection");
        }
        // A picker save between attempts supersedes the older Settings row. The picker
        // writes its marker last, unlike migration, which may leave a partial chunk.
        String edited = "persist.sys.hma_list.edited";
        for (String mode : new String[]{"get-null", "get-empty", "delete-zero", "delete-null",
                "delete-empty", "delete-type"}) {
            for (String choice : new String[]{"new.app", ",", null}) {
                reset(mode);
                SystemProperties.level = 3;
                resolver.selection = "example.app";
                boot();
                check(SystemProperties.level == 3 && resolver.selection != null, "expected pending copy");
                if (choice == null) SystemProperties.props.remove(SecHmaMigration.PREFIX + "0");
                else check(SecHmaMigration.store(choice), "seed picker selection");
                SystemProperties.set(edited, "1");
                resolver.mode = "";
                boot();
                check(SystemProperties.level == 4 && resolver.selection == null, "retry cleanup incomplete");
                check(java.util.Objects.equals(choice, SecHmaMigration.load()), "retry overwrote picker save");
                boot();
                check(java.util.Objects.equals(choice, SecHmaMigration.load()), "later boot changed picker save");
            }
        }
        reset("partial copy");
        SystemProperties.level = 3;
        resolver.selection = "example.app";
        check(SecHmaMigration.store("exam"), "seed partial copy");
        SystemProperties.set(edited, "unexpected");
        boot();
        check(SystemProperties.level == 3 && "example.app".equals(resolver.selection)
                && "exam".equals(SecHmaMigration.load()), "ambiguous marker consumed legacy choice");
        SystemProperties.props.remove(edited);
        boot();
        check(SystemProperties.level == 4 && resolver.selection == null
                && expected.equals(SecHmaMigration.load()), "partial copy mistaken for picker save");
        reset("restored properties without legacy row");
        SystemProperties.level = 3;
        check(SecHmaMigration.store("existing.app"), "seed restored choice");
        boot();
        check(SystemProperties.level == 4 && "existing.app".equals(SecHmaMigration.load()),
                "missing legacy row erased restored selection");
        for (String value : new String[]{null, "", ","}) {
            reset("choice " + value);
            SystemProperties.level = 3;
            resolver.selection = value;
            boot();
            check(SystemProperties.level == 4 && resolver.selection == null, "cleanup incomplete");
            check(",".equals(value) ? ",".equals(SecHmaMigration.load()) : SecHmaMigration.load() == null,
                    "default or explicit empty choice changed");
        }
    }

    // Only deletion fails. Reads and writes still use the real per-user file across boots.
    static class Request extends File {
        static File blocked;
        Request(String path) { super(path); }
        @Override public boolean delete() {
            return !equals(blocked) && super.delete();
        }
    }

    private static void overlayCleanup() throws Exception {
        for (int applied : new int[]{0, 10}) {
            reset("cleanup failed for user " + applied);
            SystemProperties.level = 1;
            int failed = 10 - applied;
            File overlays = new File(DIR, "overlays.xml");
            check(overlays.createNewFile(), "overlay fixture");
            SecFirstBootDefaults.captureLegacyOverlayState();
            Request.blocked = new File("./system/users/" + applied + "/setup_defaults_v2.pending");
            context.failed = failed;
            boot();
            check(context.enabled.equals(java.util.Set.of(applied)), "initial overlay state");
            check(Request.blocked.isFile() && V2.isFile() && SystemProperties.level == 4,
                    "cleanup failure not exercised");
            check(overlays.delete(), "prune legacy entries");
            context.enabled.remove(applied); // User switches Pure black off in Settings.
            context.attempts.clear();
            context.failed = -1;
            SecFirstBootDefaults.captureLegacyOverlayState();
            boot();
            check(!context.enabled.contains(applied), "cleanup retry reversed user's off choice");
            check(context.enabled.contains(failed) && context.attempts.equals(Arrays.asList(failed)),
                    "genuine enable failure must retry independently");
            File retained = Request.blocked;
            Request.blocked = null;
            context.attempts.clear();
            boot();
            check(!retained.exists() && !V2.exists(), "cleanup not retired");
            check(context.attempts.isEmpty() && context.enabled.equals(java.util.Set.of(failed)),
                    "successful cleanup changed overlay state");
        }
    }

    private static void independentSteps() throws Exception {
        String old = "10_secure/k" + "4_home_clock_item";
        String key = "10_secure/sec_ext_home_clock_item";
        String removed = "0_secure/sec_ext_keybox_data";
        reset("dropped");
        SystemProperties.level = 1;
        resolver.rows.put(old, "layout");
        resolver.rows.put(removed, "obsolete");
        resolver.selection = "example.app";
        resolver.faultKey = key;
        for (int attempt = 1; attempt <= 4; attempt++) {
            boot();
            check(!resolver.rows.containsKey(removed), "v2 blocked v3 cleanup");
            check(resolver.selection == null && resolver.migrations == 1, "v2 blocked or replayed v4");
            check(SystemProperties.commits.equals(Arrays.asList(3, 4)), "v2 blocked later commits");
            check(V2.isFile() && resolver.faultWrites == attempt, "v2 retry missing");
            check("layout".equals(resolver.rows.get(old)), "v2 lost the source");
        }
        resolver.mode = "";
        boot();
        check(!V2.exists() && "layout".equals(resolver.rows.get(key)), "v2 recovery");
        check(SystemProperties.level == 4 && resolver.migrations == 1, "retry regressed level");
        reset("v3-refused");
        SystemProperties.level = 2;
        resolver.rows.put(removed, "obsolete");
        resolver.faultKey = removed;
        boot();
        check(SystemProperties.level == 4 && V3.isFile() && resolver.migrations == 1, "v3 blocked v4");
        resolver.mode = "";
        boot();
        check(!resolver.rows.containsKey(removed) && !V3.exists(), "v3 recovery");
        check(SystemProperties.commits.equals(Arrays.asList(4)) && resolver.migrations == 1, "replayed v4");

        reset("dropped");
        SystemProperties.level = 1;
        resolver.faultKey = key;
        resolver.rows.put(old, "layout");
        check(V2.mkdir(), "simulate unavailable v2 retry storage");
        boot();
        check(SystemProperties.level == 1 && resolver.migrations == 0, "advanced without durable retry");
        check(V2.delete(), "restore v2 storage");
        boot();
        check(V2.isFile() && SystemProperties.level == 4, "failed to record retry after storage recovery");
        SystemProperties.level = 5;
        resolver.mode = "";
        boot();
        check(!V2.exists() && SystemProperties.level == 5 && resolver.migrations == 1, "future marker regressed");

        for (int step : new int[]{2, 3}) {
            reset("resolver throws in v" + step);
            SystemProperties.level = step - 1;
            context.failNext = true;
            boot();
            File retry = step == 2 ? V2 : V3;
            check(retry.isFile() && SystemProperties.level == 4 && resolver.migrations == 1, "exception blocked v4");
            boot();
            check(!retry.exists() && resolver.migrations == 1, "failed to retry exception independently");
        }

        reset("legacy state while v2 pending");
        SystemProperties.level = 4;
        File overlay = new File(DIR, "overlays.xml");
        check(overlay.createNewFile() && V2.createNewFile(), "pending overlay fixture");
        SecFirstBootDefaults.captureLegacyOverlayState();
        boot();
        check(context.attempts.size() == 2 && !V2.exists(), "missed overlay with high marker");
        SecFirstBootDefaults.captureLegacyOverlayState();
        check(!new File(DIR, "users/10/setup_defaults_v2.pending").exists(), "recaptured retired overlay");
        check(overlay.delete(), "remove overlay fixture");

        reset("dropped");
        SystemProperties.level = 1;
        resolver.rows.put(old, "layout");
        resolver.faultKey = key;
        resolver.selection = "example.app";
        context.failNext = true;
        boot();
        check(V2.isFile() && SystemProperties.level == 4, "resolver failure lost v2");
        resolver.rows.put("0_secure/un" + "ica_hma_list", "late.app");
        resolver.mode = "";
        boot();
        check(!V2.exists() && resolver.selection == null && resolver.migrations == 1, "late v2 replayed list");

        // All ordinary A-prefix settings must permit independent progress.
        for (String id : new String[]{"0_system/", "10_system/", "0_secure/", "10_secure/", "0_global/"}) {
            for (String name : new String[]{"secure_ss", "ss_detection", "allow_downgrade", "allow_sdkbypass",
                    "hma", "hide_dev", "hide_dev_list"}) {
                reset("dropped");
                String source = id + "un" + "ica_" + name;
                resolver.rows.put(source, "custom");
                resolver.faultKey = id + "sec_ext_" + name;
                boot();
                check(V2.isFile() && SystemProperties.level == 4 && resolver.migrations == 1,
                        "blocked later steps for " + name);
                resolver.mode = "";
                boot();
                check(!V2.exists() && "custom".equals(resolver.rows.get(resolver.faultKey))
                        && !resolver.rows.containsKey(source) && resolver.migrations == 1,
                        "retry lost value or replayed later steps for " + name);
            }
        }

        // v4 consumes this v2 destination. Never leave a late copy behind.
        reset("undeleted");
        SystemProperties.level = 1;
        resolver.faultKey = "0_secure/un" + "ica_hma_list";
        resolver.rows.put(resolver.faultKey, "old.app");
        resolver.selection = "new.app";
        resolver.rows.put(removed, "obsolete");
        boot();
        check(V2.isFile() && !resolver.rows.containsKey(removed), "dependent retry blocked v3");
        resolver.mode = "";
        boot();
        check(!V2.exists() && SystemProperties.level == 4 && resolver.selection == null
                && !resolver.rows.containsKey(resolver.faultKey), "late list left in Settings");
        check("new.app,com.resukisu.resukisu".equals(SecHmaMigration.load()), "newer list overwritten");
    }

    public static void main(String[] args) throws Exception {
        check(DIR.mkdir(), "test directory");
        File users = new File(DIR, "users");
        check(users.mkdir(), "user directory");
        for (String mode : new String[]{"reject", "drop", "throwWrite", "throwRead", "failed",
                "empty", "ambiguous", "lost", "changed"}) {
            reset(mode);
            boot();
            check(!SystemProperties.commits.contains(1), "v1 falsely committed");
            check(Slog.applied == 0, "false v1 success");
            check(PENDING.isFile(), "missing durable retry");
            check(SystemProperties.commits.equals(Arrays.asList(2, 3, 4)), "blocked later migrations");
            int writes = resolver.writes;
            boolean unreadable = mode.equals("throwRead") || mode.equals("failed") || mode.equals("empty");
            check(writes == (unreadable ? 0 : 1), "unexpected writes");
            String prior = resolver.value;
            resolver.mode = "";
            boot();
            check(!PENDING.exists(), "retry left pending");
            check(resolver.writes == writes + (prior == null ? 1 : 0), "retry overwrote a choice");
            check((prior == null ? "1" : prior).equals(resolver.value), "wrong final setting");
            check(resolver.migrations == 1 && SystemProperties.commits.size() == 3, "repeated migrations");
        }

        reset("drop");
        for (int attempt = 1; attempt <= 10; attempt++) {
            boot();
            check(PENDING.isFile() && resolver.writes == attempt, "lost retry on repeated drop");
            check(resolver.migrations == 1, "repeated subsequent migrations");
        }
        resolver.mode = "";
        boot();
        check("1".equals(resolver.value) && !PENDING.exists(), "recovery after ten dropped writes");

        reset("reject");
        boot();
        resolver.value = "0";
        resolver.mode = "";
        boot();
        check(resolver.writes == 1 && "0".equals(resolver.value), "lost choice after rejection");

        for (String value : new String[]{"0", "1", "unexpected"}) {
            reset("restored " + value);
            resolver.value = value;
            boot();
            check(resolver.writes == 0 && value.equals(resolver.value), "overwrote restored value");
            check(SystemProperties.level == 4 && Slog.applied == 0, "restore handling");
        }

        reset("fresh");
        boot();
        check("1".equals(resolver.value) && resolver.writes == 1 && Slog.applied == 1, "fresh defaults");
        check(SystemProperties.commits.equals(Arrays.asList(1, 2, 3, 4)), "fresh order");
        resolver.value = "0";
        boot();
        check("0".equals(resolver.value) && resolver.writes == 1, "overrode later opt out");

        for (int level : new int[]{1, 2, 3, 4, 5}) {
            reset("upgrade " + level);
            SystemProperties.level = level;
            boot();
            check(resolver.writes == 0 && resolver.reads == 0, "upgrade replayed v1");
            check(SystemProperties.level == Math.max(4, level), "upgrade level");
        }

        reset("reject");
        check(users.delete(), "remove user directory");
        check(DIR.delete(), "simulate unavailable storage");
        boot();
        check(SystemProperties.level == 0 && SystemProperties.commits.isEmpty(), "lost retry on IO failure");
        check(DIR.mkdir() && users.mkdir(), "restore storage");
        resolver.mode = "";
        boot();
        check(SystemProperties.level == 4 && "1".equals(resolver.value), "storage retry failed");

        reset("reject");
        SystemProperties.block = 2;
        boot();
        check(PENDING.isFile() && SystemProperties.level == 0, "pending not recorded before v2");
        resolver.mode = "";
        resolver.value = "0";
        SystemProperties.block = 0;
        boot();
        check(resolver.writes == 1 && !PENDING.exists() && SystemProperties.level == 4, "interrupted migration");

        reset("marker failed");
        SystemProperties.block = 1;
        boot();
        check(SystemProperties.level == 0 && resolver.writes == 1, "marker failure");
        resolver.value = "0";
        SystemProperties.block = 0;
        boot();
        check("0".equals(resolver.value) && resolver.writes == 1, "marker retry overwrote choice");
        reset("unavailable users");
        SystemProperties.level = 1;
        check(users.delete(), "remove users");
        boot();
        boolean deferred = SystemProperties.level == 1;
        check(users.mkdir() && new File(users, "10.xml").createNewFile(), "profile fixture");
        boot();
        check(SystemProperties.level == 4, "directory recovery");
        check(new File(users, "0").mkdir() && new File(users, "10").mkdir(), "per-user storage");
        independentSteps();
        overlayCleanup();
        reset("overlay");
        SystemProperties.level = 1;
        File overlays = new File(DIR, "overlays.xml");
        check(overlays.createNewFile(), "overlay fixture");
        SecFirstBootDefaults.captureLegacyOverlayState();
        context.failed = 10;
        boot();
        check(context.attempts.containsAll(Arrays.asList(0, 10)), "overlay targets");
        check(overlays.delete(), "prune legacy entries");
        context = new Context();
        SecFirstBootDefaults.captureLegacyOverlayState();
        boot();
        check(context.attempts.equals(Arrays.asList(10)), "retry failed user only");
        boot();
        check(context.attempts.size() == 1 && SystemProperties.level == 4, "overlay replay");
        for (String id : new String[]{"0_system/", "10_system/", "0_secure/", "10_secure/", "0_global/"}) {
            for (String suffix : new String[]{"item", "item_rect", "bundle", "xf"}) {
                String old = id + "k" + "4_home_clock_" + suffix;
                String key = id + "sec_ext_home_clock_" + suffix;
                for (String mode : new String[]{"dropped", "throw", "missing", "invalid", "undeleted", "existing"}) {
                    reset(mode);
                    SystemProperties.level = 1;
                    resolver.rows.put(old, "layout");
                    boolean existing = mode.equals("existing");
                    if (existing) resolver.rows.put(key, "custom");
                    resolver.faultKey = mode.equals("undeleted") || mode.equals("invalid") ? old : key;
                    boot();
                    if (!existing) {
                        check("layout".equals(resolver.rows.get(old)), "lost source " + old);
                        check(SystemProperties.level == 4 && V2.isFile(), "missing independent retry");
                        resolver.mode = "";
                        boot();
                    }
                    check(SystemProperties.level == 4 && !resolver.rows.containsKey(old), "retirement");
                    check((existing ? "custom" : "layout").equals(resolver.rows.get(key)), "destination");
                }
            }
        }
        check(deferred, "unavailable user list committed");
        selectionMigration();
        System.out.println("First boot defaults: " + checks + " checks passed");
    }
}
