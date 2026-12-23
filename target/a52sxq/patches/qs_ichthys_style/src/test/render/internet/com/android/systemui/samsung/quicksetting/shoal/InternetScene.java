package com.android.systemui.samsung.quicksetting.shoal;

import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.util.AttributeSet;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import k4.shot.Case;
import k4.shot.Scene;
import k4.shot.ShotCanvas;

import java.util.ArrayList;
import java.util.List;

/**
 * SystemUI's own Internet dialog, inflated from a built SystemUI.apk (internet.sh), filled as InternetAdapter fills
 * it: every row is at least as tall as its lines, its icons stay centred, a one-line row keeps the stock 72dp.
 * Stand-ins: framework ScrollView and LinearLayout for the three androidx containers.
 */
public final class InternetScene implements Scene {
    private static final String LONG = "NOKIA-8D46-11ac 2.4ghz";

    @Override public List<Case> cases() {
        List<Case> out = new ArrayList<>();
        for (String size : new String[] {"10", "13", "17", "20"}) {
            for (boolean port : new boolean[] {true, false}) {
                Case c = new Case("internet-" + size + (port ? "-port" : "-land"));
                c.fontScale = Integer.parseInt(size) / 10f;
                c.night = false;
                if (!port) { c.width = 2400; c.height = 1080; }
                out.add(c);
            }
        }
        return out;
    }

    private static int id(Context x, String type, String name) {
        int id = x.getResources().getIdentifier(name, type, "com.android.systemui");
        if (id == 0) throw new AssertionError("no " + type + " " + name);
        return id;
    }

    private static <T extends View> T find(View in, String name) {
        T v = in.findViewById(id(in.getContext(), "id", name));
        if (v == null) throw new AssertionError("no view " + name);
        return v;
    }

    private static void text(View in, String name, String value) {
        TextView t = find(in, name);
        if (value != null) t.setText(value);
        t.setVisibility(value == null ? View.GONE : View.VISIBLE);
    }

    private static void icon(View in, String name, int drawable) {
        ImageView i = find(in, name);
        i.setImageResource(drawable);
        i.setVisibility(View.VISIBLE);
    }

    @Override public View build(Activity a, FrameLayout window, Case c) throws Exception {
        a.setTheme(id(a, "style", "Theme.SystemUI.Dialog"));
        LayoutInflater inflater = LayoutInflater.from(a).cloneInContext(a);
        inflater.setFactory2(new LayoutInflater.Factory2() {
            @Override public View onCreateView(View parent, String name, Context x, AttributeSet at) {
                if (name.endsWith(".NestedScrollView")) return new ScrollView(x, at);
                if (name.endsWith(".RecyclerView") || name.endsWith(".ConstraintLayout")) {
                    LinearLayout l = new LinearLayout(x, at);
                    l.setOrientation(name.endsWith(".RecyclerView") ? LinearLayout.VERTICAL : LinearLayout.HORIZONTAL);
                    return l;
                }
                return null;
            }
            @Override public View onCreateView(String name, Context x, AttributeSet at) {
                return onCreateView(null, name, x, at);
            }
        });
        View d = inflater.inflate(id(a, "layout", "internet_connectivity_dialog"), null);
        text(d, "internet_dialog_title", "Internet");
        text(d, "internet_dialog_subtitle", "Tap a network to connect");
        find(d, "turn_on_wifi_layout").setVisibility(View.VISIBLE);
        find(d, "mobile_network_layout").setVisibility(View.GONE);
        View connected = find(d, "wifi_connected_layout");
        connected.setVisibility(View.VISIBLE);
        text(connected, "wifi_connected_title", "NOKIA-8D46-11ac");
        text(connected, "wifi_connected_summary", "Connected");
        icon(connected, "wifi_connected_icon", android.R.drawable.ic_menu_compass);
        ViewGroup list = find(d, "wifi_list_layout");
        String[][] rows = {{"Narnia", null}, {LONG, null}, {LONG, "Check password and try again"}};
        for (String[] r : rows) {
            View item = inflater.inflate(id(a, "layout", "internet_list_item"), list, false);
            text(item, "wifi_title", r[0]);
            text(item, "wifi_summary", r[1]);
            icon(item, "wifi_icon", android.R.drawable.ic_menu_compass);
            icon(item, "first_wifi_end_icon", android.R.drawable.ic_lock_lock);
            list.addView(item);
        }
        find(d, "see_all_layout").setVisibility(View.VISIBLE);
        ((android.widget.CompoundButton) find(d, "wifi_toggle")).setChecked(true);
        find(d, "apm_button").setVisibility(View.GONE);       // airplane mode is off
        find(d, "share_wifi_button").setVisibility(View.VISIBLE);
        int wide = c.width < c.height ? c.width - 56 : Math.round(420 * c.density());
        window.addView(d, new FrameLayout.LayoutParams(wide, -2, Gravity.CENTER));
        return d;
    }

