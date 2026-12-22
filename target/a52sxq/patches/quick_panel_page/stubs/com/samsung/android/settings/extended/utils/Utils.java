package com.samsung.android.settings.extended.utils;
public class Utils {
    public static int getResourceId(String type, String name) {
        return "switch_on_text".equals(name) ? 1 : "switch_off_text".equals(name) ? 2 : 0;
    }
}
