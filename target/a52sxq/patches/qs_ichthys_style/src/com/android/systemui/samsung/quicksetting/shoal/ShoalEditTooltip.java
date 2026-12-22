package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.PopupWindow;
import android.widget.TextView;

/**
 * The Edit button's first-run tooltip (EditModeButton.kt:102-166, EditModeButtonViewModel.kt:85-107, :146): two
 * seconds after Quick Settings opens with an Edit button on screen, a rounded bubble ("qs_edit_mode_tooltip", 16 dp
 * corners, 8 / 12 dp padding, at most two lines) next to it. It goes with a tap on it or on Edit, or when Quick Settings
 * closes, and is then remembered (QSPreferencesInteractor.setEditTooltipShown) in SystemUI's own device-protected
 * preferences, never in a setting another app could read. A PopupWindow of the shade window. Main thread; guarded.
 */
final class ShoalEditTooltip {
    static final long DELAY_MS = 2000L;
    private static final String PREFS = "shoal_edit", KEY = "edit_tooltip_shown";

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static PopupWindow shown;
    private static Runnable pending;

    private ShoalEditTooltip() {}

    private static SharedPreferences prefs(Context c) {
        return c.createDeviceProtectedStorageContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    /** ShoalPanelView.setListening: open = maybe show it in two seconds; closed = it goes. */
    static void panelListening(ShoalPanelView panel, boolean on, View... anchors) {
        try {
            if (!on) {
                dismiss(shown != null);
                return;
            }
            if (prefs(panel.getContext()).getBoolean(KEY, false) || pending != null || shown != null) return;
            pending = () -> {
                pending = null;
                try {
                    for (View a : anchors) {
                        if (a != null && a.isAttachedToWindow() && a.isShown() && a.getWidth() > 0) {
                            show(panel.getContext(), a);
                            return;
                        }
                    }
                } catch (Throwable t) {
                    Log.w(ShoalQs.TAG, "edit tooltip", t);
                }
            };
            MAIN.postDelayed(pending, DELAY_MS);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "edit tooltip", t);
        }
    }

    private static void show(Context c, View anchor) {
        float d = c.getResources().getDisplayMetrics().density;
        TextView text = new TextView(c);
        CharSequence s = ShoalPanelLabels.text("Tap to edit tiles");
        int id = c.getResources().getIdentifier("qs_edit_mode_tooltip", "string", c.getPackageName());
        if (id != 0) s = c.getString(id);
        text.setText(s);
        text.setMaxLines(2);
        text.setGravity(Gravity.CENTER);
        text.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        text.setTypeface(ShoalTheme.text(500));
        text.setMaxWidth(Math.round(240 * d));
        text.setPadding(Math.round(8 * d), Math.round(12 * d), Math.round(8 * d), Math.round(12 * d));
        // MaterialTheme tertiary / onTertiary
        int tertiary = 0xFF7D5260, onTertiary = 0xFFFFFFFF;
        try {
            tertiary = c.getColor(android.R.color.system_accent3_600);
            onTertiary = c.getColor(android.R.color.system_accent3_10);
        } catch (Throwable ignored) {
        }
        GradientDrawable g = new GradientDrawable();
        g.setCornerRadius(16 * d);
        g.setColor(tertiary);
        text.setBackground(g);
        text.setTextColor(onTertiary);
        PopupWindow w = new PopupWindow(text, android.view.ViewGroup.LayoutParams.WRAP_CONTENT,
                android.view.ViewGroup.LayoutParams.WRAP_CONTENT, false);
        w.setOutsideTouchable(true);
        w.setElevation(3 * d);
        w.setOnDismissListener(() -> {
            if (shown == w) {
                shown = null;
                remember(c);
            }
        });
        text.setOnClickListener(v -> dismiss(true));
        text.measure(View.MeasureSpec.UNSPECIFIED, View.MeasureSpec.UNSPECIFIED);
        // above the button, centred on it
        int x = (anchor.getWidth() - text.getMeasuredWidth()) / 2;
        int y = -anchor.getHeight() - text.getMeasuredHeight() - Math.round(8 * d);
        shown = w;
        w.showAsDropDown(anchor, x, y, Gravity.TOP | Gravity.START);
    }

    private static void remember(Context c) {
        try {
            prefs(c).edit().putBoolean(KEY, true).apply();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "edit tooltip remember", t);
        }
    }

    /** It goes (and, when it was on screen, is remembered); a pending one is cancelled. */
    static void dismiss(boolean remember) {
        if (pending != null) {
            MAIN.removeCallbacks(pending);
            pending = null;
        }
        PopupWindow w = shown;
        if (w == null) return;
        try {
            w.dismiss();       // the dismiss listener remembers it
        } catch (Throwable ignored) {
            shown = null;
        }
    }
}
