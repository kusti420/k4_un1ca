package com.samsung.android.server.util;

import android.content.ContentResolver;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.SystemProperties;

import com.samsung.android.core.compat.HideAppListStore;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/** Host test of where the Hide-my-applist list lives (dummy package names only): HideAppListStore + SecHmaMigration. */
public class HmaStoreTest {
    static int checks = 0;

    static void check(boolean ok, String what) {
        checks++;
        if (!ok) throw new AssertionError(what);
    }

    static String list(int n) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < n; i++) sb.append(i == 0 ? "" : ",").append("com.example.pkg").append(i);
        return sb.toString();
    }

    /** Settings provider stand-in: table -> user -> key -> value; call() and query() as SettingsProvider answers them. */
    static class FakeSettings extends ContentResolver {
        final Map<String, Map<Integer, Map<String, String>>> t = new HashMap<>();
        boolean failDeleteSecure = false;
        String readFault;

        Map<String, String> tab(String table, int user) {
            return t.computeIfAbsent(table, k -> new HashMap<>()).computeIfAbsent(user, k -> new TreeMap<>());
        }

        public Bundle call(String authority, String method, String arg, Bundle extras) {
            check("settings".equals(authority), "authority");
            String table = method.substring(method.indexOf('_') + 1);
            int user = extras.getInt("_user");
            Bundle r = new Bundle();
            if (method.startsWith("GET_")) {
                if ("null".equals(readFault)) return null;
                if ("empty".equals(readFault)) return r;
                r.putString("value", tab(table, user).get(arg));
            } else if (method.startsWith("DELETE_")) {
                if (failDeleteSecure && table.equals("secure")) throw new RuntimeException("delete failed");
                Map<String, String> values = tab(table, user);
                boolean removed = values.containsKey(arg);
                values.remove(arg);
                r.putInt("result_rows_deleted", removed ? 1 : 0);
            } else {
                throw new AssertionError(method);
            }
            return r;
        }

        public Cursor query(Uri uri, String[] projection, String selection, String[] args, String order) {
            String s = uri.toString();
            check(s.startsWith("content://") && s.contains("@settings/"), "uri " + s);
            int user = Integer.parseInt(s.substring("content://".length(), s.indexOf('@')));
            String table = s.substring(s.indexOf("@settings/") + "@settings/".length());
            final List<String> names = new ArrayList<>(tab(table, user).keySet());
            check(projection.length == 1 && projection[0].equals("name"), "only the key names are asked for");
            return new Cursor() {
                int i = -1;
                public boolean moveToNext() { return ++i < names.size(); }
                public String getString(int c) { check(c == 0, "column"); return names.get(i); }
                public void close() {}
            };
        }
    }

    static void reset() {
        SystemProperties.MAP.clear();
        SystemProperties.level = 4;
        SystemProperties.failSets = false;
        SystemProperties.inject(null, -1);
    }

    /** Everything but the change stamp, which moves on every attempt (HmaCacheTest checks what readers make of it). */
    static Map<String, String> stored() {
        Map<String, String> copy = new HashMap<>(SystemProperties.MAP);
        copy.remove("persist.sys.hma_list.stamp");
        return copy;
    }

    static final String EDITED = "persist.sys.hma_list.edited";

    static void markerFailures() {
        for (String value : new String[] {list(30), "a", ",", "", null}) {
            for (String fault : new String[] {"get", "sticky", "before", "after", "drop"}) {
                reset();
                check(SecHmaMigration.store("a"), "seed unmarked migration");
                Map<String,String> before = stored();
                SystemProperties.failureKey = EDITED;
                SystemProperties.fault = fault;
                check(!HideAppListStore.write(value), "failed marker " + fault);
                check(before.equals(stored()), "restore marker and chunks " + fault);
                SystemProperties.inject(null, -1);
                check(HideAppListStore.write(value), "retry edit");
                check("1".equals(SystemProperties.MAP.get(EDITED)), "mark even reset or identical edit");
            }
        }
        reset();
    }

    static void failedReplacements() {
        String full = "a".repeat(64 * 91);
        String other = "b".repeat(64 * 91 - 1);
        int cases = 0;
        for (String[] pair : new String[][] {
                {full, other}, {full, "short"}, {full, ""}, {full, null}, {full, ","},
                {null, other}, {",", other}, {"short", other}}) {
            for (String mode : new String[] {"before", "after", "sticky", "drop", "get"}) {
                for (int i = 0; i < 64; i++) {
                    reset();
                    check(HideAppListStore.write(pair[0]), "seed");
                    Map<String, String> original = stored();
                    SystemProperties.inject(mode, i);
                    String label = mode + " at piece " + i;
                    check(!HideAppListStore.write(pair[1]), "failure must propagate " + label);
                    if ("get".equals(mode)) check(SystemProperties.writes == 0, "preflight failed " + label);
                    SystemProperties.inject(null, -1);
                    check(original.equals(stored()), "old bytes changed " + label);
                    check(java.util.Objects.equals(pair[0], HideAppListStore.read()), "old value changed " + label);
                    check(HideAppListStore.write(pair[1]), "retry " + label);
                    String want = "".equals(pair[1]) ? null : pair[1];
                    check(java.util.Objects.equals(want, HideAppListStore.read()), "retry value " + label);
                    cases++;
                }
            }
        }
        reset();
        check(HideAppListStore.write(full), "full range");
        check(!HideAppListStore.write(full + "x"), "over capacity");
        check(full.equals(HideAppListStore.read()), "over capacity leaves original");
        // Even a general outage cannot be called a successful save. Undo writes may also be refused.
        SystemProperties.inject("global", 3);
        check(!HideAppListStore.write(other), "outage propagates");
        SystemProperties.failSets = false;
        SystemProperties.inject(null, -1);
        check(HideAppListStore.write(full) && full.equals(HideAppListStore.read()), "recover after outage");
        reset();
        System.out.println("failed replacement cases: " + cases);
    }

    static void updateSelection() {
        reset();
        String defaults = "a,b,a";
        check(HideAppListStore.update(defaults, "a", false), "remove from defaults");
        check("b".equals(HideAppListStore.read()), "set removes duplicate entries");
        check(HideAppListStore.update(defaults, "b", false), "remove last entry");
        check(",".equals(HideAppListStore.read()), "last removal writes explicit empty");
        check(HideAppListStore.update(defaults, "c", true), "add to explicit empty");
        check("c".equals(HideAppListStore.read()), "no defaults added");
        check(HideAppListStore.update(defaults, "c", true), "repeat selection");
        check("c".equals(HideAppListStore.read()), "repeat does not duplicate");
        check(HideAppListStore.write(null), "reset");
        check(HideAppListStore.update("a", "b", true), "add with defaults");
        check(new java.util.HashSet<>(java.util.Arrays.asList(HideAppListStore.read().split(",")))
                .equals(java.util.Set.of("a", "b")), "default included");
        check(HideAppListStore.write(list(30)), "selection seed");
        Map<String, String> original = stored();
        SystemProperties.inject("get", 1);
        check(!HideAppListStore.update(defaults, "d", true), "unreadable selection fails");
        check(SystemProperties.writes == 0 && original.equals(stored()), "no write after failed read");
        SystemProperties.inject("before", 1);
        check(!HideAppListStore.update(defaults, "d", true), "selection write failure");
        check(original.equals(stored()), "failed selection leaves old value");
        SystemProperties.inject(null, -1);
        check(!HideAppListStore.update(defaults, "", true), "empty item rejected");
        check(!HideAppListStore.update(defaults, "a,b", true), "multiple items rejected");
        check(!HideAppListStore.update(defaults, null, false), "missing item rejected");
        check(original.equals(stored()), "no changes on invalid input");
        reset();
        FakeSettings provider = new FakeSettings();
        Bundle args = new Bundle();
        args.putInt("_user", 0);
        Bundle absent = provider.call("settings", "GET_secure", "missing", args);
        check(absent.containsKey("value") && absent.get("value") == null, "absent row has null value");
        provider.tab("secure", 0).put("key", "value");
        check(provider.call("settings", "DELETE_secure", "key", args).getInt("result_rows_deleted") == 1, "deleted");
        check(provider.call("settings", "DELETE_secure", "key", args).getInt("result_rows_deleted") == 0, "absent");
    }

    static void interruptedImport(String manager) {
        String key = "sec_ext_hma_list";
        for (String fault : new String[]{"before", "after", "sticky", "drop", "get"}) {
            reset();
            SystemProperties.level = 3;
            FakeSettings legacy = new FakeSettings();
            legacy.tab("secure", 0).put(key, "first,last");
            SystemProperties.failureKey = EDITED;
            SystemProperties.fault = fault;
            check(!SecHmaMigration.moveHmaList(legacy, new int[]{0}, manager), "marker should fail");
            SystemProperties.inject(null, -1);
            check(!HideAppListStore.update("fallback", "extra", true), "unmarked incomplete edit " + fault);
            check(SecHmaMigration.moveHmaList(legacy, new int[]{0}, manager), "marker retry");
            check(HideAppListStore.update("fallback", "extra", true), "verified list editable before cleanup commit");
            check(HideAppListStore.load("fallback").equals(java.util.Set.of("first", "last", manager, "extra")), "marker lost originals");
        }
        reset();
        SystemProperties.level = 0;
        check(SecHmaMigration.moveHmaList(new FakeSettings(), new int[]{0}, manager), "fresh import");
        check(HideAppListStore.update("default", "extra", true), "fresh editable");
        check(HideAppListStore.load("default").equals(java.util.Set.of("default", "extra")), "fresh defaults");
        reset();
        // A restore can remove the provider row before the next retry. A failed
        // copy must leave the pre-import chunks intact even when shrinking.
        for (String fault : new String[]{"before", "after", "drop", "sticky", "get"}) {
            for (int index = 0; index < 6; index++) {
                for (boolean expand : new boolean[]{true, false}) {
                    reset();
                    String prior = expand ? "restored" : list(30);
                    check(SecHmaMigration.store(prior), "seed restore");
                    FakeSettings resolver = new FakeSettings();
                    resolver.tab("secure", 0).put(key, expand ? list(30) : "old");
                    SystemProperties.inject(fault, index);
                    check(!SecHmaMigration.moveHmaList(resolver, new int[]{0}, manager), "copy failure " + fault + index);
                    SystemProperties.inject(null, -1);
                    resolver.tab("secure", 0).remove(key);
                    check(SecHmaMigration.moveHmaList(resolver, new int[]{0}, manager), "absent retry");
                    check(prior.equals(HideAppListStore.read()), "partial import published " + fault + index + expand);
                }
            }
        }
        String original = list(30);
        int[] users = {0, 10, 42};
        for (String fault : new String[]{"null", "empty", "before", "after", "drop"}) {
            for (int index = 0; index < 6; index++) {
                reset();
                FakeSettings s = new FakeSettings();
                for (int u : users) s.tab("secure", u).put(key, u == 0 ? original : "profile" + u);
                s.readFault = fault;
                SystemProperties.inject(fault, index);
                check(!SecHmaMigration.moveHmaList(s, users, manager), "import should fail " + fault + index);
                for (int u : users) check(s.tab("secure", u).containsKey(key), "source lost");
                SystemProperties.inject(null, -1);
                check(!HideAppListStore.update("fallback", "extra", true), "added to incomplete import " + fault);
                check(!HideAppListStore.update("fallback", "com.example.pkg0", false), "removed from incomplete import");
                check(HideAppListStore.read() == null, "partial list exposed");
                s.readFault = null;
                check(SecHmaMigration.moveHmaList(s, users, manager), "retry failed");
                for (int u : users) check(!s.tab("secure", u).containsKey(key), "cleanup failed");
                check((original + "," + manager).equals(HideAppListStore.read()), "original changed");
                check(HideAppListStore.update("fallback", "extra", true), "retry add");
                check(HideAppListStore.update("fallback", "com.example.pkg0", false), "retry remove");
                java.util.Set<String> expected = new java.util.HashSet<>(java.util.Arrays.asList(original.split(",")));
                expected.add(manager);
                expected.add("extra");
                expected.remove("com.example.pkg0");
                check(expected.equals(HideAppListStore.load("fallback")), "unrelated item changed");
            }
        }
        reset();
    }

    public static void main(String[] a) {
        String manager = "com.example.manager";

        // ---- HideAppListStore
        reset();
        check(HideAppListStore.read() == null, "nothing stored reads as null (built-in default)");
        interruptedImport(manager);
        markerFailures();
        String l30 = list(30);
        check(l30.length() > 91 * 3, "the test list needs several pieces");
        check(HideAppListStore.write(l30), "write long");
        check(l30.equals(HideAppListStore.read()), "long list round trip");
        check(SystemProperties.get("persist.sys.hma_list.0", "").length() == 91, "pieces are 91 characters");
        for (String k : SystemProperties.MAP.keySet()) check(k.startsWith("persist.sys.hma_list."), "only hma_list props: " + k);
        check(HideAppListStore.write(list(2)), "write short");
        check(list(2).equals(HideAppListStore.read()), "shorter list replaces the long one");
        check(stored().size() == 2 && "1".equals(SystemProperties.MAP.get(EDITED)), "pieces of the longer list are cleared");
        check(HideAppListStore.write(","), "hide nothing");
        check(",".equals(HideAppListStore.read()), "\",\" survives");
        check(HideAppListStore.write(""), "empty write");
        check(HideAppListStore.read() == null && stored().equals(java.util.Map.of(EDITED, "1")), "empty = nothing stored = default");
        check(!HideAppListStore.write(list(2000)), "too long is refused");
        SystemProperties.failSets = true;
        check(!HideAppListStore.write(list(3)), "a failed set reports false");
        reset();

        // ---- SecHmaMigration.store / load are the same layout
        check(SecHmaMigration.store(l30) && l30.equals(HideAppListStore.read()), "migration store read by the framework class");
        check(HideAppListStore.write(list(11)) && list(11).equals(SecHmaMigration.load()), "framework store read by the migration");
        check(SecHmaMigration.store(list(2)) && stored().size() == 2 && "1".equals(SystemProperties.MAP.get(EDITED)), "shrinking clears the rest");
        check(SecHmaMigration.withManager(list(3), manager).endsWith("," + manager), "manager appended");
        check(SecHmaMigration.withManager(list(3) + "," + manager, manager).equals(list(3) + "," + manager), "manager present: unchanged");
        check(",".equals(SecHmaMigration.withManager(",", manager)), "hide nothing stays");
        check("".equals(SecHmaMigration.withManager("", manager)) && SecHmaMigration.withManager(null, manager) == null, "default stays default");

        // ---- migration of the Settings state of a phone that used the feature and the keybox import
        reset();
        FakeSettings s = new FakeSettings();
        String old = list(12);
        s.tab("secure", 0).put("sec_ext_hma_list", old);
        s.tab("secure", 10).put("sec_ext_hma_list", list(2));
        s.tab("secure", 0).put("sec_ext_keybox_data", "KEYMATERIAL-PLACEHOLDER");
        s.tab("secure", 10).put("sec_ext_keybox_data", "KEYMATERIAL-PLACEHOLDER");
        s.tab("secure", 0).put("sec_ext_keybox_status", "1");
        s.tab("system", 0).put("unica_keybox_data", "KEYMATERIAL-PLACEHOLDER");
        s.tab("global", 0).put("sec_ext_keybox_x", "1");
        s.tab("secure", 0).put("sec_ext_hma_other", "kept");
        s.tab("secure", 0).put("user_setup_complete", "1");
        s.tab("system", 0).put("screen_brightness", "100");
        int[] users = {0, 10};
        check(SecHmaMigration.moveHmaList(s, users, manager), "hma move ok");
        check(SecHmaMigration.removeKeyboxKeys(s, users), "keybox sweep ok");
        for (String table : new String[] {"system", "secure", "global"}) {
            for (int u : users) {
                for (String k : s.tab(table, u).keySet()) {
                    check(!k.contains("keybox") && !k.equals("sec_ext_hma_list"), "still in Settings: " + table + "/" + u + "/" + k);
                }
            }
        }
        check(s.tab("secure", 0).containsKey("user_setup_complete") && s.tab("system", 0).containsKey("screen_brightness")
                && "kept".equals(s.tab("secure", 0).get("sec_ext_hma_other")), "unrelated settings untouched");
        check((old + "," + manager).equals(HideAppListStore.read()), "user 0 list (plus the manager) is in the properties");

        // a failed store keeps the Settings value for the next boot
        reset();
        s = new FakeSettings();
        s.tab("secure", 0).put("sec_ext_hma_list", old);
        SystemProperties.failSets = true;
        check(!SecHmaMigration.moveHmaList(s, users, manager), "failed store reports false");
        check(old.equals(s.tab("secure", 0).get("sec_ext_hma_list")), "old value kept after a failed store");
        SystemProperties.failSets = false;
        check(SecHmaMigration.moveHmaList(s, users, manager), "retry works");
        check(!s.tab("secure", 0).containsKey("sec_ext_hma_list") && HideAppListStore.read() != null, "retry moved it");

        // nothing stored in Settings: nothing is invented (default list applies), the key stays absent
        reset();
        s = new FakeSettings();
        check(SecHmaMigration.moveHmaList(s, users, manager) && HideAppListStore.read() == null, "no value: no properties");
        // "hide nothing" survives the move
        s.tab("secure", 0).put("sec_ext_hma_list", ",");
        check(SecHmaMigration.moveHmaList(s, users, manager) && ",".equals(HideAppListStore.read()), "\",\" moved as is");

        // a delete that fails is reported (the step is retried)
        s = new FakeSettings();
        s.tab("secure", 0).put("sec_ext_keybox_data", "KEYMATERIAL-PLACEHOLDER");
        s.failDeleteSecure = true;
        check(!SecHmaMigration.removeKeyboxKeys(s, users), "failed delete reported");

        failedReplacements();
        updateSelection();
        System.out.println("HmaStoreTest: " + checks + " checks passed");
    }
}
