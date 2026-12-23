package com.android.systemui.samsung.quicksetting.shoal;

import android.content.ComponentName;
import android.content.ContentResolver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.database.ContentObserver;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.UserHandle;
import android.provider.Settings;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;

import com.android.systemui.plugins.ActivityStarter;
import com.android.systemui.plugins.qs.QSTile;
import com.android.systemui.statusbar.phone.SystemUIDialog;

/**
 * IchthysOS's Night Light and Extra dim long-press dialogs (NightLightDialogDelegate.kt, ExtraDimDialogDelegate.kt,
 * IchthysNightLightController.kt, IchthysExtraDimController.kt), which One UI's SystemUI does not have, as SystemUI
 * dialogs over the shade, on One UI's own settings:
 * <ul>
 * <li>Night Light = One UI's Eye comfort shield (Samsung has no AOSP night display: its tile list has BlueLightFilter,
 * not "night"). Settings.System blue_light_filter (on), blue_light_filter_scheduled (Custom owner, including Always),
 * blue_light_filter_adaptive_mode (0 = custom, the one the slider sets), blue_light_filter_opacity (0..10, what One UI's
 * Eye comfort slider writes, EyeComfortSeekBarPreference). On / off go through the tile's own click (BlueLightFilterTile
 * .handleClick: Knox, keyguard and location checks, then setMode + BlueLightFilterService), Scheduled activates the saved window
 * or opens Samsung Settings. Rows: Off / On / Scheduled, the slider ("Color
 * temperature" in the reference: here the Eye comfort strength), "Schedule settings", Done. Dragging while off previews
 * (turns it on) and turns it off again when the dialog closes, as the reference.</li>
 * <li>Extra dim = AOSP's, which One UI keeps (ReduceBrightColorsTile: Settings.Secure reduce_bright_colors_activated).
 * Rows: on / off, Intensity 0..100 % (100 - reduce_bright_colors_level, Dimmer / Brighter; dragging while off turns it
 * on), Keep on after restart (reduce_bright_colors_persist_across_reboots), Hold volume keys to toggle (the accessibility
 * hardware shortcut for the Extra dim component), "Extra dim settings", Done.</li>
 * </ul>
 * Both follow their keys while open (ContentObserver). Everything is guarded: false = nothing shown.
 */
final class ShoalColorDialogs {
    private ShoalColorDialogs() {}

    // Eye comfort shield (SettingsHelper.smali:1795-1870)
    static final String EC_ON = "blue_light_filter", EC_SCHEDULED = "blue_light_filter_scheduled",
            EC_TYPE = "blue_light_filter_type", EC_ADAPTIVE = "blue_light_filter_adaptive_mode", EC_OPACITY = "blue_light_filter_opacity";
    static final int EC_OPACITY_MAX = 10, EC_OPACITY_DEFAULT = 5;
    // Extra dim (Settings.Secure, AOSP)
    static final String RBC_ON = "reduce_bright_colors_activated", RBC_LEVEL = "reduce_bright_colors_level",
            RBC_PERSIST = "reduce_bright_colors_persist_across_reboots";
    static final String SHORTCUT_TARGETS = "accessibility_shortcut_target_service";
    static final String RBC_COMPONENT = "com.android.server.accessibility/ReduceBrightColors";

    private static SystemUIDialog current;

    // --- Eye comfort shield, with or without its tile ------------------------------------------------------------------

    static final String EC_PACKAGE = "com.samsung.android.bluelightfilter";
    static final String EC_SERVICE = EC_PACKAGE + ".BlueLightFilterService";

