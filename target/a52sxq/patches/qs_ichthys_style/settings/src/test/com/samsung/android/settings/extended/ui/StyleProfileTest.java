package com.samsung.android.settings.extended.ui;

import android.content.Context;
import android.provider.Settings;
import android.os.SemSystemProperties;
import java.util.HashMap;

public final class StyleProfileTest {
    private static final String SPLIT = "split_quick_panel", PREV = "k4_shoal_prev_split";
    private static final String GUARD = "k4_shoal_forced_off", TILES = "k4_shoal_big_tiles";
    private static final String KEY = "sec_ext_shoal_qs";
    private static int failures;

    private static void check(boolean ok, String label) {
        if (!ok) {
            System.out.println("FAIL " + label);
            failures++;
        }
    }

    private static void replay(int user, String original) {
        Context owner = new Context(0), other = new Context(user);
        var first = owner.getContentResolver();
        var second = other.getContentResolver();
        Settings.Global.values.clear();
        SemSystemProperties.VALUES.clear();
        Settings.Secure.putString(first, SPLIT, original);
        Settings.Secure.putString(first, TILES, "Wifi");
        Settings.Secure.putString(second, SPLIT, "1");
        Settings.Secure.putString(second, TILES, "Flashlight");
        var profileBefore = new HashMap<>(second.secure);
        var phone = new ShoalQsStyleController(owner, KEY);
        var profile = new ShoalQsStyleController(other, KEY);
        check(phone.getAvailabilityStatus() == 0 && phone.setChecked(true), "owner enable");
        check("0".equals(first.secure.get(SPLIT)) && "Wifi".equals(first.secure.get(TILES)), "owner layout");
        check((original == null ? "default" : original).equals(first.secure.get(PREV)), "owner backup");
        int writes = Settings.Global.writes;
        check(!profile.setChecked(false), "foreign disable accepted");
        check(phone.isChecked() && Settings.Global.writes == writes, "owner style interrupted");
        check(profile.getAvailabilityStatus() == 4, "profile permitted device switch");
        check(phone.setChecked(false) && !phone.isChecked(), "owner disable");
        check((original == null ? "1" : original).equals(first.secure.get(SPLIT))
                && !first.secure.containsKey(PREV), "owner restore");
        Settings.Global.putString(first, GUARD, "1");
        writes = Settings.Global.writes;
        check(!profile.setChecked(true), "foreign enable accepted");
        check("off".equals(SemSystemProperties.get(ShoalQsStyleController.PROP))
                && "1".equals(Settings.Global.getString(first, GUARD))
                && Settings.Global.writes == writes, "profile rewrote property, guard or restart");
        check(profileBefore.equals(second.secure), "profile split, tiles or backup changed");
        check(phone.setChecked(true) && phone.isChecked() && Settings.Global.getString(first, GUARD) == null,
                "owner explicit re-enable");
        if (user >= 0) {
            var accent = new ShoalQsOptionController(other, "sec_ext_shoal_accent");
            var notes = new ShoalQsOptionController(other, "sec_ext_shoal_notes");
            check(accent.getAvailabilityStatus() == 0 && accent.setChecked(false)
                    && "0".equals(second.secure.get("k4_shoal_accent"))
                    && !first.secure.containsKey("k4_shoal_accent"), "profile accent");
            check(notes.getAvailabilityStatus() == 0 && notes.setChecked(false)
                    && "0".equals(second.system.get("qs_notes_page"))
                    && !first.system.containsKey("qs_notes_page"), "profile notes");
        }
    }

