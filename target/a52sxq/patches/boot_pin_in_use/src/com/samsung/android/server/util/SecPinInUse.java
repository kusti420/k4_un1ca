package com.samsung.android.server.util;

import java.io.BufferedReader;
import java.io.FileReader;

/** Called by VramdiskMlockManager.mlockAllFiles for each existing file of its list, in system_server. See module.prop. */
public final class SecPinInUse {
    private SecPinInUse() {}

    public static boolean inUse(String path) {
        return inUse(path, "/proc/self/maps");
    }

    /** False only for compiled code that this process, which runs all of it, has not mapped. */
    static boolean inUse(String path, String maps) {
        if (!path.endsWith(".odex") && !path.endsWith(".oat")) return true;
        String end = " " + path;
        boolean sawCode = false;
        try (BufferedReader r = new BufferedReader(new FileReader(maps))) {
            for (String l; (l = r.readLine()) != null; ) {
                if (l.endsWith(end)) return true;
                if (l.endsWith(".oat") || l.endsWith(".odex")) sawCode = true;
            }
        } catch (Exception e) {
            return true;
        }
        // no compiled code at all in the list: it says nothing about this file
        return !sawCode;
    }
}
