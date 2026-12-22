package com.samsung.android.settings.extended.ui;

import android.app.ApplicationExitInfo;
import java.util.Arrays;
import java.util.List;

/** A package's exit history also lists its helper processes: never report one as the app itself. */
final class K4Exits {
    /** Helper process suffixes of SystemUI, Settings, launcher and camera. Other names are not printed. */
    private static final List<String> HELPERS = Arrays.asList(
            "appclips.screenshot", "edgelighting", "fgservices", "multiwindowui", "screenshot",
            "sweetsweetdesserts", "tuner", "QuickSettingsTile", "remote", "ui", "cocktailsettings", "QrTileService");

    private K4Exits() {}

    /** Null for the main process, else a listed helper suffix or "other". */
    static String helper(ApplicationExitInfo exit, String host) {
        String name = exit.getProcessName();
        if (host.equals(name)) return null;
        if (name != null && name.startsWith(host + ":")) {
            String suffix = name.substring(host.length() + 1);
            if (HELPERS.contains(suffix)) return suffix;
        }
        return "other";
    }
}