    /** Whether One UI's Eye comfort shield is on this device (its service package). */
    static boolean eyeComfortAvailable(Context c) {
        try {
            c.getPackageManager().getPackageInfo(EC_PACKAGE, 0);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    static boolean eyeComfortOn(ContentResolver cr) {
        return sys(cr, EC_ON, 0) != 0;
    }

    /** Only an enabled timed profile gets the schedule indicator. */
    static int eyeComfortMode(ContentResolver cr) {
        int type = sys(cr, EC_TYPE, 0);
        return ShoalSteps.nightMode(eyeComfortOn(cr),
                sys(cr, EC_SCHEDULED, 0) == 1 && (type == 1 || type == 2));
    }

    /**
     * On / off: the tile's own click when the tile is there (Knox, keyguard and location checks), else what that
     * click does (BlueLightFilterTile.setMode: blue_light_filter, then BlueLightFilterService with
     * BLUE_LIGHT_FILTER_SERVICE_TYPE 21 = on / 22 = off, for the current user).
     */
    private static boolean eyeComfortSet(View from, QSTile tile, boolean on, Context scoped, ShoalDialogs.DialogUser user,
            boolean preview) {
        return eyeComfortSet(from, tile, on, scoped, user, preview,
                preview && on && tile != null ? new boolean[]{true} : null);
    }

    private static boolean eyeComfortSet(View from, QSTile tile, boolean on, Context scoped,
            ShoalDialogs.DialogUser user, boolean preview, boolean[] owner) {
        ContentResolver cr = scoped.getContentResolver();
        if (!user.active()) return false;
        EyeClick pending = pendingFor(user);
        if (preview && pending != null) {
            if (on || pending.preview == null) return false;
            // Dismissed before the tile ran. Undo only a confirmed preview on this account.
            pending.completion = () -> {
                if (!user.active()) {
                    undoPreview(cr, user, false);
                } else if (ShoalDialogs.eyeReady(user, tile) && sys(cr, EC_ON, -1) == 1) {
                    if (!eyeComfortSet(from, null, false, scoped, user, true)) {
                        Log.w(ShoalQs.TAG, "eye comfort preview stop unconfirmed");
                    }
                }
            };
            return true;
        }
        // A concurrent ON belongs to its writer. Dismissal must not undo it.
        if (eyeComfortOn(cr) == on) return !(preview && on);
        if (!user.active()) return false;
        if (tile != null) {
            return queueEye(from, tile, user, on, owner, () -> {
                // Location approval can remain open after handleClick returns. A later
                // explicit approval belongs to the user, not this drag.
                if (owner != null && (!user.sameAccount() || sys(cr, EC_ON, -1) != 1)) owner[0] = false;
            });
        }
        try {
            // NameValueCache reports a completed provider call even if no setting changed.
            int requested = on ? 1 : 0;
            boolean confirmed = false, launched = false, applied = false;
            boolean lostOwner = false;
            try {
                boolean written = Settings.System.putInt(cr, EC_ON, requested);
                lostOwner = !user.active();
                if (!written || lostOwner || sys(cr, EC_ON, -1) != requested) return false;
                lostOwner = !user.active();
                if (lostOwner) return false;
                confirmed = true;
                launched = dispatchEye(scoped, user, on);
                if (!launched) Log.w(ShoalQs.TAG, "eye comfort service did not start");
                lostOwner = lostOwner || !user.active();
                applied = launched && !lostOwner;
                return applied;
            } finally {
                // A preview write may persist before its reply fails. Only a successful start is owned by dismissal.
                if (preview && on && !applied) {
                    undoPreview(cr, user, !lostOwner && user.active());
                } else if (confirmed && !launched && !preview && user.active()
                        && sys(cr, EC_ON, -1) == requested && user.active()) {
                    int previous = 1 - requested;
                    if (!Settings.System.putInt(cr, EC_ON, previous) || sys(cr, EC_ON, -1) != previous) {
                        Log.w(ShoalQs.TAG, "eye comfort restore unconfirmed");
                    }
                }
            }
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "eye comfort on/off", t);
            return false;
        }
    }

    // Never queue a delayed write. Once a departed account returns, its next edit wins.
    private static void undoPreview(ContentResolver cr, ShoalDialogs.DialogUser user, boolean allowForeground) {
        for (int attempt = 0; attempt < 2; attempt++) {
            if (!user.sameAccount()) return;
            int value = sys(cr, EC_ON, -1);
            if (value == 0) return;
            if (value != 1) break;
            try {
                int foreground = (Integer) android.app.ActivityManager.class.getMethod("getCurrentUser").invoke(null);
                if (foreground < 0) break;
                if (foreground != user.id) allowForeground = false;
                if ((foreground == user.id && !allowForeground) || !user.sameAccount()) return;
                // The provider can persist before returning false or throwing, or ignore a successful write.
                Settings.System.putInt(cr, EC_ON, 0);
            } catch (Throwable t) {
                Log.e(ShoalQs.TAG, "eye comfort preview cleanup", t);
            }
        }
        if (user.sameAccount() && sys(cr, EC_ON, -1) != 0) {
            Log.w(ShoalQs.TAG, "eye comfort preview cleanup unconfirmed");
        }
    }

    private static boolean dispatchEye(Context scoped, ShoalDialogs.DialogUser user, boolean on) {
        if (!user.active()) return false;
        Intent i = new Intent().setComponent(new ComponentName(EC_PACKAGE, EC_SERVICE))
                .putExtra("BLUE_LIGHT_FILTER_SERVICE_TYPE", on ? 21 : 22);
        try {
            return Context.class.getMethod("startServiceAsUser", Intent.class, UserHandle.class)
                    .invoke(scoped, i, user.handle) != null;
        } catch (Throwable t) {
            return user.active() && scoped.startService(i) != null;
        }
    }

    private static int readForEdit(ContentResolver cr, ShoalDialogs.DialogUser user, String key) {
        int value = Settings.System.getInt(cr, key, -1);
        if (value != -1) return value;
        Bundle args = new Bundle();
        args.putInt("_user", user.id);
        Bundle result = cr.call(Settings.System.CONTENT_URI, "GET_system", key, args);
        if (result == null || !result.containsKey("value")) {
            throw new IllegalStateException("Cannot read " + key);
        }
        String stored = (String) result.get("value");
        return stored == null ? -1 : Integer.parseInt(stored);
    }

    // Main-thread ownership spans keyguard dismissal and the tile worker's click.
    private static Object eyeRequest;

    // The tile toggles rather than setting a target. Its queued callback owns the
    // pending operation, so a discarded worker message cannot retain the dialog.
    private static java.lang.ref.WeakReference<EyeClick> pendingClick;

    private static final class EyeClick {
        final int id;
        final long serial;
        final boolean on;
        boolean[] preview;
        Runnable completion;

        EyeClick(ShoalDialogs.DialogUser user, boolean on, boolean[] preview, Runnable completion) {
            this.on = on;
            this.preview = preview;
            this.completion = completion;
            id = user.id;
            serial = user.serial;
        }

        // An explicit choice takes over from the drag, even if location approval
        // is still outstanding. Its dialog must not undo the later choice.
        void takeOver() {
            if (preview == null) return;
            preview[0] = false;
            preview = null;
            completion = null;
        }

        void drained() {
            if (pendingClick == null || pendingClick.get() != this) return;
            pendingClick = null;
            try {
                if (completion != null) completion.run();
            } catch (Throwable t) {
                Log.e(ShoalQs.TAG, "eye comfort completion", t);
            }
        }
    }

    private static EyeClick pendingFor(ShoalDialogs.DialogUser user) {
        EyeClick click = pendingClick == null ? null : pendingClick.get();
        return click != null && click.id == user.id && click.serial == user.serial ? click : null;
    }

    // QSTileImpl queues the refresh, toggle, callback replay and removal on the same worker.
    private static boolean queueEye(View from, QSTile tile, ShoalDialogs.DialogUser user,
            boolean on, boolean[] preview, Runnable completion) {
        EyeClick click = new EyeClick(user, on, preview, completion);
        Handler main = new Handler(Looper.getMainLooper());
        QSTile.Callback reply = state -> main.post(click::drained);
        pendingClick = new java.lang.ref.WeakReference<>(click);
        try {
            tile.refreshState();
            ShoalTileActions.click(from, tile);
            tile.addCallback(reply);
        } catch (Throwable t) {
            pendingClick = null;
            Log.e(ShoalQs.TAG, "eye comfort queue", t);
            return false;
        }
        try {
            tile.removeCallback(reply);
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "eye comfort callback", t);
        }
        return true;
    }