    private static void guardedEnable() {
        String prop = ShoalQsStyleController.PROP;
        String signal = "k4_qs_style_restart";
        for (String style : new String[]{"off", "shoal"}) {
            for (String split : new String[]{null, "0", "1"}) {
                for (String fault : new String[]{"reject", "throw", "split"}) {
                    Context owner = new Context(0);
                    var cr = owner.getContentResolver();
                    var phone = new ShoalQsStyleController(owner, KEY);
                    Settings.Global.values.clear();
                    Settings.Global.values.put(GUARD, "1");
                    SemSystemProperties.set(prop, style);
                    Settings.Secure.putString(cr, SPLIT, split);
                    if ("0".equals(split)) cr.secure.put(PREV, "1"); // pending restore
                    var before = new HashMap<>(cr.secure);
                    if (fault.equals("throw")) Settings.throwOnWrite = GUARD;
                    else cr.reject = fault.equals("split") ? SPLIT : GUARD;
                    String label = fault + "/" + style + "/" + split;
                    check(!phone.setChecked(true) && !phone.isChecked(), label + " rejected enable");
                    check(style.equals(SemSystemProperties.get(prop)) && before.equals(cr.secure)
                            && "1".equals(Settings.Global.values.get(GUARD))
                            && !Settings.Global.values.containsKey(signal), label + " state changed");
                    cr.reject = Settings.throwOnWrite = null;
                    check(phone.setChecked(true) && phone.isChecked()
                            && Settings.Global.values.containsKey(signal)
                            && !Settings.Global.values.containsKey(GUARD), label + " explicit retry");
                    check(phone.setChecked(false) && "1".equals(cr.secure.get(SPLIT)), label + " restore");
                }
            }
        }
        for (boolean enable : new boolean[]{true, false}) {
            for (boolean ignored : new boolean[]{false, true}) {
                Context owner = new Context(0);
                var cr = owner.getContentResolver();
                var phone = new ShoalQsStyleController(owner, KEY);
                Settings.Global.values.clear();
                SemSystemProperties.set(prop, enable ? "off" : "shoal");
                cr.secure.put(SPLIT, enable ? "1" : "0");
                if (!enable) cr.secure.put(PREV, "1");
                var before = new HashMap<>(cr.secure);
                if (ignored) SemSystemProperties.ignoreSet = prop;
                else SemSystemProperties.throwOnSet = prop;
                try {
                    check(!phone.setChecked(enable) && phone.isChecked() != enable
                            && before.equals(cr.secure) && Settings.Global.values.isEmpty(), "property rejection");
                } catch (RuntimeException e) {
                    check(false, "property exception escaped");
                } finally {
                    SemSystemProperties.throwOnSet = SemSystemProperties.ignoreSet = null;
                }
            }
        }
    }

    private static void rejectedWrites() {
        Context owner = new Context(0);
        var cr = owner.getContentResolver();
        SemSystemProperties.VALUES.clear();
        Settings.Global.values.clear();
        var phone = new ShoalQsStyleController(owner, KEY);
        Settings.Secure.putString(cr, SPLIT, "1");
        cr.reject = PREV;
        check(!phone.setChecked(true) && !phone.isChecked() && "1".equals(cr.secure.get(SPLIT)),
                "failed backup must preserve split");
        cr.reject = SPLIT;
        check(!phone.setChecked(true) && !phone.isChecked() && "1".equals(cr.secure.get(SPLIT))
                && !cr.secure.containsKey(PREV), "failed enable must release new backup");
        cr.reject = null;
        check(phone.setChecked(true) && phone.isChecked(), "later enable");
        cr.reject = SPLIT;
        check(phone.setChecked(false) && !phone.isChecked() && "1".equals(cr.secure.get(PREV)),
                "failed restore must retain backup for SystemUI");
        cr.reject = null;
        check(phone.setChecked(false) && "1".equals(cr.secure.get(SPLIT)) && !cr.secure.containsKey(PREV),
                "restore retry");
    }

    // TogglePreferenceController returns setChecked directly. A false result keeps
    // the old row state and SwitchPreferenceCompat restores the previous thumb.
    private static void toggle(ShoalQsOptionController option, boolean accept, String label) {
        boolean old = option.isChecked();
        boolean accepted = option.setChecked(!old);
        check(accepted == accept, label + " listener");
        check(option.isChecked() == (accepted ? !old : old), label + " visible vs stored");
    }

