import android.app.Activity;
import android.content.Context;
import android.content.res.XmlResourceParser;
import android.text.Layout;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.List;

import k4.shot.Case;
import k4.shot.Scene;
import k4.shot.ShotCanvas;

/**
 * The three SystemUI texts, inflated from the APK's own layouts, styles and strings. Stand-ins (not Samsung's code):
 * the header's MotionLayout (its carrier_group height is read from the APK), the status icons (a block of the width
 * measured on the phone), the shelf sizes its code sets, and the width Compose leaves for the panel date.
 */
public class TextScene implements Scene {
    private Context context;
    private final List<View> watched = new ArrayList<>();
    private View icons;

    @Override public List<Case> cases() {
        List<Case> out = new ArrayList<>();
        String sim = "No SIM \u2022 Emergency calls only";
        for (int dpi : new int[] {450, 540}) {
            for (float scale : new float[] {1f, 1.7f}) {
                String s = dpi + "-" + (scale == 1f ? "10" : "17");
                out.add(c("carrier-" + s, dpi, scale, "en-US").set("kind", "carrier").set("one", sim));
                out.add(c("shelf-" + s, dpi, scale, "en-US").set("kind", "shelf"));
                out.add(c("date-" + s, dpi, scale, "en-US").set("kind", "date").set("one", "Thu 24 Sept"));
            }
        }
        for (float scale : new float[] {1f, 1.7f}) {
            String s = scale == 1f ? "450-10" : "450-17";
            out.add(c("carrier-two-" + s, 450, scale, "en-US").set("kind", "carrier").set("one", "Vodafone DE").set("two", "Telekom.de"));
            out.add(c("carrier-long-" + s, 450, scale, "en-US").set("kind", "carrier").set("one", "China Mobile Hong Kong"));
            out.add(c("carrier-none-" + s, 450, scale, "en-US").set("kind", "carrier").set("none", "No SIM"));
            out.add(c("carrier-ar-" + s, 450, scale, "ar-EG").set("kind", "carrier")
                    .set("one", "\u0644\u0627 \u062a\u0648\u062c\u062f \u0634\u0631\u064a\u062d\u0629 \u2022 \u0645\u0643\u0627\u0644\u0645\u0627\u062a \u0627\u0644\u0637\u0648\u0627\u0631\u0626 \u0641\u0642\u0637"));
            out.add(c("carrier-de-" + s, 450, scale, "de-DE").set("kind", "carrier").set("one", "Keine SIM \u2022 Nur Notrufe"));
            out.add(c("shelf-de-" + s, 450, scale, "de-DE").set("kind", "shelf"));
            out.add(c("shelf-ar-" + s, 450, scale, "ar-EG").set("kind", "shelf"));
            out.add(c("shelf-noclear-" + s, 450, scale, "en-US").set("kind", "shelf").set("noclear", 1));
            Case land = c("shelf-land-" + s, 450, scale, "en-US").set("kind", "shelf");
            land.width = 2400; land.height = 1080;
            out.add(land);
        }
        for (int dpi : new int[] {450, 540}) {
            out.add(c("carrier-twolong-" + dpi + "-17", dpi, 1.7f, "en-US").set("kind", "carrier")
                    .set("one", "China Mobile Hong Kong").set("two", "Vodafone Deutschland")
                    // a known limit: two long names beside the icons on a 320 dp screen need a third line
                    .set("limit", dpi == 540 ? 1 : 0));
        }
        return out;
    }

    private static Case c(String name, int dpi, float scale, String locale) {
        Case c = new Case(name);
        c.dpi = dpi; c.fontScale = scale; c.locale = locale;
        return c;
    }

    private int id(String type, String name) {
        int id = context.getResources().getIdentifier(name, type, "com.android.systemui");
        if (id == 0) throw new AssertionError("no " + type + "/" + name);
        return id;
    }

    private int dim(String name) { return context.getResources().getDimensionPixelSize(id("dimen", name)); }

