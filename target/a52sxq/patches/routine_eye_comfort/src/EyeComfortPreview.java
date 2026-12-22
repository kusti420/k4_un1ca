package com.samsung.android.settings.display.bixbyroutines;

import android.content.ContentResolver;
import android.database.Cursor;
import android.content.SharedPreferences;
import java.util.Objects;
import java.util.UUID;
import android.os.Bundle;
import android.widget.Toast;
import android.util.Log;
import android.provider.Settings;

/** Keeps the device's live display preferences separate from the routine being edited. */
public final class EyeComfortPreview {
    private static final String STATE = "sec.routines.eye_comfort.preview";
    private static final String BASELINE = STATE + ".baseline";
    private static final String RECEIPT = STATE + ".receipt";
    private static final String ENHANCE = "sec.routines.eye_comfort.enhance";
    private static final String[] KEYS = {
        "blue_light_filter", "blue_light_filter_adaptive_mode", "blue_light_filter_scheduled",
        "blue_light_filter_type", "blue_light_filter_opacity", "blue_light_filter_night_dim"
    };
    private final EyeComfortRoutineActivity editor;
    private final ContentResolver resolver;
    private String receipt;
    private String[] baseline;
    // A routine's draft is not necessarily the value currently on the display.
    private String[] draft;
    private String[] expected;
    // A provider can apply a write and lose the reply. Keep the last confirmed
    // value too, since a rejected write can leave an earlier preview active.
    private final String[] submitted = new String[KEYS.length];
    private String[] suspended;
    private float enhanced;
    private boolean finished;
    private boolean warned;
    private boolean resumingSwitch;
    // Keep ownership only of keys that still contain our preview after a failed restore.
    private boolean[] pending;

    public EyeComfortPreview(EyeComfortRoutineActivity editor, Bundle saved) {
        this.editor = editor;
        resolver = editor.getContentResolver();
        baseline = read();
        expected = baseline.clone();
        draft = baseline.clone();
        if (saved != null) {
            String[] values = saved.getStringArray(STATE);
            if (values != null && values.length == baseline.length) {
                suspended = values;
                enhanced = saved.getFloat(ENHANCE);
                String[] owned = saved.getStringArray(STATE + ".expected");
                recoverForegroundSnapshot(saved, owned != null && owned.length == values.length ? owned : values);
            }
        }
    }

    // onSaveInstanceState can precede onStop. Record which saved foreground preview
    // still owns its changes; a normal stop releases the receipt before recreation.
    private void recoverForegroundSnapshot(Bundle saved, String[] preview) {
        String id = saved.getString(RECEIPT);
        String[] before = saved.getStringArray(BASELINE);
        if (id == null || id.isEmpty() || before == null || before.length != baseline.length) return;
        try {
            if (!id.equals(receipts().getString(RECEIPT, null))) return;
        } catch (RuntimeException unavailable) {
            // An unreadable receipt is not evidence that the preview still owns the display.
            return;
        }
        String[] uncertain = saved.getStringArray(STATE + ".submitted");
        for (int i = 0; i < baseline.length; i++) {
            if (Objects.equals(baseline[i], preview[i]) || (uncertain != null
                    && i < uncertain.length && uncertain[i] != null && uncertain[i].equals(baseline[i]))) {
                baseline[i] = before[i];
            }
        }
        receipt = id;
        clearReceipt();
    }

    private SharedPreferences receipts() {
        // deleteSharedPreferences evicts the cached instance, including across editors.
        return editor.getSharedPreferences(RECEIPT, 0);
    }

    private boolean superseded(SharedPreferences prefs) {
        String current = prefs.getString(RECEIPT, null);
        return current != null && !current.isEmpty() && !current.equals(receipt);
    }

