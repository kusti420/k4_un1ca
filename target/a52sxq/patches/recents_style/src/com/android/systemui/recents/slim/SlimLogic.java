package com.android.systemui.recents.slim;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * The non-UI rules of the Slim Recents panel, ported from IchthysOS frameworks/opt/slimrecent (RecentPanelView.java,
 * RecentController.java, ColorUtils.java). No Android type in here: src/test runs it on the host.
 */
final class SlimLogic {
    private SlimLogic() {}

    /** The switch: K4_UN1CA Settings > UI settings > Slim recents writes "slim" here; anything else = One UI recents. */
    static final String PROP = "persist.sys.recents_style";
    static final String STYLE_SLIM = "slim";

    // Settings.System keys, the names and defaults of IchthysOS (slim_recents_settings.xml / RecentController).
    static final String KEY_GRAVITY = "recent_panel_gravity";
    static final String KEY_SCALE = "recent_panel_scale_factor";
    static final String KEY_EXPANDED_MODE = "recent_panel_expanded_mode";
    static final String KEY_MAX_APPS = "recents_max_apps";
    static final String KEY_CORNER_RADIUS = "slim_recents_corner_radius";
    static final String KEY_MEM_DISPLAY = "slim_recents_mem_display";
    static final String KEY_MEM_CLEAR = "slim_recents_mem_display_long_click_clear";
    static final String KEY_BLACKLIST = "slim_recents_blacklist_values";
    static final String KEY_FAVORITES = "recent_panel_favorites";
    static final String KEY_MEM_BAR_COLOR = "slim_mem_bar_color";
    static final String KEY_MEM_TEXT_COLOR = "slim_mem_text_color";
    static final String KEY_ICON_PACK = "slim_recents_icon_pack";
    static final String KEY_ANIMATION = "slim_recent_enter_exit_animation";
    static final String KEY_SIDEBAR = "use_recent_app_sidebar";
    static final String KEY_SIDEBAR_CONTENT = "recent_app_sidebar_content";
    static final String KEY_SIDEBAR_SCALE = "recent_app_sidebar_scale_factor";
    static final String KEY_SIDEBAR_SIMULTANEOUS = "recent_app_sidebar_open_simultaneously";
    static final String KEY_SIDEBAR_NO_LABELS = "recent_app_sidebar_disable_labels";
    static final String KEY_SIDEBAR_BG_COLOR = "recent_app_sidebar_bg_color";
    static final String KEY_SIDEBAR_TEXT_COLOR = "recent_app_sidebar_text_color";
    /** The system's screen pinning switch (Settings.System; More security settings >
     *  Allow apps to be pinned to screen): the pin button. */
    static final String KEY_LOCK_TO_APP = "lock_to_app_enabled";
    /** Every key above: a change closes an open panel (RecentController.SettingsObserver.update -> hideRecents). */
    static final String[] PANEL_KEYS = {KEY_GRAVITY, KEY_SCALE, KEY_EXPANDED_MODE, KEY_MAX_APPS, KEY_CORNER_RADIUS,
            KEY_MEM_DISPLAY, KEY_MEM_CLEAR, KEY_BLACKLIST, KEY_MEM_BAR_COLOR, KEY_MEM_TEXT_COLOR, KEY_ICON_PACK,
            KEY_ANIMATION, KEY_SIDEBAR, KEY_SIDEBAR_CONTENT, KEY_SIDEBAR_SCALE, KEY_SIDEBAR_SIMULTANEOUS,
            KEY_LOCK_TO_APP};
    /** Every key the panel reads: the panel keeps them between opens, and a change of any one marks them stale. */
    static final String[] READ_KEYS = {KEY_GRAVITY, KEY_SCALE, KEY_EXPANDED_MODE, KEY_MAX_APPS, KEY_CORNER_RADIUS,
            KEY_MEM_DISPLAY, KEY_MEM_CLEAR, KEY_BLACKLIST, KEY_MEM_BAR_COLOR, KEY_MEM_TEXT_COLOR, KEY_ICON_PACK,
            KEY_ANIMATION, KEY_SIDEBAR, KEY_SIDEBAR_CONTENT, KEY_SIDEBAR_SCALE, KEY_SIDEBAR_SIMULTANEOUS,
            KEY_LOCK_TO_APP, KEY_FAVORITES, KEY_SIDEBAR_NO_LABELS, KEY_SIDEBAR_BG_COLOR, KEY_SIDEBAR_TEXT_COLOR};

    /** Does a change of this key close an open panel (PANEL_KEYS)? A null key (unknown change) does. */
    static boolean closesPanel(String key) {
        if (key == null) return true;
        for (String k : PANEL_KEYS) {
            if (k.equals(key)) return true;
        }
        return false;
    }

