package com.samsung.android.settings.extended.ui;

import android.content.Context;
import java.util.HashMap;
import java.util.Map;

/** Fixed schema. Never serialize property names, arbitrary map entries, or exception messages. */
final class K4DeviceFacts {
    private K4DeviceFacts() {}

    static String summary(Context c) {
        Map<String,String> facts = new HashMap<>();
        // Independent failure domains. The schema fills missing fields even on a locked boot.
        try { K4BoardFacts.collect(c, facts); } catch (RuntimeException | LinkageError denied) {}
        try { K4KernelFacts.collect(c, facts); } catch (RuntimeException | LinkageError denied) {}
        try { K4InstallFacts.collect(c, facts); } catch (RuntimeException | LinkageError denied) {}
        try { K4HardwareFacts.collect(c, facts); } catch (RuntimeException | LinkageError denied) {}
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < K4DeviceSchema.KEYS.length; i++) {
            String key = K4DeviceSchema.KEYS[i];
            String value = facts.get(key);
            out.append("device.").append(key).append('=')
                    .append(allowed(i, value) ? value : "unknown").append('\n');
        }
        return out.toString();
    }

    private static boolean allowed(int index, String value) {
        return value != null && value.length() <= 96 &&
                ("unknown".equals(value) || K4DeviceSchema.RULES[index].matcher(value).matches());
    }

    // Treat stored snapshots as untrusted. Reject duplicates, truncation and extra fields.
    static boolean valid(String text) {
        if (text == null || text.length() > 8192) return false;
        int offset = 0;
        for (int i = 0; i < K4DeviceSchema.KEYS.length; i++) {
            String prefix = "device." + K4DeviceSchema.KEYS[i] + "=";
            if (!text.startsWith(prefix, offset)) return false;
            offset += prefix.length();
            int end = text.indexOf('\n', offset);
            if (end < 0 || !allowed(i, text.substring(offset, end))) return false;
            offset = end + 1;
        }
        // Older builds ended with the first byte of the param partition. The system app may not read
        // that partition, so it was always unknown. Keep the boots they stored.
        return offset == text.length()
                || text.substring(offset).matches("device[.]param_byte0=(unknown|[0-9]{1,3})\n");
    }
}
