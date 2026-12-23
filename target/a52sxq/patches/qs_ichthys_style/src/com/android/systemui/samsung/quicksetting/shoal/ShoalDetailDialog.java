package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;

import com.android.systemui.plugins.ActivityStarter;
import com.android.systemui.plugins.qs.DetailAdapter;
import com.android.systemui.plugins.qs.QSTile;
import com.android.systemui.statusbar.phone.SystemUIDialog;

/**
 * A tile's One UI detail view (its DetailAdapter's createDetailView: the device / network list Samsung's legacy detail
 * panel shows) in a SystemUI dialog over the shade, laid out like IchthysOS's Bluetooth dialog
 * (BluetoothDetailsContentManager / bluetooth_tile_dialog): title, the on/off row, the list, then Settings and Done.
 * Used where One UI has no AOSP dialog of the reference's (Bluetooth: no BluetoothDetailsContentViewModel). While it
 * shows the tile listens for details (setDetailListening), as Samsung's SecQSDetail does, and the switch follows the
 * tile. Everything is guarded: false = nothing shown.
 * <p>
 * The window is dark in both themes: Samsung's detail views are drawn for its dark panel, their text colours are
 * near white with no light variant, so on a light dialog they cannot be read.
 */
final class ShoalDetailDialog implements QSTile.Callback {
    private static ShoalDetailDialog current;

    private final QSTile tile;
    private final DetailAdapter adapter;
    private final SystemUIDialog dialog;
    private final Switch toggle;
    private final TextView toggleLabel;
    private final Handler main = new Handler(Looper.getMainLooper());
    private boolean syncing;