    // RecentPanelView.java:116-126
    static final int STATE_UNKNOWN = 0, STATE_EXPANDED = 1, STATE_COLLAPSED = 2, STATE_BY_SYSTEM = 4, STATE_TOPTASK = 8;
    static final int MODE_AUTO = 0, MODE_ALWAYS = 1, MODE_NEVER = 2, MODE_DISABLED = 3;
    /** config.xml expanded_items_default: 2, and 1 in values-land and values-sw600dp. */
    static final int FIRST_EXPANDED_ITEMS = 2;
    /** dimens.xml recent_card_height: the header row. card.xml gives the card no inner padding (see SlimCardView). */
    static final int CARD_HEIGHT_DP = 48;
    /** The app name's lines in the header: only whole ones, at most two, and always one. */
    static int titleLines(int headerPx, int paddingPx, int lineHeightPx) {
        if (lineHeightPx <= 0) return 1;
        return Math.max(1, Math.min(2, (headerPx - paddingPx) / lineHeightPx));
    }

    /** androidx CardView's default cardElevation. */
    static final int CARD_ELEVATION_DP = 2;

    /** expanded_items_default: values 2, values-land 1, values-sw600dp 3, values-sw600dp-land 2. */
    static int firstExpandedItems(boolean landscape, int smallestWidthDp) {
        if (smallestWidthDp >= 600) return landscape ? 2 : 3;
        return landscape ? 1 : FIRST_EXPANDED_ITEMS;
    }

    /**
     * slim_recent.xml: recent_width is the whole container, its inner slim_recents_elevation is padding, so the
     * cards' column is that much narrower than the window.
     */
    static int contentWidthPx(int panelWidthPx, int edgePx) {
        return Math.max(1, panelWidthPx - Math.max(0, edgePx));
    }
    /** dimens.xml recent_width (dp) and RecentController.DEFAULT_SCALE_FACTOR (%). */
    static final int PANEL_WIDTH_DP = 230;
    static final int DEFAULT_SCALE = 115, MIN_SCALE = 60, MAX_SCALE = 150;
    static final int DEFAULT_MAX_APPS = 15, MIN_MAX_APPS = 3, MAX_MAX_APPS = 15;
    static final int DEFAULT_RADIUS_DP = 5, MAX_RADIUS_DP = 15;
    /**
     * slim_recents_mem_display / slim_recents_mem_display_long_click_clear: 0 (off) on IchthysOS. On here: the owner
     * runs both on IchthysOS, and the port had them on before the settings page existed, so a phone that never
     * stored them keeps the RAM bar and its long press.
     */
    static final int DEFAULT_MEM_DISPLAY = 1, DEFAULT_MEM_CLEAR = 1;
    /** integer recent_thumbnail_height_to_width_ratio_percent. */
    static final int THUMB_RATIO_PERCENT = 75;
    // android.view.Gravity
    static final int GRAVITY_LEFT = 3, GRAVITY_RIGHT = 5, GRAVITY_START = 0x800003, GRAVITY_END = 0x800005;

    static boolean enabled(String prop) {
        return prop != null && STYLE_SLIM.equals(prop.trim());
    }

    static int clamp(int v, int lo, int hi) {
        return v < lo ? lo : Math.min(v, hi);
    }

    static int scalePercent(int stored) {
        return clamp(stored, MIN_SCALE, MAX_SCALE);
    }

    static int maxApps(int stored) {
        return clamp(stored, MIN_MAX_APPS, MAX_MAX_APPS);
    }

    static int cornerRadiusDp(int stored) {
        return clamp(stored, 0, MAX_RADIUS_DP);
    }

    static int expandedMode(int stored) {
        return stored >= MODE_AUTO && stored <= MODE_DISABLED ? stored : MODE_AUTO;
    }

    /**
     * Which screen edge the panel sticks to: true = left. IchthysOS (setGravityAndImageResources) resolves the
     * setting absolutely, START = left and END = right in every language (its picker says "Left" / "Right"); unknown
     * values are END, the default.
     */
    static boolean gravityLeft(int stored) {
        return stored == GRAVITY_LEFT || stored == GRAVITY_START;
    }

    /** RecentController.generateLayoutParameter: recent_width * scale; never wider than the screen. */
    static int panelWidthPx(float density, int scalePercent, int screenWidthPx) {
        int w = Math.round(PANEL_WIDTH_DP * density * scalePercent(scalePercent) / 100f);
        if (screenWidthPx > 0 && w > screenWidthPx) w = screenWidthPx;
        return Math.max(w, 1);
    }

