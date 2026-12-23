package com.android.systemui.samsung.quicksetting.shoal;

import android.graphics.Rect;
import android.graphics.RectF;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ScrollView;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

import k4.shot.Case;
import k4.shot.Shot;
import k4.shot.ShotCanvas;

/** What must be true of the laid out and drawn panel. Everything is measured on the views and on the ink, not calculated. */
final class PanelCheck {
    private static final float TOUCH = 48f, FOOTER_TOUCH = 44f;

    private static Object get(Object o, String f) throws Exception { return PanelScene.get(o, f); }

    /** Faults put in on purpose, to see the check go red (shot.plant). */
    static void plant(ShoalPanelView p, String what) throws Exception {
        if (what.isEmpty()) return;
        View dock = (View) get(p, "mediaDock"), slider = (View) get(p, "brightness"), footer = (View) get(p, "footerActions");
        ViewGroup.MarginLayoutParams lp;
        switch (what) {
            case "overlap":     // the dock slides over the footer row
                lp = (ViewGroup.MarginLayoutParams) dock.getLayoutParams();
                lp.bottomMargin = -px(p, 14);
                dock.setLayoutParams(lp);
                break;
            case "edge":        // the slider is 6 dp narrower at its start
                lp = (ViewGroup.MarginLayoutParams) slider.getLayoutParams();
                lp.leftMargin = px(p, 6);
                slider.setLayoutParams(lp);
                break;
            case "outside":     // the footer row hangs below the panel
                footer.setTranslationY(px(p, 40));
                break;
            case "nofit":       // the step is never applied
                apply(p, ShoalFit.NORMAL);
                break;
            case "clip":        // the dock's text is too tall for it
                ((android.widget.TextView) get(dock, "title")).setTextSize(60);
                break;
            case "touch":       // buttons in the dock lose height
                View b = (View) get(dock, "prev");
                b.getLayoutParams().height = px(p, 30);
                b.requestLayout();
                break;
            default: throw new IllegalArgumentException("unknown plant " + what);
        }
        Shot.settle();
    }

    private static int px(View v, float dp) { return Math.round(dp * v.getResources().getDisplayMetrics().density); }

    private static void apply(ShoalPanelView p, int step) throws Exception {
        Method m = ShoalPanelView.class.getDeclaredMethod("applyFit", ShoalFit.class);
        m.setAccessible(true);
        m.invoke(p, ShoalFit.of(step, p.getResources().getDisplayMetrics().density));
    }

    /** Rotated while open: portrait is stacked again with the slider back in the sheet, landscape two columns again. */
    private static void rotate(ShoalPanelView p, Case c, List<String> bad) throws Exception {
        ViewGroup.LayoutParams lp = p.getLayoutParams();
        int w = lp.width, h = lp.height;
        View slider = (View) get(p, "brightness");
        lp.width = px(p, 384);
        lp.height = px(p, 800);
        p.setLayoutParams(lp);
        for (int i = 0; i < 3; i++) Shot.settle();
        if (beside(p) || slider.getParent() != get(p, "sheet") || slider.getAlpha() != 1f || slider.getTranslationY() != 0f)
            bad.add("ROTATE to portrait: still two columns, or the slider did not return to the sheet");
        lp.width = w;
        lp.height = h;
        p.setLayoutParams(lp);
        for (int i = 0; i < 3; i++) Shot.settle();
        if (!beside(p) || slider.getParent() != get(p, "column")) bad.add("ROTATE back: stacked in landscape");
    }

    /** With the editor, the notes page or the large player open (Matrix "open"), also after a turn: the panel under it. */
    static List<String> overlay(ShoalPanelView p, Case c) throws Exception {
        List<String> bad = new ArrayList<>();
        String open = c.get("open", "");
        boolean beside = beside(p);
        if (beside != c.width > c.height) bad.add("OPEN two columns " + beside + " at " + c.width + "x" + c.height);
        View slider = (View) get(p, "brightness"), dock = (View) get(p, "mediaDock");
        if (slider.getParent() != get(p, beside ? "column" : "sheet")) bad.add("OPEN the slider is in the wrong parent");
        int editors = count(p, ShoalEditView.class), players = count(p, ShoalMediaPlayer.class);
        if (count(p, ShoalBrightnessSlider.class) != (c.get("slider", "top").equals("off") ? 0 : 1) && !c.get("slider", "top").equals("off")
                || count(p, ShoalMediaDock.class) != 1) bad.add("OPEN slider or dock lost or doubled");
        if (editors != (open.equals("edit") ? 1 : 0) || players != (open.equals("player") ? 1 : 0))
            bad.add("OPEN " + editors + " editors, " + players + " players");
        Rect all = box(p);
        if (open.equals("edit") && editors == 1) {
            View v = (View) get(p, "editor");
            if (!box(v).equals(all)) bad.add("OPEN editor at " + box(v).toShortString() + ", panel " + all.toShortString());
        }
        if (open.equals("notes")) {
            ShoalNotesHost host = (ShoalNotesHost) get(p, "notesHost");
            android.widget.EditText input = PanelScene.find(p, android.widget.EditText.class);
            if (host.fraction() != 1f) bad.add("OPEN notes page at " + host.fraction());
            if (!PanelScene.TYPED.contentEquals(input.getText())) bad.add("OPEN the typed note is lost: '" + input.getText() + "'");
            View page = (View) get(p, "notesPage");
            if (!box(page).equals(box(host))) bad.add("OPEN notes page at " + box(page).toShortString() + ", its place " + box(host).toShortString());
        }
        if (open.equals("player") && players == 1) {
            Rect card = box((View) get(get(p, "player"), "card")), d = box(dock);
            if (!all.contains(card)) bad.add("OPEN player card " + card.toShortString() + " leaves the panel " + all.toShortString());
            if (Math.abs(card.bottom - d.bottom) > 1) bad.add("OPEN player card ends at " + card.bottom + ", the dock at " + d.bottom);
        }
        return bad;
    }

