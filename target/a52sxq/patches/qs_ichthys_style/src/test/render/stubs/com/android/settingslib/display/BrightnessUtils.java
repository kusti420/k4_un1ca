package com.android.settingslib.display;

/** SettingsLib's own curve (AOSP BrightnessUtils), which the empty compile stub leaves out. */
public class BrightnessUtils {
    private static final float R = 0.5f, A = 0.17883277f, B = 0.28466892f, C = 0.55991073f;
    private static final int MAX = 65535;

    public static final float convertGammaToLinearFloat(float min, float max, int val) {
        float n = Math.max(0f, Math.min(1f, val / (float) MAX));
        float ret = n <= R ? (n / R) * (n / R) : (float) Math.exp((n - C) / A) + B;
        return min + (max - min) * Math.max(0f, Math.min(12f, ret)) / 12f;
    }

    public static final int convertLinearToGammaFloat(float val, float min, float max) {
        float n = (val - min) / (max - min) * 12f;
        float ret = n <= 1f ? (float) Math.sqrt(n) * R : A * (float) Math.log(n - B) + C;
        return Math.round(ret * MAX);
    }
}