    /**
     * RecentThumbView.onDraw: the part of the screenshot drawn, from its top left corner, {width, height}: the full
     * width when the screenshot is relatively taller than the view, else the full height.
     */
    static int[] thumbSource(int bw, int bh, int vw, int vh) {
        if (vw <= 0 || vh <= 0) return new int[] {bw, bh};
        if ((float) bh / vh > (float) bw / vw) return new int[] {bw, Math.max(1, vh * bw / vw)};
        return new int[] {Math.max(1, vw * bh / vh), bh};
    }

    static int thumbHeight(int width) {
        return Math.max(1, width * THUMB_RATIO_PERCENT / 100);
    }

    /**
     * RecentPanelView.CardLoader.doInBackground: the first listed task is the "top task" (the app on screen) when
     * the running task is unknown or is the same package.
     */
    static boolean isTopTask(int index, boolean runningKnown, String runningPkg, String recentPkg) {
        if (index != 0) return false;
        if (!runningKnown) return true;
        return runningPkg != null && recentPkg != null && runningPkg.equals(recentPkg);
    }

    // WindowConfiguration
    static final int ACTIVITY_TYPE_HOME = 2, ACTIVITY_TYPE_RECENTS = 3, WINDOWING_MODE_PINNED = 2;
    /** A RunningTaskInfo field this framework does not have (reflection failed): not used to rule a task out. */
    static final int UNKNOWN = Integer.MIN_VALUE;

    /**
     * RecentPanelView.getRunningTask takes the first of getRunningTasks: on AOSP the task on screen. On One UI 9 the
     * list SystemUI gets spans every display and puts other tasks first (the phone log: the app the Recents key was
     * pressed in was never the "top task", so it was treated as an older app, expanded without a screenshot, and the
     * real first older app lost its place). The task on screen is the first one on the main display that is not
     * picture-in-picture and not known to be invisible; -1 if none.
     */
    static boolean isScreenTask(int displayId, int windowingMode, int visible) {
        return (displayId == UNKNOWN || displayId == 0 || displayId == -1)
                && windowingMode != WINDOWING_MODE_PINNED && visible != 0;
    }

    static int screenTask(int[] displayId, int[] windowingMode, int[] visible) {
        for (int i = 0; i < displayId.length; i++) {
            if (isScreenTask(displayId[i], windowingMode[i], visible[i])) return i;
        }
        return -1;
    }

    /**
     * Is the newest recent task the app on screen? As the original (same package as the running task; unknown
     * running task = yes), with the running task picked by {@link #screenTask}, the same task id also counting, and the
     * home screen or a recents screen on top meaning no.
     */
    static boolean isTopTask(boolean runningKnown, int runningId, String runningPkg, int runningType, int recentId,
            String recentPkg) {
        if (!runningKnown) return true;
        if (runningType == ACTIVITY_TYPE_HOME || runningType == ACTIVITY_TYPE_RECENTS) return false;
        if (runningId != UNKNOWN && runningId == recentId) return true;
        return runningPkg != null && recentPkg != null && runningPkg.equals(recentPkg);
    }

    /** Why a card is shown expanded or not (the D log per open). */
    static String expandReason(int state, int mode, int firstExpanded) {
        if ((state & STATE_TOPTASK) != 0) return "top task: never a preview";
        if (mode == MODE_DISABLED) return "previews disabled";
        boolean bySystem = (state & STATE_BY_SYSTEM) != 0;
        if ((state & STATE_EXPANDED) != 0) return "expanded by the user";
        if ((state & STATE_COLLAPSED) != 0) return "collapsed by the user";
        if (bySystem) return mode == MODE_ALWAYS ? "expanded: mode always" : "expanded: one of the newest " + firstExpanded;
        return mode == MODE_NEVER ? "collapsed: mode never" : "collapsed: older than the newest " + firstExpanded;
    }

    /**
     * CardLoader.doInBackground: the state a task gets when the list is loaded. {@code nonTopIndex} counts the
     * tasks after the top task, newest first.
     */
    static int systemState(int old, boolean top, int nonTopIndex, int mode, int firstExpanded) {
        if (top) return old | STATE_TOPTASK;
        int s = old & ~STATE_BY_SYSTEM & ~STATE_TOPTASK;
        if (nonTopIndex < firstExpanded) {
            if (mode != MODE_NEVER && mode != MODE_DISABLED) s |= STATE_BY_SYSTEM;
        } else if (mode == MODE_ALWAYS) {
            s |= STATE_BY_SYSTEM;
        }
        return s;
    }

    /** RecentCard.updateExpandState: is the thumbnail shown. */
    static boolean isExpanded(int state, int mode) {
        boolean top = (state & STATE_TOPTASK) != 0;
        boolean bySystem = (state & STATE_BY_SYSTEM) != 0;
        boolean userExpanded = (state & STATE_EXPANDED) != 0;
        boolean userCollapsed = (state & STATE_COLLAPSED) != 0;
        return mode != MODE_DISABLED && !top && ((bySystem && !userCollapsed) || userExpanded);
    }