    private static void floorRow(Context owner) {
        var cr = owner.getContentResolver();
        var floor = new ShoalQsOptionController(owner, "sec_ext_shoal_floor");
        String value = "auto_brightness_min_floor", enabled = value + "_enabled", guard = "k4_shoal_forced_off";
        for (String style : new String[]{null, "off", "shoal"}) {
            for (String stored : new String[]{null, "0", "0.0", "NaN", "bad", "0.4"}) {
                for (String forced : new String[]{null, "1"}) {
                    SemSystemProperties.VALUES.clear();
                    if (style != null) SemSystemProperties.VALUES.put(ShoalQsStyleController.PROP, style);
                    cr.system.clear();
                    if (stored != null) cr.system.put(value, stored);
                    Settings.Global.values.remove(guard);
                    if (forced != null) Settings.Global.values.put(guard, forced);
                    boolean offered = "shoal".equals(style) && "0.4".equals(stored) && forced == null;
                    String what = "floor row " + style + "/" + stored + "/" + forced;
                    check(floor.getAvailabilityStatus() == (offered ? 0 : 2), what + " offered");
                    check(floor.setChecked(true) == offered, what + " switch on");
                    check(offered == "1".equals(cr.system.get(enabled)), what + " stored switch");
                    check(java.util.Objects.equals(stored, cr.system.get(value)), what + " value kept");
                }
            }
        }
        SemSystemProperties.VALUES.clear();
        cr.system.clear();
        Settings.Global.values.remove(guard);
    }

    private static void optionWrites() {
        Context owner = new Context(0);
        var cr = owner.getContentResolver();
        floorRow(owner);
        // the floor row is offered only with the panel on and a value set on its slider
        SemSystemProperties.VALUES.put(ShoalQsStyleController.PROP, "shoal");
        cr.system.put("auto_brightness_min_floor", "0.4");
        int writes = Settings.Global.writes;
        toggle(new ShoalQsOptionController(owner, "unknown"), false, "unknown option");
        for (String[] row : ShoalQsOptionController.ROWS) {
            if (Integer.parseInt(row[1]) == ShoalQsOptionController.PROP) continue;
            var option = new ShoalQsOptionController(owner, row[0]);
            for (int i = 0; i < 2; i++) {
                cr.ignored = row[2];
                toggle(option, false, row[0] + " ignored");
                cr.ignored = null;
                cr.reject = row[2];
                toggle(option, false, row[0] + " rejected");
                cr.reject = null;
                Settings.throwOnWrite = row[2];
                toggle(option, false, row[0] + " denied");
                Settings.throwOnWrite = null;
                toggle(option, true, row[0] + " retry");
            }
        }
        check(Settings.Global.writes == writes, "per-user options never restart SystemUI");

        String property = "persist.sys.qs_panel_clock";
        String restart = "k4_qs_style_restart";
        var clock = new ShoalQsOptionController(owner, "sec_ext_shoal_clock");
        SemSystemProperties.VALUES.clear();
        Settings.Global.values.clear();
        SemSystemProperties.throwOnSet = property;
        toggle(clock, false, "clock denied");
        SemSystemProperties.throwOnSet = null;
        SemSystemProperties.ignoreSet = property;
        toggle(clock, false, "clock ignored");
        SemSystemProperties.ignoreSet = null;
        check(Settings.Global.writes == writes, "failed clock write must not restart SystemUI");

        cr.reject = restart;
        toggle(clock, true, "clock saved despite rejected restart");
        cr.reject = null;
        Settings.throwOnWrite = restart;
        toggle(clock, true, "clock saved despite denied restart");
        Settings.throwOnWrite = null;
        check(Settings.Global.writes == writes + 2 && !Settings.Global.values.containsKey(restart),
                "failed restart signals");
        toggle(clock, true, "clock retry");
        check(Settings.Global.writes == writes + 3 && Settings.Global.values.containsKey(restart),
                "successful clock write must signal once");
    }

    private static final String JUNCTION = "k4_shoal_junctions", SEEDED = "k4_shoal_seeded";