    private static void finishOn(Object request, ShoalDialogs.DialogUser user, QSTile tile, Runnable applied) {
        if (request != eyeRequest) return;
        eyeRequest = null;
        ContentResolver cr = user.context.getContentResolver();
        if (ShoalDialogs.eyeReady(user, tile) && sys(cr, EC_ON, -1) == 1
                && user.active() && applied != null) applied.run();
    }

    private static boolean finishOff(Object request, ShoalDialogs.DialogUser user, QSTile tile,
            int schedule, Runnable applied) {
        if (request != eyeRequest) return false;
        eyeRequest = null;
        try {
            ContentResolver cr = user.context.getContentResolver();
            if (!ShoalDialogs.eyeReady(user, tile)
                    || readForEdit(cr, user, EC_ON) > 0 || readForEdit(cr, user, EC_SCHEDULED) != schedule
                    || !user.active()) return false;
            // Custom owns both enable and disable even for Always (type 0).
            // Service 22 reads this flag asynchronously after the tile click.
            if (applied != null) applied.run();
            return true;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "eye comfort off", t);
            return false;
        }
    }

    /** Change only the master. Settings owns schedule type, times and location consent. */
    static void eyeComfortSetMode(View from, QSTile tile, int mode) {
        eyeComfortSetMode(from, tile, mode, ShoalDialogs.DialogUser.capture(from.getContext()), null);
    }

    static void eyeComfortSetMode(View from, QSTile tile, int mode, ShoalDialogs.DialogUser opening, Runnable applied) {
        if (opening == null || !opening.active()) return;
        Object request = eyeRequest = new Object();
        int schedule, active;
        try {
            ContentResolver cr = opening.context.getContentResolver();
            schedule = mode == ShoalSteps.MODE_OFF ? readForEdit(cr, opening, EC_SCHEDULED) : -1;
            active = mode == ShoalSteps.MODE_OFF ? readForEdit(cr, opening, EC_ON) : -1;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "eye comfort snapshot", t);
            return;
        }
        ShoalDialogs.requestEyeChange(opening, tile, user -> {
            try {
                Context scoped = user.context;
                ContentResolver cr = scoped.getContentResolver();
                if (request != eyeRequest || !user.active()) return false;
                EyeClick pending = pendingFor(user);
                if (mode == ShoalSteps.MODE_SCHEDULED) {
                    int type = sys(cr, EC_TYPE, 0);
                    if (sys(cr, EC_SCHEDULED, 0) != 1 || (type != 1 && type != 2)) {
                        if (user.active()) start(tile, new Intent().setComponent(new ComponentName(
                                "com.android.settings", "com.android.settings.Settings$EyeComfortSettingsActivity")));
                        return true;
                    }
                }
                if (pending != null && pending.on != (mode != ShoalSteps.MODE_OFF)) {
                    // An opposite choice must observe the result of the queued toggle first.
                    int before = readForEdit(cr, user, EC_SCHEDULED);
                    pending.takeOver();
                    pending.completion = () -> {
                        if (request == eyeRequest && ShoalDialogs.eyeReady(user, tile)
                                && readForEdit(cr, user, EC_SCHEDULED) == before) {
                            eyeComfortSetMode(from, tile, mode, user, applied);
                        }
                    };
                    return true;
                }
                if (mode == ShoalSteps.MODE_OFF) {
                    if (readForEdit(cr, user, EC_SCHEDULED) != schedule
                            || readForEdit(cr, user, EC_ON) != active || !user.active()) return false;
                    if (pending != null) {
                        pending.completion = () -> finishOff(request, user, tile, schedule, applied);
                        return true;
                    }
                    if (active <= 0) return finishOff(request, user, tile, schedule, applied);
                    if (tile != null) {
                        return queueEye(from, tile, user, false, null,
                                () -> finishOff(request, user, tile, schedule, applied));
                    }
                    return eyeComfortSet(from, tile, false, scoped, user, false)
                            && finishOff(request, user, tile, schedule, applied);
                }
                if (pending != null) {
                    pending.takeOver();
                    pending.completion = () -> finishOn(request, user, tile, applied);
                    return true;
                } else if (tile != null) {
                    if (readForEdit(cr, user, EC_ON) == 1) {
                        finishOn(request, user, tile, applied);
                        return true;
                    }
                    if (!user.active()) return false;
                    return queueEye(from, tile, user, true, null, () -> finishOn(request, user, tile, applied));
                } else if (!eyeComfortSet(from, tile, true, scoped, user, false)) {
                    return false;
                }
                if (applied != null) applied.run();
                return true;
            } catch (Throwable t) {
                Log.e(ShoalQs.TAG, "eye comfort mode", t);
                return false;
            }
        });
    }

    private static SystemUIDialog newDialog(Context c) {
        if (current != null) {
            try {
                current.dismiss();
            } catch (Throwable ignored) {
            }
        }
        int theme = c.getResources().getIdentifier("Theme.SystemUI.Dialog", "style", c.getPackageName());
        SystemUIDialog d = new SystemUIDialog(c, theme, true);
        current = d;
        return d;
    }

    // Only the custom body scrolls. Leave the system title and Done button outside it.
    private static ScrollView scroll(LinearLayout col) {
        ScrollView scroll = new ScrollView(col.getContext());
        scroll.addView(col, new ScrollView.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        return scroll;
    }

    private static LinearLayout column(Context c) {
        LinearLayout col = new LinearLayout(c);
        col.setOrientation(LinearLayout.VERTICAL);
        int pad = Math.round(ShoalDialogKit.dp(c, 24f));
        col.setPadding(pad, Math.round(ShoalDialogKit.dp(c, 12f)), pad, Math.round(ShoalDialogKit.dp(c, 8f)));
        return col;
    }

    private static int sys(ContentResolver cr, String key, int def) {
        try {
            return Settings.System.getInt(cr, key, def);
        } catch (Throwable t) {
            return def;
        }
    }

    private static int sec(ContentResolver cr, String key, int def) {
        try {
            return Settings.Secure.getInt(cr, key, def);
        } catch (Throwable t) {
            return def;
        }
    }

    private static void start(QSTile tile, Intent intent) {
        try {
            ActivityStarter s = ShoalTileActions.starter(tile);
            if (s != null) s.postStartActivityDismissingKeyguard(intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK), 0);
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "dialog link", t);
        }
    }

    /** Observes {@code uris} on the main thread while {@code d} shows; {@code stop} (may be null) runs on dismiss. */
    private static void follow(SystemUIDialog d, ContentResolver cr, Runnable sync, Runnable stop, Uri... uris) {
        ContentObserver o = new ContentObserver(new Handler(Looper.getMainLooper())) {
            @Override
            public void onChange(boolean self) {
                try {
                    sync.run();
                } catch (Throwable t) {
                    Log.w(ShoalQs.TAG, "dialog sync", t);
                }
            }
        };
        d.setOnShowListener(x -> {
            try {
                for (Uri u : uris) cr.registerContentObserver(u, false, o);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "dialog observe", t);
            }
            sync.run();
        });
        d.setOnDismissListener(x -> {
            try {
                cr.unregisterContentObserver(o);
            } catch (Throwable ignored) {
            }
            if (stop != null) {
                try {
                    stop.run();
                } catch (Throwable t) {
                    Log.w(ShoalQs.TAG, "dialog stop", t);
                }
            }
            if (current == d) current = null;
        });
    }

    // --- Night Light (Eye comfort shield) ----------------------------------------------------------------------------

    static boolean nightLight(View from, QSTile tile) {
        return ShoalDialogs.requestEyeChange(ShoalDialogs.DialogUser.capture(from.getContext()), tile,
                user -> showNightLight(from, tile, user));
    }

    private static boolean showNightLight(View from, QSTile tile, ShoalDialogs.DialogUser user) {
        try {
            Context c = from.getContext();
            Context scoped = user.context;
            ContentResolver cr = scoped.getContentResolver();
            SystemUIDialog d = newDialog(c);
            Context dc = d.getContext();
            ShoalTheme t = ShoalDialogKit.theme(c);
            CharSequence name = tile != null ? tile.getTileLabel() : null;
            d.setTitle(name != null ? name : ShoalDialogKit.str(dc, "quick_settings_eyecomfortshield_detail_title",
                    ShoalBrightnessLabels.text("Eye comfort shield")));
            LinearLayout col = column(dc);
            ShoalDialogKit.onScreenChange(col, () -> {
                if (current == d && d.isShowing() && user.active()) showNightLight(from, tile, user);
            });
            ShoalDialogKit.Segmented modes = new ShoalDialogKit.Segmented(dc, t,
                    ShoalBrightnessLabels.text("Off"), ShoalBrightnessLabels.text("On"), ShoalBrightnessLabels.text("Scheduled"));
            col.addView(modes, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
            ShoalDialogKit.gap(col, 20f);
            ShoalDialogKit.PillSlider slider = new ShoalDialogKit.PillSlider(dc, t,
                    ShoalDialogKit.str(dc, "bluelightfilter_detail_seekbar", ShoalBrightnessLabels.text("Color temperature")), 0, EC_OPACITY_MAX, 1,
                    v -> String.valueOf(v), null, null);
            col.addView(slider);
            ShoalDialogKit.gap(col, 8f);
            ShoalDialogKit.link(col, t, ShoalBrightnessLabels.text("Schedule settings"), v -> {
                if (user.active()) start(tile, new Intent().setComponent(new ComponentName("com.android.settings",
                        "com.android.settings.Settings$EyeComfortSettingsActivity")));
                d.dismiss();
            });
            d.setView(scroll(col));
            d.setButton(DialogInterface.BUTTON_POSITIVE, ShoalDialogKit.str(dc, "quick_settings_done", ShoalBrightnessLabels.text("Done")),
                    (x, w) -> d.dismiss());

            final boolean[] preview = {false};
            Runnable sync = () -> {
                if (!user.active()) {
                    d.dismiss();
                    return;
                }
                // a preview shows Off, as the reference (NightLightDialogDelegate.kt:92)
                modes.setSelected(preview[0] ? ShoalSteps.MODE_OFF : eyeComfortMode(cr));
                slider.setValue(sys(cr, EC_OPACITY, EC_OPACITY_DEFAULT));
            };
            // Keep the old selection until the guarded write actually runs.
            modes.onSelect = index -> {
                if (!user.active()) return;
                eyeComfortSetMode(from, tile, index, user, () -> {
                    preview[0] = false;
                    sync.run();
                });
            };
            slider.listener = new ShoalDialogKit.PillSlider.Listener() {
                private int initial;

                @Override
                public void started() {
                    initial = slider.value();
                    // IchthysNightLightController.kt:207-221: a drag while off previews
                    if (ShoalDialogs.eyeReady(user, tile) && !eyeComfortOn(cr) && !preview[0]) {
                        preview[0] = true;
                        if (!eyeComfortSet(from, tile, true, scoped, user, true, preview)) preview[0] = false;
                    }
                }

                // getInt returns the fallback both for a missing setting and a failed read.
                // GET_system includes "value" even for an unset key. Verify only ambiguous reads.
                @Override
                public void changed(int v) {
                    try {
                        if (!ShoalDialogs.eyeReady(user, tile)) return;
                        boolean adaptive = readForEdit(cr, user, EC_ADAPTIVE) == 1;
                        int previous = adaptive ? readForEdit(cr, user, EC_OPACITY) : -1;
                        if (!user.active()) return;
                        int savedOwner = adaptive ? readForEdit(cr, user, EC_SCHEDULED) : 1;
                        if (!user.active() || (savedOwner != 0 && savedOwner != 1)) return;
                        boolean takeCustom = savedOwner == 0;
                        boolean attemptedStrength = false;
                        try {
                            // Samsung Custom owns strength, including Always. Select the owner
                            // before leaving Adaptive, exactly as the Settings radio button does.
                            if (takeCustom && (!Settings.System.putInt(cr, EC_SCHEDULED, 1)
                                    || sys(cr, EC_SCHEDULED, -1) != 1 || !user.active())) return;
                            // Even the first write can persist before its reply fails.
                            if (!Settings.System.putInt(cr, EC_ADAPTIVE, 0) || sys(cr, EC_ADAPTIVE, -1) != 0) {
                                Log.w(ShoalQs.TAG, "night light manual mode rejected or unconfirmed");
                                return;
                            }
                            if (!user.active()) return;
                            attemptedStrength = true;
                            if (!Settings.System.putInt(cr, EC_OPACITY, v)) {
                                Log.w(ShoalQs.TAG, "night light strength rejected");
                            }
                        } finally {
                            try {
                                // A successful provider call can still leave the old strength.
                                // Undo only our adaptive-to-manual change, never another edit.
                                if (adaptive && (!attemptedStrength || previous != v) && user.sameAccount()
                                        && readForEdit(cr, user, EC_ADAPTIVE) == 0
                                        && readForEdit(cr, user, EC_OPACITY) == previous && user.sameAccount()) {
                                    if (!Settings.System.putInt(cr, EC_ADAPTIVE, 1)
                                            || sys(cr, EC_ADAPTIVE, -1) != 1) {
                                        Log.w(ShoalQs.TAG, "night light adaptive restore rejected");
                                    }
                                }
                            } finally {
                                if (takeCustom && user.sameAccount() && sys(cr, EC_SCHEDULED, -1) == 1) {
                                    int owner = sys(cr, EC_ADAPTIVE, -1);
                                    if (owner == 1 && user.sameAccount()) {
                                        if (!Settings.System.putInt(cr, EC_SCHEDULED, 0)
                                                || sys(cr, EC_SCHEDULED, -1) != 0)
                                            Log.w(ShoalQs.TAG, "eye comfort custom rollback rejected");
                                    } else if (owner == 0 && user.active() && eyeComfortOn(cr)
                                            && !dispatchEye(scoped, user, true)) {
                                        Log.w(ShoalQs.TAG, "eye comfort custom handoff rejected");
                                    }
                                }
                            }
                        }
                    } catch (Throwable e) {
                        Log.e(ShoalQs.TAG, "night light strength", e);
                    }
                }

                @Override
                public void finished(int value) {
                    // On cancellation the track clears its drag flag after this callback.
                    int fallback = initial;
                    slider.post(() -> {
                        if (slider.isAttachedToWindow() && user.active()) {
                            slider.setValue(sys(cr, EC_OPACITY, fallback));
                        }
                    });
                }
            };
            // the preview ends with the dialog (IchthysNightLightController.onDialogStopped)
            Runnable stop = () -> {
                if (!preview[0]) return;
                preview[0] = false;
                if (user.active()) {
                    eyeComfortSet(from, tile, false, scoped, user, true);
                } else {
                    // A tile click would operate on the new user. Undo just the original user's preview.
                    undoPreview(cr, user, false);
                }
            };
            follow(d, cr, sync, stop, Settings.System.getUriFor(EC_ON), Settings.System.getUriFor(EC_SCHEDULED),
                    Settings.System.getUriFor(EC_TYPE), Settings.System.getUriFor(EC_OPACITY));
            d.show();
            Log.i(ShoalQs.TAG, "night light dialog");
            return true;
        } catch (Throwable e) {
            Log.e(ShoalQs.TAG, "night light dialog", e);
            return false;
        }
    }

    // --- Extra dim -----------------------------------------------------------------------------------------------------

    static boolean extraDim(View from, QSTile tile) {
        try {
            Context c = from.getContext();
            // Keep the display theme from the view, but bind settings and callbacks to the opening user.
            ShoalDialogs.DialogUser user = ShoalDialogs.DialogUser.capture(c);
            if (user == null) return false;
            Context scoped = user.context;
            ContentResolver cr = scoped.getContentResolver();
            SystemUIDialog d = newDialog(c);
            Context dc = d.getContext();
            ShoalTheme t = ShoalDialogKit.theme(c);
            CharSequence title = ShoalDialogKit.str(dc, "reduce_bright_colors_feature_name",
                    String.valueOf(ShoalDialogKit.str(dc, "sec_reduce_bright_colors_feature_name", ShoalBrightnessLabels.text("Extra dim"))));
            d.setTitle(title);
            LinearLayout col = column(dc);
            ShoalDialogKit.onScreenChange(col, () -> {
                if (current == d && d.isShowing() && user.active()) extraDim(from, tile);
            });
            final boolean[] syncing = {false};
            Switch onOff = ShoalDialogKit.switchRow(col, t, title, sec(cr, RBC_ON, 0) != 0, (b, on) -> {
                if (syncing[0] || !user.active()) return;
                if ((sec(cr, RBC_ON, 0) != 0) != on) ShoalTileActions.click(from, tile);
            });
            ShoalDialogKit.gap(col, 12f);
            ShoalDialogKit.PillSlider slider = new ShoalDialogKit.PillSlider(dc, t, ShoalBrightnessLabels.text("Intensity"), 0, 100, 1,
                    ShoalBrightnessMath::percentText, ShoalBrightnessLabels.text("Dimmer"), ShoalBrightnessLabels.text("Brighter"));
            col.addView(slider);
            ShoalDialogKit.gap(col, 12f);
            String keepLabel = ShoalBrightnessLabels.text("Keep on after restart");
            Switch keep = ShoalDialogKit.switchRow(col, t, keepLabel, sec(cr, RBC_PERSIST, 0) != 0,
                    (b, on) -> {
                        if (syncing[0] || !user.active()) return;
                        try {
                            if (!Settings.Secure.putInt(cr, RBC_PERSIST, on ? 1 : 0)) {
                                Log.w(ShoalQs.TAG, "extra dim keep on rejected");
                            }
                        } catch (Throwable e) {
                            Log.e(ShoalQs.TAG, "extra dim keep on", e);
                        }
                        // Even a true return can mean no change and no observer notification.
                        if (!user.active()) return;
                        boolean saved = sec(cr, RBC_PERSIST, on ? 0 : 1) != 0;
                        if (saved == on) return;
                        syncing[0] = true;
                        try {
                            b.setChecked(saved);
                        } finally {
                            syncing[0] = false;
                        }
                    });
            String shortcutLabel = ShoalBrightnessLabels.text("Hold volume keys to toggle");
            VolumeShortcut volume = new VolumeShortcut(user, syncing);
            Switch shortcut = ShoalDialogKit.switchRow(col, t, shortcutLabel, volume.saved, volume::change);
            onOff.setContentDescription(title);
            keep.setContentDescription(keepLabel);
            shortcut.setContentDescription(shortcutLabel);
            ShoalDialogKit.link(col, t, ShoalBrightnessLabels.text("Extra dim settings"), v -> {
                if (user.active()) start(tile, new Intent("android.settings.REDUCE_BRIGHT_COLORS_SETTINGS"));
                d.dismiss();
            });
            d.setView(scroll(col));
            d.setButton(DialogInterface.BUTTON_POSITIVE, ShoalDialogKit.str(dc, "quick_settings_done", ShoalBrightnessLabels.text("Done")),
                    (x, w) -> d.dismiss());
            slider.listener = new ShoalDialogKit.PillSlider.Listener() {
                private int initial;

                @Override
                public void started() {
                    initial = slider.value();
                    if (user.active() && sec(cr, RBC_ON, 0) == 0) ShoalTileActions.click(from, tile);   // a drag while off turns it on
                }

                @Override
                public void changed(int v) {
                    if (!user.active()) return;
                    try {
                        if (!Settings.Secure.putInt(cr, RBC_LEVEL, ShoalSteps.dimLevel(v))) {
                            Log.w(ShoalQs.TAG, "extra dim level rejected");
                        }
                    } catch (Throwable e) {
                        Log.e(ShoalQs.TAG, "extra dim level", e);
                    }
                }

                @Override
                public void finished(int value) {
                    // On cancellation the track clears its drag flag after this callback.
                    int fallback = initial;
                    slider.post(() -> {
                        if (slider.isAttachedToWindow() && user.active()) {
                            slider.setValue(ShoalSteps.dimPercent(sec(cr, RBC_LEVEL, ShoalSteps.dimLevel(fallback))));
                        }
                    });
                }
            };
            Runnable sync = () -> {
                if (!user.active()) {
                    d.dismiss();
                    return;
                }
                syncing[0] = true;
                onOff.setChecked(sec(cr, RBC_ON, 0) != 0);
                keep.setChecked(sec(cr, RBC_PERSIST, 0) != 0);
                volume.sync(shortcut);
                syncing[0] = false;
                slider.setValue(ShoalSteps.dimPercent(sec(cr, RBC_LEVEL, 0)));
            };
            follow(d, cr, sync, null, Settings.Secure.getUriFor(RBC_ON), Settings.Secure.getUriFor(RBC_LEVEL),
                    Settings.Secure.getUriFor(RBC_PERSIST), Settings.Secure.getUriFor(SHORTCUT_TARGETS));
            d.show();
            Log.i(ShoalQs.TAG, "extra dim dialog");
            return true;
        } catch (Throwable e) {
            Log.e(ShoalQs.TAG, "extra dim dialog", e);
            return false;
        }
    }

    /** Whether the hardware (volume keys) shortcut targets Extra dim (Settings.Secure, colon separated). */
    private static boolean volumeShortcut(ContentResolver cr, boolean fallback) {
        try {
            String s = Settings.Secure.getString(cr, SHORTCUT_TARGETS);
            if (s == null) return false;
            for (String part : s.split(":")) {
                ComponentName cn = ComponentName.unflattenFromString(part);
                if (cn != null && RBC_COMPONENT.equals(cn.flattenToShortString())) return true;
                if (RBC_COMPONENT.equals(part)) return true;
            }
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "extra dim read volume shortcut", t);
            return fallback;
        }
        return false;
    }

    // AccessibilityManager sends a one-way Binder request. Only the saved hardware targets
    // confirm it. Observe via follow(), with one final read if the dialog closes or no event arrives.
    private static final class VolumeShortcut implements Runnable {
        private static final String SHOWN = "accessibility_shortcut_dialog_shown";
        private final ShoalDialogs.DialogUser user;
        private final ContentResolver cr;
        private final boolean[] syncing;
        private final Handler handler = new Handler(Looper.getMainLooper());
        private CompoundButton pending;
        private boolean requested;
        private boolean saved;

        VolumeShortcut(ShoalDialogs.DialogUser user, boolean[] syncing) {
            this.user = user;
            this.syncing = syncing;
            cr = user.context.getContentResolver();
            saved = volumeShortcut(cr, false);
        }

        void change(CompoundButton button, boolean on) {
            if (syncing[0] || !user.active()) return;
            clear();
            if (setVolumeShortcut(user.context, on, user)) {
                requested = on;
                pending = button;
                if (!handler.postDelayed(this, 1500)) {
                    run();
                    return;
                }
            }
            sync(button);
        }

        private void clear() {
            handler.removeCallbacks(this);
            pending = null;
        }

        void sync(CompoundButton button) {
            if (!user.active()) {
                clear();
                return;
            }
            // An unreadable target list cannot acknowledge either direction.
            saved = volumeShortcut(cr, pending == null ? saved : !requested);
            if (!user.active()) {
                clear();
                return;
            }
            if (pending != null && saved == requested) {
                clear();
                if (saved) {
                    try {
                        if (!Settings.Secure.putInt(cr, SHOWN, 1) || sec(cr, SHOWN, 0) != 1) {
                            Log.w(ShoalQs.TAG, "extra dim shortcut confirmation rejected");
                        }
                    } catch (Throwable t) {
                        Log.e(ShoalQs.TAG, "extra dim shortcut confirmation", t);
                    }
                }
            }
            if (!button.isAttachedToWindow()) return;
            boolean wasSyncing = syncing[0];
            syncing[0] = true;
            try {
                button.setChecked(saved);
            } finally {
                syncing[0] = wasSyncing;
            }
        }

        @Override
        public void run() {
            if (pending == null) return;
            sync(pending);
            if (pending != null) {
                clear();
                Log.w(ShoalQs.TAG, "extra dim volume shortcut not confirmed");
            }
        }
    }

    /**
     * IchthysExtraDimController.setVolumeShortcut: AccessibilityManager.enableShortcutsForTargets(on, HARDWARE,
     * {Extra dim}, user), and accessibility_shortcut_dialog_shown = 1 when enabling (hidden API, by reflection).
     */
    private static boolean setVolumeShortcut(Context c, boolean on, ShoalDialogs.DialogUser user) {
        try {
            Object am = c.getSystemService(Context.ACCESSIBILITY_SERVICE);
            java.lang.reflect.Method m = am.getClass().getMethod("enableShortcutsForTargets", boolean.class, int.class,
                    java.util.Set.class, int.class);
            java.util.HashSet<String> targets = new java.util.HashSet<>();
            targets.add(ComponentName.unflattenFromString(RBC_COMPONENT).flattenToString());
            // On One UI 9, ShortcutUtils maps HARDWARE (2) to SHORTCUT_TARGETS and 1 to the software button.
            int hardware = 2;
            try {
                Class<?> k = Class.forName("com.android.internal.accessibility.common.ShortcutConstants$UserShortcutType");
                hardware = k.getField("HARDWARE").getInt(null);
            } catch (Throwable ignored) {
            }
            if (!user.active()) return false;
            m.invoke(am, on, hardware, targets, user.id);
            return true;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "extra dim volume shortcut", t);
            return false;
        }
    }
}
