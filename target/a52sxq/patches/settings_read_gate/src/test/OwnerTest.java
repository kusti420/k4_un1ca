package com.android.providers.settings;

import java.util.HashMap;

class OwnerTest {
    public static void main(String[] args) {
        int cases = 0, migrated = 0;
        String[] bits = {"0", "1", null, "2", ""};
        for (long key : new long[]{1, 0, 2, 3})
        for (String adaptive : bits)
        for (String schedule : bits)
        for (String master : bits)
        for (String type : new String[]{"0", "1", "2", "3", null, ""}) {
            SettingsState s = new SettingsState();
            s.values.put("blue_light_filter", master);
            s.values.put("blue_light_filter_adaptive_mode", adaptive);
            s.values.put("blue_light_filter_scheduled", schedule);
            s.values.put("blue_light_filter_type", type);
            s.values.put("blue_light_filter_on_time", "1140");
            s.values.put("blue_light_filter_off_time", "420");
            s.values.put("blue_light_filter_opacity", "8");
            s.values.values().removeIf(java.util.Objects::isNull);
            HashMap<String,String> expected = new HashMap<>(s.values);
            boolean repair = key == 1 && "0".equals(adaptive) && "0".equals(schedule)
                    && master != null && master.matches("[01]") && type != null && type.matches("[012]");
            if (repair) {
                expected.put("blue_light_filter_scheduled", "1");
                migrated++;
            }
            for (int load = 0; load < 2; load++) {
                if (args.length == 0) K4EyeComfort.restoreOwnerLocked(s, key);
                if (!expected.equals(s.values) || s.writes != (repair ? 1 : 0))
                    throw new AssertionError("Expected " + expected + " but read " + s.values);
            }
            cases++;
        }
        System.out.println("ECS load/reload: " + cases + " cases, " + migrated + " repaired");
    }
}