    private static void firstLayout() {
        for (String key : new String[]{TILES, JUNCTION, SEEDED}) {
            for (String fault : new String[]{"unavailable", "partial", "reject", "throw", "after", "ignored", "lostReadback"}) {
                Context owner = new Context(0);
                var cr = owner.getContentResolver();
                var phone = new ShoalQsStyleController(owner, KEY);
                Settings.Global.values.clear();
                SemSystemProperties.VALUES.clear();
                String label = "seed " + key + "/" + fault;
                switch (fault) {
                    case "unavailable": cr.unavailable = key; break;
                    case "partial": cr.partial = key; break;
                    case "reject": cr.reject = key; break;
                    case "throw": Settings.throwOnWrite = key; break;
                    case "after": cr.throwAfter = key; break;
                    case "ignored": cr.ignored = key; break;
                    case "lostReadback": cr.loseReadback = key; break;
                }
                check(phone.setChecked(true) && phone.isChecked(), label + " panel");
                boolean readFailure = cr.partial != null || cr.unavailable != null;
                if (readFailure) check(cr.seedWrites == 0, label + " write after failed read");
                boolean markerFailure = SEEDED.equals(key) && !readFailure;
                if (markerFailure) {
                    check("Wifi,Bluetooth,MobileData,Flashlight".equals(cr.secure.get(TILES))
                            && "RotationLock".equals(cr.secure.get(JUNCTION)), label + " lost layout");
                    cr.secure.put(TILES, "Edited");
                } else {
                    check(!cr.secure.containsKey(TILES) && !cr.secure.containsKey(JUNCTION)
                            && !cr.secure.containsKey(SEEDED), label + " partial defaults");
                }
                cr.unavailable = cr.partial = cr.reject = Settings.throwOnWrite = null;
                cr.throwAfter = cr.ignored = cr.loseReadback = null;
                cr.clearedRows = true;
                check(phone.setChecked(false) && phone.setChecked(true)
                        && (markerFailure ? "Edited" : "Wifi,Bluetooth,MobileData,Flashlight").equals(cr.secure.get(TILES))
                        && "RotationLock".equals(cr.secure.get(JUNCTION))
                        && "1".equals(cr.secure.get(SEEDED)), label + " retry");
            }

            for (String value : new String[]{"", "Restored"}) {
                Context owner = new Context(0);
                var cr = owner.getContentResolver();
                var phone = new ShoalQsStyleController(owner, KEY);
                SemSystemProperties.VALUES.clear();
                cr.hidden = key;
                cr.secure.put(key, value);
                String other = TILES.equals(key) ? JUNCTION : TILES;
                check(phone.setChecked(true) && value.equals(cr.secure.get(key))
                        && !cr.secure.containsKey(other)
                        && (!SEEDED.equals(key) || !cr.secure.containsKey(JUNCTION)), "seed restored " + key);
            }
        }
        Context owner = new Context(0);
        var cr = owner.getContentResolver();
        var phone = new ShoalQsStyleController(owner, KEY);
        SemSystemProperties.VALUES.clear();
        cr.clearedRows = true;
        cr.throwAfter = JUNCTION;
        cr.replaceAfter = TILES;
        check(phone.setChecked(true) && "Edited".equals(cr.secure.get(TILES))
                && !cr.secure.containsKey(JUNCTION) && !cr.secure.containsKey(SEEDED), "seed concurrent edit");
    }

