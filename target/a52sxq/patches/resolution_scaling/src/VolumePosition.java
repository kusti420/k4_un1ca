package android.app;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Point;
import android.hardware.display.DisplayManager;
import android.view.Display;
import java.util.Map;
import java.util.Set;
import java.util.function.IntSupplier;

/** VolumeStar stores portrait pixels even when its next caller is in landscape. */
final class VolumePosition implements SharedPreferences {
    private static final String Y = "VolumeStarYLocation";
    private static final String BASIS = "k4.volumestar.origin.v1";
    private final SharedPreferences raw;
    private final IntSupplier size;

    static SharedPreferences wrap(Context context, SharedPreferences prefs) {
        if (!"com.samsung.android.soundassistant".equals(context.getPackageName())) return prefs;
        Context app = context.getApplicationContext();
        if (app == null) return prefs;
        return new VolumePosition(prefs, () -> {
            DisplayManager manager = app.getSystemService(DisplayManager.class);
            Display display = manager == null ? null : manager.getDisplay(Display.DEFAULT_DISPLAY);
            if (display == null) return 0;
            Point p = new Point();
            display.getRealSize(p);
            int h = Math.max(p.x, p.y);
            return Math.min(p.x, p.y) * 20 == h * 9 ? h : 0;
        });
    }

    VolumePosition(SharedPreferences prefs, IntSupplier height) {
        raw = prefs;
        size = height;
    }

    private int height() {
        try {
            int h = size.getAsInt();
            return h == 1200 || h == 1600 || h == 2400 ? h : 0;
        } catch (RuntimeException unavailable) {
            return 0;
        }
    }

    // Bind metadata to the raw value so a partial restore cannot reuse a stale scale.
    private static long origin(int y, int h) {
        return ((long) y << 32) | h;
    }

    public int getInt(String key, int fallback) {
        if (!Y.equals(key)) return raw.getInt(key, fallback);
        int h = height();
        if (h == 0) return raw.getInt(key, fallback);
        Map<String, ?> snapshot = raw.getAll();
        Object value = snapshot.get(key);
        if (!(value instanceof Integer)) return raw.getInt(key, fallback);
        int y = (Integer) value;
        if (y <= 0) return y;
        Object basis = snapshot.get(BASIS);
        if (basis == null) {
            // Legacy installs have no provenance. Preserve the first observed position.
            if (y < h) {
                synchronized (VolumePosition.class) {
                    if (!raw.contains(BASIS) && raw.getInt(Y, -1) == y)
                        raw.edit().putLong(BASIS, origin(y, h)).apply();
                }
            }
            return y;
        }
        if (!(basis instanceof Long)) return y;
        long record = (Long) basis;
        int from = (int) record;
        if ((record >>> 32) != y || y >= from ||
                (from != 1200 && from != 1600 && from != 2400)) return y;
        return (y * h + from / 2) / from;
    }

    public Editor edit() { return new PositionEditor(raw.edit()); }

    private final class PositionEditor implements Editor {
        private final Editor delegate;
        PositionEditor(Editor editor) { delegate = editor; }
        public Editor putInt(String key, int value) {
            if (Y.equals(key)) {
                int h = height();
                if (value > 0 && value < h) delegate.putLong(BASIS, origin(value, h));
                else delegate.remove(BASIS);
            }
            delegate.putInt(key, value);
            return this;
        }
        public Editor remove(String key) {
            if (Y.equals(key)) delegate.remove(BASIS);
            delegate.remove(key);
            return this;
        }
        public Editor clear() { delegate.clear(); return this; }
        public Editor putBoolean(String k, boolean v) { delegate.putBoolean(k, v); return this; }
        public Editor putFloat(String k, float v) { delegate.putFloat(k, v); return this; }
        public Editor putLong(String k, long v) { delegate.putLong(k, v); return this; }
        public Editor putString(String k, String v) { delegate.putString(k, v); return this; }
        public Editor putStringSet(String k, Set<String> v) { delegate.putStringSet(k, v); return this; }
        public boolean commit() { synchronized (VolumePosition.class) { return delegate.commit(); } }
        public void apply() { synchronized (VolumePosition.class) { delegate.apply(); } }
    }

    public boolean contains(String k) { return raw.contains(k); }
    public Map<String, ?> getAll() { return raw.getAll(); }
    public boolean getBoolean(String k, boolean v) { return raw.getBoolean(k, v); }
    public float getFloat(String k, float v) { return raw.getFloat(k, v); }
    public long getLong(String k, long v) { return raw.getLong(k, v); }
    public String getString(String k, String v) { return raw.getString(k, v); }
    public Set<String> getStringSet(String k, Set<String> v) { return raw.getStringSet(k, v); }
    public void registerOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener l) {
        raw.registerOnSharedPreferenceChangeListener(l);
    }
    public void unregisterOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener l) {
        raw.unregisterOnSharedPreferenceChangeListener(l);
    }
}