    /** RecentCard.updateExpandState: does the card have the expand arrow. */
    static boolean expandVisible(int state, int mode) {
        return mode != MODE_DISABLED && (state & STATE_TOPTASK) == 0;
    }

    /** RecentCard.expandListener: the user opened or closed a card. */
    static int userToggle(int old, boolean expanded) {
        int s = expanded ? STATE_EXPANDED : STATE_COLLAPSED;
        if ((old & STATE_BY_SYSTEM) != 0) s |= STATE_BY_SYSTEM;
        return s;
    }

    /**
     * CardLoader.doInBackground without favourites and media grouping (not ported): recency order, hidden packages
     * skipped (never the top task), at most {@code max} cards. Returns the indexes kept.
     */
    static int[] select(String[] pkgs, boolean firstIsTop, Set<String> blacklist, int max) {
        List<Integer> keep = new ArrayList<>();
        for (int i = 0; i < pkgs.length && keep.size() < max; i++) {
            boolean top = i == 0 && firstIsTop;
            if (pkgs[i] == null) continue;
            if (!top && blacklist != null && blacklist.contains(pkgs[i])) continue;
            keep.add(i);
        }
        int[] out = new int[keep.size()];
        for (int i = 0; i < out.length; i++) out[i] = keep.get(i);
        return out;
    }

    // What a press of the Recents key does (RecentController.toggle): the panel closed = open it; the panel open, or
    // asked to open by an earlier press that the main thread has not run yet = the previous app, then close. There is
    // no double-tap timer in the original: any press while the panel is up switches to the last app.
    static final int PRESS_OPEN = 1, PRESS_PREVIOUS = 2;

    static int press(boolean open) {
        return open ? PRESS_PREVIOUS : PRESS_OPEN;
    }

    /**
     * RecentController.openLastAppPanelToggle: the app a press on the open panel switches to, as an index into the
     * system's recent tasks (newest first), or -1. The original keeps the first two tasks its card loader accepts
     * (hidden packages skipped, never the top task); the second one when the first is the app on screen, else the
     * first (on the home screen the newest task is not running, so it is the "previous" app).
     */
    static int previousIndex(String[] pkgs, boolean firstIsTop, Set<String> blacklist) {
        int[] kept = select(pkgs, firstIsTop, blacklist, 2);
        if (kept.length == 0) return -1;
        if (!firstIsTop) return kept[0];
        return kept.length > 1 ? kept[1] : -1;
    }

    /**
     * RecentPanelView.removeAllApplications: what "close all" (RAM bar long press, pinch) leaves in place. Slim
     * favourites and Samsung Keep open tasks survive. Unknown protection state is never permission to close.
     */
    static boolean keptByClearAll(boolean favorite, int id, List<?> locked) {
        return favorite || locked == null || locked.contains(id);
    }

    /**
     * CardLoader.doInBackground: which tasks get a card, in the order of the list (first = bottom card). Newest first
     * through the system's list while fewer than {@code max} cards were added: the app on screen, then the first
     * {@code firstExpanded} other tasks, then favourites at once; the rest waits, the now-playing app first, then the
     * others, each added while the count stays under {@code max}. Hidden packages never get a card (the app on
     * screen always does).
     */
    static int[] order(String[] pkgs, boolean firstIsTop, Set<String> blacklist, boolean[] favorite, boolean[] media,
            int firstExpanded, int max) {
        List<Integer> out = new ArrayList<>(), playing = new ArrayList<>(), rest = new ArrayList<>();
        int firstItems = 0;
        for (int i = 0; i < pkgs.length; i++) {
            if (out.size() >= max) break;
            if (pkgs[i] == null) continue;
            boolean top = i == 0 && firstIsTop;
            if (!top && blacklist != null && blacklist.contains(pkgs[i])) continue;
            if (top) {
                out.add(i);
                continue;
            }
            if (firstItems < firstExpanded || favorite[i]) out.add(i);
            else if (media[i]) playing.add(i);
            else rest.add(i);
            firstItems++;
        }
        for (int i : playing) {
            if (out.size() >= max) break;
            out.add(i);
        }
        for (int i : rest) {
            if (out.size() >= max) break;
            out.add(i);
        }
        int[] r = new int[out.size()];
        for (int i = 0; i < r.length; i++) r[i] = out.get(i);
        return r;
    }

