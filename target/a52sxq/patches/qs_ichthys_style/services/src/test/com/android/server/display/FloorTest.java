package com.android.server.display;

// Host test of K4AutoBrightnessFloor's pure maths (sanitize/clamp/floor). The helper class is loaded but never
// constructed and apply() is never called, so android.jar's stub bodies are never run.
public final class FloorTest {
    private static int failed;

    private static void eq(String name, float want, float got) {
        boolean ok = Float.isNaN(want) ? Float.isNaN(got) : Float.compare(want, got) == 0;
        System.out.println((ok ? "ok   " : "FAIL ") + name + ": want " + want + " got " + got);
        if (!ok) failed++;
    }

    public static void main(String[] args) {
        final float min = 0.02f, max = 0.8f;
        eq("disabled -> unchanged", 0.1f, K4AutoBrightnessFloor.floor(false, 0.5f, 0.1f, min, max));
        eq("floor 0 -> unchanged", 0.1f, K4AutoBrightnessFloor.floor(true, 0f, 0.1f, min, max));
        eq("negative floor -> unchanged", 0.1f, K4AutoBrightnessFloor.floor(true, -0.3f, 0.1f, min, max));
        eq("NaN floor -> unchanged", 0.1f, K4AutoBrightnessFloor.floor(true, Float.NaN, 0.1f, min, max));
        eq("floor above value -> floor", 0.3f, K4AutoBrightnessFloor.floor(true, 0.3f, 0.1f, min, max));
        eq("floor below value -> value", 0.5f, K4AutoBrightnessFloor.floor(true, 0.3f, 0.5f, min, max));
        eq("floor above max -> max", max, K4AutoBrightnessFloor.floor(true, 0.95f, 0.1f, min, max));
        eq("floor above 1 -> max", max, K4AutoBrightnessFloor.floor(true, 7f, 0.1f, min, max));
        eq("floor below min -> min-bounded", min, K4AutoBrightnessFloor.floor(true, 0.01f, min, min, max));
        eq("floor below min, value above -> value", 0.4f, K4AutoBrightnessFloor.floor(true, 0.01f, 0.4f, min, max));
        eq("NaN value -> unchanged", Float.NaN, K4AutoBrightnessFloor.floor(true, 0.3f, Float.NaN, min, max));
        eq("NaN max -> unchanged", 0.1f, K4AutoBrightnessFloor.floor(true, 0.3f, 0.1f, min, Float.NaN));
        eq("NaN min -> unchanged", 0.1f, K4AutoBrightnessFloor.floor(true, 0.3f, 0.1f, Float.NaN, max));
        eq("sanitize disabled", 0f, K4AutoBrightnessFloor.sanitize(false, 0.5f));
        eq("sanitize NaN", 0f, K4AutoBrightnessFloor.sanitize(true, Float.NaN));
        eq("sanitize >1", 1f, K4AutoBrightnessFloor.sanitize(true, 2f));
        eq("sanitize in range", 0.25f, K4AutoBrightnessFloor.sanitize(true, 0.25f));
        if (failed > 0) {
            System.out.println(failed + " FAILED");
            System.exit(1);
        }
        System.out.println("all passed");
    }
}