    @Override public List<String> check(View d, Case c, ShotCanvas drawn) throws Exception {
        List<String> out = new ArrayList<>();
        int min = d.getResources().getDimensionPixelSize(id(d.getContext(), "dimen", "internet_dialog_wifi_network_height"));
        row(out, "wifi-switch", find(d, "turn_on_wifi_layout"), min, false, "wifi_toggle");
        row(out, "connected", find(d, "wifi_connected_layout"), min, false, "wifi_connected_icon", "wifi_settings_icon");
        ViewGroup list = find(d, "wifi_list_layout");
        for (int i = 0; i < list.getChildCount(); i++) {
            row(out, "network" + i, find(list.getChildAt(i), "wifi_list"), min, i == 0, "wifi_icon", "first_wifi_end_icon");
        }
        // the list, "See all" and the buttons are all inside the scroller's content, so scrolling reaches them
        ScrollView scroll = find(d, "scroll_view");
        View content = scroll.getChildAt(0);
        for (String name : new String[] {"see_all_layout", "share_wifi_button", "done_button"}) {
            View v = find(d, name);
            if (v.getHeight() <= 0 || v.getWidth() <= 0 || bottom(v, content) > content.getHeight()) out.add("UNREACHABLE " + name);
        }
        if (scroll.getHeight() < content.getHeight() && !scroll.canScrollVertically(1)) out.add("NOSCROLL");
        return out;
    }

    private static int top(View v, View in) {
        int y = 0;
        for (View w = v; w != in; w = (View) w.getParent()) y += w.getTop();
        return y;
    }

    private static int bottom(View v, View in) { return top(v, in) + v.getHeight(); }

    private static void row(List<String> out, String what, View row, int min, boolean oneLine, String... icons) {
        texts(out, what, row, row);
        for (String name : icons) {
            View i = find(row, name);
            int off = Math.abs(2 * top(i, row) + i.getHeight() - row.getHeight());
            if (off > 4) out.add("OFFCENTRE " + what + " " + name + " by " + off / 2 + "px");
        }
        if (row.getHeight() < min) out.add("SHORT " + what + " " + row.getHeight() + " < " + min);
        float size = row.getResources().getConfiguration().fontScale;
        if (oneLine && size == 1f && row.getHeight() != min) out.add("GREW " + what + " " + row.getHeight() + " != " + min);
    }

    private static void texts(List<String> out, String what, View v, View row) {
        if (v.getVisibility() != View.VISIBLE) return;
        if (v instanceof TextView && !(v instanceof android.widget.CompoundButton)) {
            TextView t = (TextView) v;
            int need = t.getLayout().getHeight() + t.getCompoundPaddingTop() + t.getCompoundPaddingBottom();
            if (t.getHeight() < need || top(t, row) < 0 || bottom(t, row) > row.getHeight()) {
                out.add("CUT " + what + " \"" + t.getText() + "\" lines " + t.getLineCount() + " need " + need + " at "
                        + top(t, row) + ".." + bottom(t, row) + " in row " + row.getHeight());
            }
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) texts(out, what, g.getChildAt(i), row);
        }
    }
}
