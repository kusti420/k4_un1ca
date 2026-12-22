package com.android.systemui.statusbar.policy;
public class SecFlashlightControllerImpl {
    /** Settings.System "Flashlight_brightness_level" value per level (1001, 1002, 1004, 1006, 1009). */
    public static final int[] FLASHLIGHT_VALUE = null;
    /** 0-based index of the saved level. */
    public int mFlashlightLevel;
    public final boolean isTorchStrengthControllable() { return false; }
    /** level = 1..FLASHLIGHT_VALUE.length; turns the torch on at that strength, {@code persist} saves the setting. */
    public final void setFlashlightLevel(int level, boolean persist) {}
}
