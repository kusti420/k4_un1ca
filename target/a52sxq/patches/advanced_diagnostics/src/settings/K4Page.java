package com.samsung.android.settings.extended.ui;

import android.app.Activity;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * One UI look for the diagnostics page: large title, rounded cards on the page background and rounded buttons.
 * Colours are Settings' own, looked up by name; apply.py stops the build if one of them is gone.
 */
final class K4Page {
    private final Activity host;
    private final boolean night;

    K4Page(Activity host) {
        this.host=host;
        night=(host.getResources().getConfiguration().uiMode & 0x30)==0x20;
    }

    private int dp(int value) { return Math.round(value*host.getResources().getDisplayMetrics().density); }

    private int named(String name) {
        return host.getResources().getColor(
            host.getResources().getIdentifier(name,"color",host.getPackageName()),host.getTheme());
    }

    /** Settings keeps these as a light and a dark resource. */
    private int color(String name) { return named(name+(night ? "_dark" : "_light")); }

    int background() { return named("sec_widget_round_and_bgcolor"); }
    int accent() { return color("sesl_primary_color"); }

    private GradientDrawable shape(int fill) {
        GradientDrawable shape=new GradientDrawable();
        shape.setColor(fill);
        shape.setCornerRadius(dp(26));
        return shape;
    }

    private LinearLayout.LayoutParams wide(int top, int bottom, int side) {
        LinearLayout.LayoutParams params=new LinearLayout.LayoutParams(-1,-2);
        params.setMargins(dp(side),dp(top),dp(side),dp(bottom));
        return params;
    }

    /** The expanded One UI title. It stops growing at 1.3 so a long word is never split. */
    void title(LinearLayout list, String text) {
        TextView v=new TextView(host);
        v.setText(text);
        v.setTextSize(TypedValue.COMPLEX_UNIT_DIP,30*Math.min(1.3f,host.getResources().getConfiguration().fontScale));
        v.setTextColor(color("sesl_primary_text_color"));
        v.setTypeface(Typeface.DEFAULT_BOLD);
        v.setGravity(Gravity.CENTER);
        v.setPadding(dp(8),dp(12),dp(8),dp(20));
        list.addView(v,wide(0,0,0));
    }

    /** The name of a group of cards, as Settings writes a list category. */
    void category(LinearLayout list, String text) {
        TextView v=text(list,text,14,false);
        v.setTypeface(Typeface.DEFAULT_BOLD);
        v.setTextColor(color("sesl_secondary_text_color"));
        v.setPadding(dp(24),0,dp(24),dp(8));
    }

    LinearLayout card(LinearLayout list) {
        LinearLayout card=new LinearLayout(host);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(shape(color("sesl_background_color")));
        card.setPadding(dp(20),dp(6),dp(20),dp(6));
        list.addView(card,wide(0,12,0));
        return card;
    }

    TextView text(LinearLayout parent, String value, int size, boolean secondary) {
        TextView v=new TextView(host);
        v.setTextSize(size);
        v.setText(value);
        v.setTextColor(color(secondary ? "sesl_secondary_text_color" : "sesl_primary_text_color"));
        v.setPadding(0,dp(10),0,dp(10));
        parent.addView(v);
        return v;
    }

    /** The switch row of a card. */
    void row(TextView v) {
        v.setTextColor(states(color("sesl_primary_text_color")));
        v.setPadding(0,dp(10),0,dp(10));
    }

    void divider(LinearLayout parent) {
        View line=new View(host);
        line.setBackground(new ColorDrawable(color("sesl_list_divider_color")));
        parent.addView(line,new LinearLayout.LayoutParams(-1,1));
    }

    /** A One UI contained button. A long label wraps, and the button grows with it. */
    void button(LinearLayout list, Button button, boolean primary) {
        int fill=primary ? color("sesl_primary_dark_color") : color("sesl_background_color");
        int ink=primary ? 0xffffffff : color("sesl_primary_text_color");
        GradientDrawable shape=shape(fill);
        shape.setColor(states(fill));
        button.setBackground(new RippleDrawable(ColorStateList.valueOf(0x33808080),shape,null));
        button.setTextColor(states(ink));
        button.setTextSize(16);
        button.setTypeface(Typeface.DEFAULT_BOLD);
        button.setAllCaps(false);
        button.setStateListAnimator(null);
        button.setMinHeight(dp(52));
        // DeviceDefault's button ends after two lines: the clear button's "delete" was cut off.
        button.setMaxLines(Integer.MAX_VALUE);
        button.setEllipsize(null);
        button.setPadding(dp(20),dp(12),dp(20),dp(12));
        list.addView(button,wide(0,12,12));
    }

    /** The progress line between two buttons: their side margin, and their gap above and below. */
    void progress(LinearLayout list, View bar) {
        list.addView(bar,wide(0,12,12));
    }

    /** The same colour at 40 % while the button is disabled. */
    private static ColorStateList states(int color) {
        return new ColorStateList(new int[][]{{-android.R.attr.state_enabled},{}},
            new int[]{(color & 0x00ffffff) | 0x66000000,color});
    }

    void window(LinearLayout list) {
        host.getWindow().setBackgroundDrawable(new ColorDrawable(background()));
        if (host.getActionBar()==null) return;
        host.getActionBar().setDisplayShowTitleEnabled(false);
        host.getActionBar().setElevation(0);
        host.getActionBar().setBackgroundDrawable(new ColorDrawable(background()));
    }
}