    private boolean retireReceipt() {
        try {
            SharedPreferences prefs = receipts();
            if (superseded(prefs)) return true;
            // A failed commit may have removed only the in-memory key. Force
            // an actual change on retry. An empty token cannot match a UUID.
            return prefs.getString(RECEIPT, null) == null
                    ? prefs.edit().putString(RECEIPT, "").commit()
                    : prefs.edit().remove(RECEIPT).commit();
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    private void clearReceipt() {
        if (receipt == null) return;
        if (retireReceipt() || retireReceipt()) {
            receipt = null;
            return;
        }
        // This private file contains only the preview UUID. A full disk can reject
        // every XML rewrite. Unlink the file and its backup before process death
        // can revive the old UUID. Recheck ownership after the last failed commit.
        try {
            if (superseded(receipts()) || editor.deleteSharedPreferences(RECEIPT)) {
                receipt = null;
                return;
            }
        } catch (RuntimeException unavailable) {
            // Fall through and reopen, as for a false return.
        }
        // Deletion can evict the cache even when it fails. Reopen and check
        // ownership on that instance before invalidating a surviving token.
        if (retireReceipt()) {
            receipt = null;
        } else {
            // Keep the receipt for the next stop/finish, if one is delivered.
            Log.w("EyeComfortPreview", "Could not retire preview receipt");
        }
    }

    private boolean persistReceipt() {
        for (int attempt = 0; attempt < 2; attempt++) {
            try {
                SharedPreferences prefs = receipts();
                if (attempt != 0 && superseded(prefs)) return false;
                // Failed commits still update the cache. Use a fresh value so
                // the retry cannot be accepted as an unchanged preference.
                receipt = UUID.randomUUID().toString();
                if (prefs.edit().putString(RECEIPT, receipt).commit()) return true;
            } catch (RuntimeException unavailable) {
                // Still save the draft if durable recovery is unavailable.
            }
        }
        return false;
    }

    private String readField(int i) {
        String current = queryField(i);
        if (submitted[i] != null) {
            if (submitted[i].equals(current)) expected[i] = current;
            submitted[i] = null;
        }
        return current;
    }

    private String queryField(int i) {
        String value = Settings.System.getString(resolver, KEYS[i]);
        if (value != null) return value;
        // A failed provider call can also return null. Only accept absence from a
        // successful query, including when verifying restoration of a missing key.
        try (Cursor cursor = resolver.query(Settings.System.getUriFor(KEYS[i]),
                new String[]{Settings.System.VALUE}, null, null, null)) {
            if (cursor == null) throw new IllegalStateException("Display settings unavailable");
            return cursor.moveToFirst() ? cursor.getString(0) : null;
        }
    }

    private String[] read() {
        int count = editor.isNightModeAvailable ? KEYS.length : KEYS.length - 1;
        String[] result = new String[count];
        for (int i = 0; i < count; i++) {
            try {
                result[i] = readField(i);
            } catch (RuntimeException unavailable) {
                // A fresh preview must re-read the live field before changing it.
                // Keep outstanding restoration ownership across a failed resume read.
                if (pending != null && pending[i]) result[i] = expected[i];
            }
        }
        return result;
    }

    // Only the routine editor and its own listeners use these entry points.
    public static void preview(EyeComfortRoutineActivity editor, String key, int value) {
        EyeComfortPreview p = editor.routinePreview;
        if (p == null || p.finished || p.suspended != null) return;
        for (int i = 0; i < p.draft.length; i++) {
            if (KEYS[i].equals(key)) {
                p.preview(i, Integer.toString(value));
                return;
            }
        }
    }

    public static int draftInt(EyeComfortRoutineActivity editor, String key, int fallback) {
        EyeComfortPreview p = editor.routinePreview;
        if (p == null) return fallback;
        for (int i = 0; i < p.draft.length; i++) {
            if (KEYS[i].equals(key)) return (int) value(p.draft[i], fallback);
        }
        return fallback;
    }

    // Samsung also requests the display service immediately after the switch
    // write. A rejected switch must not send the requested state to the service.
    public static boolean previewSwitch(EyeComfortRoutineActivity editor, boolean on) {
        EyeComfortPreview p = editor.routinePreview;
        return p != null && !p.finished && p.suspended == null && p.preview(0, on ? "1" : "0");
    }

    private String label(String name, String fallback) {
        int id = editor.getResources().getIdentifier(name, "string", editor.getPackageName());
        return id == 0 ? fallback : editor.getString(id);
    }

    private boolean preview(int i, String value) {
        if (apply(i, value)) return true;
        // A slider can generate many writes. Notify once per foreground visit
        // without changing the action being edited or preventing later retries.
        if (!warned) {
            try {
                String message = label("preview_button_text", "Preview") + " — "
                        + label("device_info_not_available", "Not available");
                Toast.makeText(editor, message, Toast.LENGTH_SHORT).show();
                warned = true;
            } catch (RuntimeException unavailable) {
                Log.w("EyeComfortPreview", "Preview and warning unavailable");
            }
        }
        return false;
    }

    private boolean apply(int i, String value) {
        draft[i] = value;
        // A missing value does not describe a routine action.
        if (value == null) return true;
        // Resume used to write the switch twice, each with a retry. Keep that
        // budget in one operation so an intervening edit ends the entire retry.
        int attempts = i == 0 && resumingSwitch ? 4 : 2;
        for (int attempt = 0; attempt < attempts; attempt++) {
            try {
                String current = readField(i);
                if (!Objects.equals(current, expected[i])) {
                    // Preserve a newer setting as the baseline for a new edit.
                    // Never overwrite an intervening change during a retry.
                    if (attempt != 0) return false;
                    baseline[i] = current;
                    expected[i] = current;
                }
                if (Objects.equals(current, value)) return true;
                Settings.System.putString(resolver, KEYS[i], value);
                submitted[i] = value;
                String after = readField(i);
                if (Objects.equals(after, value)) {
                    expected[i] = value;
                    return true;
                }
                expected[i] = current;
            } catch (RuntimeException unavailable) {
                // Keep the draft and recheck ownership before retrying.
            }
        }
        return false;
    }

    private boolean restoreField(int i) {
        if (submitted[i] == null && Objects.equals(expected[i], baseline[i])) return true;
        for (int attempt = 0; attempt < 2; attempt++) {
            try {
                String current = readField(i);
                // Compare on the first attempt as well as after each dropped or failed write.
                if (!Objects.equals(current, expected[i]) || Objects.equals(current, baseline[i])) return true;
                Settings.System.putString(resolver, KEYS[i], baseline[i]);
                if (Objects.equals(readField(i), baseline[i])) return true;
            } catch (RuntimeException unavailable) {
                // A failed field must not prevent restoration of the remaining keys.
            }
        }
        return false;
    }

    private void restore() {
        boolean retry = pending != null;
        if (!retry) pending = new boolean[baseline.length];
        boolean complete = true;
        // Restore the switch last, after its dependent values.
        for (int n = 1; n <= baseline.length; n++) {
            int i = n % baseline.length;
            if (retry && !pending[i]) continue;
            pending[i] = !restoreField(i);
            if (pending[i]) {
                complete = false;
            } else {
                // Relinquish this field now. Save can restore before stop, and
                // another writer may choose our old preview value in between.
                expected[i] = baseline[i];
            }
        }
        if (complete) {
            pending = null;
            clearReceipt();
        }
    }

    private static float value(String raw, float fallback) {
        try {
            return raw == null ? fallback : Integer.parseInt(raw);
        } catch (NumberFormatException ignored) {
            return fallback;
        }
    }

    /** Called after Samsung decodes the intent's original routine and before it builds the controls. */
    public void restoreDraft() {
        if (suspended == null) return;
        editor.mBlueLightFilterSwitch = value(suspended[0], editor.mBlueLightFilterSwitch);
        editor.mBlueLightFilterAdaptive = value(suspended[1], editor.mBlueLightFilterAdaptive);
        editor.mBlueLightFilterScheduled = value(suspended[2], editor.mBlueLightFilterScheduled);
        editor.mBlueLightFilterType = value(suspended[3], editor.mBlueLightFilterType);
        editor.mBlueLightFilterOpacity = value(suspended[4], editor.mBlueLightFilterOpacity);
        editor.mEyeComfortEnhance = enhanced;
        if (editor.isNightModeAvailable) preview(5, suspended[5]);
        suspended = null;
    }

    public void stop() {
        if (finished) {
            clearReceipt();
            return;
        }
        if (suspended == null) {
            suspended = draft.clone();
            enhanced = editor.mEyeComfortEnhance;
        } else if (pending == null) {
            clearReceipt();
            return;
        }
        restore();
    }

    public void start() {
        if (finished || suspended == null) return;
        String[] now = read();
        String[] oldExpected = expected;
        expected = now.clone();
        if (pending != null) {
            for (int i = 0; i < now.length; i++) {
                if (pending[i] && Objects.equals(now[i], oldExpected[i])) now[i] = baseline[i];
            }
            pending = null;
        }
        baseline = now;
        String[] values = suspended;
        suspended = null;
        warned = false;
        for (int i = 1; i < values.length; i++) preview(i, values[i]);
        resumingSwitch = true;
        try {
            editor.setEyeComfortState(value(values[0], 0) == 1);
        } finally {
            resumingSwitch = false;
        }
    }

    public void save(Bundle out) {
        if (finished) return;
        if (suspended == null || pending != null) {
            if (persistReceipt()) {
                out.putString(RECEIPT, receipt);
                out.putStringArray(BASELINE, baseline.clone());
                out.putStringArray(STATE + ".expected", expected.clone());
                out.putStringArray(STATE + ".submitted", submitted.clone());
            } else {
                // Without a durable receipt a killed editor cannot undo its preview.
                // Keep the draft and restore while we still know the baseline.
                restore();
                // An active editor may make more edits before stop. Recheck all
                // fields then, including any that could not be restored now.
                if (suspended == null) pending = null;
            }
        }
        out.putStringArray(STATE, suspended == null ? draft.clone() : suspended);
        out.putFloat(ENHANCE, suspended == null ? editor.mEyeComfortEnhance : enhanced);
    }

    public void finish() {
        stop();
        finished = pending == null;
    }
}
