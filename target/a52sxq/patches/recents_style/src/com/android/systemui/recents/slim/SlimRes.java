package com.android.systemui.recents.slim;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.util.Log;

import java.util.HashMap;
import java.util.Map;

/**
 * The original's own drawables, launch animations and window animation styles, which customize.sh adds to SystemUI's
 * resources under res/drawable/slim_recents_*.xml, res/anim/slim_recents_*.xml and res/values/styles.xml
 * slim_recents_window_* (copies of frameworks/opt/slimrecent/res); looked up by name like every other SystemUI
 * resource the panel uses.
 *
 * Lookups are cached: the id per name, and each drawable's ConstantState (a card asks for 5-7 drawables; inflating the
 * vector XML for every card was a large share of the main-thread time of opening the panel). The cache is dropped when
 * the Resources object changes (a configuration change hands the window context new Resources). Main thread only.
 */
final class SlimRes {
    private static final String TAG = "SlimRecents";

    static final String EXPAND = "slim_recents_expand", INFO = "slim_recents_app_info", SPLIT = "slim_recents_multiwindow",
            KILL = "slim_recents_kill_app", DONE = "slim_recents_done", OPTIONS = "slim_recents_options",
            PIN = "slim_recents_pin", FAVORITE = "slim_recents_favorite", KEYGUARD = "slim_recents_keyguard",
            EMPTY = "slim_recents_empty", DELETE = "slim_recents_delete";
    static final String ANIM_ENTER = "slim_recents_app_enter", ANIM_EXIT = "slim_recents_app_exit";
    /** styles.xml Animation.SlimRecentScreenOrig.Left / .Right and Animation.SlimRecentScreen (SlimLogic.windowStyle). */
    static final String WINDOW_LEFT = SlimLogic.WINDOW_LEFT, WINDOW_RIGHT = SlimLogic.WINDOW_RIGHT,
            WINDOW_SCALE = SlimLogic.WINDOW_SCALE;

    private static Resources sRes;
    private static final Map<String, Integer> sIds = new HashMap<>();
    private static final Map<String, Drawable.ConstantState> sStates = new HashMap<>();

    private SlimRes() {}

    private static android.content.res.Configuration sConfig;

    /**
     * The kept window context's Resources are updated in place on a configuration change (density, night mode,
     * font scale), so a changed configuration drops the drawables as well as new Resources do.
     */
    private static void check(Context c) {
        Resources r = c.getResources();
        android.content.res.Configuration config = r.getConfiguration();
        if (r != sRes || sConfig == null || sConfig.diff(config) != 0) {
            sRes = r;
            sConfig = new android.content.res.Configuration(config);
            sIds.clear();
            sStates.clear();
        }
    }

    static int id(Context c, String name, String type) {
        if (android.os.Looper.myLooper() != android.os.Looper.getMainLooper()) {
            return c.getResources().getIdentifier(name, type, c.getPackageName());
        }
        check(c);
        String key = type + "/" + name;
        Integer id = sIds.get(key);
        if (id == null) {
            id = c.getResources().getIdentifier(name, type, c.getPackageName());
            sIds.put(key, id);
        }
        return id;
    }

    /** The drawable tinted (the original multiplies its white icons with the text colour), or null (logged). */
    static Drawable drawable(Context c, String name, int tint) {
        try {
            check(c);
            Drawable.ConstantState cs = sStates.get(name);
            Drawable d;
            if (cs != null) {
                d = cs.newDrawable(c.getResources(), c.getTheme());
            } else {
                int id = id(c, name, "drawable");
                if (id == 0) {
                    Log.w(TAG, "SystemUI drawable missing: " + name);
                    return null;
                }
                d = c.getDrawable(id);
                if (d == null) return null;
                Drawable.ConstantState state = d.getConstantState();
                if (state != null) sStates.put(name, state);
            }
            d = d.mutate();
            if (tint != 0) d.setTint(tint);
            return d;
        } catch (Throwable t) {
            Log.w(TAG, "drawable " + name, t);
            return null;
        }
    }

    /** The favourite star keeps its own yellow. */
    static Drawable drawable(Context c, String name) {
        return drawable(c, name, 0);
    }
}