    private static void interruptedLayout() {
        String pending = "k4_shoal_seed_pending";
        String big = "Wifi,Bluetooth,MobileData,Flashlight";
        for (String retained : new String[]{TILES, JUNCTION}) {
            for (String undo : new String[]{"reject", "throw", "drop"}) {
                for (String edit : new String[]{null, "", "Edited"}) {
                    Context owner = new Context(0);
                    var cr = owner.getContentResolver();
                    Settings.Global.values.clear();
                    SemSystemProperties.VALUES.clear();
                    String label = "layout retry " + retained + "/" + undo + "/" + edit;
                    cr.blockUndo = retained;
                    cr.throwOnDelete = "throw".equals(undo);
                    cr.dropDelete = "drop".equals(undo);
                    if (TILES.equals(retained)) cr.reject = JUNCTION;
                    else cr.throwAfter = JUNCTION;
                    var phone = new ShoalQsStyleController(owner, KEY);
                    String missing = TILES.equals(retained) ? JUNCTION : TILES;
                    check(phone.setChecked(true) && cr.secure.containsKey(retained)
                            && !cr.secure.containsKey(missing) && !cr.secure.containsKey(SEEDED), label + " fault");
                    cr.blockUndo = cr.reject = cr.throwAfter = null;
                    cr.throwOnDelete = cr.dropDelete = false;
                    if (edit != null) cr.secure.put(retained, edit);
                    phone = new ShoalQsStyleController(owner, KEY);
                    check(phone.setChecked(false) && phone.setChecked(true)
                            && "1".equals(cr.secure.get(SEEDED)) && !cr.secure.containsKey(pending)
                            && (edit == null ? big.equals(cr.secure.get(TILES))
                                    && "RotationLock".equals(cr.secure.get(JUNCTION))
                                    : edit.equals(cr.secure.get(retained)) && !cr.secure.containsKey(missing)), label);
                }
            }
        }
        for (String fault : new String[]{"reject", "drop", "after", "lostReadback", "clear"}) {
            Context owner = new Context(0);
            var cr = owner.getContentResolver();
            SemSystemProperties.VALUES.clear();
            switch (fault) {
                case "reject": cr.reject = pending; break;
                case "drop": cr.ignored = pending; break;
                case "after": cr.throwAfter = pending; break;
                case "lostReadback": cr.loseReadback = pending; break;
                case "clear": cr.blockUndo = pending; break;
            }
            var phone = new ShoalQsStyleController(owner, KEY);
            check(phone.setChecked(true) && !cr.secure.containsKey(SEEDED)
                    && ("clear".equals(fault) ? big.equals(cr.secure.get(TILES))
                        && "RotationLock".equals(cr.secure.get(JUNCTION))
                        : !cr.secure.containsKey(TILES) && !cr.secure.containsKey(JUNCTION)), "pending " + fault);
            cr.reject = cr.ignored = cr.throwAfter = cr.loseReadback = cr.blockUndo = null;
            check(phone.setChecked(false) && phone.setChecked(true)
                    && big.equals(cr.secure.get(TILES)) && "RotationLock".equals(cr.secure.get(JUNCTION))
                    && "1".equals(cr.secure.get(SEEDED)) && !cr.secure.containsKey(pending), "pending retry " + fault);
        }
        // An imported layout can match one default exactly without owning an interrupted seed.
        for (String restored : new String[]{TILES, JUNCTION}) {
            Context owner = new Context(0);
            var cr = owner.getContentResolver();
            SemSystemProperties.VALUES.clear();
            cr.reject = JUNCTION;
            check(new ShoalQsStyleController(owner, KEY).setChecked(true)
                    && !cr.secure.containsKey(pending), "clean rollback " + restored);
            cr.reject = null;
            cr.secure.put(restored, TILES.equals(restored) ? big : "RotationLock");
            check(new ShoalQsStyleController(owner, KEY).setChecked(true)
                    && !cr.secure.containsKey(TILES.equals(restored) ? JUNCTION : TILES), "import " + restored);
        }
    }

    private static void backupCleanup() {
        for (boolean rollback : new boolean[]{true, false}) {
            for (String fault : new String[]{"reject", "throw", "drop", "persistent", "newBackup", "newSplit"}) {
                Context owner = new Context(0);
                var cr = owner.getContentResolver();
                var phone = new ShoalQsStyleController(owner, KEY);
                Settings.Global.values.clear();
                SemSystemProperties.VALUES.clear();
                cr.secure.put(SPLIT, "1");
                if (rollback) {
                    Settings.Global.values.put(GUARD, "1");
                    cr.reject = GUARD;
                } else {
                    check(phone.setChecked(true), "prepare cleanup");
                }
                cr.clearedRows = true;
                cr.failDeletes = fault.equals("persistent") ? 3 : 1;
                cr.throwOnDelete = fault.equals("throw");
                cr.dropDelete = fault.equals("drop");
                if (fault.equals("newBackup")) cr.changeOnFailure = PREV;
                if (fault.equals("newSplit")) cr.changeOnFailure = SPLIT;
                String label = (rollback ? "rollback " : "restore ") + fault;
                check(phone.setChecked(rollback) != rollback && !phone.isChecked(), label + " panel");
                check((fault.equals("newSplit") ? "0" : "1").equals(cr.secure.get(SPLIT)), label + " split");
                boolean changed = cr.changeOnFailure != null;
                check(cr.deleteAttempts == (changed ? 1 : 2), label + " cleanup attempts");
                if (changed || fault.equals("persistent")) {
                    check((fault.equals("newBackup") ? "0" : "1").equals(cr.secure.get(PREV)), label + " pending");
                } else {
                    check(!cr.secure.containsKey(PREV), label + " stale");
                }
            }
        }
    }

