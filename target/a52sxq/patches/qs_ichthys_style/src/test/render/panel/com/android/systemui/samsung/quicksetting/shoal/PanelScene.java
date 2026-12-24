package com.android.systemui.samsung.quicksetting.shoal;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.media.session.PlaybackState;
import android.os.SystemClock;
import android.provider.Settings;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;

import com.android.systemui.Dependency;
import com.android.systemui.animation.Expandable;
import com.android.systemui.plugins.qs.QSTile;
import com.android.systemui.qs.QSHost;
import com.android.systemui.samsung.quicksetting.SecQSPanelComposeAdapter;
import com.android.systemui.settings.UserTracker;
import com.android.systemui.settings.UserTrackerImpl;

import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;

import k4.shot.Case;
import k4.shot.MediaSessions;
import k4.shot.Scene;
import k4.shot.Shot;
import k4.shot.ShotCanvas;

/**
 * The real ShoalPanelView with everything in it, fully open. Stand-ins: the tile host and its tiles (labels and icons
 * come from the ROM's SystemUI), one media session, the weather reading, the expansion flows. Case options: big, small
 * (tile counts), music (0/1), title, artist, slider (top/below/off), weather (0/1), junction (0/1), reserve, custom,
 * open (edit/notes/player), from (text size it is built with, before it changes to the case's), page, turn (1: opened the other way up and turned to the case's size, 2: turned there and back).
 */
public final class PanelScene implements Scene {
    /** Where Samsung's root starts below its own status row, dp (header end 402 px on the phone of FitTest.room). */
    static final float ROOT_TOP = 53.3f;

    /** spec, label resource, icon resource, second line ("" none), active. */
    private static final String[][] TILES = {
        {"Wifi", "quick_settings_wifi_label", "quick_panel_icon_wifi_on", "FRITZ!Box 7590 Gastzugang", "1"},
        {"Bluetooth", "quick_settings_bluetooth_label", "quick_panel_icon_bluetooth", "Galaxy Buds2 Pro", "1"},
        {"MobileData", "quick_settings_mobile_data_label", "quick_panel_icon_data_connection", "", "0"},
        {"Flashlight", "quick_settings_flashlight_label", "quick_panel_icon_flashlight_off", "", "0"},
        {"Nfc", "quick_settings_nfc_label", "quick_panel_icon_smart_capture", "", "1"},
        {"BlueLightFilter", "quick_settings_eyecomfortshield_label", "quick_panel_icon_eye_comfort_shield", "", "0"},
        {"Hotspot", "quick_settings_mobile_hotspot_label", "quick_panel_icon_mobile_hotspot", "", "0"},
        {"Dnd", "quick_settings_sec_dnd_label", "quick_panel_icon_dnd_on", "", "0"},
        {"Location", "quick_settings_location_label", "quick_panel_icon_location_on", "", "1"},
        {"AirplaneMode", "quick_settings_airplane_mode_label", "quick_panel_icon_airplane_mode_on", "", "0"},
        {"Sync", "quick_settings_sync_label", "quick_panel_icon_sync", "", "0"},
        {"RotationLock", "quick_settings_rotation_unlocked_label", "quick_panel_icon_translator", "", "1"},
        {"ScreenRecorder", "quick_settings_screen_record_label", "quick_panel_icon_camera_on", "", "0"},
        {"UiModeNight", "quick_settings_ui_mode_night_label", "quick_panel_icon_extradim_on", "", "1"},
        {"SoundMode", "quick_settings_sound_mode_vibrate_label", "quick_panel_icon_sound_vibrate", "", "0"},
        {"DeviceControl", "quick_settings_work_mode_label", "quick_panel_icon_device_control", "", "0"},
    };

    static Object get(Object o, String field) throws Exception {
        Field f = o.getClass().getDeclaredField(field);
        f.setAccessible(true);
        return f.get(o);
    }

    @Override public List<Case> cases() {
        return Matrix.cases();
    }

    private static Drawable drawable(Context c, String name) {
        int id = c.getResources().getIdentifier(name, "drawable", c.getPackageName());
        return id == 0 ? null : c.getDrawable(id);
    }

    /** Case option "from": the sizes of a panel built with the case's text size, to hold the changed one against. */
    private String fresh;

    @Override public View build(Activity a, FrameLayout window, Case c) throws Exception {
        String from = c.get("from", "");
        fresh = null;
        if (from.isEmpty()) return panel(a, window, c);
        Case plain = turned(turned(c));
        ShoalPanelView first = panel(a, window, plain.set("turn", 0));
        for (int i = 0; i < 3; i++) Shot.settle();
        fresh = PanelCheck.sizes(first);
        first.release();
        window.removeAllViews();
        textSize(a, window, Float.parseFloat(from));
        ShoalPanelView changed = panel(a, window, c);
        textSize(a, window, c.fontScale);
        return changed;
    }

