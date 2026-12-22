package org.ichthys.abyss;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.pm.PackageManager;
import android.content.res.XmlResourceParser;
import android.graphics.Insets;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.os.UserManager;
import android.text.format.DateUtils;
import android.view.Gravity;
import android.view.WindowInsets;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.io.File;
import android.text.format.DateFormat;
import java.text.NumberFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/** Same owner-only ledger, interval and effective percentage rate as Device Care. */
public final class BatteryActivity extends Activity {
    private static final String CARE = "com.samsung.android.lool";
    private BatteryPeriod period;
    private LinearLayout body;
    private ScrollView scroll;
    private Context samsung;
    private int pad;
    private long selected;
    private boolean skipped, design, capped;
    private int rowStyle, cardColor;
    private double scale;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        if (!getSystemService(UserManager.class).isSystemUser()) {
            finish();
            return;
        }
        selected = state == null ? 0 : state.getLong("selected");
        long from = getIntent().getLongExtra("start_ms", 0);
        long until = getIntent().getLongExtra("end_ms", Long.MAX_VALUE);
        // Same 4500 mAh design fallback as energy.rs for older callers without Samsung stats.
        scale = getIntent().getDoubleExtra("percent_per_mah", Double.NaN);
        capped = getIntent().getBooleanExtra("share_capped", false);
        design = getIntent().getBooleanExtra("design_estimate", false);
        if (!Double.isFinite(scale) || scale < 0) {
            scale = 1.0 / 45;
            design = true;
        }
        try {
            samsung = createPackageContext(CARE, 0); // Resources only, no foreign code.
        } catch (PackageManager.NameNotFoundException | SecurityException ignored) {}
        loadLayout();
        pad = dim("winset_activity_margin_horizontal", 20);
        scroll = new ScrollView(this);
        int direction = android.text.TextUtils.getLayoutDirectionFromLocale(
                getResources().getConfiguration().getLocales().get(0));
        scroll.setLayoutDirection(direction);
        scroll.setOnApplyWindowInsetsListener((v, w) -> {
            Insets i = w.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
            v.setPadding(i.left, i.top, i.right, i.bottom);
            return w;
        });
        body = new LinearLayout(this);
        body.setLayoutDirection(direction);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setPadding(pad, pad, pad, pad);
        scroll.addView(body);
        setContentView(scroll);
        header();
        note(R.string.zzzz_energy_loading);
        new Thread(() -> load(from, until), "AbyssEnergy").start();
    }

    @Override protected void onSaveInstanceState(Bundle out) {
        out.putLong("selected", selected);
        super.onSaveInstanceState(out);
    }

    private void load(long from, long until) {
        List<BatterySession> records = new ArrayList<>();
        boolean partial = BatterySession.read(new File("/data/misc/abyss/out"), Enter.state(), records);
        BatteryPeriod result = BatteryPeriod.of(records, from, until);
        runOnUiThread(() -> {
            if (isFinishing() || isDestroyed()) return;
            if (getIntent().getDoubleExtra("expected_mah", result.total) != result.total
                    || getIntent().getLongExtra("expected_duration_ms", result.duration) != result.duration) {
                body.removeAllViews();
                header();
                note(R.string.zzzz_energy_skipped);
                return;
            }
            skipped = partial || result.invalid;
            period = result;
            if (period.total * scale > 100) {
                scale = 100 / period.total;
                capped = true;
            }
            int index = 0;
            for (int i = 0; i < period.entries.size(); i++)
                if (period.entries.get(i).start == selected) { index = i + 1; break; }
            show(index);
        });
    }

    // Read the stock row template once. Do not inflate the whole fragment, which
    // needs Samsung custom classes and includes unrelated controls and listeners.
    private void loadLayout() {
        cardColor = getColor(R.color.abyss_card);
        if (samsung == null) return;
        try {
            android.content.res.Resources res = samsung.getResources();
            int color = res.getIdentifier("winset_content_background_color_theme", "color", CARE);
            if (color != 0) cardColor = samsung.getColor(color);
            int layout = res.getIdentifier("app_usage_detail_fragment", "layout", CARE);
            int item = res.getIdentifier("AppUsageDetailContainerStyle.Item", "style", CARE);
            if (layout == 0 || item == 0) return;
            try (XmlResourceParser xml = res.getLayout(layout)) {
                for (int event = xml.next(); event != XmlResourceParser.END_DOCUMENT; event = xml.next()) {
                    if (event == XmlResourceParser.START_TAG && "RelativeLayout".equals(xml.getName())
                            && xml.getStyleAttribute() == item) {
                        rowStyle = item;
                        break;
                    }
                }
            }
        } catch (RuntimeException | java.io.IOException | org.xmlpull.v1.XmlPullParserException ignored) {
            // Different or updated Device Care layout. Use the local dimensions.
        }
    }

    private int dim(String name, int fallback) {
        if (samsung != null) {
            int id = samsung.getResources().getIdentifier(name, "dimen", CARE);
            if (id != 0) return samsung.getResources().getDimensionPixelSize(id);
        }
        return Math.round(fallback * getResources().getDisplayMetrics().density);
    }

    // Use the stock app_usage_detail_fragment item styles without loading Samsung custom views.
    private TextView label(String value, String style, int sp) {
        TextView v = new TextView(this);
        v.setTextSize(sp);
        if (samsung != null) {
            int id = samsung.getResources().getIdentifier(style, "style", CARE);
            if (id != 0) {
                try { v = new TextView(samsung, null, 0, id); }
                catch (RuntimeException unavailable) { /* Resource overlay without the stock theme. */ }
            }
        }
        v.setText(value);
        v.setMaxLines(Integer.MAX_VALUE);
        v.setEllipsize(null);
        return v;
    }

    private void note(int id) { note(getString(id)); }

    private void note(String value) {
        TextView v = label(value, "AppUsageDetailItemKeyTextStyle", 13);
        v.setPadding(0, pad / 4, 0, pad / 4);
        body.addView(v);
    }

    private void header() {
        Button back = new Button(this, null, android.R.attr.borderlessButtonStyle);
        back.setText(R.string.navigate_up);
        back.setOnClickListener(v -> finish());
        body.addView(back, -2, -2);
        TextView title = label(getString(R.string.zzzz_energy_title), "SMWinset.List.Text", 22);
        android.graphics.drawable.Drawable icon = getDrawable(R.drawable.ic_abyss);
        int size = dim("app_usage_detail_category_container_min_height", 40);
        icon.setBounds(0, 0, size, size);
        title.setCompoundDrawablesRelative(icon, null, null, null);
        title.setCompoundDrawablePadding(pad / 2);
        title.setGravity(Gravity.CENTER_VERTICAL);
        title.setAccessibilityHeading(true);
        title.setPadding(0, pad / 2, 0, pad);
        body.addView(title);
    }

    private static String time(double ms) {
        return DateUtils.formatElapsedTime((long) ms / 1000);
    }

    private String title(BatteryPeriod s) {
        String name = s == period ? getString(R.string.zzzzzz_energy_period)
                : DateFormat.getMediumDateFormat(this).format(new Date(s.start)) + "  "
                + DateFormat.format(DateFormat.getBestDateTimePattern(getResources().getConfiguration()
                        .getLocales().get(0), DateFormat.is24HourFormat(this) ? "Hms" : "hms"), s.start);
        return name + "  ·  " + time(s.duration)
                + (s.crashed ? "  ·  " + getString(R.string.zzzz_energy_partial) : "");
    }

    private static String percent(long tenths) {
        NumberFormat f = NumberFormat.getPercentInstance();
        f.setMinimumFractionDigits(1);
        f.setMaximumFractionDigits(1);
        return f.format(tenths / 1000.0);
    }

    private void show(int index) {
        body.removeAllViews();
        scroll.scrollTo(0, 0);
        header();
        if (skipped) note(R.string.zzzz_energy_skipped);
        if (period.entries.isEmpty()) {
            note(R.string.zzzz_energy_empty);
            return;
        }
        BatteryPeriod s = index == 0 ? period : period.entries.get(index - 1);
        selected = index == 0 ? 0 : s.start;
        Button picker = new Button(this);
        picker.setAllCaps(false);
        picker.setContentDescription(title(s));
        picker.setSingleLine(false);
        picker.setText(title(s) + "  ▾");
        picker.setOnClickListener(v -> {
            String[] labels = new String[period.entries.size() + 1];
            labels[0] = title(period);
            for (int i = 1; i < labels.length; i++) labels[i] = title(period.entries.get(i - 1));
            new AlertDialog.Builder(this).setTitle(getString(R.string.zzzz_energy_choose))
                    .setSingleChoiceItems(labels, index, (d, which) -> {
                        d.dismiss();
                        show(which);
                    }).show();
        });
        body.addView(picker);
        TextView total = new TextView(this);
        total.setTextSize(30);
        total.setText(s.unavailable ? getString(R.string.zzzz_energy_unavailable) : percent(Math.round(s.total * scale * 10)));
        body.addView(total);
        if (!s.unavailable) note(String.format("%.1f mAh", Math.round(s.total * 10) / 10.0));
        if (s.crashed) note(R.string.zzzz_energy_interrupted);
        if (s.clipped) note(R.string.zzzzzz_energy_prorated);
        if (s.unavailable) {
            if (s.charging > 0) note(getString(R.string.zzzz_energy_charging, time(s.charging)));
            return;
        }
        if (s.partial) note(R.string.zzzzzz_energy_zpartial);
        else if (s.mixed) note(R.string.zzzzzz_energy_zmixed);
        else note(s.coarse ? R.string.zzzz_energy_estimated : R.string.zzzz_energy_measured);
        if (capped) note(R.string.zzzzzz_energy_zlimit);
        if (design) note(R.string.zzzzzz_energy_zdesign);
        if (s.charging > 0) note(getString(R.string.zzzz_energy_charging, time(s.charging)));
        if (s.total == 0) {
            if (!s.partial) note(R.string.zzzz_energy_no_discharge);
            return;
        }
        TextView heading = label(getString(R.string.zzzz_energy_share), "AppUsageDetailCategoryTextStyle", 14);
        heading.setAccessibilityHeading(true);
        heading.setPadding(0, pad, 0, pad / 2);
        body.addView(heading);
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(cardColor);
        bg.setCornerRadius(pad);
        card.setBackground(bg);
        card.setPadding(0, pad / 2, 0, pad / 2);
        body.addView(card);
        String mobile = getString(R.string.zzzz_energy_mobile);
        String[] names = {getString(R.string.zzzz_energy_screen), getString(R.string.zzzz_energy_audio),
                "Bluetooth", "4G", "5G", mobile + " · " + getString(R.string.zzzz_energy_other),
                mobile, "Wi-Fi", getString(R.string.zzzz_energy_cpu), getString(R.string.zzzz_energy_standby),
                getString(R.string.zzzz_energy_other)};
        int[] shares = s.tenths(scale), amounts = s.tenths(1);
        for (int i = 0; i < names.length; i++) {
            if (shares[i] == 0 && amounts[i] == 0) continue;
            row(card, names[i], shares[i], amounts[i], s.ms[i]);
        }
        if (s.mah[3] + s.mah[4] + s.mah[5] > 0) note(R.string.zzzz_energy_radio_note);
        if (s.mah[6] > 0) note(R.string.zzzz_energy_no_split);
        if (s.mah[10] > 0) note(R.string.zzzz_energy_unavailable);
        note(R.string.zzzz_energy_times);
    }

    private void row(LinearLayout card, String name, int share, int amount, double ms) {
        LinearLayout line;
        try {
            line = rowStyle == 0 ? new LinearLayout(this) : new LinearLayout(samsung, null, 0, rowStyle);
        } catch (RuntimeException unavailable) {
            line = new LinearLayout(this);
        }
        line.setScreenReaderFocusable(true);
        boolean stack = getResources().getConfiguration().fontScale >= 1.3f
                || getResources().getConfiguration().screenWidthDp < 360;
        line.setOrientation(stack ? LinearLayout.VERTICAL : LinearLayout.HORIZONTAL);
        line.setGravity(Gravity.CENTER_VERTICAL);
        line.setMinimumHeight(dim("app_usage_detail_item_container_min_height", 32));
        line.setPadding(pad, pad / 3, pad, pad / 3);
        TextView key = label(name + (ms > 0 ? "\n" + time(ms) : ""), "AppUsageDetailItemKeyTextStyle", 13);
        if (stack) line.addView(key);
        else line.addView(key, new LinearLayout.LayoutParams(0, -2, 1));
        LinearLayout values = new LinearLayout(this);
        values.setOrientation(LinearLayout.VERTICAL);
        values.setGravity(stack ? Gravity.START : Gravity.END);
        values.addView(label(percent(share), "AppUsageDetailItemValueTextStyle", 15), -2, -2);
        values.addView(label(String.format("%.1f mAh", amount / 10.0), "AppUsageDetailItemKeyTextStyle", 13), -2, -2);
        line.addView(values, -2, -2);
        card.addView(line);
    }
}
