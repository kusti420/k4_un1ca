package com.android.providers.settings;

import java.util.HashMap;

class SettingsState {
    final HashMap<String, String> values = new HashMap<>();
    int writes;
    static boolean isSystemSettingsKey(long key) { return key == 1 || key == 3; }
    static int getDeviceIdFromKey(long key) { return key == 3 ? 1 : 0; }
    static class Setting {
        String value;
        public String getValue() { return value; }
    }
    public Setting getSettingLocked(String name) {
        Setting s = new Setting();
        s.value = values.get(name);
        return s;
    }
    public boolean insertSettingLocked(String name, String value, String tag, boolean makeDefault, boolean forceNonSystem, String pkg, boolean overrideable) {
        if (tag != null || makeDefault || !forceNonSystem || overrideable || !"android".equals(pkg) || !values.containsKey(name))
            throw new AssertionError("Unexpected update");
        writes++;
        values.put(name, value);
        return true;
    }
}