    /** Another text size in the settings while the panel stands. */
    private static void textSize(Activity a, FrameLayout window, float scale) throws Exception {
        org.robolectric.RuntimeEnvironment.setFontScale(scale);
        android.content.res.Configuration now = new android.content.res.Configuration(a.getResources().getConfiguration());
        now.fontScale = scale;
        a.getResources().updateConfiguration(now, null);
        if (a.getResources().getDisplayMetrics().scaledDensity <= 0 || a.getResources().getConfiguration().fontScale != scale)
            throw new AssertionError("text size did not change");
        window.dispatchConfigurationChanged(now);
        forceLayout(window);
        for (int i = 0; i < 3; i++) Shot.settle();
    }

    /** What ViewRootImpl does with its whole tree when the configuration changed: nothing keeps its measured size. */
    private static void forceLayout(View v) {
        v.forceLayout();
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) forceLayout(((ViewGroup) v).getChildAt(i));
        if (v.getParent() instanceof View && !(((View) v.getParent()).isLayoutRequested())) v.requestLayout();
    }

    private ShoalPanelView panel(Activity a, FrameLayout window, Case c) throws Exception {
        android.content.ContentResolver cr = a.getContentResolver();
        int big = c.num("big", 9), small = c.num("small", 17);
        List<Tile> tiles = new ArrayList<>();
        StringBuilder bigKey = new StringBuilder();
        for (int i = 0; i < big + small; i++) {
            String[] t = TILES[i % TILES.length];
            String spec = i < TILES.length ? t[0] : t[0] + i;
            tiles.add(new Tile(a, spec, t));
            if (i < big) bigKey.append(i == 0 ? "" : ",").append(spec);
        }
        Settings.Secure.putString(cr, ShoalGridKeys.BIG, bigKey.toString());
        String junction = null;
        if (c.num("junction", 0) == 1) {
            tiles.add(new Tile(a, "Junction", TILES[11]));
            junction = "Junction";
        }
        Settings.Secure.putString(cr, ShoalGridKeys.JUNCTIONS, junction);
        String slider = c.get("slider", "top");
        Settings.Secure.putInt(cr, ShoalPanelView.SLIDER_SHOW, slider.equals("off") ? 0 : 1);
        Settings.Secure.putInt(cr, ShoalPanelView.SLIDER_POSITION, slider.equals("below") ? 1 : 0);
        Settings.Secure.putInt(cr, ShoalMediaDock.SETTING_RESERVE, c.num("reserve", 0));
        Settings.Secure.putInt(cr, ShoalMediaDock.SETTING_CUSTOM, c.num("custom", 0));
        Settings.System.putString(cr, Settings.System.TIME_12_24, "24");
        Settings.System.putInt(cr, "screen_brightness", 158);
        Settings.System.putFloat(cr, "screen_brightness_float", 0.3f);
        Settings.System.putInt(cr, "screen_brightness_mode", 1);
        Settings.Secure.putString(cr, "theme_customization_overlay_packages",
                "{\"android.theme.customization.system_palette\":\"8490B8\"}");
        MediaSessions.ACTIVE.clear();
        if (c.num("music", 0) == 1) MediaSessions.ACTIVE.add(music(a, c));

        Dependency.sDependency = new Dependency();
        Dependency.sDependency.provided.put(UserTracker.class, new UserTrackerImpl(a));
        ShoalPanelView panel = new ShoalPanelView(a, new Host(a, tiles), new SecQSPanelComposeAdapter(), null);
        ShoalQs.livePanel = panel;
        panel.start();
        FrameLayout root = new FrameLayout(a);              // SecQSPanelComposeRoot
        window.addView(root, rootParams(c));
        root.addView(panel, new FrameLayout.LayoutParams(-1, -1));
        int turn = c.num("turn", 0);
        if (turn == 1) turnTo(a, window, root, turned(c));
        Shot.settle();                      // the panel's own start() binds (and clears) the weather
        if (c.num("weather", 1) == 1) weather(panel, a, c);
        Shot.settle();
        int page = c.num("page", 0);
        if (page > 0) ((ShoalPager) get(panel, "pager")).setPage(page, false);
        open(panel, c.get("open", ""));
        if (turn == 1) turnTo(a, window, root, c);
        if (turn == 2) {
            turnTo(a, window, root, turned(c));
            turnTo(a, window, root, c);
        }
        if (c.num("stop", 0) == 1) {        // the music has ended and the player has faded out
            java.lang.reflect.Method m = ShoalMediaDock.class.getDeclaredMethod("show", boolean.class);
            m.setAccessible(true);
            m.invoke(get(panel, "mediaDock"), false);
            Shot.settle();
            ((View) get(panel, "mediaDock")).setVisibility(View.GONE);
            panel.syncFit();
            Shot.settle();
        }
        PanelCheck.plant(panel, System.getProperty("shot.plant", ""));
        return panel;
    }

    /** What is typed on the notes page, to see that it is still there after a turn. */
    static final String TYPED = "Milk, bread, two lemons and the ticket for Friday";

    private static FrameLayout.LayoutParams rootParams(Case c) {
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(-1, -1);
        lp.topMargin = Math.round((c.width > c.height ? c.statusBar : ROOT_TOP) * c.density());
        return lp;
    }

    private static Case turned(Case c) {
        Case t = c.copy(c.name);
        t.locale = c.locale; t.fontScale = c.fontScale; t.night = c.night; t.dpi = c.dpi;
        t.statusBar = c.statusBar; t.navigationBar = c.navigationBar;
        t.width = c.height; t.height = c.width;
        return t;
    }

    /** A rotation as the phone does it: new configuration, insets and size, the same views. */
    private static void turnTo(Activity a, FrameLayout window, FrameLayout root, Case o) throws Exception {
        org.robolectric.RuntimeEnvironment.setQualifiers("+w" + (int) (o.width / o.density()) + "dp-h"
                + (int) (o.height / o.density()) + "dp-" + (o.width > o.height ? "land" : "port"));
        k4.shot.Bars.set(o);
        ViewGroup.LayoutParams wlp = window.getLayoutParams();
        wlp.width = o.width;
        wlp.height = o.height;
        window.setLayoutParams(wlp);
        root.setLayoutParams(rootParams(o));
        window.dispatchConfigurationChanged(new android.content.res.Configuration(a.getResources().getConfiguration()));
        window.requestApplyInsets();
        for (int i = 0; i < 3; i++) Shot.settle();
    }

    private static void open(ShoalPanelView panel, String what) throws Exception {
        if (what.isEmpty()) return;
        switch (what) {
            case "edit":
                java.lang.reflect.Method m = ShoalEditor.class.getDeclaredMethod("openNow", ShoalPanelView.class, int.class);
                m.setAccessible(true);
                m.invoke(null, panel, 0);
                break;
            case "notes":
                ((ShoalNotesHost) get(panel, "notesHost")).showNotes(true, false);
                Shot.settle();
                android.widget.EditText input = find(panel, android.widget.EditText.class);
                input.requestFocus();
                input.setText(TYPED);
                break;
            case "player":
                if (!ShoalMediaPlayer.open(panel, (ShoalMediaDock) get(panel, "mediaDock"))) throw new AssertionError("no player");
                break;
            default: throw new IllegalArgumentException("unknown open " + what);
        }
        Shot.settle();
    }

    static <T> T find(View v, Class<T> k) {
        if (k.isInstance(v)) return k.cast(v);
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) {
            T t = find(((ViewGroup) v).getChildAt(i), k);
            if (t != null) return t;
        }
        return null;
    }

    private static void weather(ShoalPanelView panel, Context a, Case c) throws Exception {
        ShoalHeaderWeather w = (ShoalHeaderWeather) get(get(panel, "header"), "weather");
        Class<?> sc = Class.forName(ShoalHeaderWeather.class.getName() + "$State");
        java.lang.reflect.Constructor<?> k = sc.getDeclaredConstructor(
                String.class, Drawable.class, String.class, String.class);    // [0] is Robolectric's own, which sets nothing
        k.setAccessible(true);
        Class<?>[] types = k.getParameterTypes();
        Object[] args = new Object[types.length];
        String[] texts = {c.locale.startsWith("ar") ? "\u0661\u0664\u00b0" : "14\u00b0", c.get("sky", "Partly cloudy")};
        int n = 0;
        for (int i = 0; i < types.length; i++) {
            if (CharSequence.class.isAssignableFrom(types[i])) args[i] = texts[Math.min(n++, 1)];
            else if (Drawable.class.isAssignableFrom(types[i])) args[i] = drawable(a, "quick_panel_icon_extradim_on");
            else if (types[i] == boolean.class) args[i] = false;
            else if (types[i].isPrimitive()) args[i] = 0;
        }
        Field f = ShoalHeaderWeather.class.getDeclaredField("state");
        f.setAccessible(true);
        f.set(w, k.newInstance(args));
        w.setVisibility(View.VISIBLE);
        w.requestLayout();
    }

    private static MediaController music(Activity a, Case c) {
        Bitmap art = Bitmap.createBitmap(300, 300, Bitmap.Config.ARGB_8888);
        new Canvas(art).drawColor(0xFFAF4B2D);
        MediaSession s = new MediaSession(a, "shot");
        MediaController m = new MediaController(a, s.getSessionToken());
        org.robolectric.shadows.ShadowMediaController sh = org.robolectric.Shadows.shadowOf(m);
        sh.setPackageName("com.example.player");
        sh.setMetadata(new MediaMetadata.Builder()
                .putString(MediaMetadata.METADATA_KEY_TITLE, c.get("title", "Midnight City"))
                .putString(MediaMetadata.METADATA_KEY_ARTIST, c.get("artist", "M83"))
                .putLong(MediaMetadata.METADATA_KEY_DURATION, 244000)
                .putBitmap(MediaMetadata.METADATA_KEY_ART, art).build());
        sh.setPlaybackState(new PlaybackState.Builder()
                .setState(PlaybackState.STATE_PLAYING, 81000, 1f, SystemClock.elapsedRealtime())
                .setActions(PlaybackState.ACTION_PLAY_PAUSE | PlaybackState.ACTION_PAUSE | PlaybackState.ACTION_PLAY
                        | PlaybackState.ACTION_SKIP_TO_NEXT | PlaybackState.ACTION_SKIP_TO_PREVIOUS)
                .addCustomAction("star", "Star", android.R.drawable.btn_star).build());
        return m;
    }

    @Override public List<String> check(View v, Case c, ShotCanvas drawn) throws Exception {
        if (!c.get("open", "").isEmpty()) {
            List<String> open = PanelCheck.overlay((ShoalPanelView) v, c);
            PanelCheck.editorTray((ShoalPanelView) v, c, open);
            return open;
        }
        String now = fresh == null ? null : PanelCheck.sizes((ShoalPanelView) v);      // before check() tries other sizes
        List<String> bad = PanelCheck.check((ShoalPanelView) v, c, drawn);
        PanelCheck.sidePages((ShoalPanelView) v, c, bad);
        PanelCheck.footerDots((ShoalPanelView) v, c, bad);
        if (now != null && !now.equals(fresh)) bad.add("RESIZE after the text size changed: " + now + ", built with it: " + fresh);
        return bad;
    }

    @Override public String note(View v, Case c) throws Exception {
        return PanelCheck.note((ShoalPanelView) v, c);
    }

    /** After the teardown (k4.shot.Teardown): the panel's own detach has released it, and nothing else ends the dock's listening. */
    @Override public void close(View v, Case c) throws Exception {
        Object dock = get(v, "mediaDock");
        boolean left = (Boolean) get(v, "started") || (Boolean) get(dock, "listening") || get(dock, "sessionsListener") != null
                || get(dock, "userSwitch") != null;
        ((ShoalPanelView) v).release();
        if (left) throw new AssertionError("LISTENING the media dock still listens after the teardown");
    }

    /** The tile host: fixed tiles, one user. */
    private static final class Host implements QSHost {
        private final Context c;
        private final List<Tile> tiles;
        Host(Context c, List<Tile> tiles) { this.c = c; this.tiles = tiles; }
        public void addCallback(Callback cb) { }
        public void removeCallback(Callback cb) { }
        public Collection getTiles() { return tiles; }
        public List getSpecs() { List<String> s = new ArrayList<>(); for (Tile t : tiles) s.add(t.spec); return s; }
        public void changeTilesByUser(List a, List b, boolean reset) { }
        public QSTile createTile(String spec) { return null; }
        public List getDefaultTileList() { return getSpecs(); }
        public boolean isUnsupportedTile(String spec) { return false; }
        public boolean isAvailableCustomTile(String spec) { return true; }
        public Context getUserContext() { return c; }
        public int getUserId() { return 0; }
    }

    static final class Tile implements QSTile {
        final String spec;
        private final State state = new State();
        Tile(Context c, String spec, String[] t) {
            this.spec = spec;
            int id = c.getResources().getIdentifier(t[1], "string", c.getPackageName());
            state.label = id == 0 ? t[0] : c.getString(id);
            state.secondaryLabel = t[3];
            state.state = t[4].equals("1") ? 2 : 1;
            state.handlesLongClick = true;
            state.icon = new Icon() {
                @Override public Drawable getDrawable(Context x) { return drawable(x, t[2]); }
            };
        }
        public void addCallback(Callback cb) { }
        public void removeCallback(Callback cb) { }
        public void click(Expandable e) { }
        public void secondaryClick(Expandable e) { }
        public void longClick(Expandable e) { }
        public State getState() { return state; }
        public int getCurrentTileUser() { return 0; }
        public CharSequence getTileLabel() { return state.label; }
        public String getTileSpec() { return spec; }
        public void setListening(Object owner, boolean on) { }
        public void setDetailListening(boolean on) { }
        public void destroy() { }
        public boolean isAvailable() { return true; }
        public void refreshState() { }
    }
}