    /** Any number of pages keeps a usual landscape sheet in two columns (Matrix "pages-"): stacked, the tiles are a sliver. */
    static void sidePages(ShoalPanelView p, Case c, List<String> bad) throws Exception {
        if (c.name.startsWith("pages-") && !beside(p)) bad.add("PAGES stacked in landscape");
    }

    /**
     * The page dots in a two-column sheet (Matrix "pages-"): between Edit and Settings, centred (in the footer when they
     * fit there, else in the gap), and each dot at least 4.5 dp across (of 6).
     */
    static void footerDots(ShoalPanelView p, Case c, List<String> bad) throws Exception {
        if (!c.name.startsWith("pages-") || !beside(p)) return;
        ViewGroup footer = (ViewGroup) PanelScene.find(p, ShoalHeader.Footer.class);
        Method middle = footer.getClass().getDeclaredMethod("middle");
        middle.setAccessible(true);
        View m = (View) middle.invoke(footer);
        if (m == null) {
            bad.add("DOTS none in the footer");
            return;
        }
        float dot = 0;
        for (Method each : m.getClass().getDeclaredMethods()) if (each.getName().equals("drawnDot")) {
            each.setAccessible(true);
            dot = (Float) each.invoke(m);
        }
        if (dot == 0) bad.add("DOTS size unknown");
        Rect dots = box(m), edit = box((View) get(footer, "edit")), settings = box((View) get(footer, "settings"));
        Rect first = edit.left < settings.left ? edit : settings, second = first == edit ? settings : edit;
        float off = dots.exactCenterX() - (first.right + second.left) / 2f;
        float offFooter = dots.exactCenterX() - box(footer).exactCenterX();
        if (dots.left < first.right || dots.right > second.left) bad.add("DOTS " + dots.toShortString() + " outside the gap " + first.right + "-" + second.left);
        if (Math.min(Math.abs(off), Math.abs(offFooter)) > 1f) bad.add("DOTS " + off + " px off the gap's centre");
        if (dot < 4.5f) bad.add("DOTS " + dot + " dp across");
        System.out.println("DOTS " + c.name + " dot " + dot + " dp, off " + off);
    }

    /**
     * The tile editor's Available tray (Matrix "open-edit", "turn-edit"): in landscape an empty one is only its handle
     * and title (under 80 dp with its padding, the navigation inset aside); in portrait it keeps its chips.
     */
    static void editorTray(ShoalPanelView p, Case c, List<String> bad) throws Exception {
        if (!c.get("open", "").equals("edit")) return;
        Object page = get(get(p, "editor"), "expanded");
        ViewGroup tray = (ViewGroup) inherited(page, "tray");
        Object available = inherited(tray, "body");
        available = ((ViewGroup) available).getChildAt(0);
        int tiles = ((ViewGroup) get(available, "grid")).getChildCount();
        boolean chips = ((View) get(available, "chipsScroll")).getVisibility() == View.VISIBLE;
        boolean land = p.getResources().getConfiguration().orientation == android.content.res.Configuration.ORIENTATION_LANDSCAPE;
        float tall = (tray.getHeight() - tray.getPaddingTop()) / c.density();
        System.out.println("TRAY " + c.name + " " + tiles + " tiles, " + tall + " dp of " + ((View) page).getHeight() / c.density()
                + (land ? " land" : " port"));
        if (land && tiles == 0 && tall > 80f) bad.add("TRAY empty takes " + tall + " dp");
        if (!land && !chips) bad.add("TRAY lost its chips in portrait");
    }

    /** A field of the object's class or of one it extends. */
    private static Object inherited(Object o, String name) throws Exception {
        for (Class<?> k = o.getClass(); k != null; k = k.getSuperclass()) {
            for (java.lang.reflect.Field f : k.getDeclaredFields()) if (f.getName().equals(name)) {
                f.setAccessible(true);
                return f.get(o);
            }
        }
        throw new NoSuchFieldException(name);
    }