    private static void splitReadback() {
        for (String event : new String[]{"missing", "cleared", "offline", PREV, SPLIT}) {
            Context c = new Context(0);
            var resolver = c.getContentResolver();
            var toggle = new ShoalQsStyleController(c, KEY);
            resolver.secure.put(PREV, "1");
            resolver.clearedRows = event.equals("cleared");
            if (event.equals("offline")) resolver.unavailable = SPLIT;
            if (event.equals(PREV) || event.equals(SPLIT)) {
                resolver.failDeletes = 1;
                resolver.changeOnFailure = event;
            }
            check(toggle.setChecked(false), "disable after reset");
            boolean clean = event.equals("missing") || event.equals("cleared");
            check(java.util.Objects.equals(resolver.secure.get(SPLIT), event.equals(SPLIT) ? "0" : null)
                    && java.util.Objects.equals(resolver.secure.get(PREV),
                            clean ? null : event.equals(PREV) ? "0" : "1"), "reset cleanup " + event);
            if (clean) {
                resolver.secure.put(SPLIT, "0");
                check(toggle.setChecked(false) && "0".equals(resolver.secure.get(SPLIT)), "later combined " + event);
            }
        }
        Context owner = new Context(0);
        var cr = owner.getContentResolver();
        var phone = new ShoalQsStyleController(owner, KEY);
        SemSystemProperties.VALUES.clear();
        Settings.Global.values.clear();
        cr.secure.put(SPLIT, "0");
        cr.secure.put(PREV, "0");
        check(phone.setChecked(false) && "0".equals(cr.secure.get(SPLIT))
                && !cr.secure.containsKey(PREV), "preserve combined on switch-off");

        cr.secure.put(SPLIT, "1");
        cr.secure.put(PREV, "0");
        check(phone.setChecked(false) && "1".equals(cr.secure.get(SPLIT))
                && !cr.secure.containsKey(PREV), "restore stale backup");

        cr.secure.put(SPLIT, "1");
        cr.secure.put(PREV, "0");
        check(phone.setChecked(true) && phone.setChecked(false)
                && "1".equals(cr.secure.get(SPLIT)), "restore stale backup on re-enable");

        cr.secure.put(SPLIT, "0");
        cr.secure.put(PREV, "1");
        cr.dropRestore = true;
        check(phone.setChecked(false) && "0".equals(cr.secure.get(SPLIT))
                && "1".equals(cr.secure.get(PREV)), "restore dropped split");
        cr.dropRestore = false;

        for (String key : new String[]{PREV, SPLIT}) {
            cr.secure.clear();
            cr.secure.put(SPLIT, "1");
            SemSystemProperties.VALUES.clear();
            cr.ignored = key;
            check(!phone.setChecked(true) && "1".equals(cr.secure.get(SPLIT))
                    && !cr.secure.containsKey(PREV), "enable dropped " + key);
            cr.ignored = null;
            cr.unavailable = key;
            cr.secure.put(SPLIT, "0");
            cr.secure.put(PREV, "1");
            check(!phone.setChecked(true) && "0".equals(cr.secure.get(SPLIT))
                    && "1".equals(cr.secure.get(PREV)), "enable unreadable " + key);
            check(phone.setChecked(false) && "0".equals(cr.secure.get(SPLIT))
                    && "1".equals(cr.secure.get(PREV)), "restore unreadable " + key);
            cr.unavailable = null;
        }
        cr.secure.clear();
        cr.secure.put(SPLIT, "1");
        SemSystemProperties.VALUES.clear();
        Settings.Global.values.put(GUARD, "1");
        cr.reject = GUARD;
        cr.dropRestore = true;
        check(!phone.setChecked(true) && "0".equals(cr.secure.get(SPLIT))
                && "1".equals(cr.secure.get(PREV)), "rollback dropped split");
    }

    public static void main(String[] args) {
        optionWrites();
        rejectedWrites();
        guardedEnable();
        firstLayout();
        interruptedLayout();
        backupCleanup();
        splitReadback();
        for (int user : new int[]{10, 150, -1}) // secondary, container, unavailable UserManager
            for (String original : new String[]{null, "0", "1"}) replay(user, original);
        if (failures != 0) throw new AssertionError(failures + " checks failed");
        System.out.println("StyleProfileTest: 9 owner and profile transitions passed");
    }
}