    static boolean show(View from, QSTile tile) {
        try {
            DetailAdapter adapter = tile.getDetailAdapter();
            if (adapter == null) return false;
            if (!tile.isDetailAvailable()) {
                // as Samsung's panel: the tile's own message (e.g. the torch while the camera holds it)
                tile.doDetailUnavailableAction();
                return true;
            }
            if (current != null) current.dismiss();
            ShoalDetailDialog d = new ShoalDetailDialog(from, tile, adapter);
            current = d;
            d.dialog.show();
            Log.i(ShoalQs.TAG, "detail dialog " + tile.getTileSpec());
            return true;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "detail dialog " + tile.getTileSpec(), t);
            return false;
        }
    }

    private ShoalDetailDialog(View from, QSTile tile, DetailAdapter adapter) {
        Context c = from.getContext();
        this.tile = tile;
        this.adapter = adapter;
        int theme = c.getResources().getIdentifier("Theme.SystemUI.Dialog", "style", c.getPackageName());
        Configuration night = new Configuration();
        night.uiMode = (c.getResources().getConfiguration().uiMode & ~Configuration.UI_MODE_NIGHT_MASK)
                | Configuration.UI_MODE_NIGHT_YES;
        ContextThemeWrapper dark = new ContextThemeWrapper(c, 0);
        dark.applyOverrideConfiguration(night);
        dialog = new SystemUIDialog(dark, theme, true);
        Context dc = dialog.getContext();
        CharSequence title = adapter.getTitle();
        dialog.setTitle(title != null ? title : tile.getTileLabel());

        LinearLayout row = new LinearLayout(dc);
        LinearLayout column = new LinearLayout(dc) {
            @Override
            protected void onMeasure(int w, int h) {
                float density = getResources().getDisplayMetrics().density;
                int pad = Math.round(24 * density);
                setPadding(pad, Math.round(8 * density), pad, 0);
                int min = Math.round(56 * density);
                if (row.getMinimumHeight() != min) row.setMinimumHeight(min);
                super.onMeasure(w, h);
            }
        };
        column.setOrientation(LinearLayout.VERTICAL);
        ShoalDialogKit.onScreenChange(column, () -> {
            if (current == this && dialog.isShowing()) show(from, tile);
        });

        // the on/off row (BluetoothTileDialog's "Use Bluetooth" row): Samsung's detail header switch
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        toggleLabel = new TextView(dc);
        toggleLabel.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16f);
        row.addView(toggleLabel, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        toggle = new Switch(dc);
        // the text beside it only says On or Off: the switch needs the name of what it turns on
        toggle.setContentDescription(title != null ? title : tile.getTileLabel());
        row.addView(toggle, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        row.setOnClickListener(v -> toggle.toggle());
        column.addView(row, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        toggle.setOnCheckedChangeListener((b, on) -> {
            if (syncing) return;
            try {
                adapter.setToggleState(on);
            } catch (Throwable t) {
                Log.e(ShoalQs.TAG, "detail dialog: toggle", t);
            }
            label(on);
        });

        // the list, scrolling inside at most 60 % of the screen (the reference dialog's list scrolls the same way)
        FrameLayout holder = new FrameLayout(dc);
        View content = adapter.createDetailView(dc, null, holder);
        if (content != null) {
            if (content.getParent() == null) holder.addView(content);
            ScrollView scroll = new ScrollView(dc) {
                @Override
                protected void onMeasure(int w, int h) {
                    int max = ShoalLayout.detailHeight(getResources().getDisplayMetrics().heightPixels);
                    // what the dialog has left after its title and buttons is the tighter limit at large sizes
                    if (View.MeasureSpec.getMode(h) != View.MeasureSpec.UNSPECIFIED) {
                        int left = View.MeasureSpec.getSize(h);
                        // AlertDialog keeps room for one row of buttons only: where the two stack, leave the
                        // second its row, or it ends up below the dialog's edge
                        View more = dialog.getButton(DialogInterface.BUTTON_NEUTRAL);
                        View done = dialog.getButton(DialogInterface.BUTTON_POSITIVE);
                        if (more != null && done != null
                                && more.getMeasuredWidth() + done.getMeasuredWidth() > View.MeasureSpec.getSize(w))
                            left = Math.max(left - more.getMeasuredHeight(), more.getMeasuredHeight());
                        max = Math.min(max, left);
                    }
                    super.onMeasure(w, View.MeasureSpec.makeMeasureSpec(max, View.MeasureSpec.AT_MOST));
                }
            };
            scroll.addView(holder);
            column.addView(scroll, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
        }
        dialog.setView(column);

        Intent settings = adapter.getSettingsIntent();
        if (settings != null) {
            // (SystemUI's quick_settings_more_settings is English only; this one is translated)
            dialog.setButton(DialogInterface.BUTTON_NEUTRAL, text(dc, adapter.getSettingsText(), "notification_more_settings",
                    "Settings"), (d, w) -> openSettings(settings));
        }
        dialog.setButton(DialogInterface.BUTTON_POSITIVE, text(dc, adapter.getDoneText(), "quick_settings_done", "Done"),
                (d, w) -> dismiss());
        dialog.setOnShowListener(d -> {
            try {
                tile.setDetailListening(true);
                tile.addCallback(this);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "detail dialog: listen", t);
            }
            sync();
        });
        dialog.setOnDismissListener(d -> {
            try {
                tile.removeCallback(this);
                tile.setDetailListening(false);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "detail dialog: stop listening", t);
            }
            if (current == this) current = null;
        });
        sync();
    }

    private static CharSequence text(Context c, int res, String name, String fallback) {
        try {
            if (res != 0) return c.getString(res);
        } catch (Throwable ignored) {
        }
        try {
            int id = c.getResources().getIdentifier(name, "string", c.getPackageName());
            if (id != 0) return c.getString(id);
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    private void openSettings(Intent intent) {
        ActivityStarter starter = ShoalTileActions.starter(tile);
        try {
            if (starter != null) starter.postStartActivityDismissingKeyguard(intent, 0);
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "detail dialog: settings", t);
        }
        dismiss();
    }

    private void label(boolean on) {
        Context c = dialog.getContext();
        toggleLabel.setText(text(c, 0, on ? "switch_bar_on" : "switch_bar_off", on ? "On" : "Off"));
    }

    /** The switch shows the adapter's state (null = no switch: the detail has no on/off). */
    private void sync() {
        try {
            Boolean on = adapter.getToggleState();
            View row = (View) toggle.getParent();
            if (on == null) {
                row.setVisibility(View.GONE);
                return;
            }
            row.setVisibility(View.VISIBLE);
            syncing = true;
            toggle.setChecked(on);
            toggle.setEnabled(adapter.getToggleEnabled());
            syncing = false;
            label(on);
        } catch (Throwable t) {
            syncing = false;
            Log.w(ShoalQs.TAG, "detail dialog: sync", t);
        }
    }

    @Override
    public void onStateChanged(QSTile.State state) {
        main.post(this::sync);
    }

    private void dismiss() {
        try {
            dialog.dismiss();
        } catch (Throwable ignored) {
        }
    }
}
