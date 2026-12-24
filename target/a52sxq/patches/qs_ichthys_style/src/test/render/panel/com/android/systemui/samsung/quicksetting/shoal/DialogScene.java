package com.android.systemui.samsung.quicksetting.shoal;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Rect;
import android.text.Layout;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.systemui.plugins.qs.DetailAdapter;
import com.android.systemui.plugins.qs.QSTile;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

import k4.shot.Case;
import k4.shot.Scene;
import k4.shot.Shot;
import k4.shot.ShotCanvas;

/** The dialogs, popup, notes page, tile editor, full player and tooltip over the panel. Name: what-lang-font-mode-orient. */
public final class DialogScene implements Scene {
    static final String[] WHAT = {"night", "dim", "detail", "torch", "notes", "edit", "player", "tip"};
    static final String[] LANGS = {"en-US", "de-DE", "fr-FR", "es-ES", "ru-RU", "ar-EG", "ja-JP", "tr-TR"};
    private final PanelScene panelScene = new PanelScene();
    private Activity activity;
    private Dialog dialog;
    private View root;
    private FrameLayout screen;

    @Override public List<Case> cases() {
        List<Case> out = new ArrayList<>();
        for (String what : WHAT) for (String lang : LANGS) for (int font : new int[] {10, 13, 17})
            for (int night = 0; night < 2; night++) for (int land = 0; land < 2; land++) {
                Case c = new Case(what + "-" + lang.substring(0, 2) + "-" + font + "-" + (night == 1 ? "d" : "l") + (land == 1 ? "-land" : "-port"));
                c.locale = lang; c.fontScale = font / 10f; c.night = night == 1;
                if (land == 1) { c.width = 2400; c.height = 1080; }
                c.set("big", 4).set("small", 8).set("music", 1).set("what", what)
                        .set("title", "A rather long song title that goes on and on").set("artist", "An artist with a long name");
                out.add(c);
            }
        for (String what : new String[] {"night", "dim", "detail"}) {
            Case c = new Case("reconf_" + what + "-en-10-l-port");
            c.set("big", 4).set("small", 8).set("what", what).set("reconf", 1);
            out.add(c);
        }
        // the editor's tile names, with names as long as the phone's and a tray full of them: only tileNames judges these
        for (String lang : LANGS) if (names(lang) != null) for (int font : new int[] {10, 17}) for (int land = 0; land < 2; land++) {
            Case c = new Case("editnames-" + lang.substring(0, 2) + "-" + font + "-l" + (land == 1 ? "-land" : "-port"));
            c.locale = lang; c.fontScale = font / 10f; c.night = false;
            if (land == 1) { c.width = 2400; c.height = 1080; }
            c.set("big", 4).set("small", 8).set("music", 1).set("what", "edit").set("names", 1);
            out.add(c);
        }
        for (int land = 0; land < 2; land++) {
            Case c = new Case("editnames-long-17-l" + (land == 1 ? "-land" : "-port"));
            c.locale = "de-DE"; c.fontScale = 1.7f; c.night = false;
            if (land == 1) { c.width = 2400; c.height = 1080; }
            c.set("big", 4).set("small", 8).set("music", 1).set("what", "edit").set("names", 1).set("long", 1);
            out.add(c);
        }
        themeCases(out);
        return out;
    }

    /**
     * The theme changes while SystemUI runs, both ways: before the Bluetooth window opens (theme=1, the reported
     * phone) and under the open window (theme=2).
     */
    private static void themeCases(List<Case> out) {
        for (int font : new int[] {10, 17}) for (int theme = 1; theme <= 2; theme++) for (int night = 0; night < 2; night++) {
            Case c = new Case("reconf_theme" + theme + "-en-" + font + "-" + (night == 1 ? "d2l" : "l2d") + "-port");
            c.locale = "en-US"; c.fontScale = font / 10f; c.night = night == 1;
            c.set("big", 4).set("small", 8).set("what", "detail").set("theme", theme);
            out.add(c);
        }
    }

    private void switchTheme(View v, Case c) {
        org.robolectric.RuntimeEnvironment.setQualifiers(c.night ? "+notnight" : "+night");
        v.dispatchConfigurationChanged(new Configuration(activity.getResources().getConfiguration()));
        Shot.settle();
    }

    /** Samsung's own styles, as its Bluetooth detail draws them: QSDetailItems' empty text and a device's name. */
    private static void samsungTexts(Context x, LinearLayout l) {
        int empty = x.getResources().getIdentifier("TextAppearance.QS.DetailEmpty", "style", x.getPackageName());
        int name = x.getResources().getIdentifier("qs_detail_item_name", "color", x.getPackageName());
        if (empty == 0 || name == 0) throw new AssertionError("Samsung's detail text styles are not in this SystemUI");
        TextView scanning = new TextView(x);
        scanning.setId(android.R.id.title);
        scanning.setTextAppearance(empty);
        scanning.setText("Scanning for Bluetooth devices\u2026");
        l.addView(scanning);
        TextView device = new TextView(x);
        device.setTextColor(x.getColor(name));
        device.setText("Paired headphones");
        l.addView(device);
    }