    /**
     * The original's firstItems for each task: its place among the other tasks it accepted, newest first (-1 for
     * the app on screen and for tasks it skipped). Decides which cards the system expands, independent of where
     * favourites and the now-playing app end up in the list.
     */
    static int[] recencyRanks(String[] pkgs, boolean firstIsTop, Set<String> blacklist) {
        int[] rank = new int[pkgs.length];
        int n = 0;
        for (int i = 0; i < pkgs.length; i++) {
            rank[i] = -1;
            if (pkgs[i] == null || (i == 0 && firstIsTop)) continue;
            if (blacklist != null && blacklist.contains(pkgs[i])) continue;
            rank[i] = n++;
        }
        return rank;
    }

    /** recent_panel_favorites: task identifiers ("#ident:" + component) separated by '|'. */
    static Set<String> favorites(String stored) {
        Set<String> out = new HashSet<>();
        if (stored == null) return out;
        for (String s : stored.split("\\|")) {
            if (!s.isEmpty()) out.add(s);
        }
        return out;
    }

    /** RecentPanelView.handleFavoriteEntry: the stored list after a long press on a card's icon. */
    static String toggleFavorite(String stored, String identifier, boolean wasFavorite) {
        if (!wasFavorite) {
            return (stored != null && !stored.isEmpty() ? stored + "|" : "") + identifier;
        }
        if (stored == null) return null;
        StringBuilder out = new StringBuilder();
        for (String f : stored.split("\\|")) {
            if (f.equals(identifier) || f.isEmpty()) continue;
            out.append(out.length() > 0 ? "|" : "").append(f);
        }
        return out.toString();
    }

    // RecentPanelView.RecentCard.updateExpandState / ExpandableCardAdapter.onBindViewHolder: the header button.
    static final int BUTTON_NONE = 0, BUTTON_EXPAND = 1, BUTTON_PIN = 2, BUTTON_OPTIONS = 3;

    /**
     * The card's header button: the pin on the app on screen while screen pinning is on, the options button in fast
     * mode (expanded mode "disabled"), the expand arrow once a screenshot is there, else none.
     */
    static int button(boolean top, boolean pinning, int mode, boolean screenshot) {
        boolean fast = mode == MODE_DISABLED;
        boolean pin = top && pinning;
        boolean noIcon = top && !pinning && !fast;
        if (noIcon) return BUTTON_NONE;
        if (pin) return BUTTON_PIN;
        if (fast) return BUTTON_OPTIONS;
        return screenshot ? BUTTON_EXPAND : BUTTON_NONE;
    }

    // ActivityManager.RunningTaskInfo / WindowConfiguration values for the dockable test.
    static final int ACTIVITY_TYPE_UNDEFINED = 0, ACTIVITY_TYPE_STANDARD = 1;

    /**
     * IchthysOS's TaskDescription.dockable (Quickstep's Task.isDockable): resizeable, not picture-in-picture, a
     * standard activity, on the main screen.
     */
    static boolean dockable(boolean supportsMultiWindow, int windowingMode, int activityType, int displayId) {
        return supportsMultiWindow && windowingMode != WINDOWING_MODE_PINNED
                && (activityType == ACTIVITY_TYPE_STANDARD || activityType == ACTIVITY_TYPE_UNDEFINED)
                && (displayId == 0 || displayId == -1);
    }

    /** RecentPanelView.findSplitPartner: the first other dockable card in list order, or -1. */
    static int splitPartner(int[] ids, boolean[] dockable, int taskId) {
        for (int i = 0; i < ids.length; i++) {
            if (ids[i] != taskId && dockable[i]) return ids[i];
        }
        return -1;
    }

    static final int SPLIT_CLOSE = 0, SPLIT_GO = 1, SPLIT_NO_PARTNER = 2, SPLIT_UNSUPPORTED = 3;

    /** RecentPanelView.startSplit's checks: close only, start, or a toast with the panel left open. */
    static int splitDecision(int taskId1, int taskId2, boolean dockable1, boolean dockable2) {
        if (taskId1 < 0 || taskId1 == taskId2) return SPLIT_CLOSE;
        if (taskId2 < 0) return SPLIT_NO_PARTNER;
        if (!dockable1 || !dockable2) return SPLIT_UNSUPPORTED;
        return SPLIT_GO;
    }

    /** ItemTouchHelper.Callback.getMoveThreshold: a drag of the split button shorter than this is a tap. */
    static boolean splitDragIsTap(float dy, float cardHeight) {
        return cardHeight <= 0 || Math.abs(dy) < cardHeight * 0.2f;
    }

    // RecentListOnScaleGestureListener: pinch the list together to close all
    static final float PINCH_MIN = 0.5f, PINCH_MAX = 1f, PINCH_ALPHA_MIN = 0.55f;

    static float pinchScale(float current, float factor) {
        float s = current * factor;
        return Math.max(PINCH_MIN, Math.min(s, PINCH_MAX));
    }