    private TextView text(View root, String name, CharSequence value) {
        TextView t = root.findViewById(id("id", name));
        if (value != null) t.setText(value);
        t.setVisibility(View.VISIBLE);
        return t;
    }

    /** layout_height of one view's tag in an APK layout: -2 wrap_content, else the dimension's px. */
    private int heightOf(String type, String file, String viewId) throws Exception {
        // by path: Robolectric cannot name resources of type "xml"
        XmlResourceParser x = context.getAssets().openXmlResourceParser("res/" + type + "/" + file + ".xml");
        String ns = "http://schemas.android.com/apk/res/android";
        boolean in = false;
        for (int e = x.next(); e != XmlResourceParser.END_DOCUMENT; e = x.next()) {
            if (e != XmlResourceParser.START_TAG) continue;
            if (x.getName().equals("Constraint") || x.getName().equals("include")) {
                in = x.getAttributeResourceValue(ns, "id", 0) == id("id", viewId);
            }
            String h = x.getAttributeValue(ns, "layout_height");
            if (in && h != null) return h.equals("-2") ? -2 : h.startsWith("0.0") ? 0 : 1;
        }
        throw new AssertionError(file + ": no height for " + viewId);
    }

    @Override public View build(Activity activity, FrameLayout window, Case c) throws Exception {
        Context base = new ContextThemeWrapper(activity, activity.getResources()
                .getIdentifier("Theme.SystemUI", "style", "com.android.systemui"));
        context = base;
        watched.clear();
        icons = null;
        float d = c.density();
        LayoutInflater inflater = LayoutInflater.from(context).cloneInContext(context);
        String kind = c.get("kind", "");
        FrameLayout root = new FrameLayout(context);
        root.setClipChildren(false);
        if (kind.equals("carrier")) {
            int height = heightOf("layout", "combined_qs_header", "carrier_group");
            for (String set : new String[] {"large_screen_shade_header_qs", "large_screen_shade_header_qqs"}) {
                if (heightOf("xml", set, "carrier_group") != height) throw new AssertionError(set + " height differs");
            }
            int row = Math.round(24 * d);
            root.setMinimumHeight(row);
            View group = inflater.inflate(id("layout", "shade_carrier_group"), root, false);
            group.setMinimumHeight(dim("large_screen_shade_header_min_height"));
            FrameLayout.LayoutParams p = new FrameLayout.LayoutParams(c.width - Math.round((48 + 98.4f + 8) * d),
                    height == -2 ? -2 : row, Gravity.START | Gravity.CENTER_VERTICAL);
            p.setMarginStart(Math.round(24 * d));
            root.addView(group, p);
            icons = new View(context);
            icons.setBackgroundColor(0xff808080);
            FrameLayout.LayoutParams ip = new FrameLayout.LayoutParams(Math.round(98.4f * d), row,
                    Gravity.END | Gravity.CENTER_VERTICAL);
            ip.setMarginEnd(Math.round(24 * d));
            root.addView(icons, ip);
            if (c.get("none", null) != null) {
                watched.add(text(group, "no_carrier_text", c.get("none", null)));
                group.findViewById(id("id", "carrier1")).setVisibility(View.GONE);
                group.findViewById(id("id", "shade_carrier_divider1")).setVisibility(View.GONE);
                group.findViewById(id("id", "shade_carrier_divider2")).setVisibility(View.GONE);
            } else {
                watched.add(text(group.findViewById(id("id", "carrier1")), "shade_carrier_text", c.get("one", null)));
                boolean two = c.get("two", null) != null;
                if (two) {
                    group.findViewById(id("id", "carrier2")).setVisibility(View.VISIBLE);
                    watched.add(text(group.findViewById(id("id", "carrier2")), "shade_carrier_text", c.get("two", null)));
                }
                group.findViewById(id("id", "shade_carrier_divider1")).setVisibility(two ? View.VISIBLE : View.GONE);
                group.findViewById(id("id", "shade_carrier_divider2")).setVisibility(View.GONE);
            }
            window.addView(root, new FrameLayout.LayoutParams(c.width, -2));
        } else if (kind.equals("shelf")) {
            View shelf = inflater.inflate(id("layout", "sec_status_bar_notification_shelf"), root, false);
            View area = shelf.findViewById(id("id", "notification_shelf_text_area"));
            // NotificationShelfManager: the buttons get the text area height, the area that plus its own paddings
            int tall = dim("sec_notification_shelf_text_area_height");
            area.getLayoutParams().height = tall + area.getPaddingTop() + area.getPaddingBottom();
            // NotificationShelfManager: FontSizeUtils.updateFontSize(button, bottom_bar_button_text_size, 0.8, 1.3)
            float size = dim("bottom_bar_button_text_size") * Math.max(0.8f, Math.min(1.3f, c.fontScale));
            for (String name : new String[] {"noti_setting", "clear_all"}) {
                TextView t = shelf.findViewById(id("id", name));
                t.setTextSize(TypedValue.COMPLEX_UNIT_PX, size);
                t.getLayoutParams().height = tall;
                t.setTextColor(0xff000000);   // the pictures resolve a light button under white text
                if (name.equals("clear_all") && c.num("noclear", 0) == 1) t.setVisibility(View.GONE);
                else watched.add(t);
            }
            root.addView(shelf, new FrameLayout.LayoutParams(c.width - Math.round(22 * d), dim("sec_notification_shelf_height")));
            window.addView(root, new FrameLayout.LayoutParams(c.width, -2));
        } else {
            TextView date = (TextView) inflater.inflate(id("layout", "sec_qs_panel_date"), root, false);
            date.setText(c.get("one", ""));
            watched.add(date);
            // Compose gives the date what the clock and the four buttons leave: 169 px on a 320 dp phone
            int room = Math.round((c.width / d - 270) * d);
            root.addView(date, new FrameLayout.LayoutParams(-2, -2));
            window.addView(root, new FrameLayout.LayoutParams(room, -2));
        }
        return root;
    }