    /** Title, On/Off, switch, buttons and Samsung's view all take the dark theme, whatever the system's is. */
    private static void darkWindow(View v, List<String> out) {
        if ((v.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK) != Configuration.UI_MODE_NIGHT_YES) {
            out.add("LIGHTWINDOW " + v.getClass().getSimpleName() + (v instanceof TextView ? " '" + ((TextView) v).getText() + "'" : ""));
            return;
        }
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) darkWindow(((ViewGroup) v).getChildAt(i), out);
    }

    private static boolean besideSwitch(TextView t) {
        return !(t instanceof android.widget.Switch) && t.getParent() instanceof ViewGroup
                && find((View) t.getParent(), android.widget.Switch.class) != null;
    }

    static <T extends View> T find(View v, Class<T> k) {
        if (k.isInstance(v)) return k.cast(v);
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) {
            T r = find(((ViewGroup) v).getChildAt(i), k);
            if (r != null) return r;
        }
        return null;
    }

    private static Object call(Class<?> k, String name, Object... args) throws Exception {
        for (Method m : k.getDeclaredMethods()) if (m.getName().equals(name) && m.getParameterCount() == args.length) {
            m.setAccessible(true);
            return m.invoke(null, args);
        }
        throw new NoSuchMethodException(name);
    }

    private static Object field(Class<?> k, String name) throws Exception {
        Field f = k.getDeclaredField(name);
        f.setAccessible(true);
        return f.get(null);
    }

    private static QSTile tile(Context c, String spec, DetailAdapter adapter) {
        return (QSTile) java.lang.reflect.Proxy.newProxyInstance(QSTile.class.getClassLoader(), new Class<?>[] {QSTile.class}, (p, m, a) -> {
            switch (m.getName()) {
                case "getDetailAdapter": return adapter;
                case "getTileSpec": return spec;
                case "getTileLabel": return "Bluetooth";
                case "getState": { QSTile.State s = new QSTile.State(); s.state = 2; return s; }
                case "isAvailable": case "isDetailAvailable": return true;
                case "hashCode": return 1;
                case "equals": return p == a[0];
                default:
                    Class<?> r = m.getReturnType();
                    return r == boolean.class ? (Object) false : r == int.class ? (Object) 0 : null;
            }
        });
    }

    private static Object allocate(Class<?> k) throws Exception {
        Field f = Class.forName("sun.misc.Unsafe").getDeclaredField("theUnsafe");
        f.setAccessible(true);
        return ((sun.misc.Unsafe) f.get(null)).allocateInstance(k);
    }

    @Override public View build(Activity a, FrameLayout window, Case c) throws Exception {
        a.setTheme(android.R.style.Theme_DeviceDefault_DayNight);
        activity = a;
        screen = window;
        dialog = null;
        String what = c.get("what", "");
        FrameLayout host = new FrameLayout(a);
        window.addView(host, new FrameLayout.LayoutParams(-1, -1));
        // the dialog's own planted faults (dialog-*) are unknown to the panel's plants, so it must not see them
        String plant = System.getProperty("shot.plant", "");
        if (plant.startsWith("dialog-")) System.clearProperty("shot.plant");
        ShoalPanelView panel;
        try {
            panel = (ShoalPanelView) panelScene.build(a, host, c);
        } finally {
            if (!plant.isEmpty()) System.setProperty("shot.plant", plant);
        }
        root = panel;
        Shot.settle();
        Context pc = panel.getContext();
        // the Bluetooth window in the theme its context asks for, so that a light one is drawn light
        System.setProperty("shot.daynightdialog", String.valueOf(what.equals("detail")));
        if (what.equals("night") || what.equals("dim")) {
            ShoalDialogs.DialogUser user = ShoalDialogs.DialogUser.capture(pc);
            if (user == null) throw new AssertionError("no user");
            if (what.equals("night")) call(ShoalColorDialogs.class, "showNightLight", panel, tile(pc, ShoalDialogs.EYE_COMFORT, null), user);
            else call(ShoalColorDialogs.class, "extraDim", panel, tile(pc, ShoalDialogs.EXTRA_DIM, null));
            return shownDialog(window, what, c);
        }
        if (what.equals("detail")) {
            DetailAdapter ad = new DetailAdapter() {
                public android.content.Intent getSettingsIntent() { return new android.content.Intent("x"); }
                public CharSequence getTitle() { return "Bluetooth"; }
                public Boolean getToggleState() { return true; }
                public void setToggleState(boolean s) { }
                public View createDetailView(Context x, View v, ViewGroup g) {
                    LinearLayout l = new LinearLayout(x);
                    l.setOrientation(LinearLayout.VERTICAL);
                    samsungTexts(x, l);
                    for (int i = 0; i < 9; i++) {
                        TextView t = new TextView(x);
                        t.setText("Galaxy Buds " + i);
                        t.setTextColor(x.getColor(x.getResources().getIdentifier("qs_detail_item_name", "color", x.getPackageName())));
                        t.setMinHeight(Math.round(56 * x.getResources().getDisplayMetrics().density));
                        l.addView(t);
                    }
                    return l;
                }
            };
            if (c.num("theme", 0) == 1) switchTheme(panel, c);
            if (!ShoalDetailDialog.show(panel, tile(pc, "Bluetooth", ad))) throw new AssertionError("detail not shown");
            View decor = shownDialog(window, what, c);
            plant(decor, plant);
            return decor;
        }
        if (what.equals("torch")) {
            ShoalTileView anchor = find(panel, ShoalTileView.class);
            Class<?> torch = null;
            for (Class<?> k : ShoalFlashlightPopup.class.getDeclaredClasses()) if (k.getSimpleName().equals("Torch")) torch = k;
            java.lang.reflect.Constructor<?> tk = ours(torch);
            tk.setAccessible(true);
            Object[] args = new Object[tk.getParameterCount()];
            for (int i = 0; i < args.length; i++) {
                Class<?> t = tk.getParameterTypes()[i];
                args[i] = t == android.hardware.camera2.CameraManager.class ? pc.getSystemService(t) : allocate(t);
            }
            java.lang.reflect.Constructor<?> pk = ours(ShoalFlashlightPopup.class);
            pk.setAccessible(true);
            Object popup = pk.newInstance(pc, panel, anchor, tile(pc, "Flashlight", null), tk.newInstance(args));
            for (Method m : ShoalPanelView.class.getDeclaredMethods()) if (m.getName().equals("showPopup")) { m.setAccessible(true); m.invoke(panel, popup); }
        } else if (what.equals("notes")) {
            find(panel, ShoalNotesHost.class).showNotes(true, false);
        } else if (what.equals("edit")) {
            Object user = 0;
            call(ShoalEditor.class, "openNow", panel, user);
            Shot.settle();
            if (c.num("names", 0) == 1) realNames(panel.editor, c.locale, c.num("long", 0) == 1);
        } else if (what.equals("player")) {
            if (!ShoalMediaPlayer.open(panel, find(panel, ShoalMediaDock.class))) throw new AssertionError("player not opened");
        } else if (what.equals("tip")) {
            call(ShoalEditTooltip.class, "show", pc, find(panel, ShoalEditButton.class));
            Shot.settle();
            PopupWindow w = (PopupWindow) field(ShoalEditTooltip.class, "shown");
            View content = w.getContentView();
            int[] at = new int[2];
            content.getLocationOnScreen(at);
            ((ViewGroup) content.getParent()).removeView(content);
            w.dismiss();
            FrameLayout.LayoutParams flp = new FrameLayout.LayoutParams(-2, -2, Gravity.TOP | Gravity.LEFT);
            flp.leftMargin = at[0]; flp.topMargin = at[1];
            window.addView(content, flp);
            root = content;
        }
        Shot.settle();
        if (what.equals("edit")) plantText(panel, plant);
        return what.equals("tip") ? root : panel;
    }

    private static Dialog current(String what) throws Exception {
        if (!what.equals("detail")) return (Dialog) field(ShoalColorDialogs.class, "current");
        Object cur = field(ShoalDetailDialog.class, "current");
        Field f = ShoalDetailDialog.class.getDeclaredField("dialog");
        f.setAccessible(true);
        return (Dialog) f.get(cur);
    }

    /** With reconf=1 the text size and density change under the open dialog; what is on screen afterwards is checked. */
    private View shownDialog(FrameLayout window, String what, Case c) throws Exception {
        View v = take(window, current(what), c);
        stale = false;
        if (c.num("theme", 0) == 2) switchTheme(v, c);
        if (c.num("reconf", 0) == 0) return v;
        Dialog before = dialog;
        org.robolectric.RuntimeEnvironment.setFontScale(1.7f);
        org.robolectric.RuntimeEnvironment.setQualifiers("+560dpi");
        v.dispatchConfigurationChanged(new Configuration(activity.getResources().getConfiguration()));
        Shot.settle();
        Dialog after = current(what);
        stale = after == null || after == before || !after.isShowing();
        if (stale) return v;
        window.removeView(v);
        return take(window, after, c);
    }

    private boolean stale;

    private View take(FrameLayout window, Dialog d, Case c) {
        dialog = d;
        Shot.settle();
        View decor = d.getWindow().getDecorView();
        d.getWindow().getWindowManager().removeViewImmediate(decor);
        float density = window.getResources().getDisplayMetrics().density;
        int w = Math.min(c.width, Math.round(400 * density));
        window.addView(decor, new FrameLayout.LayoutParams(w, -2, Gravity.CENTER));
        root = decor;
        return decor;
    }

    private static void texts(View v, List<TextView> to) {
        if (v.getVisibility() != View.VISIBLE || v.getAlpha() < 0.05f) return;
        if (v instanceof TextView && ((TextView) v).getText().length() > 0 && v.getWidth() > 0) to.add((TextView) v);
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) texts(((ViewGroup) v).getChildAt(i), to);
    }

    /** Names as the phone has them, {big tiles}, {tray}; the stand-in tiles only have their specs. */
    private static String[][] names(String locale) {
        switch (locale.substring(0, 2)) {
            case "en": return new String[][] {{"Wi-Fi", "Bluetooth", "Mobile data", "Flashlight"},
                    {"NFC", "Secure Wi-Fi", "Create note", "Emergency sharing", "Finder", "One-handed mode",
                            "Always On Display", "Camera access", "Microphone access", "Sync"}};
            case "de": return new String[][] {{"WLAN", "Bluetooth", "Mobile Daten", "Taschenlampe"},
                    {"NFC", "Sicheres WLAN", "Notiz erstellen", "Notfallfreigabe", "Flugmodus", "Einhandmodus",
                            "Kamerazugriff", "Mikrofonzugriff", "Nicht st\u00f6ren", "Bildschirmaufnahme"}};
            case "ar": return new String[][] {{"Wi-Fi", "\u0627\u0644\u0628\u0644\u0648\u062a\u0648\u062b",
                    "\u0628\u064a\u0627\u0646\u0627\u062a \u0627\u0644\u062c\u0648\u0627\u0644",
                    "\u0627\u0644\u0645\u0635\u0628\u0627\u062d \u0627\u0644\u064a\u062f\u0648\u064a"},
                    {"NFC", "\u0648\u0636\u0639 \u0627\u0644\u0637\u064a\u0631\u0627\u0646",
                            "\u0627\u0644\u0648\u0635\u0648\u0644 \u0625\u0644\u0649 \u0627\u0644\u0643\u0627\u0645\u064a\u0631\u0627",
                            "\u0627\u0644\u0645\u0632\u0627\u0645\u0646\u0629",
                            "\u062a\u0648\u0641\u064a\u0631 \u0627\u0644\u0637\u0627\u0642\u0629",
                            "\u0627\u0644\u0645\u0634\u0627\u0631\u0643\u0629 \u0627\u0644\u0633\u0631\u064a\u0639\u0629"}};
            case "ja": return new String[][] {{"Wi-Fi", "Bluetooth",
                    "\u30e2\u30d0\u30a4\u30eb\u30c7\u30fc\u30bf", "\u30e9\u30a4\u30c8"},
                    {"NFC", "\u6a5f\u5185\u30e2\u30fc\u30c9", "\u30ab\u30e1\u30e9\u3078\u306e\u30a2\u30af\u30bb\u30b9",
                            "\u4f4d\u7f6e\u60c5\u5831", "\u30af\u30a4\u30c3\u30af\u5171\u6709",
                            "\u30b9\u30de\u30fc\u30c8\u30d3\u30e5\u30fc"}};
            case "fr": return new String[][] {{"Wi-Fi", "Bluetooth", "Donn\u00e9es mobiles", "Lampe torche"},
                    {"NFC", "Wi-Fi s\u00e9curis\u00e9", "Cr\u00e9er une note", "Partage d'urgence", "Mode Avion",
                            "Mode \u00e0 une main", "Acc\u00e8s \u00e0 l'appareil photo", "Synchronisation",
                            "Ne pas d\u00e9ranger", "Enregistreur d'\u00e9cran"}};
            case "ru": return new String[][] {{"Wi-Fi", "Bluetooth",
                    "\u041c\u043e\u0431\u0438\u043b\u044c\u043d\u044b\u0435 \u0434\u0430\u043d\u043d\u044b\u0435",
                    "\u0424\u043e\u043d\u0430\u0440\u0438\u043a"},
                    {"NFC", "\u0420\u0435\u0436\u0438\u043c \u043f\u043e\u043b\u0435\u0442\u0430",
                            "\u0421\u043e\u0437\u0434\u0430\u0442\u044c \u0437\u0430\u043c\u0435\u0442\u043a\u0443",
                            "\u042d\u043a\u0441\u0442\u0440\u0435\u043d\u043d\u0430\u044f \u043f\u0435\u0440\u0435\u0434\u0430\u0447\u0430",
                            "\u0421\u0438\u043d\u0445\u0440\u043e\u043d\u0438\u0437\u0430\u0446\u0438\u044f",
                            "\u0414\u043e\u0441\u0442\u0443\u043f \u043a \u043a\u0430\u043c\u0435\u0440\u0435",
                            "\u042d\u043d\u0435\u0440\u0433\u043e\u0441\u0431\u0435\u0440\u0435\u0436\u0435\u043d\u0438\u0435",
                            "\u041d\u0435 \u0431\u0435\u0441\u043f\u043e\u043a\u043e\u0438\u0442\u044c",
                            "\u0417\u0430\u043f\u0438\u0441\u044c \u044d\u043a\u0440\u0430\u043d\u0430",
                            "\u0413\u0435\u043e\u043b\u043e\u043a\u0430\u0446\u0438\u044f"}};
            default: return null;
        }
    }

    private static void editTiles(View v, List<ShoalEditTileView> to) {
        if (v instanceof ShoalEditTileView) to.add((ShoalEditTileView) v);
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) editTiles(((ViewGroup) v).getChildAt(i), to);
    }

    private static void realNames(ShoalEditView editor, String locale, boolean longWord) throws Exception {
        String[][] names = names(locale);
        if (names == null) return;
        if (editor == null) throw new AssertionError("editor not open");
        Field f = ShoalEditView.class.getDeclaredField("bySpec");
        f.setAccessible(true);
        List<ShoalEditTileView> all = new ArrayList<>();
        editTiles(editor, all);
        int w = 0, t = 0;
        for (ShoalEditTileView v : all) {
            if (v.kind == ShoalEditTileView.WIDE) { v.tile.label = names[0][w++ % names[0].length]; }
        }
        // a word that does not fit a big tile at any size
        if (longWord) for (ShoalEditTileView v : all) if (v.kind == ShoalEditTileView.WIDE) { v.tile.label = "Energiesparmodusautomatik"; break; }
        for (ShoalEditTileView v : all) if (v.kind == ShoalEditTileView.TRAY) v.tile.label = names[1][t++ % names[1].length];
        // the stand-in host has no tile outside the panel: the tray gets one for every name
        Field all2 = ShoalEditView.class.getDeclaredField("tiles");
        all2.setAccessible(true);
        @SuppressWarnings("unchecked") List<ShoalEditTiles.Tile> catalog = new ArrayList<>((List<ShoalEditTiles.Tile>) all2.get(editor));
        @SuppressWarnings("unchecked") java.util.Map<String, ShoalEditTiles.Tile> bySpec = (java.util.Map<String, ShoalEditTiles.Tile>) f.get(editor);
        for (String n : names[1]) {
            ShoalEditTiles.Tile extra = new ShoalEditTiles.Tile("custom(test/" + catalog.size() + ")");
            extra.label = n;
            bySpec.put(extra.spec, extra);
            catalog.add(extra);
        }
        all2.set(editor, catalog);
        Method render = ShoalEditView.class.getDeclaredMethod("render");
        render.setAccessible(true);
        render.invoke(editor);
        Shot.settle();
    }

    /** What a tile draws as text, piece by piece: {baseline, start in its line, text, bottom of the line}. */
    private static final class Ink extends Canvas {
        final List<Object[]> pieces = new ArrayList<>();
        float size;
        Ink(Bitmap b) { super(b); }
        private void add(CharSequence s, int from, int to, float y, android.graphics.Paint p) {
            float[] at = {0, y};
            android.graphics.Matrix m = new android.graphics.Matrix();
            getMatrix(m);
            m.mapPoints(at);
            size = p.getTextSize();
            pieces.add(new Object[] {Math.round(at[1]), from, s.subSequence(from, to).toString(), at[1] + p.descent()});
        }
        @Override public void drawText(char[] t, int i, int n, float x, float y, android.graphics.Paint p) { add(new String(t), i, i + n, y, p); }
        @Override public void drawText(String t, float x, float y, android.graphics.Paint p) { add(t, 0, t.length(), y, p); }
        @Override public void drawText(String t, int a, int b, float x, float y, android.graphics.Paint p) { add(t, a, b, y, p); }
        @Override public void drawText(CharSequence t, int a, int b, float x, float y, android.graphics.Paint p) { add(t, a, b, y, p); }
        @Override public void drawTextRun(char[] t, int i, int n, int ci, int cn, float x, float y, boolean rtl, android.graphics.Paint p) {
            add(new String(t), i, i + n, y, p);
        }
        @Override public void drawTextRun(CharSequence t, int a, int b, int ca, int cb, float x, float y, boolean rtl, android.graphics.Paint p) {
            add(t, a, b, y, p);
        }
    }

    /**
     * A tile name broken inside a word that would fit its place at text size 1.0, cut off by the tile's edge or outside
     * the range from the size at 1.0 to the user's. In the tray at large text: a word split without an ellipsis, a name
     * smaller than the common size although it fits it, and (text 1.7) a median size not clearly above the one at 1.0.
     */
    private static void tileNames(View root, Case c, List<String> out) {
        List<ShoalEditTileView> all = new ArrayList<>();
        editTiles(root, all);
        java.util.Map<Object, Float> commons = new java.util.HashMap<>();      // one per tray
        List<Float> sizes = new ArrayList<>();
        List<ShoalEditTileView> drawn = new ArrayList<>();
        for (ShoalEditTileView v : all) {
            if (v.kind == ShoalEditTileView.CIRCLE || v.getWidth() <= 0 || v.moving) continue;
            android.util.DisplayMetrics dm = v.getResources().getDisplayMetrics();
            boolean wide = v.kind == ShoalEditTileView.WIDE;
            float base = wide ? 14f : 10.5f;
            float user = android.util.TypedValue.applyDimension(android.util.TypedValue.COMPLEX_UNIT_SP, base, dm);
            Ink ink = new Ink(Bitmap.createBitmap(v.getWidth(), v.getHeight(), Bitmap.Config.ARGB_8888));
            v.draw(ink);
            String name = v.tile.label.toString();
            if (ink.pieces.isEmpty()) { out.add("NAMELOST '" + name + "'"); continue; }
            if (ink.size > user + .5f || (user >= base * dm.density && ink.size < base * dm.density - .5f && !wide))
                out.add("NAMESIZE " + ink.size + " '" + name + "'");
            boolean large = user > base * dm.density + .01f;
            if (!wide) {
                commons.merge(v.getParent(), ink.size, Math::max);
                sizes.add(ink.size);
                drawn.add(v);
            }
            java.util.TreeMap<Integer, java.util.TreeMap<Integer, String>> lines = new java.util.TreeMap<>();
            for (Object[] p : ink.pieces) {
                lines.computeIfAbsent((Integer) p[0], k -> new java.util.TreeMap<>()).put((Integer) p[1], (String) p[2]);
                if ((Float) p[3] > v.getHeight() + 2) out.add("NAMECUT '" + name + "'");
            }
            float cell = (wide ? v.getWidth() / dm.density - 2 * 14 - 36 - 6 : 62f) * dm.density;
            android.text.TextPaint at1 = new android.text.TextPaint(android.graphics.Paint.ANTI_ALIAS_FLAG);
            at1.setTypeface(wide ? ShoalEditParts.text(ShoalEditParts.SEMI_BOLD) : ShoalEditParts.mono(ShoalEditParts.NORMAL));
            at1.setTextSize(base * dm.density);
            android.icu.text.BreakIterator words = android.icu.text.BreakIterator.getLineInstance();
            words.setText(name);
            int from = 0;
            for (java.util.TreeMap<Integer, String> line : lines.values()) {
                String s = String.join("", line.values()).replace("\ufeff", "").replace("\u2026", "").trim();
                if (s.isEmpty()) continue;
                int start = name.indexOf(s, from);
                if (start < 0) { out.add("NAMELOST '" + s + "' of '" + name + "'"); break; }
                int end = start + s.length();
                from = end;
                while (end < name.length() && name.charAt(end) == ' ') end++;
                String raw = String.join("", line.values()).replace("\ufeff", "").trim();
                if (large && end < name.length() && !words.isBoundary(end) && !raw.endsWith("\u2026"))
                    out.add("WORDSPLIT '" + name.substring(0, end) + "/" + name.substring(end) + "'");
                // the drawing of text 1.0: a name too long for its place ends in an ellipsis where the place ends
                if (user <= base * dm.density + .01f && raw.endsWith("\u2026")) continue;
                for (int cut : new int[] {start, end}) {
                    if (cut == 0 || cut == name.length() || words.isBoundary(cut)) continue;
                    int a = words.preceding(cut), b = words.following(cut);
                    if (at1.measureText(name.substring(a, b).trim()) <= cell)
                        out.add("WORDBROKEN '" + name.substring(0, cut) + "/" + name.substring(cut) + "'");
                }
            }
        }
        if (sizes.isEmpty()) return;
        for (int i = 0; i < drawn.size(); i++) {
            ShoalEditTileView v = drawn.get(i);
            float common = commons.get(v.getParent());
            if (sizes.get(i) > common - .1f) continue;
            android.text.TextPaint p = new android.text.TextPaint(android.graphics.Paint.ANTI_ALIAS_FLAG);
            p.setTypeface(ShoalEditParts.mono(ShoalEditParts.NORMAL));
            p.setTextSize(common);
            String name = v.tile.label.toString();
            android.icu.text.BreakIterator words = android.icu.text.BreakIterator.getLineInstance();
            words.setText(name);
            android.text.StaticLayout at = android.text.StaticLayout.Builder.obtain(name, 0, name.length(), p, v.getWidth())
                    .setIncludePad(false).build();
            boolean fits = at.getLineCount() <= 2 && words.isBoundary(at.getLineEnd(0));     // "One-hande/d" does not
            for (int from = words.first(), to = words.next(); to != android.icu.text.BreakIterator.DONE;
                    from = to, to = words.next())
                fits &= p.measureText(name.substring(from, to).trim()) <= v.getWidth() - 1f;
            if (fits) out.add("NAMESHRUNK " + sizes.get(i) + " of " + common + " '" + name + "'");
        }
        java.util.Collections.sort(sizes);
        float median = sizes.get(sizes.size() / 2);
        float at1 = 10.5f * drawn.get(0).getResources().getDisplayMetrics().density;
        if (c.fontScale >= 1.7f && c.locale.matches("(en|de|fr|ru).*") && median < 1.25f * at1)
            out.add("NAMESMALL median " + median + ", at text 1.0 " + at1);
    }

    /** Faults put in on purpose, to see the check go red (shot.plant). */
    private static void plant(View decor, String what) {
        if (!what.startsWith("dialog-")) return;
        if (!what.equals("dialog-tall")) throw new IllegalArgumentException("unknown plant " + what);
        // the dialog's own content taller than the screen, in a scroller around the list and its switch row
        View column = (View) listScroller(decor).getParent();
        ViewGroup holder = (ViewGroup) column.getParent();
        ViewGroup.LayoutParams lp = column.getLayoutParams();
        int at = holder.indexOfChild(column);
        holder.removeViewAt(at);
        ((LinearLayout) column).addView(new View(column.getContext()), new LinearLayout.LayoutParams(1,
                column.getResources().getDisplayMetrics().heightPixels));
        ScrollView outer = new ScrollView(column.getContext());
        outer.addView(column);
        holder.addView(outer, at, lp);
        Shot.settle();
    }

    /** The editor's first text made too low for its glyphs (dialog-cut) or too pale to read (dialog-faint). */
    private static void plantText(View v, String what) {
        if (!what.startsWith("dialog-")) return;
        List<TextView> all = new ArrayList<>();
        texts(v, all);
        TextView t = all.get(0);
        if (what.equals("dialog-cut")) {
            t.getLayoutParams().height = Math.round(t.getTextSize() / 2);
            t.setMinHeight(0);
            t.setMinimumHeight(0);
            t.requestLayout();
        } else if (what.equals("dialog-faint")) {
            t.setTextColor((t.getCurrentTextColor() & 0x00ffffff) | 0x30000000);
        } else throw new IllegalArgumentException("unknown plant " + what);
        Shot.settle();
    }

    /**
     * A chip whose line box is taller than itself (Arabic at large text) still has its glyphs in the middle. TextView
     * alone pins such a box to the top. Chips whose box fits are left to TextView.
     */
    private static void chipText(TextView t, List<String> out) {
        if (!(t instanceof ShoalEditParts.Chip) || t.getLayout() == null || t.getLayout().getHeight() <= t.getHeight()) return;
        android.graphics.drawable.Drawable bg = t.getBackground();
        t.setBackground(null);
        Bitmap b = Bitmap.createBitmap(t.getWidth(), t.getHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(b);
        canvas.translate(-t.getScrollX(), 0);
        t.draw(canvas);
        t.setBackground(bg);
        int[] row = new int[b.getWidth()];
        int top = -1, bottom = -1;
        for (int y = 0; y < b.getHeight(); y++) {
            b.getPixels(row, 0, row.length, 0, y, row.length, 1);
            for (int p : row) if (Color.alpha(p) > 40) {
                if (top < 0) top = y;
                bottom = y + 1;
                break;
            }
        }
        float off = (top + bottom - t.getHeight()) / 2f;
        if (top >= 0 && Math.abs(off) > 3) out.add("LOWTEXT " + off + " '" + t.getText() + "'");
    }

    /** Whether a line's glyphs reach outside the view, which clips them: the font's line box may be taller than its ink. */
    private static boolean inkCut(TextView t, Layout l) {
        Rect ink = new Rect();
        String s = l.getText().toString();
        for (int i = 0; i < l.getLineCount(); i++) {
            l.getPaint().getTextBounds(s, l.getLineStart(i), l.getLineVisibleEnd(i), ink);
            int base = t.getBaseline() + l.getLineBaseline(i) - l.getLineBaseline(0);
            if (!ink.isEmpty() && (base + ink.top < -2 || base + ink.bottom > t.getHeight() + 2)) return true;
        }
        return false;
    }

    /** The device list's own scroller: the nearest one around its first entry. */
    private static View listScroller(View v) {
        List<TextView> all = new ArrayList<>();
        texts(v, all);
        for (TextView t : all) if (t.getText().toString().startsWith("Galaxy"))
            for (Object p = t.getParent(); p instanceof View; p = ((View) p).getParent())
                if (p instanceof ScrollView) return (View) p;
        return null;
    }

    /** Only the device list scrolls: a dialog that also scrolls around it has been laid out too tall. */
    private static void dialogScrolls(View v, View list, List<String> out) {
        if (v != list && v instanceof ScrollView && (v.canScrollVertically(1) || v.canScrollVertically(-1)))
            out.add("OUTERSCROLL " + v.getClass().getName() + " " + v.getHeight());
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++)
            dialogScrolls(((ViewGroup) v).getChildAt(i), list, out);
    }

    /** The lower edge of a scroller that can still scroll down cuts this view: scrolling shows the rest. */
    private static boolean belowFold(View v) {
        int[] at = new int[2], top = new int[2];
        v.getLocationOnScreen(at);
        for (Object p = v.getParent(); p instanceof View; p = ((View) p).getParent()) {
            View s = (View) p;
            if (!(s instanceof android.widget.ScrollView)) continue;
            s.getLocationOnScreen(top);
            int cut = at[1] + v.getHeight() - (top[1] + s.getHeight() - s.getPaddingBottom());
            int left = ((android.widget.ScrollView) s).getChildAt(0).getHeight()
                    - (s.getHeight() - s.getPaddingTop() - s.getPaddingBottom()) - s.getScrollY();
            if (cut > 0 && cut <= left) return true;
        }
        return false;
    }

    private static boolean inSideScroll(View v) {
        for (Object p = v.getParent(); p instanceof View; p = ((View) p).getParent())
            if (p instanceof android.widget.HorizontalScrollView) return true;
        return false;
    }

    private static double lum(int c) {
        double[] r = {Color.red(c) / 255.0, Color.green(c) / 255.0, Color.blue(c) / 255.0};
        for (int i = 0; i < 3; i++) r[i] = r[i] <= 0.03928 ? r[i] / 12.92 : Math.pow((r[i] + 0.055) / 1.055, 2.4);
        return 0.2126 * r[0] + 0.7152 * r[1] + 0.0722 * r[2];
    }

    /** The case's picture, not the activity's decor: its system bar backdrops lie over text in landscape. */
    private Bitmap draw(Case c) {
        Bitmap b = Bitmap.createBitmap(c.width, c.height, Bitmap.Config.ARGB_8888);
        Shot.picture(screen, c, new Canvas(b));
        return b;
    }

    @Override public List<String> check(View view, Case c, ShotCanvas drawn) throws Exception {
        if (c.num("names", 0) == 1) {
            List<String> names = new ArrayList<>();
            tileNames(view, c, names);
            return names;
        }
        List<String> out = new ArrayList<>();
        List<TextView> all = new ArrayList<>();
        texts(view, all);
        if (c.get("what", c.name).startsWith("detail")) darkWindow(view, out);
        if (stale) out.add("STALE dialog kept its old sizes after a text size / density change");
        // the dialog's own buttons sit in a scrolling bar, so the CLIPPED test below passes them over
        for (int id : new int[]{android.R.id.button1, android.R.id.button2, android.R.id.button3}) {
            View b = view.findViewById(id);
            if (!(b instanceof TextView) || b.getVisibility() != View.VISIBLE || ((TextView) b).getText().length() == 0) continue;
            Rect r = new Rect();
            if (!b.getGlobalVisibleRect(r) || r.height() < b.getHeight() - 2 || r.width() < b.getWidth() - 2)
                out.add("OFFDIALOG '" + ((TextView) b).getText() + "'");
            if (!c.locale.startsWith("en") && ((TextView) b).getText().toString().equalsIgnoreCase("More settings"))
                out.add("ENGLISH 'More settings'");
        }
        if (c.get("what", "").equals("edit")) for (TextView t : all) {
            // every label and hint of the editor is drawn whole: no line may fall outside its own box or its row's
            Layout l = t.getLayout();
            boolean tile = false;
            for (Object p = t; p instanceof View; p = ((View) p).getParent())
                tile |= p.getClass().getSimpleName().contains("Tile") || p.getClass().getSimpleName().contains("Box");
            Rect r = new Rect();
            if (tile || l == null || !t.getGlobalVisibleRect(r)) continue;
            // a line the page's scroll stops in is whole once scrolled to: it is judged by its own box
            int room = (belowFold(t) ? t.getHeight() : Math.min(r.height(), t.getHeight()))
                    - t.getCompoundPaddingTop() - t.getCompoundPaddingBottom();
            int shown = 0;
            while (shown < l.getLineCount() && (t.getMaxLines() < 0 || shown < t.getMaxLines())
                    && (l.getLineTop(shown) + l.getLineBottom(shown)) / 2 < room) shown++;
            if (shown == 0 || (r.width() < t.getWidth() - 2 && !inSideScroll(t)) || l.getLineEnd(shown - 1) < t.getText().length() || l.getEllipsisCount(shown - 1) > 0)
                out.add("DROPPED '" + t.getText() + "'");
        }
        if (c.get("what", "").equals("detail")) {
            View list = listScroller(view);
            if (list == null) out.add("NOLIST the device list is not in a scroller");
            dialogScrolls(view, list, out);
        }
        for (TextView t : all) {
            Rect r = new Rect();
            if (!t.getGlobalVisibleRect(r)) continue;
            Layout l = t.getLayout();
            if (l == null) continue;
            String s = t.getText().toString();
            String id = "'" + (s.length() > 30 ? s.substring(0, 30) : s) + "'";
            for (int i = 0; i < l.getLineCount(); i++) {
                if (l.getEllipsisCount(i) > 0 && !s.startsWith("A ") && !s.startsWith("An ")) out.add("ELLIPSIS " + id);
                int e = l.getLineEnd(i);
                if (i + 1 < l.getLineCount() && e > 0 && e < s.length() && Character.isLetter(s.charAt(e - 1)) && Character.isLetter(s.charAt(e))
                        && !c.locale.startsWith("ja")) out.add("WORDBREAK " + id);
                if (l.getEllipsisCount(i) == 0 && l.getLineMax(i) > t.getWidth() - t.getCompoundPaddingLeft() - t.getCompoundPaddingRight() + 2
                        && t.getMovementMethod() == null && !t.isSingleLine()) out.add("WIDER " + id);
            }
            if (inkCut(t, l)) out.add("CUTHEIGHT " + id);
            chipText(t, out);
            boolean scrolls = false;
            for (Object p = t.getParent(); p instanceof View; p = ((View) p).getParent())
                if (p instanceof ScrollView || p.getClass().getSimpleName().contains("Scroll")) scrolls = true;
            if (!scrolls && (r.height() < t.getHeight() - 2 || r.width() < t.getWidth() - 2) && t.getTranslationX() == 0)
                out.add("CLIPPED " + id + " " + r.width() + "x" + r.height() + " of " + t.getWidth() + "x" + t.getHeight());
        }
        // text contrast against what is really under the glyphs
        Bitmap with = draw(c);
        // the detail window too: its list has Samsung's own text colours, drawn on whatever ground the window gives them
        String what = c.get("what", "");
        for (TextView t : all) {
            // "On"/"Off" has no colour of ours: the framework's, here AOSP's (3.8 in the dark), Samsung's on the phone
            // (6.25 in the dark, measured). darkWindow holds it to the dark theme instead.
            if (what.equals("detail") && besideSwitch(t)) continue;
            if (what.equals("torch") && !inPopup(t)) continue;      // the panel behind the popup is dimmed on purpose
            Rect r = new Rect();
            if (!t.isEnabled() || !t.getGlobalVisibleRect(r)) continue;
            android.content.res.ColorStateList keep = t.getTextColors();
            int fg = t.getCurrentTextColor();
            t.setTextColor(0);
            Bitmap without = draw(c);
            t.setTextColor(keep);
            if (!r.intersect(0, 0, without.getWidth(), without.getHeight())) continue;
            int[] px = new int[r.width() * r.height()];
            without.getPixels(px, 0, r.width(), r.left, r.top, r.width(), r.height());
            int[] a = new int[px.length];
            with.getPixels(a, 0, r.width(), r.left, r.top, r.width(), r.height());
            List<Integer> under = new ArrayList<>();
            for (int i = 0; i < px.length; i++) if (px[i] != a[i] && Color.alpha(px[i]) > 250) under.add(px[i]);
            if (under.size() < 20) continue;
            under.sort((x, y) -> Double.compare(lum(x), lum(y)));
            int bg = under.get(under.size() / 2);
            float al = Color.alpha(fg) / 255f * t.getAlpha();
            int mix = Color.rgb(Math.round(Color.red(fg) * al + Color.red(bg) * (1 - al)), Math.round(Color.green(fg) * al + Color.green(bg) * (1 - al)),
                    Math.round(Color.blue(fg) * al + Color.blue(bg) * (1 - al)));
            double hi = Math.max(lum(mix), lum(bg)), lo = Math.min(lum(mix), lum(bg)), ratio = (hi + 0.05) / (lo + 0.05);
            if (ratio < 4.45) out.add(String.format(java.util.Locale.ROOT, "CONTRAST %.2f #%06x on #%06x '%s'", ratio, mix & 0xffffff, bg & 0xffffff, t.getText()));
        }
        spoken(view, c, out);
        return out;
    }

    private static boolean inPopup(View v) {
        for (Object p = v; p instanceof View; p = ((View) p).getParent()) if (p instanceof ShoalFlashlightPopup) return true;
        return false;
    }

    /** What TalkBack is given: a name for every switch, a value for every slider, the state of the notes' toggles. */
    private static void spoken(View view, Case c, List<String> out) throws Exception {
        String what = c.get("what", "");
        if (what.equals("night") || what.equals("dim") || what.equals("detail")) spokenControls(view, what, out);
        if (what.equals("player") && !timesUnderBar(view)) out.add("TIMES elapsed and total are not under the bar's ends");
        if (!what.equals("notes")) return;
        ShoalNotesPage page = find(view, ShoalNotesPage.class);
        if (page == null) { out.add("NONOTES"); return; }
        Field f = ShoalNotesPage.class.getDeclaredField("composer");
        f.setAccessible(true);
        Object composer = f.get(page);
        Class<?> k = composer.getClass();
        Object active = get(get(page, "drafts"), "active");
        set(active, "pinned", true);
        set(active, "tint", 2);
        set(composer, "expanded", true);
        set(composer, "tintOpen", true);
        Method sync = k.getDeclaredMethod("sync");
        sync.setAccessible(true);
        sync.invoke(composer);
        if (!((View) get(composer, "pinButton")).isSelected()) out.add("UNSPOKEN the pin button does not say it is on");
        ViewGroup tints = (ViewGroup) get(composer, "tintRow");
        for (int i = 0; i < tints.getChildCount(); i++)
            if (tints.getChildAt(i).isSelected() != (i == 2)) out.add("UNSPOKEN colour dot " + i + " selected state");
        if (tints.getChildCount() == 0) out.add("NOTINTS");
    }

    /** The seek bar runs left to right in every language: the elapsed time (added first) belongs on its left. */
    private static boolean timesUnderBar(View v) {
        if (!(v instanceof ViewGroup)) return false;
        ViewGroup g = (ViewGroup) v;
        if (g.getChildCount() == 2 && isClock(g.getChildAt(0)) && isClock(g.getChildAt(1)))
            return g.getChildAt(0).getLeft() < g.getChildAt(1).getLeft();
        for (int i = 0; i < g.getChildCount(); i++) if (timesUnderBar(g.getChildAt(i))) return true;
        return false;
    }

    private static boolean isClock(View v) {
        return v instanceof TextView && ((TextView) v).getText().toString().matches("\\p{Nd}+:\\p{Nd}{2}(:\\p{Nd}{2})?");
    }

    private static void spokenControls(View v, String what, List<String> out) {
        if (v.getVisibility() != View.VISIBLE) return;
        if (v instanceof android.widget.Switch && android.text.TextUtils.isEmpty(v.getContentDescription()))
            out.add("UNNAMED switch");
        android.view.accessibility.AccessibilityNodeInfo n = v.createAccessibilityNodeInfo();
        if (n != null && "android.widget.SeekBar".contentEquals(String.valueOf(n.getClassName())) && n.getRangeInfo() != null) {
            CharSequence state = v.getStateDescription();
            if (android.text.TextUtils.isEmpty(state)) out.add("UNSPOKEN a slider's changes are not told");
            else if (what.equals("dim")) {
                String want = java.text.NumberFormat.getPercentInstance(java.util.Locale.getDefault())
                        .format(Math.round(n.getRangeInfo().getCurrent()) / 100.0);
                if (!want.contentEquals(state)) out.add("PERCENT '" + state + "', the locale writes '" + want + "'");
            }
        }
        if (v instanceof ViewGroup)
            for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) spokenControls(((ViewGroup) v).getChildAt(i), what, out);
    }

    private static Object get(Object o, String name) throws Exception {
        Field f = o.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f.get(o);
    }

    private static void set(Object o, String name, Object value) throws Exception {
        Field f = o.getClass().getDeclaredField(name);
        f.setAccessible(true);
        f.set(o, value);
    }

    @Override public String note(View view, Case c) throws Exception {
        List<TextView> all = new ArrayList<>();
        texts(view, all);
        StringBuilder b = new StringBuilder();
        for (TextView t : all) b.append(t.getText().toString().replace('\n', ' ').replace('\t', ' ')).append(" | ");
        return b.toString();
    }

    @Override public void close(View view, Case c) throws Exception {
        ShoalEditTooltip.dismiss(false);
        if (dialog != null) {
            try { dialog.dismiss(); } catch (Throwable ignored) { }
        }
    }

    /** The class's own constructor: Robolectric adds an empty one, and the order of the two differs between runs. */
    private static java.lang.reflect.Constructor<?> ours(Class<?> c) {
        java.lang.reflect.Constructor<?> most = null;
        for (java.lang.reflect.Constructor<?> k : c.getDeclaredConstructors())
            if (most == null || k.getParameterCount() > most.getParameterCount()) most = k;
        return most;
    }
}