    static float pinchAlpha(float scale) {
        return Math.max(PINCH_ALPHA_MIN, Math.min(scale, PINCH_MAX));
    }

    /** Below the alpha floor the red "close all" warning shows and letting go closes all. */
    static boolean pinchArmed(float scale) {
        return scale < PINCH_ALPHA_MIN;
    }

    /**
     * RecentPanelView.getTrackInfo: "mm:ss | artist - title" with a duration, "artist - title" without, both only
     * when artist, album and title are all known; else the fallback ("title - text").
     */
    static String trackInfo(String artist, String album, String title, long durationMs, String fallback) {
        if (artist != null && album != null && title != null) {
            String s = artist + " - " + title;
            if (durationMs != 0) {
                long min = durationMs / 60000, sec = (durationMs / 1000) % 60;
                return String.format(java.util.Locale.getDefault(), "%02d:%02d", min, sec) + " | " + s;
            }
            return s;
        }
        return fallback;
    }

    static String joinTitle(String title, String text) {
        return title != null && text != null ? title + " - " + text : null;
    }

    /** RecentController.isAutoColor: a stored colour without alpha (or none) follows the theme. */
    static boolean autoColor(int stored) {
        return (stored >>> 24) == 0;
    }

    /** ComponentName.toString, the key of an icon pack's appfilter.xml. */
    static String appfilterKey(String pkg, String cls) {
        return "ComponentInfo{" + pkg + "/" + cls + "}";
    }

    /** IconsHandler.generateBitmap: the pack's scale, 0.7 on an opaque back. */
    static float iconPackFactor(float scale, boolean opaqueBack) {
        return opaqueBack ? 0.7f : scale;
    }

    // App sidebar (dimens.xml recent_app_sidebar_*)
    static final int SIDEBAR_ITEM_DP = 60, SIDEBAR_PADDING_DP = 2, SIDEBAR_TEXT_SP = 11;
    static final int DEFAULT_SIDEBAR_SCALE = 100;

    static boolean sidebarEnabled(int use, String content) {
        return use == 1 && !sidebarContent(content).isEmpty();
    }

    static List<String> sidebarContent(String stored) {
        List<String> out = new ArrayList<>();
        if (stored == null) return out;
        for (String s : stored.split("\\|")) {
            s = s.trim();
            if (!s.isEmpty() && !out.contains(s)) out.add(s);
        }
        return out;
    }

    /** RecentController.generateLayoutParameter(true). */
    static int sidebarWidthPx(float density, float scale) {
        return (int) (Math.round(SIDEBAR_ITEM_DP * density) * scale + Math.round(SIDEBAR_PADDING_DP * density) * 2f);
    }

    /** AppSidebar.setupSidebarContent: as many whole items as fit, sharing the height. */
    static int sidebarItemHeight(int windowHeight, int desired) {
        if (desired <= 0 || windowHeight <= 0) return Math.max(1, desired);
        int n = Math.max(1, windowHeight / desired);
        return windowHeight / n;
    }

    /** AppSidebar.mItemSwipeListener: a sideways fling of at least half an icon. */
    static boolean sidebarFling(float dx, float dy, int iconSize) {
        return Math.abs(dx) > Math.abs(dy) && Math.abs(dx) >= iconSize * 0.5f;
    }

    static int snap(int scrollY, int itemHeight) {
        if (itemHeight <= 0) return scrollY;
        return (scrollY + itemHeight / 2) / itemHeight * itemHeight;
    }

    // Window animations (styles.xml, anim/, config.xml)
    static final int ANIM_SLIDE = 0, ANIM_SCALE = 1;
    /** config_slimRecentDefaultDurOrig, config_slimRecentExitDur, config_recentDefaultDur. */
    static final int SLIDE_IN_MS = 150, SLIDE_OUT_MS = 450, SCALE_MS = 150;
    /** The windows' animation styles (res/values/styles.xml), run by the window manager. */
    static final String WINDOW_LEFT = "slim_recents_window_left", WINDOW_RIGHT = "slim_recents_window_right",
            WINDOW_SCALE = "slim_recents_window_scale";

    /**
     * RecentController.generateLayoutParameter: slim_recent_enter_exit_animation 1 = scale and fade; else the slide
     * from the window's own screen edge (the panel's edge, the sidebar's the other one).
     */
    static String windowStyle(int animation, boolean left) {
        if (animation == ANIM_SCALE) return WINDOW_SCALE;
        return left ? WINDOW_LEFT : WINDOW_RIGHT;
    }