    private static int count(View v, Class<?> k) {
        int n = k.isInstance(v) ? 1 : 0;
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) n += count(((ViewGroup) v).getChildAt(i), k);
        return n;
    }

    /** By reflection: this check also runs against the code before there was a second column. */
    static boolean beside(ShoalPanelView p) throws Exception {
        Object column = get(p, "column");
        for (Method m : column.getClass().getDeclaredMethods()) if (m.getName().equals("side")) {
            m.setAccessible(true);
            return (Integer) m.invoke(column) > 0;
        }
        return false;
    }

    /** The player stands in the footer row; by reflection as above. */
    static boolean dockInRow(ShoalPanelView p) throws Exception {
        Object column = get(p, "column");
        for (Method m : column.getClass().getDeclaredMethods()) if (m.getName().equals("dockInRow")) {
            m.setAccessible(true);
            return (Boolean) m.invoke(column);
        }
        return false;
    }

    /** Everything the text size decides, in px. */
    static String sizes(ShoalPanelView p) throws Exception {
        View header = (View) get(p, "header"), dock = (View) get(p, "mediaDock"), slider = (View) get(p, "brightness");
        return "title " + ((android.widget.TextView) get(dock, "title")).getTextSize()
                + " artist " + ((android.widget.TextView) get(dock, "artist")).getTextSize()
                + " clock " + ((android.graphics.Paint) get(header, "clockPaint")).getTextSize()
                + " header " + header.getHeight() + " player " + dock.getWidth() + "x" + dock.getHeight()
                + " slider " + slider.getHeight() + " step " + get(p, "fitStep") + " beside " + beside(p) + " in row " + dockInRow(p);
    }

    /** The first row of the page's tiles is on screen as a whole. */
    private static boolean firstRowShows(ShoalGrid page, ScrollView scroll) {
        Rect view = box(scroll);
        int from = page.wideCount > 0 ? 0 : page.junctionAt.length, top = Integer.MAX_VALUE;
        for (int i = from; i < page.getChildCount(); i++) top = Math.min(top, box(page.getChildAt(i)).top);
        for (int i = from; i < page.getChildCount(); i++) {
            Rect r = box(page.getChildAt(i));
            if (r.top == top && (r.top < view.top || r.bottom > view.bottom)) return false;
        }
        return true;
    }

    static boolean scrolls(ShoalPanelView p) throws Exception {
        ScrollView s = (ScrollView) get(p, "scroll");
        return s.getChildAt(0).getHeight() > s.getHeight();
    }

    static String note(ShoalPanelView p, Case c) throws Exception {
        ScrollView s = (ScrollView) get(p, "scroll");
        return c.num("big", 9) + " big, " + c.num("small", 17) + " small, " + (c.num("music", 0) == 1 ? "music" : "no music")
                + ", text " + c.fontScale + ", " + c.locale.substring(0, 2) + ", " + c.width + "x" + c.height + " " + c.dpi + " dpi, slider "
                + c.get("slider", "top") + ", " + (c.night ? "dark" : "light") + "; step " + get(p, "fitStep") + (scrolls(p) ? ", scrolls " : ", spare ")
                + Math.round(Math.abs(s.getHeight() - s.getChildAt(0).getHeight()) / c.density()) + " dp"
                + (ellipses.isEmpty() ? "" : ", shortened: " + String.join(" / ", ellipses))
                + (small.isEmpty() ? "" : ", known small touch areas: " + String.join(" / ", small));
    }

    private static final List<String> ellipses = new ArrayList<>();
    private static final java.util.Set<String> small = new java.util.TreeSet<>();

    /**
     * Views already under 48 dp in the panel before the fit steps came (ringer 34x24, brightness pills 36x28, junction
     * tile 46, weather 35 high, notes page dots 36 high, player previous/next 46 wide). Listed, not failed; anything smaller than this fails.
     */
    private static float[] known(View v) {
        switch (v.getClass().getSimpleName()) {
            case "Indicator": return new float[] {48, 36};     // the notes page dots
            case "Segment": return new float[] {34, 24};
            case "Pill": return new float[] {36, 28};
            case "GlyphButton": return new float[] {46, 48};
            case "ShoalHeaderWeather": return new float[] {48, 35};
            case "ShoalTileView": return new float[] {46, 46};
            default: return null;
        }
    }

    static Rect box(View v) {
        int[] at = new int[2];
        v.getLocationInWindow(at);
        return new Rect(at[0], at[1], at[0] + v.getWidth(), at[1] + v.getHeight());
    }

    private static boolean shown(View v) { return v.isShown() && v.getWidth() > 0 && v.getHeight() > 0; }

    private static void clickables(View v, List<View> to) {
        if (v.getVisibility() != View.VISIBLE || v.getAlpha() == 0f) return;
        if (v.isClickable()) to.add(v);
        if (v instanceof ViewGroup) for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) clickables(((ViewGroup) v).getChildAt(i), to);
    }

    /**
     * The sound pill: in the middle of the header below the date, or on the clock's line where no step shows a row of
     * tiles otherwise (Matrix "pill"), clear of the clock, the date and the weather, all of them at their size.
     */
    private static void soundPill(ShoalPanelView p, Case c, ShotCanvas drawn, List<String> bad) throws Exception {
        View header = (View) get(p, "header"), pill = (View) get(header, "ringer");
        Rect at = box(pill), top = box(header), sky = box((View) get(header, "weather"));
        boolean onLine = at.bottom < top.bottom - 1;
        if (onLine != (c.num("pill", 0) == 1)) bad.add("PILL " + (onLine ? "beside the clock" : "below the date"));
        if (!top.contains(at)) bad.add("PILL " + at.toShortString() + " leaves the header " + top.toShortString());
        if (Math.abs(at.exactCenterX() - top.exactCenterX()) > 1) bad.add("PILL not in the middle");
        if (onLine) {
            int gap = px(p, 12f) - 2;
            if (shown((View) get(header, "weather")) && at.right + gap > sky.left && sky.right + gap > at.left)
                bad.add("PILL too near to the weather " + sky.toShortString());
            for (ShotCanvas.Text t : drawn.texts)
                if (t.ink.top < at.bottom && t.ink.bottom > at.top && t.ink.right + gap > at.left && t.ink.left - gap < at.right)
                    bad.add("PILL too near to " + t);
            if (((View) get(header, "weather")).getScaleX() < 1f) bad.add("PILL the weather is drawn smaller for it");
        }
        float clockPx = ((android.graphics.Paint) get(header, "clockPaint")).getTextSize();
        if (clockPx < 30f * c.density() - 0.5f) bad.add("CLOCK under its size at text size 1.0: " + clockPx + " px");
    }

    static List<String> check(ShoalPanelView p, Case c, ShotCanvas drawn) throws Exception {
        List<String> bad = new ArrayList<>();
        ellipses.clear();
        small.clear();
        View header = (View) get(p, "header"), slider = (View) get(p, "brightness"), dock = (View) get(p, "mediaDock"),
                footer = (View) get(p, "footerActions"), column = (View) get(p, "column");
        ShoalPager pager = (ShoalPager) get(p, "pager");
        ScrollView scroll = (ScrollView) get(p, "scroll");
        boolean land = c.width > c.height, music = c.num("music", 0) == 1, scrolls = scrolls(p);
        if (header == null) { bad.add("no header"); return bad; }
        // two columns (ShoalColumn): landscape at least BESIDE_WIDTH wide, unless the side column cannot fit
        boolean beside = beside(p);
        float wideDp = ((View) get(p, "column")).getWidth() / c.density();
        if (beside && !(land && wideDp >= ShoalFit.BESIDE_WIDTH)) bad.add("SIDE two columns in a " + wideDp + " dp panel");
        if (!beside && land && wideDp >= ShoalFit.BESIDE_WIDTH && c.num("fit", 0) == 1) bad.add("SIDE stacked in landscape");
        if (c.num("stop", 0) == 1) music = false;
        if (((ShoalColumn) column).dockInRow() && dock.getVisibility() == View.GONE)
            bad.add("ROWFLAG no player, but its place is still the footer row");
        if (music != shown(dock)) bad.add("dock shown=" + shown(dock) + ", music=" + music);

        // the room between the bars
        int nav = Math.round(c.navigationBar * c.density());
        Rect panel = new Rect(0, box(p).top, c.width, c.height - (land ? 0 : nav));
        // landscape: the side bar is the shade window's to keep clear (the panel pads only a cutout); not modelled here
        Rect view = box(scroll);

        // 1 the parts follow each other, nothing overlaps
        List<View> parts = new ArrayList<>();
        parts.add(header); parts.add(scroll);
        boolean inRow = !beside && shown(dock) && dockInRow(p);
        if (shown(dock) && !inRow) parts.add(dock);
        parts.add(footer);
        for (int i = 0; i < parts.size(); i++) {
            Rect r = box(parts.get(i));
            if (!panel.contains(r)) bad.add("OUTSIDE " + name(parts.get(i)) + " " + r.toShortString() + " panel " + panel.toShortString());
            if (!beside && i > 0 && r.top < box(parts.get(i - 1)).bottom)
                bad.add("OVERLAP " + name(parts.get(i - 1)) + " and " + name(parts.get(i)));
        }
        if (inRow) {        // the player among the footer row's buttons
            if (!land) bad.add("ROW the player is in the footer row of an upright panel");
            Rect d = box(dock);
            if (!panel.contains(d)) bad.add("OUTSIDE player " + d.toShortString());
            if (Rect.intersects(d, box(scroll))) bad.add("OVERLAP player and tiles");
            for (int i = 0; i < ((ViewGroup) footer).getChildCount(); i++) {
                View v = ((ViewGroup) footer).getChildAt(i);
                if (shown(v) && Rect.intersects(d, box(v))) bad.add("OVERLAP player and " + name(v));
            }
        }
        if (beside) {       // side by side: no two parts may share a pixel
            if (shown(slider)) parts.add(slider);
            for (int i = 0; i < parts.size(); i++) for (int j = i + 1; j < parts.size(); j++)
                if (Rect.intersects(box(parts.get(i)), box(parts.get(j))))
                    bad.add("OVERLAP " + name(parts.get(i)) + " and " + name(parts.get(j)));
        }
        ShoalGrid page = (ShoalGrid) pager.getChildAt(pager.currentPage());
        if (shown(slider) && Rect.intersects(box(slider), box(page))) bad.add("OVERLAP slider and tiles");
        if (land && !firstRowShows(page, scroll)) bad.add("ROW no full row of tiles visible");
        List<View> wides = new ArrayList<>(), rounds = new ArrayList<>();
        for (int i = 0; i < page.getChildCount(); i++) {
            View t = page.getChildAt(i);
            if (i < page.wideCount) wides.add(t);
            else if (i >= page.wideCount + page.junctionAt.length) rounds.add(t);
            Rect r = box(t);
            if (r.left < panel.left || r.right > panel.right) bad.add("OUTSIDE tile " + i + " " + r.toShortString());
        }
        for (int i = 0; i < wides.size(); i++) for (int j = i + 1; j < wides.size(); j++)
            if (Rect.intersects(box(wides.get(i)), box(wides.get(j)))) bad.add("OVERLAP big tiles " + i + " and " + j);
        for (int i = 0; i < rounds.size(); i++) {
            Rect r = box(rounds.get(i));
            for (int j = i + 1; j < rounds.size(); j++) {       // circles, so by the distance of their centres
                Rect q = box(rounds.get(j));
                double d = Math.hypot(r.exactCenterX() - q.exactCenterX(), r.exactCenterY() - q.exactCenterY());
                if (d < r.width() - 1.5) bad.add("OVERLAP circles " + i + " and " + j);
            }
            for (View w : wides) if (Rect.intersects(r, box(w))) bad.add("OVERLAP circle " + i + " and a big tile");
        }

        // 2 equal edges left and right (the content's, whatever the direction)
        int sheetL = box(column).left, sheetR = box(column).right;
        if (land) sheetR = Math.min(sheetR, c.width);
        if (beside) {       // the edges of the side column, mirrored right-to-left
            int w = (Integer) get(get(p, "column"), "side");
            if (page.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL) sheetL = sheetR - w; else sheetR = sheetL + w;
        }
        List<View> full = new ArrayList<>();
        if (shown(slider)) full.add(slider);
        if (shown(dock) && !inRow) full.add(dock);
        if (!beside) {
        int[] edge = null;
        for (View v : full) {
            Rect r = box(v);
            int[] e = {r.left - sheetL, sheetR - r.right};
            if (Math.abs(e[0] - e[1]) > 1) bad.add("EDGES " + name(v) + " " + e[0] + " left, " + e[1] + " right");
            if (edge != null && (Math.abs(e[0] - edge[0]) > 1 || Math.abs(e[1] - edge[1]) > 1)) bad.add("EDGES " + name(v) + " not in line");
            edge = e;
        }
        if (wides.size() >= 2) {
            int l = Math.min(box(wides.get(0)).left, box(wides.get(1)).left) - sheetL;
            int r = sheetR - Math.max(box(wides.get(0)).right, box(wides.get(1)).right);
            if (Math.abs(l - r) > 1) bad.add("EDGES big tiles " + l + " left, " + r + " right");
            if (edge != null && Math.abs(l - edge[0]) > 1) bad.add("EDGES big tiles not in line with the slider or dock");
        }
        int fl = Integer.MAX_VALUE, fr = Integer.MAX_VALUE;
        for (int i = 0; i < ((ViewGroup) footer).getChildCount(); i++) {
            View v = ((ViewGroup) footer).getChildAt(i);
            if (!shown(v) || !v.isClickable() || v instanceof ShoalPageDots) continue;
            fl = Math.min(fl, box(v).left - sheetL);
            fr = Math.min(fr, sheetR - box(v).right);
        }
        View edit = (View) get(p, "footerEdit");
        if (shown(edit) && Math.abs(fl - fr) > 1) bad.add("EDGES footer " + fl + " left, " + fr + " right");
        if (edge != null && shown(edit) && Math.abs(fl - edge[0]) > 1) bad.add("EDGES footer not in line with the content");

        }
        // 3 touch targets
        List<View> targets = new ArrayList<>();
        clickables(p, targets);
        for (View v : targets) {
            if (v == header || v == scroll || !shown(v)) continue;
            Rect r = box(v);
            if (r.right <= panel.left || r.left >= panel.right) continue;       // another page
            float w = r.width() / c.density(), h = r.height() / c.density();
            float want = v.getParent() == footer ? FOOTER_TOUCH : TOUCH;
            if (Math.min(w, h) >= want - 0.5f) continue;
            String size = name(v).replace('\n', ' ') + " " + Math.round(w) + "x" + Math.round(h) + " dp";
            float[] k = known(v);
            boolean junction = v instanceof ShoalTileView && Math.round(w) == 46 && Math.round(h) == 46;
            // circles shrink so that six fit a row on a screen under 360 dp (ShoalLayout.honeycomb, older than the fit)
            boolean narrow = v instanceof ShoalTileView && c.width / c.density() < 360 && w >= 43.5f && Math.abs(w - h) < 1;
            if (narrow) small.add(size);
            else if (k != null && (!(v instanceof ShoalTileView) || junction) && w >= k[0] - 0.5f && h >= k[1] - 0.5f) small.add(size);
            else bad.add("TOUCH " + size);
        }

        // stacked sheets (all of portrait) keep the one-line big tile, however narrow it is
        if (!beside) for (View v : targets)
            if (v instanceof ShoalTileView && wrapped((ShoalTileView) v)) bad.add("LABEL second line in a stacked sheet " + name(v));

        // two columns: a label may lose words, but no word is cut while the text is larger than at text size 1.0,
        // and the big tiles share one text size
        if (beside) {
            java.util.Set<Float> sizes = new java.util.TreeSet<>();
            for (View v : targets) if (v instanceof ShoalTileView && (Boolean) get(v, "wide")) {
                CharSequence label = (CharSequence) get(v, "label"), shown = (CharSequence) get(v, "labelFit");
                float size = ((android.text.TextPaint) get(v, "labelPaint")).getTextSize();
                sizes.add(size);
                if (label != null && label.length() > 0 && (shown == null || shown.length() < 2))
                    bad.add("NAME big tile without room for its name '" + label + "'");
                if (shown != null && shown.toString().endsWith("\u2026") && shown.toString().indexOf(' ') < 0
                        && size > 14f * c.density() + 0.5f)
                    bad.add("WORD '" + label + "' cut to '" + shown + "' at " + size / c.density() + " dp");
            }
            if (sizes.size() > 1) bad.add("LABEL sizes differ " + sizes);
        }

        // 4 the ink of every text: whole, inside its clip, inside the panel, on nothing else's
        for (int i = 0; i < drawn.texts.size(); i++) {
            ShotCanvas.Text t = drawn.texts.get(i);
            if (t.ink.right < panel.left || t.ink.left > panel.right) continue;         // another page
            boolean cutByScroll = scrolls && t.ink.top < view.bottom && t.ink.bottom > view.bottom - 1;
            if (scrolls && t.ink.top >= view.bottom && t.clip.bottom <= view.bottom) continue;     // below the viewport
            if (t.clip.isEmpty()) continue;                                             // scrolled away
            if (!cutByScroll && (t.ink.top < t.clip.top - 1 || t.ink.bottom > t.clip.bottom + 1))
                bad.add("CLIPPED in height " + t + " by " + t.clip.toShortString());
            if (t.ink.left < t.clip.left - 1.5f || t.ink.right > t.clip.right + 1.5f)
                bad.add("CUT in a word " + t + " by " + t.clip.toShortString());
            RectF in = new RectF(panel);
            in.inset(-1, -1);
            if (!cutByScroll && !in.contains(t.ink)) bad.add("OUTSIDE text " + t);
            if (t.text.endsWith("\u2026")) ellipses.add(t.text.trim());
            for (int j = i + 1; j < drawn.texts.size(); j++) {
                ShotCanvas.Text u = drawn.texts.get(j);
                if (scrolls && u.ink.top >= view.bottom && u.clip.bottom <= view.bottom) continue;
                RectF a = new RectF(t.ink), b = new RectF(u.ink);
                a.inset(1.5f, 1.5f); b.inset(1.5f, 1.5f);
                if (!u.clip.isEmpty() && !t.clip.isEmpty() && RectF.intersects(a, b)) bad.add("OVERLAP texts " + t + " and " + u);
            }
        }
        // the header's drawn text against what lies on it
        View pill = (View) get(header, "ringer");
        for (ShotCanvas.Text t : drawn.texts) {
            RectF k = new RectF(box(pill));
            k.inset(1, 1);
            if (RectF.intersects(k, t.ink)) bad.add("OVERLAP ringer pill and " + t);
        }

        soundPill(p, c, drawn, bad);

        // the dock gives both lines their full height
        if (shown(dock)) for (String f : new String[] {"title", "artist"}) {
            android.widget.TextView t = (android.widget.TextView) get(dock, f);
            if (shown(t) ? t.getHeight() < t.getLineHeight() : t.getVisibility() == View.VISIBLE)
                bad.add("CLIPPED dock " + f + " is " + t.getHeight() + " px high, its line " + t.getLineHeight());
        }
        // a dock the fit made lower still shows both lines above its progress line
        if (shown(dock) && box(dock).height() < px(p, ShoalFit.DOCK)) {
            View artist = (View) get(dock, "artist");
            int line = box(dock).bottom - px(p, 2) - px(p, 1);
            if (box(artist).bottom > line) bad.add("CLIPPED dock text ends at " + box(artist).bottom + ", progress line at " + line);
        }

        // the edit circle: exactly one of the two, and in the grid only where it adds no row
        if (pager.getChildCount() == 1 && (Boolean) get(p, "editorAvailable")) {
            View cell = (View) get(p, "editCell");
            boolean inGrid = cell.getParent() == page, inFooter = ((View) get(p, "footerEdit")).getVisibility() == View.VISIBLE;
            if (inGrid == inFooter) bad.add("EDIT in grid " + inGrid + " and in footer " + inFooter);
            if (inGrid && !beside) {
                boolean shares = false;
                for (View r : rounds) shares |= r != cell && r.getTop() == cell.getTop();
                if (!shares) bad.add("EDIT opens its own honeycomb row");
            } else if (!inGrid && !beside && ShoalLayout.honeycombRows(rounds.size() + 1, ShoalLayout.MAX_PER_ROW).length
                    == ShoalLayout.honeycombRows(rounds.size(), ShoalLayout.MAX_PER_ROW).length) {
                bad.add("EDIT in the footer although the grid has room for it in its rows");
            }
        }
        if (c.num("fit", 0) == 1 && scrolls) bad.add("FIT this setup must fit, it scrolls");
        if (beside) rotate(p, c, bad);

        // whatever is first under the header (slider or tiles) keeps the pill's gap
        if (shown(header) && !beside) {
            int top = box(page).top + page.getPaddingTop();
            if (shown(slider)) top = Math.min(top, box(slider).top);
            if (Math.abs(top - box(header).bottom - px(p, 10f)) > 1)
                bad.add("GAP under the header is " + (top - box(header).bottom) + " px, not " + px(p, 10f));
        }

        // the circles run in reading order
        boolean rtl = page.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL;
        for (int i = 1; i < rounds.size(); i++) {
            View a = rounds.get(i - 1), b = rounds.get(i);
            if (a.getTop() == b.getTop() && (rtl ? b.getLeft() >= a.getLeft() : b.getLeft() <= a.getLeft())) {
                bad.add("ORDER circle " + i + " is on the wrong side of circle " + (i - 1) + (rtl ? " (right-to-left)" : ""));
                break;
            }
        }

        // the cover keeps its inset at every height of the player, also while it grows
        if (shown(dock)) {
            Method grow = dock.getClass().getDeclaredMethod("setGrown", float.class);
            grow.setAccessible(true);
            for (float g : beside ? new float[] {} : new float[] {1f, 0.75f, 0.5f}) {    // one row only
                grow.invoke(dock, g);
                Shot.settle();
                // the player is always left-to-right (ShoalMediaDock)
                String fault = cover(p, dock, dock.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL);
                if (fault != null) { bad.add("COVER at " + g + " of the height: " + fault); break; }
            }
            grow.invoke(dock, 1f);
            Shot.settle();
        }

        // 5 the fit: try every step for real
        int step = (Integer) get(p, "fitStep");
        boolean small = ShoalTileView.textFits(p.getContext(), ShoalFit.of(ShoalFit.SMALL_TILES, c.density()).wide);
        int first = -1, row = -1;
        if (!beside) for (int s = ShoalFit.NORMAL; s <= ShoalFit.SMALL_TILES && first < 0; s++) {
            if (s == ShoalFit.SMALL_TILES && !small) continue;
            apply(p, s);
            Shot.settle();
            if (tallestPage(pager) + rest(p) + Math.round(ShoalFit.MARGIN * c.density()) <= scroll.getHeight()) first = s;
            if (row < 0 && firstRowShows(page, scroll)) row = s;
        }
        if (!beside) apply(p, step);
        Shot.settle();
        if (first >= 0 && step != first) bad.add("FIT step " + step + ", but " + first + " is the first that fits");
        if (!beside && first < 0 && step != Math.max(ShoalFit.NORMAL, row))
            bad.add("FIT step " + step + " although none fits and " + row + " is the first that shows a row of tiles");
        if (first >= 0 && scrolls) bad.add("FIT scrolls although step " + first + " fits");
        if ((!music || c.num("big", 9) + c.num("small", 17) <= 10) && !land && c.fontScale == 1f && step != ShoalFit.NORMAL)
            bad.add("FIT smaller sizes (step " + step + ") without music or with few tiles");
        if (step == ShoalFit.NORMAL && !wides.isEmpty() && Math.abs(wides.get(0).getHeight() - px(p, ShoalFit.WIDE)) > 0)
            bad.add("FIT normal step, but a big tile is " + wides.get(0).getHeight() + " px");
        float dp = p.getResources().getDisplayMetrics().density;
        if (beside) {       // the tiles keep the content's side margin from the panel's top and bottom edge
            View sheetEdge = (View) get(p, "column");
            Rect edge = new Rect();
            sheetEdge.getGlobalVisibleRect(edge);
            for (int i = 0; i < page.getChildCount(); i++) {
                Rect v = new Rect();
                if (page.getChildAt(i).getWidth() == 0 || !page.getChildAt(i).getGlobalVisibleRect(v)) continue;
                if (v.top - edge.top < 16 * dp - 1 || edge.bottom - v.bottom < 16 * dp - 1) {
                    bad.add("MARGIN tile " + i + " " + v.toShortString() + " in " + edge.toShortString());
                    break;
                }
            }
        }
        if (beside && header instanceof ViewGroup) {      // the sound pill stays clear of the date's glyphs
            ViewGroup head = (ViewGroup) header;
            for (int i = 0; i < head.getChildCount(); i++) {
                View sound = head.getChildAt(i);
                if (!sound.getClass().getSimpleName().equals("RingerPill")) continue;
                Rect q = box(sound), h = box(head);
                if (sound.getBottom() > head.getHeight()) bad.add("PILL cut off by the header " + sound.getBottom() + " > " + head.getHeight());
                for (ShotCanvas.Text t : drawn.texts)
                    if (t.ink.left < q.right && t.ink.right > q.left && t.ink.top < q.top && t.ink.top >= h.top
                            && q.top - t.ink.bottom < 4 * dp - 1)
                        bad.add("PILL " + Math.round(q.top - t.ink.bottom) + " px under " + t);
            }
        }
        for (ShotCanvas.Text t : drawn.texts)
            if (t.squeeze < 0.98f) bad.add("SQUEEZED " + Math.round(t.squeeze * 100) + "% " + t);
        // the brightness value is a percent as the locale writes it, not digits with a % glued on
        Object shown = get(slider, "labelPercentText");
        if (shown != null) {
            String want = java.text.NumberFormat.getPercentInstance(java.util.Locale.getDefault())
                    .format(Math.round((Float) get(slider, "level") * 100f) / 100.0);
            if (!want.equals(shown.toString())) bad.add("PERCENT '" + shown + "', the locale writes '" + want + "'");
        }
        return bad;
    }

    /** The cover sits CONTENT_PADDING (8 dp) from the start, the top and the bottom, inside the round corner. */
    private static String cover(ShoalPanelView p, View dock, boolean rtl) throws Exception {
        View art = (View) get(dock, "art");
        Rect d = box(dock), a = box(art);
        int inset = px(p, 8f);
        if (d.height() <= 2 * inset) return null;
        int side = rtl ? d.right - a.right : a.left - d.left, top = a.top - d.top, bottom = d.bottom - a.bottom;
        if (Math.abs(side - inset) > 1 || Math.abs(top - inset) > 1 || Math.abs(bottom - inset) > 1)
            return "inset " + side + "/" + top + "/" + bottom + " px, not " + inset + " (player " + d.height() + " px high)";
        float corner = Math.min(px(p, ShoalMediaDock.RADIUS), d.height() / 2f);
        float own = Math.min(a.height() / 2f, (Float) get(art, "radiusDp") * p.getResources().getDisplayMetrics().density);
        double dx = Math.max(0, corner - side - own), dy = Math.max(0, corner - top - own);
        return Math.hypot(dx, dy) + own > corner + 1 ? "cut by the round corner" : null;
    }

    private static int tallestPage(ViewGroup pager) {
        int h = 0;
        for (int i = 0; i < pager.getChildCount(); i++) h = Math.max(h, pager.getChildAt(i).getMeasuredHeight());
        return h;
    }

    /** Everything in the scrolling part that is not the pager. */
    private static int rest(ShoalPanelView p) throws Exception {
        ViewGroup sheet = (ViewGroup) get(p, "sheet");
        return sheet.getHeight() - ((View) get(p, "pager")).getHeight();
    }

    private static String name(View v) {
        CharSequence d = v.getContentDescription();
        return v.getClass().getSimpleName() + (d == null ? "" : " \"" + d + "\"");
    }

    /** By reflection, so that the check also compiles against the code from before the landscape sheet. */
    private static boolean wrapped(ShoalTileView tile) {
        try {
            java.lang.reflect.Field f = ShoalTileView.class.getDeclaredField("wrapped");
            f.setAccessible(true);
            return f.getBoolean(tile);
        } catch (NoSuchFieldException before) {
            return false;
        } catch (IllegalAccessException e) {
            throw new AssertionError(e);
        }
    }
}
