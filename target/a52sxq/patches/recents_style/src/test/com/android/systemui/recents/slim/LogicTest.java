package com.android.systemui.recents.slim;

import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

/** Host test of SlimLogic (run.sh). */
public final class LogicTest {
    private static int failures;

    private static void check(boolean ok, String what) {
        if (!ok) {
            failures++;
            System.out.println("FAIL " + what);
        }
    }

    private static void eq(Object got, Object want, String what) {
        check(String.valueOf(got).equals(String.valueOf(want)), what + ": got " + got + ", want " + want);
    }

    public static void main(String[] args) {
        // the card header: whole lines only, at least one, never more than two
        eq(SlimLogic.titleLines(162, 20, 56), 2, "two lines fit");
        eq(SlimLogic.titleLines(162, 20, 72), 1, "a second line that would be cut is not allowed");
        eq(SlimLogic.titleLines(162, 20, 200), 1, "one line always");
        eq(SlimLogic.titleLines(162, 20, 20), 2, "small text stays at two lines");
        eq(SlimLogic.titleLines(162, 20, 0), 1, "unknown line height");

        // the switch: only the exact value turns the panel on
        check(SlimLogic.enabled("slim"), "slim");
        check(SlimLogic.enabled(" slim\n"), "slim with whitespace");
        check(!SlimLogic.enabled(""), "empty");
        check(!SlimLogic.enabled(null), "null");
        check(!SlimLogic.enabled("Slim"), "case");
        check(!SlimLogic.enabled("stock"), "other value");
        check(!SlimLogic.enabled("off"), "the switch's explicit off");
        check(!SlimLogic.enabled("0") && !SlimLogic.enabled("false"), "anything but slim is off");
        check(!SlimLogic.PROP.startsWith("persist.sys.k4."), "prop_migration deletes persist.sys.k4.* at boot");
        // the name sepolicy gives an exact-match context that apps cannot read
        eq(SlimLogic.PROP, "persist.sys.recents_style", "the switch's property");

        // setting ranges (slim_recents_settings.xml)
        eq(SlimLogic.scalePercent(115), 115, "scale default");
        eq(SlimLogic.scalePercent(0), 60, "scale low");
        eq(SlimLogic.scalePercent(999), 150, "scale high");
        eq(SlimLogic.maxApps(15), 15, "max apps");
        eq(SlimLogic.maxApps(0), 3, "max apps low");
        eq(SlimLogic.maxApps(99), 15, "max apps high");
        eq(SlimLogic.cornerRadiusDp(-4), 0, "radius low");
        eq(SlimLogic.cornerRadiusDp(40), 15, "radius high");
        eq(SlimLogic.expandedMode(2), SlimLogic.MODE_NEVER, "mode never");
        eq(SlimLogic.expandedMode(7), SlimLogic.MODE_AUTO, "mode unknown");
        eq(SlimLogic.expandedMode(-1), SlimLogic.MODE_AUTO, "mode negative");

        // edge
        // IchthysOS: no RTL mirroring, START = left, END = right in every language
        check(!SlimLogic.gravityLeft(SlimLogic.GRAVITY_END), "END = right");
        check(SlimLogic.gravityLeft(SlimLogic.GRAVITY_START), "START = left");
        check(SlimLogic.gravityLeft(SlimLogic.GRAVITY_LEFT), "LEFT");
        check(!SlimLogic.gravityLeft(SlimLogic.GRAVITY_RIGHT), "RIGHT");
        check(!SlimLogic.gravityLeft(12345), "unknown = END");
        eq(SlimLogic.GRAVITY_START + "," + SlimLogic.GRAVITY_END, "8388611,8388613", "the picker's values");

        // width: 230 dp * 115 % on the A52s (density 2.625 at FHD+, 1080 wide)
        eq(SlimLogic.panelWidthPx(2.625f, 115, 1080), 694, "A52s default width");
        eq(SlimLogic.panelWidthPx(2.625f, 150, 1080), 906, "A52s widest");
        eq(SlimLogic.panelWidthPx(4f, 150, 1080), 1080, "capped at the screen");
        eq(SlimLogic.panelWidthPx(0f, 115, 1080), 1, "never zero");
        eq(SlimLogic.thumbHeight(400), 300, "thumbnail 75 %");
        eq(SlimLogic.thumbHeight(0), 1, "thumbnail never zero");

        // the cards' column: the window is recent_width * scale, the inner 20 dp of it is the soft edge
        int a52 = SlimLogic.panelWidthPx(2.8125f, 115, 1080);    // density 450
        eq(a52, 744, "A52s panel at density 450");
        eq(SlimLogic.contentWidthPx(a52, Math.round(SlimLogic.EDGE_DP * 2.8125f)), 688, "A52s card column");
        eq(SlimLogic.contentWidthPx(10, 56), 1, "column never zero");
        eq(SlimLogic.contentWidthPx(700, -5), 700, "negative edge");
        eq(SlimLogic.CARD_HEIGHT_DP, 48, "recent_card_height");
        eq(SlimLogic.firstExpandedItems(false, 384), 2, "portrait phone: two previews");
        eq(SlimLogic.firstExpandedItems(true, 384), 1, "landscape: one");
        eq(SlimLogic.firstExpandedItems(false, 600), 3, "values-sw600dp: three");
        eq(SlimLogic.firstExpandedItems(true, 600), 2, "values-sw600dp-land: two");
        check(SlimLogic.isExpanded(SlimLogic.systemState(0, false, 0, SlimLogic.MODE_AUTO, 1), SlimLogic.MODE_AUTO)
                && !SlimLogic.isExpanded(SlimLogic.systemState(0, false, 1, SlimLogic.MODE_AUTO, 1), SlimLogic.MODE_AUTO),
                "landscape expands the first card only");

        // top task
        check(SlimLogic.isTopTask(0, true, "a", "a"), "running = first");
        check(!SlimLogic.isTopTask(0, true, "launcher", "a"), "on the home screen");
        check(!SlimLogic.isTopTask(0, true, null, "a"), "running without base activity");
        check(!SlimLogic.isTopTask(0, true, "a", null), "recent without component");
        check(SlimLogic.isTopTask(0, false, null, "a"), "running unknown (as the original)");
        check(!SlimLogic.isTopTask(1, true, "a", "a"), "only the first");

        // the task on screen in One UI's running-task list (display, windowing mode, visible)
        int U = SlimLogic.UNKNOWN;
        eq(SlimLogic.screenTask(new int[] {2, 0, 0}, new int[] {1, 1, 1}, new int[] {1, 1, 0}), 1,
                "a task on another display first");
        eq(SlimLogic.screenTask(new int[] {0, 0}, new int[] {2, 1}, new int[] {1, 1}), 1, "picture-in-picture first");
        eq(SlimLogic.screenTask(new int[] {0, 0}, new int[] {1, 1}, new int[] {0, 1}), 1, "invisible task first");
        eq(SlimLogic.screenTask(new int[] {U, U}, new int[] {U, U}, new int[] {-1, -1}), 0, "nothing known: the first");
        eq(SlimLogic.screenTask(new int[] {3}, new int[] {1}, new int[] {1}), -1, "nothing on the main display");
        eq(SlimLogic.screenTask(new int[0], new int[0], new int[0]), -1, "no running tasks");
        check(SlimLogic.isTopTask(true, 652, "com.android.settings", 1, 652, "com.android.settings"),
                "owner's log: the app the key was pressed in is the top task");
        check(SlimLogic.isTopTask(true, 7, "a", 1, 9, "a"), "same package (the original's test)");
        check(SlimLogic.isTopTask(true, 7, null, 1, 7, "a"), "same task id without a base activity");
        check(!SlimLogic.isTopTask(true, 3, "launcher", SlimLogic.ACTIVITY_TYPE_HOME, 9, "a"), "home screen");
        check(!SlimLogic.isTopTask(true, 9, "a", SlimLogic.ACTIVITY_TYPE_HOME, 9, "a"), "home type wins");
        check(!SlimLogic.isTopTask(true, 4, "b", 1, 9, "a"), "another app on screen");
        check(SlimLogic.isTopTask(false, U, null, U, 9, "a"), "running task unknown = top (the original)");
        check(SlimLogic.isTopTask(true, U, "a", U, 9, "a"), "id unknown, package matches");
        // the per-open log
        eq(SlimLogic.expandReason(SlimLogic.systemState(0, true, 0, SlimLogic.MODE_AUTO, 2), SlimLogic.MODE_AUTO, 2),
                "top task: never a preview", "reason top");
        eq(SlimLogic.expandReason(SlimLogic.systemState(0, false, 1, SlimLogic.MODE_AUTO, 2), SlimLogic.MODE_AUTO, 2),
                "expanded: one of the newest 2", "reason newest");
        eq(SlimLogic.expandReason(SlimLogic.systemState(0, false, 2, SlimLogic.MODE_AUTO, 2), SlimLogic.MODE_AUTO, 2),
                "collapsed: older than the newest 2", "reason older");
        eq(SlimLogic.expandReason(SlimLogic.userToggle(SlimLogic.STATE_BY_SYSTEM, false), SlimLogic.MODE_AUTO, 2),
                "collapsed by the user", "reason user collapsed");
        eq(SlimLogic.expandReason(SlimLogic.systemState(0, false, 5, SlimLogic.MODE_ALWAYS, 2), SlimLogic.MODE_ALWAYS, 2),
                "expanded: mode always", "reason always");
        eq(SlimLogic.expandReason(0, SlimLogic.MODE_DISABLED, 2), "previews disabled", "reason disabled");
        // the owner's case, mode unset (auto): with the app on screen recognised, the two newest OTHER apps expand
        String[] owner = {"com.android.settings", "com.tapnine.blackhole", "app.morphe.android.youtube", "x", "y"};
        int[] ownerRank = new int[owner.length];
        int expanded = 0;
        for (int i = 1, n = 0; i < owner.length; i++, n++) {
            if (SlimLogic.isExpanded(SlimLogic.systemState(0, false, n, SlimLogic.MODE_AUTO, 2), SlimLogic.MODE_AUTO)) {
                expanded++;
                ownerRank[i] = 1;
            }
        }
        eq(expanded + " " + ownerRank[1] + ownerRank[2] + ownerRank[3], "2 110", "owner: blackhole and youtube expand");

        // states on load
        int top = SlimLogic.systemState(SlimLogic.STATE_UNKNOWN, true, 0, SlimLogic.MODE_AUTO, 2);
        check(!SlimLogic.isExpanded(top, SlimLogic.MODE_AUTO), "top task never expanded");
        check(!SlimLogic.expandVisible(top, SlimLogic.MODE_AUTO), "top task has no arrow");
        check(!SlimLogic.isExpanded(top | SlimLogic.STATE_EXPANDED, SlimLogic.MODE_ALWAYS), "top task, even user-expanded");
        for (int i = 0; i < 6; i++) {
            int auto = SlimLogic.systemState(SlimLogic.STATE_UNKNOWN, false, i, SlimLogic.MODE_AUTO, 2);
            eq(SlimLogic.isExpanded(auto, SlimLogic.MODE_AUTO), i < 2, "auto, card " + i);
            int always = SlimLogic.systemState(SlimLogic.STATE_UNKNOWN, false, i, SlimLogic.MODE_ALWAYS, 2);
            check(SlimLogic.isExpanded(always, SlimLogic.MODE_ALWAYS), "always, card " + i);
            int never = SlimLogic.systemState(SlimLogic.STATE_UNKNOWN, false, i, SlimLogic.MODE_NEVER, 2);
            check(!SlimLogic.isExpanded(never, SlimLogic.MODE_NEVER), "never, card " + i);
            check(SlimLogic.expandVisible(never, SlimLogic.MODE_NEVER), "never still has the arrow, card " + i);
            int off = SlimLogic.systemState(SlimLogic.STATE_UNKNOWN, false, i, SlimLogic.MODE_DISABLED, 2);
            check(!SlimLogic.isExpanded(off | SlimLogic.STATE_EXPANDED, SlimLogic.MODE_DISABLED), "disabled, card " + i);
            check(!SlimLogic.expandVisible(off, SlimLogic.MODE_DISABLED), "disabled has no arrow, card " + i);
        }
        // the user's choice survives a reload, in both directions
        int s = SlimLogic.systemState(SlimLogic.STATE_UNKNOWN, false, 0, SlimLogic.MODE_AUTO, 2);
        s = SlimLogic.userToggle(s, false);
        check(!SlimLogic.isExpanded(s, SlimLogic.MODE_AUTO), "collapsed by the user");
        s = SlimLogic.systemState(s, false, 0, SlimLogic.MODE_AUTO, 2);
        check(!SlimLogic.isExpanded(s, SlimLogic.MODE_AUTO), "still collapsed after a reload");
        s = SlimLogic.systemState(s, false, 5, SlimLogic.MODE_AUTO, 2);
        check(!SlimLogic.isExpanded(s, SlimLogic.MODE_AUTO), "still collapsed further down");
        int e = SlimLogic.userToggle(SlimLogic.systemState(SlimLogic.STATE_UNKNOWN, false, 5, SlimLogic.MODE_AUTO, 2), true);
        check(SlimLogic.isExpanded(e, SlimLogic.MODE_AUTO), "expanded by the user");
        e = SlimLogic.systemState(e, false, 9, SlimLogic.MODE_NEVER, 2);
        check(SlimLogic.isExpanded(e, SlimLogic.MODE_NEVER), "still expanded after a reload, mode never");
        // a task that was the top task is an ordinary card the next time
        int was = SlimLogic.systemState(SlimLogic.STATE_UNKNOWN, true, 0, SlimLogic.MODE_AUTO, 2);
        was = SlimLogic.systemState(was, false, 0, SlimLogic.MODE_AUTO, 2);
        check(SlimLogic.isExpanded(was, SlimLogic.MODE_AUTO) && SlimLogic.expandVisible(was, SlimLogic.MODE_AUTO),
                "former top task");
        // and the other way round
        int now = SlimLogic.systemState(SlimLogic.userToggle(was, true), true, 0, SlimLogic.MODE_AUTO, 2);
        check(!SlimLogic.isExpanded(now, SlimLogic.MODE_AUTO), "expanded card that became the top task");

        // selection
        Set<String> hide = new HashSet<>(Arrays.asList("b", "a"));
        String[] pkgs = {"a", "b", "c", null, "d", "e"};
        eq(Arrays.toString(SlimLogic.select(pkgs, true, hide, 15)), "[0, 2, 4, 5]", "hidden skipped, top kept");
        eq(Arrays.toString(SlimLogic.select(pkgs, false, hide, 15)), "[2, 4, 5]", "hidden first task when not on top");
        eq(Arrays.toString(SlimLogic.select(pkgs, true, Collections.<String>emptySet(), 3)), "[0, 1, 2]", "limit");
        eq(Arrays.toString(SlimLogic.select(pkgs, true, null, 15)), "[0, 1, 2, 4, 5]", "no blacklist");
        eq(Arrays.toString(SlimLogic.select(new String[0], true, hide, 15)), "[]", "empty");
        // one card per task id; two tasks of one package both stay
        eq(Arrays.toString(SlimLogic.firstOccurrences(new int[] {7, 3, 7, 9, 3, 7})),
                "[true, true, false, true, false, false]", "repeated ids dropped");
        eq(Arrays.toString(SlimLogic.firstOccurrences(new int[] {41, 57})), "[true, true]", "distinct ids kept");
        eq(Arrays.toString(SlimLogic.firstOccurrences(new int[0])), "[]", "no ids");
        eq(Arrays.toString(SlimLogic.select(new String[] {"files", "cam", "files"}, false, null, 15)), "[0, 1, 2]",
                "two tasks of one package are two cards");
        eq(SlimLogic.blacklist("a| b ||c").size(), 3, "blacklist split");
        eq(SlimLogic.blacklist(null).size(), 0, "blacklist null");
        eq(SlimLogic.blacklist("").size(), 0, "blacklist empty");
        eq(SlimLogic.identifier("p/.A", "p"), "#ident:p/.A", "identifier");
        eq(SlimLogic.identifier(null, "p"), "#ident:p", "identifier without component");

        // the Recents key: closed -> open, open (or asked for by the press before) -> previous app; no timer
        eq(SlimLogic.press(false), SlimLogic.PRESS_OPEN, "press on a closed panel");
        eq(SlimLogic.press(true), SlimLogic.PRESS_PREVIOUS, "press on an open panel");
        // two presses before the main thread ran the first: the second one sees the first one's request
        boolean open = false;
        int first = SlimLogic.press(open);
        open = first == SlimLogic.PRESS_OPEN;
        int second = SlimLogic.press(open);
        open = second == SlimLogic.PRESS_OPEN;
        eq(first + "," + second + "," + open, SlimLogic.PRESS_OPEN + "," + SlimLogic.PRESS_PREVIOUS + ",false",
                "double press = open, then previous app, panel closed");
        eq(SlimLogic.press(open), SlimLogic.PRESS_OPEN, "third press opens again");

        // openLastAppPanelToggle
        Set<String> none = Collections.<String>emptySet();
        eq(SlimLogic.previousIndex(new String[] {"a", "b", "c"}, true, none), 1, "app on screen: the one before it");
        eq(SlimLogic.previousIndex(new String[] {"a", "b", "c"}, false, none), 0, "home screen: the newest task");
        eq(SlimLogic.previousIndex(new String[] {"a"}, true, none), -1, "only the app on screen");
        eq(SlimLogic.previousIndex(new String[] {"a"}, false, none), 0, "home screen, one task");
        eq(SlimLogic.previousIndex(new String[0], false, none), -1, "no tasks");
        eq(SlimLogic.previousIndex(new String[] {"a", "b", "c"}, true, new HashSet<>(Arrays.asList("b"))), 2,
                "hidden app skipped");
        eq(SlimLogic.previousIndex(new String[] {"a", "b", "c"}, true, new HashSet<>(Arrays.asList("a"))), 1,
                "the app on screen is never skipped");
        eq(SlimLogic.previousIndex(new String[] {"a", "b", "c"}, false, new HashSet<>(Arrays.asList("a"))), 1,
                "hidden newest task off screen skipped");
        eq(SlimLogic.previousIndex(new String[] {"a", null, "c"}, true, none), 2, "task without a package skipped");
        eq(SlimLogic.previousIndex(new String[] {"a", "a"}, true, none), 1, "second task of the same app");

        // close all (RAM bar long press): everything listed goes, the app on screen too; favourites stay
        java.util.List<Integer> locked = java.util.Arrays.asList(12, 1000005);
        check(SlimLogic.keptByClearAll(false, 12, locked), "Keep open");
        check(SlimLogic.keptByClearAll(false, 1000005, locked), "work profile Keep open");
        check(SlimLogic.keptByClearAll(false, 13, null), "unknown protection");
        check(!SlimLogic.keptByClearAll(false, 13, locked), "ordinary card closed");
        check(SlimLogic.keptByClearAll(true, 13, locked), "favourite kept");

        // card order (CardLoader): top, the newest N others, favourites, then the now-playing app, then the rest
        boolean[] nf = new boolean[6], nm = new boolean[6];
        String[] six = {"top", "a", "b", "c", "d", "e"};
        eq(Arrays.toString(SlimLogic.order(six, true, null, nf, nm, 2, 15)), "[0, 1, 2, 3, 4, 5]", "plain recency");
        boolean[] fav = {false, false, false, false, false, true};
        boolean[] med = {false, false, false, true, false, false};
        eq(Arrays.toString(SlimLogic.order(six, true, null, fav, med, 2, 15)), "[0, 1, 2, 5, 3, 4]",
                "favourite e right after the newest two, playing c before the rest");
        eq(Arrays.toString(SlimLogic.order(six, true, null, fav, med, 2, 4)), "[0, 1, 2, 5]", "max apps counts all");
        boolean[] favNew = {false, true, false, false, false, false};
        eq(Arrays.toString(SlimLogic.order(six, true, null, favNew, nm, 2, 15)), "[0, 1, 2, 3, 4, 5]",
                "a favourite among the newest stays in place");
        eq(Arrays.toString(SlimLogic.order(six, false, new HashSet<>(Arrays.asList("top", "b")), nf, nm, 2, 15)),
                "[1, 3, 4, 5]", "hidden apps skipped when not on screen");
        eq(Arrays.toString(SlimLogic.order(six, true, new HashSet<>(Arrays.asList("top")), nf, nm, 2, 15)),
                "[0, 1, 2, 3, 4, 5]", "the app on screen is never hidden");
        eq(Arrays.toString(SlimLogic.recencyRanks(six, true, new HashSet<>(Arrays.asList("b")))),
                "[-1, 0, -1, 1, 2, 3]", "expansion ranks ignore favourite/media moves");

        // favourites (handleFavoriteEntry)
        eq(SlimLogic.toggleFavorite(null, "#ident:a/.A", false), "#ident:a/.A", "first favourite");
        eq(SlimLogic.toggleFavorite("#ident:a/.A", "#ident:b/.B", false), "#ident:a/.A|#ident:b/.B", "second");
        eq(SlimLogic.toggleFavorite("#ident:a/.A|#ident:b/.B", "#ident:a/.A", true), "#ident:b/.B", "removed");
        eq(SlimLogic.toggleFavorite("#ident:a/.A", "#ident:a/.A", true), "", "last removed");
        check(SlimLogic.favorites("#ident:a/.A|#ident:b/.B").contains("#ident:b/.B"), "favourites parsed");
        eq(SlimLogic.favorites(null).size(), 0, "no favourites");

        // the header button
        eq(SlimLogic.button(true, false, SlimLogic.MODE_AUTO, false), SlimLogic.BUTTON_NONE, "top, no pinning");
        eq(SlimLogic.button(true, true, SlimLogic.MODE_AUTO, false), SlimLogic.BUTTON_PIN, "top, pinning on");
        eq(SlimLogic.button(false, true, SlimLogic.MODE_AUTO, false), SlimLogic.BUTTON_NONE, "no screenshot yet");
        eq(SlimLogic.button(false, true, SlimLogic.MODE_AUTO, true), SlimLogic.BUTTON_EXPAND, "screenshot: arrow");
        eq(SlimLogic.button(false, false, SlimLogic.MODE_DISABLED, false), SlimLogic.BUTTON_OPTIONS, "fast mode");
        eq(SlimLogic.button(true, false, SlimLogic.MODE_DISABLED, false), SlimLogic.BUTTON_OPTIONS, "fast mode top");
        eq(SlimLogic.button(true, true, SlimLogic.MODE_DISABLED, false), SlimLogic.BUTTON_PIN, "pin wins in fast mode");

        // split screen
        check(SlimLogic.dockable(true, 1, 1, 0), "fullscreen standard app");
        check(!SlimLogic.dockable(false, 1, 1, 0), "not resizeable");
        check(!SlimLogic.dockable(true, 2, 1, 0), "picture-in-picture");
        check(!SlimLogic.dockable(true, 1, 2, 0), "home");
        check(!SlimLogic.dockable(true, 1, 1, 3), "another display");
        check(SlimLogic.dockable(true, 1, 0, -1), "undefined type, no display");
        eq(SlimLogic.splitPartner(new int[] {5, 7, 9}, new boolean[] {true, false, true}, 5), 9, "newest other dockable");
        eq(SlimLogic.splitPartner(new int[] {5}, new boolean[] {true}, 5), -1, "nobody to split with");
        eq(SlimLogic.splitDecision(5, -1, true, false), SlimLogic.SPLIT_NO_PARTNER, "toast: no partner");
        eq(SlimLogic.splitDecision(5, 9, true, false), SlimLogic.SPLIT_UNSUPPORTED, "toast: unsupported");
        eq(SlimLogic.splitDecision(5, 5, true, true), SlimLogic.SPLIT_CLOSE, "same task");
        eq(SlimLogic.splitDecision(-1, 9, true, true), SlimLogic.SPLIT_CLOSE, "no task");
        eq(SlimLogic.splitDecision(5, 9, true, true), SlimLogic.SPLIT_GO, "split");
        check(SlimLogic.splitDragIsTap(10, 144), "short drag = tap");
        check(!SlimLogic.splitDragIsTap(40, 144), "drag past 20 %");

        // pinch
        float sc = SlimLogic.PINCH_MAX;
        sc = SlimLogic.pinchScale(sc, 0.8f);
        check(!SlimLogic.pinchArmed(sc) && SlimLogic.pinchAlpha(sc) == 0.8f, "pinched a little");
        sc = SlimLogic.pinchScale(sc, 0.6f);
        check(SlimLogic.pinchArmed(sc) && SlimLogic.pinchAlpha(sc) == 0.55f, "pinched past the warning");
        eq(SlimLogic.pinchScale(0.5f, 0.1f), 0.5f, "scale floor");
        eq(SlimLogic.pinchScale(1f, 3f), 1.0f, "scale ceiling");

        // now playing (getTrackInfo)
        eq(SlimLogic.trackInfo("Artist", "Album", "Song", 185000, null), "03:05 | Artist - Song", "with duration");
        java.util.Locale before = java.util.Locale.getDefault();
        java.util.Locale.setDefault(java.util.Locale.forLanguageTag("ar-EG"));
        eq(SlimLogic.trackInfo("Artist", "Album", "Song", 185000, null),
                String.format(java.util.Locale.getDefault(), "%02d:%02d", 3, 5) + " | Artist - Song",
                "duration in the language's digits");
        java.util.Locale.setDefault(before);
        eq(SlimLogic.trackInfo("Artist", "Album", "Song", 0, null), "Artist - Song", "no duration");
        eq(SlimLogic.trackInfo("Artist", null, "Song", 185000, "T - X"), "T - X", "no album: fallback");
        eq(SlimLogic.joinTitle("T", "X"), "T - X", "title - text");
        eq(SlimLogic.joinTitle("T", null), null, "title only = nothing");

        // colours, icon packs, sidebar
        check(SlimLogic.autoColor(0x00FFFFFF) && SlimLogic.autoColor(0) && !SlimLogic.autoColor(0xFF123456), "auto colour");
        eq(SlimLogic.appfilterKey("a.b", "a.b.Main"), "ComponentInfo{a.b/a.b.Main}", "appfilter key");
        eq(SlimLogic.iconPackFactor(0.9f, true), 0.7f, "opaque back");
        eq(SlimLogic.iconPackFactor(0.9f, false), 0.9f, "pack scale");
        check(!SlimLogic.sidebarEnabled(1, null) && !SlimLogic.sidebarEnabled(1, " | ") && !SlimLogic.sidebarEnabled(0, "a"),
                "sidebar needs the switch and apps");
        check(SlimLogic.sidebarEnabled(1, "a/.A"), "sidebar on");
        eq(SlimLogic.sidebarContent("a/.A| b |a/.A").toString(), "[a/.A, b]", "sidebar content");
        eq(SlimLogic.sidebarWidthPx(2.8125f, 1f), 169 + 2 * 6, "sidebar width at 100 %: 60 dp + 2 x 2 dp");
        eq(SlimLogic.sidebarItemHeight(2400, 300), 300, "sidebar items fill the height");
        eq(SlimLogic.sidebarItemHeight(2400, 350), 400, "six items share the height");
        check(SlimLogic.sidebarFling(-90, 10, 150) && !SlimLogic.sidebarFling(-60, 10, 150) && !SlimLogic.sidebarFling(90, 120, 150),
                "sidebar fling");
        eq(SlimLogic.snap(140, 300), 0, "snap back");
        eq(SlimLogic.snap(160, 300), 300, "snap on");
        eq(Arrays.toString(SlimLogic.thumbSource(1080, 2400, 600, 450)), "[1080, 810]", "portrait shot: top part");
        eq(Arrays.toString(SlimLogic.thumbSource(2400, 1080, 600, 450)), "[1440, 1080]", "landscape shot: left part");
        check(Arrays.asList(SlimLogic.PANEL_KEYS).contains(SlimLogic.KEY_MAX_APPS)
                && !Arrays.asList(SlimLogic.PANEL_KEYS).contains(SlimLogic.KEY_FAVORITES), "favourites keep the panel open");
        for (String k : SlimLogic.PANEL_KEYS) check(!k.contains("k4") && !k.contains("ichthys"), "AOSP-named key " + k);
        eq(SlimLogic.DEFAULT_MEM_DISPLAY + "" + SlimLogic.DEFAULT_MEM_CLEAR, "11", "RAM bar defaults (port)");

        // swipe
        check(SlimLogic.dismiss(300, 600, 0, 50), "dragged half way");
        check(SlimLogic.dismiss(-300, 600, 0, 50), "dragged half way left");
        check(!SlimLogic.dismiss(100, 600, 0, 50), "short drag");
        check(SlimLogic.dismiss(100, 600, 2000, 50), "fling");
        check(SlimLogic.dismiss(-100, 600, -2000, 50), "fling left");
        check(!SlimLogic.dismiss(100, 600, -2000, 50), "fling back");
        check(!SlimLogic.dismiss(20, 600, 2000, 50), "fling from a twitch");
        check(!SlimLogic.dismiss(300, 0, 2000, 50), "no width");
        eq(SlimLogic.swipeAlpha(0, 600), 1.0f, "alpha at rest");
        eq(SlimLogic.swipeAlpha(-300, 600), 0.5f, "alpha half way");
        eq(SlimLogic.swipeAlpha(900, 600), 0.0f, "alpha past the edge");
        eq(SlimLogic.swipeAlpha(10, 0), 1.0f, "alpha no width");

        // card colours: an app's own colour raw (as IchthysOS), the system's colour = One UI surface
        int darkSurface = 0xFF252525, lightSurface = 0xFFFCFCFC, accent = 0xFF376FDE, oneUiBlue = 0xFF387AFF;
        int yellow = 0xFFFFD500, purple = 0xFF6C5CE7;
        // the phone's first screenshot: five One UI apps in one blue, one app without a colour
        eq(Arrays.toString(SlimLogic.ownColors(new int[] {oneUiBlue, oneUiBlue, 0, oneUiBlue, oneUiBlue, oneUiBlue}, accent)),
                "[false, false, false, false, false, false]", "One UI apps: no own colours");
        // IchthysOS's screenshot: black, white, purple, yellow, each its own
        eq(Arrays.toString(SlimLogic.ownColors(new int[] {0xFF000000, 0xFFFFFFFF, purple, yellow}, accent)),
                "[true, true, true, true]", "distinct brand colours kept");
        eq(Arrays.toString(SlimLogic.ownColors(new int[] {yellow, oneUiBlue, 0xFF3A7CFE, 0}, accent)),
                "[true, false, false, false]", "brand colour among One UI apps");
        eq(Arrays.toString(SlimLogic.ownColors(new int[] {0xFF123456}, 0xFF123450)), "[false]", "the accent itself");
        eq(Arrays.toString(SlimLogic.ownColors(new int[] {0xFF4488FF}, accent)), "[false]", "a lone One UI blue: near the accent");
        eq(Arrays.toString(SlimLogic.ownColors(new int[0], accent)), "[]", "no tasks");
        eq(Integer.toHexString(SlimLogic.cardColor(darkSurface, yellow, true)), "ffffd500", "own colour raw");
        eq(Integer.toHexString(SlimLogic.cardColor(darkSurface, 0x00FFD500, true)), "ffffd500", "own colour made opaque");
        eq(Integer.toHexString(SlimLogic.cardColor(darkSurface, oneUiBlue, false)), "ff252525", "system colour = surface");
        eq(Integer.toHexString(SlimLogic.cardColor(0x00FCFCFC, 0, true)), "fffcfcfc", "no colour = surface, opaque");
        for (int card : new int[] {darkSurface, lightSurface, yellow, purple, 0xFF000000, 0xFFFFFFFF}) {
            for (int title : new int[] {0xFFFAFAFA, 0xFF252525}) {
                check(SlimLogic.isDark(SlimLogic.contentColor(card, title)) != SlimLogic.isDark(card),
                        "text contrasts with the card " + Integer.toHexString(card));
            }
        }
        eq(SlimLogic.ICON_VISIBLE_DP, Math.round((48 - 2 * 3) * (float) Math.sqrt(375.0 / 576)), "icon as IconNormalizer draws it");
        eq(Integer.toHexString(SlimLogic.contentColor(darkSurface, 0xFFFAFAFA)), "fffafafa", "theme title kept on dark");
        eq(Integer.toHexString(SlimLogic.contentColor(lightSurface, 0xFF252525)), "ff252525", "theme title kept on light");
        eq(Integer.toHexString(SlimLogic.contentColor(darkSurface, 0xFF252525)), "ffeeeeee", "wrong-side title replaced");
        // the original's look: elevation into a 20 dp inner padding, a raised flat RAM bar, the same scrim
        eq(SlimLogic.CONTENT_ELEVATION_PX, 50, "mRecentContent.setElevation(50)");
        eq(SlimLogic.EDGE_DP, 20, "slim_recents_elevation padding");
        eq(SlimLogic.MEMBAR_ELEVATION_DP, 6, "recent_membar_elevation");
        eq(Integer.toHexString(SlimLogic.SCRIM), "80000000", "recent_background");

        // speed: window animations run by the window manager, with the original's styles per edge
        eq(SlimLogic.windowStyle(SlimLogic.ANIM_SLIDE, true), "slim_recents_window_left", "slide, left edge");
        eq(SlimLogic.windowStyle(SlimLogic.ANIM_SLIDE, false), "slim_recents_window_right", "slide, right edge");
        eq(SlimLogic.windowStyle(SlimLogic.ANIM_SCALE, true), "slim_recents_window_scale", "scale, left");
        eq(SlimLogic.windowStyle(SlimLogic.ANIM_SCALE, false), "slim_recents_window_scale", "scale, right");
        eq(SlimLogic.windowStyle(7, false), "slim_recents_window_right", "unknown animation = slide");
        eq(SlimLogic.SLIDE_IN_MS + "/" + SlimLogic.SLIDE_OUT_MS + "/" + SlimLogic.SCALE_MS, "150/450/150", "durations");
        // the visible cards first, the rest per frame
        // A52s: 2.625 density, preview ~600 px wide; header 152 px, expanded card 152 + 450 + 21 = 623 px
        int header = SlimLogic.cardHeightPx(2.625f, false, 600), expCard = SlimLogic.cardHeightPx(2.625f, true, 600);
        eq(header, 152, "collapsed card");
        eq(expCard, 623, "expanded card with its preview");
        int[] list = new int[15];
        Arrays.fill(list, header);
        list[0] = expCard;
        list[1] = expCard;
        // 2 expanded (1246) + 6 headers = 2158 < 2200, the 7th header passes it: 9 cards fill, plus one
        eq(SlimLogic.firstBatch(2200, list), 10, "2 expanded + 7 headers fill 2200 px, plus one");
        check(SlimLogic.firstBatch(2200, list) < 15, "not every card in the first frame");
        int[] headers = new int[15];
        Arrays.fill(headers, header);
        eq(SlimLogic.firstBatch(1080, headers), 9, "landscape: 8 headers reach 1080 px, plus one");
        eq(SlimLogic.firstBatch(2200, new int[0]), 0, "no cards");
        eq(SlimLogic.firstBatch(2200, new int[] {header}), 1, "one card");
        eq(SlimLogic.firstBatch(0, headers), 15, "unknown height: all");
        check(SlimLogic.CARDS_PER_FRAME >= 1, "cards per frame");
        // the task request: the cards plus half again
        eq(SlimLogic.requestCount(15), 24, "15 apps -> 24 tasks");
        eq(SlimLogic.requestCount(3), 6, "3 apps -> 6 tasks");
        eq(SlimLogic.requestCount(999), 24, "clamped like the setting");
        // previews: scaled to the card only when that saves something
        eq(SlimLogic.thumbScaledWidth(1080, 600), 600, "full-size snapshot scaled to the card");
        eq(SlimLogic.thumbScaledWidth(540, 600), 0, "reduced snapshot kept");
        eq(SlimLogic.thumbScaledWidth(750, 600), 0, "a quarter wider: kept");
        eq(SlimLogic.thumbScaledWidth(751, 600), 600, "more than a quarter wider: scaled");
        eq(SlimLogic.thumbScaledWidth(0, 600), 0, "no snapshot width");
        eq(SlimLogic.thumbScaledWidth(1080, 0), 0, "no target");
        eq(SlimLogic.thumbScaledHeight(1080, 2400, 600), 1333, "aspect kept");
        eq(SlimLogic.thumbScaledHeight(0, 2400, 600), 2400, "no width: height kept");
        check(SlimLogic.snapshotKey(5, 100) != SlimLogic.snapshotKey(5, 101), "a new capture is a new key");
        check(SlimLogic.snapshotKey(5, 100) != SlimLogic.snapshotKey(6, 100), "a new snapshot id is a new key");
        eq(SlimLogic.snapshotKey(5, 100), SlimLogic.snapshotKey(5, 100), "same snapshot, same key");
        // the list stays anchored at the newest card
        eq(SlimLogic.anchoredScroll(false, 3000, 2000, 400), 1000, "not scrolled: bottom");
        eq(SlimLogic.anchoredScroll(true, 3000, 2000, 400), 600, "scrolled: same distance from the bottom");
        eq(SlimLogic.anchoredScroll(true, 3500, 2000, 400), 1100, "cards added above do not move the view");
        eq(SlimLogic.anchoredScroll(true, 1000, 2000, 400), 0, "shorter than the window");
        eq(SlimLogic.anchoredScroll(true, 3000, 2000, 5000), 0, "clamped at the top");
        // settings kept between opens: which changes close the panel
        check(SlimLogic.closesPanel(SlimLogic.KEY_GRAVITY) && SlimLogic.closesPanel(SlimLogic.KEY_LOCK_TO_APP),
                "panel keys close it");
        check(!SlimLogic.closesPanel(SlimLogic.KEY_FAVORITES), "a favourite (written by the panel) does not");
        check(SlimLogic.closesPanel(null), "an unknown change does");
        for (String k : SlimLogic.PANEL_KEYS) {
            check(Arrays.asList(SlimLogic.READ_KEYS).contains(k), "observed: " + k);
        }
        // label / icon cache keys
        String key = SlimLogic.labelKey(0, "com.a/.Main", "com.a", null);
        check(SlimLogic.labelKeyIsPackage(key, "com.a"), "key of com.a");
        check(!SlimLogic.labelKeyIsPackage(key, "com.ab") && !SlimLogic.labelKeyIsPackage(key, "com"), "not a prefix");
        check(!SlimLogic.labelKey(0, "c", "p", null).equals(SlimLogic.labelKey(10, "c", "p", null)), "per user");
        check(!SlimLogic.labelKey(0, "c", "p", null).equals(SlimLogic.labelKey(0, "c", "p", "pack")), "per icon pack");
        check(!SlimLogic.labelKeyIsPackage(null, "p") && !SlimLogic.labelKeyIsPackage(key, null), "nulls");

        // colours, results, memory
        check(SlimLogic.isDark(0xFF000000) && SlimLogic.isDark(0xFF252525) && SlimLogic.isDark(0xFF0D47A1), "dark");
        check(!SlimLogic.isDark(0xFFFFFFFF) && !SlimLogic.isDark(0xFFE6E6E6) && !SlimLogic.isDark(0xFFFFEB3B), "light");
        check(SlimLogic.startSucceeded(0) && SlimLogic.startSucceeded(2) && SlimLogic.startSucceeded(3), "start ok");
        check(!SlimLogic.startSucceeded(-91) && !SlimLogic.startSucceeded(100) && !SlimLogic.startSucceeded(102),
                "start refused");
        eq(SlimLogic.megabytes(8L * 1024 * 1024 * 1024), 8192, "megabytes");

        if (failures > 0) {
            System.out.println(failures + " failure(s)");
            System.exit(1);
        }
        System.out.println("LogicTest ok");
    }
}