    /**
     * The cards built in the frame the panel opens (newest first): as many as fill the list's height, plus one;
     * older cards follow a few per frame. {@code heightsPx} = each card's expected height (header, plus its
     * preview when it will show one at once). All when the height is unknown; none for no cards.
     */
    static int firstBatch(int listHeightPx, int[] heightsPx) {
        int total = heightsPx.length;
        if (listHeightPx <= 0) return total;
        int sum = 0;
        for (int i = 0; i < total; i++) {
            sum += Math.max(1, heightsPx[i]);
            if (sum >= listHeightPx) return Math.min(total, i + 2);
        }
        return total;
    }

    /**
     * A card's expected height: the header (recent_card_height + the 5 dp margins above and below) and, when it is
     * expanded with a preview at hand, the preview (75 % of its width, 4 dp margins).
     */
    static int cardHeightPx(float density, boolean withPreview, int previewWidthPx) {
        int h = Math.round((CARD_HEIGHT_DP + 10) * density);
        if (withPreview) h += thumbHeight(previewWidthPx) + Math.round(8 * density);
        return h;
    }

    /** RecentController.showRecents' sendCloseSystemWindows("recentapps") when the panel opens. */
    static final boolean CLOSE_DIALOGS_ON_OPEN = true;

    /** The warm-up after SystemUI's start, once boot has settled. */
    static final int WARM_UP_DELAY_MS = 20000;
    /** A preload (the touch-down on the Recents button) older than this is not used for the press. */
    static final int PRELOAD_FRESH_MS = 1500;

    static boolean preloadFresh(long startedMs, long nowMs) {
        return startedMs > 0 && nowMs >= startedMs && nowMs - startedMs <= PRELOAD_FRESH_MS;
    }

    /** How long the panel waits for this open's list before it comes with the last one (RecentController waits). */
    static final int LIST_WAIT_MS = 120;
    /** DefaultItemAnimator's remove / move duration. */
    static final int REMOVE_MS = 120;

    /** Older cards built per frame after the first batch. */
    static final int CARDS_PER_FRAME = 2;

    /** How many recent tasks to ask the system for: the cards plus half again for hidden and doubled entries. */
    static int requestCount(int maxApps) {
        int m = maxApps(maxApps);
        return m + (m + 1) / 2 + 1;
    }

    /**
     * A preview's width after the worker scales it down: the card's preview width, or the snapshot's own when that
     * is no more than a quarter wider (scaling would cost more than it saves). 0 = keep the snapshot as it is.
     */
    static int thumbScaledWidth(int snapshotWidth, int targetWidth) {
        if (snapshotWidth <= 0 || targetWidth <= 0) return 0;
        if (snapshotWidth * 4 <= targetWidth * 5) return 0;
        return targetWidth;
    }

    /** The scaled preview's height at the snapshot's aspect. */
    static int thumbScaledHeight(int snapshotWidth, int snapshotHeight, int width) {
        if (snapshotWidth <= 0) return Math.max(1, snapshotHeight);
        return Math.max(1, Math.round((float) snapshotHeight * width / snapshotWidth));
    }

    /** The label / icon cache key: user, activity (or package), icon pack. */
    static String labelKey(int user, String component, String pkg, String iconPack) {
        return user + "|" + (pkg != null ? pkg : "") + "|" + (component != null ? component : "") + "|"
                + (iconPack != null ? iconPack : "");
    }

    /** Is the key one of this package's (the package changed: its entries go)? */
    static boolean labelKeyIsPackage(String key, String pkg) {
        if (key == null || pkg == null) return false;
        int a = key.indexOf('|');
        if (a < 0) return false;
        int b = key.indexOf('|', a + 1);
        return b > a && key.substring(a + 1, b).equals(pkg);
    }

    /** A cached preview is still the task's: same snapshot id and capture time. */
    static long snapshotKey(long id, long captureTime) {
        return id * 31 + captureTime;
    }

    /**
     * The list's scroll position after a layout, kept relative to its bottom (newest card): until the user scrolls
     * the newest card is in view; after that, cards added or grown above do not move what the user looks at.
     */
    static int anchoredScroll(boolean userScrolled, int contentHeight, int viewportHeight, int fromBottom) {
        int max = Math.max(0, contentHeight - viewportHeight);
        if (!userScrolled) return max;
        return Math.max(0, Math.min(max, max - fromBottom));
    }

    /** slim_recents_blacklist_values: package names separated by '|'. */
    static Set<String> blacklist(String stored) {
        Set<String> out = new HashSet<>();
        if (stored == null) return out;
        for (String s : stored.split("\\|")) {
            s = s.trim();
            if (!s.isEmpty()) out.add(s);
        }
        return out;
    }