    @Override public List<String> check(View view, Case c, ShotCanvas drawn) {
        List<String> faults = new ArrayList<>();
        for (View v : watched) {
            TextView t = (TextView) v;
            Layout l = t.getLayout();
            if (l == null) { faults.add("not laid out: " + t.getText()); continue; }
            for (int i = 0; i < l.getLineCount(); i++) {
                if (c.num("limit", 0) == 0 && l.getEllipsisCount(i) > 0) faults.add("cut with dots: " + t.getText());
            }
            if (l.getLineEnd(l.getLineCount() - 1) < t.getText().length()) faults.add("text left out: " + t.getText());
            if (c.num("limit", 0) == 1 && l.getLineCount() != 2) faults.add("limit case no longer on two lines: " + t.getText());
            if (l.getLineCount() > 2) faults.add("more than two lines: " + t.getText());
            if (l.getHeight() > t.getHeight() - t.getCompoundPaddingTop() - t.getCompoundPaddingBottom()) {
                faults.add("cut at the bottom: " + t.getText() + " " + l.getHeight() + " in " + t.getHeight());
            }
            for (View child = t; child != view; child = (View) child.getParent()) {
                ViewGroup parent = (ViewGroup) child.getParent();
                if (child.getTop() < 0 || child.getBottom() > parent.getHeight()) faults.add("outside its parent: " + t.getText());
                if (child.getLeft() < 0 || child.getRight() > parent.getWidth()) faults.add("outside its parent sideways: " + t.getText());
            }
        }
        if (icons != null && (icons.getWidth() != Math.round(98.4f * c.density()) || icons.getVisibility() != View.VISIBLE)) {
            faults.add("status icons changed");
        }
        return faults;
    }

    @Override public String note(View view, Case c) {
        StringBuilder s = new StringBuilder();
        List<View> all = new ArrayList<>(watched);
        if (icons != null) all.add(icons);
        for (View v : all) {
            int[] p = new int[2];
            v.getLocationInWindow(p);
            s.append(p[0]).append(',').append(p[1]).append(' ').append(v.getWidth()).append('x').append(v.getHeight()).append("; ");
        }
        return s.toString();
    }
}
