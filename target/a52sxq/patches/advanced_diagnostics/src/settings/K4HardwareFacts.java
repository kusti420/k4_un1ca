package com.samsung.android.settings.extended.ui;

import android.content.Context;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.Locale;
import java.util.Map;

/** Read-only snapshot. No factory commands, module identifiers or privilege escalation. */
final class K4HardwareFacts {
    private static final String UNKNOWN = "unknown";

    private K4HardwareFacts() {}

    static void collect(Context c, Map<String, String> m) {
        m.put("panel", allowed("panel", read("/sys/class/lcd/panel/lcd_type")));
        m.put("touch", allowed("touch", read("/sys/class/sec/tsp/input/device/name")));
        m.put("camera_rear", camera("rear"));
        m.put("camera_front", camera("front"));
        m.put("camera_rear2", allowed("camera_rear2", read("/sys/class/camera/rear/rear2_camtype")));
        String battery = allowed("battery_vendor", read("/sys/class/power_supply/battery/manufacturer"));
        if (UNKNOWN.equals(battery))
            battery = allowed("battery_vendor", read("/sys/class/power_supply/battery/batt_type"));
        m.put("battery_vendor", battery);
        m.put("storage_vendor", allowed("storage_vendor", read("/sys/block/sda/device/vendor")));
        m.put("param_byte0", bootFlag());
    }

    private static String camera(String side) {
        String prefix = "/sys/class/camera/" + side + "/" + side + "_cam";
        // A52sxq camtype defaults to Sony even when camfw still says NULL NULL.
        // Firmware is only a readiness check. Never include it in the snapshot.
        String fw = read(prefix + "fw");
        if (fw == null || !fw.matches("[A-Za-z0-9]{11} [A-Za-z0-9]{11}")) return UNKNOWN;
        String type = allowed("camera_" + side, read(prefix + "type"));
        return (fw.charAt(4) == 'L') == type.startsWith("SLSI_") ? type : UNKNOWN;
    }

    static String allowed(String key, String raw) {
        if (key == null || raw == null || raw.length() > 128 || !raw.matches("[ -~]+")) return UNKNOWN;
        String value = raw.trim().toUpperCase(Locale.ROOT);
        String pattern;
        switch (key) {
            case "panel": pattern = "SDC_(?!000000|FFFFFF)[0-9A-F]{6}"; break;
            case "touch": pattern = "STM_TS|FTS5CU56A"; break;
            case "camera_rear": pattern = "SONY_IMX682|SLSI_S5KGW1P"; break;
            case "camera_front": pattern = "SONY_IMX616|SLSI_S5KGD2"; break;
            case "camera_rear2": pattern = "SLSI_S5K3L6"; break;
            case "battery_vendor": pattern = "SDI|SAMSUNG|SAMSUNG SDI|ATL|BYD|LG|LGC|SCUD|SUNWODA|COSMX"; break;
            case "storage_vendor": pattern = "SAMSUNG|SKHYNIX|SK HYNIX|HYNIX|MICRON|TOSHIBA|KIOXIA|WDC|SANDISK"; break;
            case "param_byte0": pattern = "[0-9]|[1-9][0-9]|1[0-9]{2}|2[0-4][0-9]|25[0-5]"; break;
            default: return UNKNOWN;
        }
        return value.matches(pattern) ? value : UNKNOWN;
    }

    private static String read(String path) {
        try (FileInputStream in = new FileInputStream(path)) {
            byte[] data = new byte[129];
            int total = 0;
            while (total < data.length) {
                int n = in.read(data, total, data.length - total);
                if (n < 0) {
                    if (total > 0 && data[total - 1] == '\n') total--;
                    return new String(data, 0, total, StandardCharsets.US_ASCII);
                }
                if (n == 0) break;
                total += n;
            }
        } catch (IOException | SecurityException unavailable) {
            return null;
        }
        return null;
    }

    private static String bootFlag() {
        File param = new File("/dev/block/by-name/param");
        try {
            if (!param.canRead() || !param.getCanonicalPath().matches("/dev/block/sd[a-z][0-9]+"))
                return UNKNOWN;
            try (FileInputStream in = new FileInputStream(param)) {
                return allowed("param_byte0", Integer.toString(in.read()));
            }
        } catch (IOException | SecurityException unavailable) {
            return UNKNOWN;
        }
    }
}