    /**
     * One card per task: false for an id that already came earlier in the list. The system's list has every task
     * once, so this only guards against it changing. Two tasks of one app are two entries with different ids and
     * both stay, as in the original (RecentPanelView.CardLoader.doInBackground makes a card per RecentTaskInfo and
     * never compares packages) and in One UI's own recents.
     */
    static boolean[] firstOccurrences(int[] ids) {
        boolean[] first = new boolean[ids.length];
        Set<Integer> seen = new HashSet<>();
        for (int i = 0; i < ids.length; i++) first[i] = seen.add(ids[i]);
        return first;
    }

    /** RecentPanelView.createTaskDescription: what a card's remembered expand state is keyed by. */
    static String identifier(String component, String pkg) {
        return "#ident:" + (component != null ? component : pkg);
    }

    /** A card let go after a sideways drag: remove the task? */
    static boolean dismiss(float dx, float width, float velocityX, float minFling) {
        if (width <= 0) return false;
        float adx = Math.abs(dx);
        if (adx > width * 0.4f) return true;
        boolean sameWay = (velocityX > 0) == (dx > 0);
        return sameWay && Math.abs(velocityX) > minFling * 4 && adx > width * 0.1f;
    }

    static float swipeAlpha(float dx, float width) {
        if (width <= 0) return 1f;
        float a = 1f - Math.abs(dx) / width;
        return a < 0f ? 0f : Math.min(a, 1f);
    }

    /** ColorUtils.isDarkColor. */
    static boolean isDark(int argb) {
        int r = (argb >> 16) & 0xff, g = (argb >> 8) & 0xff, b = argb & 0xff;
        double darkness = 1 - (0.299 * r + 0.587 * g + 0.114 * b) / 255;
        return darkness > 0.5;
    }

    /** dimens.xml slim_recents_elevation: the soft strip on the panel's inner side. */
    static final int EDGE_DP = 20;
    /** colors.xml recent_background. */
    static final int SCRIM = 0x80000000;
    /** The app icon as drawn: (recent_card_height - 2 * recent_app_icon_padding) * IconNormalizer's ~0.81. */
    static final int ICON_VISIBLE_DP = 34;
    /** Per-channel distance under which two task colours are one colour / a task colour is the system accent. */
    static final int SAME_COLOR = 16, NEAR_ACCENT = 40;

    /** RecentController: mRecentContent.setElevation(50), pixels; its shadow falls into the 20 dp inner padding. */
    static final int CONTENT_ELEVATION_PX = 50;
    /** dimens.xml recent_membar_elevation. */
    static final int MEMBAR_ELEVATION_DP = 6;

    static boolean near(int a, int b, int limit) {
        return Math.abs(((a >> 16) & 0xff) - ((b >> 16) & 0xff)) <= limit
                && Math.abs(((a >> 8) & 0xff) - ((b >> 8) & 0xff)) <= limit
                && Math.abs((a & 0xff) - (b & 0xff)) <= limit;
    }

    /**
     * Which tasks' primary colours are the app's own (true) and which the system's (false). On AOSP a task's primary
     * colour is the app's brand colour and the original paints the card with it. On One UI every app built on
     * Samsung's theme reports the same system colour. So a colour counts as the system's when it is unset, close to
     * the accent, or carried by another listed task as well; only a colour one task has for itself is its own.
     */
    static boolean[] ownColors(int[] colors, int accent) {
        boolean[] own = new boolean[colors.length];
        for (int i = 0; i < colors.length; i++) {
            if (colors[i] == 0 || near(colors[i], accent, NEAR_ACCENT)) continue;
            boolean shared = false;
            for (int j = 0; j < colors.length && !shared; j++) {
                shared = j != i && colors[j] != 0 && near(colors[i], colors[j], SAME_COLOR);
            }
            own[i] = !shared;
        }
        return own;
    }

    /** A card's colour: the task's own colour as it is (the original), else the theme's surface. */
    static int cardColor(int surface, int taskColor, boolean own) {
        return (own && taskColor != 0 ? taskColor : surface) | 0xFF000000;
    }

    /**
     * Text and glyph colour on a card (ExpandableCardAdapter.java:100-108: light on dark, dark on light): the theme's
     * title colour when it is on the right side of that rule, else recent_foreground_light / a near-black.
     */
    static int contentColor(int card, int themeTitle) {
        boolean dark = isDark(card);
        if (isDark(themeTitle) != dark) return themeTitle | 0xFF000000;
        return dark ? 0xFFEEEEEE : 0xFF252525;
    }

    /** ActivityManager.isStartResultSuccessful: FIRST_START_SUCCESS_CODE..LAST_START_SUCCESS_CODE. */
    static boolean startSucceeded(int result) {
        return result >= 0 && result <= 99;
    }

    static int megabytes(long bytes) {
        return (int) (bytes / 1048576L);
    }
}
