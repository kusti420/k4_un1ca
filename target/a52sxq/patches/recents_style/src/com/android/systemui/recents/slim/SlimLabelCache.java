package com.android.systemui.recents.slim;

import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Objects;

/** Labels and drawables for the current resource configuration and icon pack. */
final class SlimLabelCache<V, P> {
    // Keep three complete panels hot, including profiles and activities outside the current list.
    static final int CAPACITY = 3 * SlimLogic.MAX_MAX_APPS;
    private final LinkedHashMap<String, V> entries = new LinkedHashMap<>(CAPACITY, 0.75f, true);
    private String pack, locales;
    private int density, night;
    private long version;
    private P parsedPack;

    synchronized long configure(String selected, String languageTags, int dpi, int nightMode) {
        String normalized = selected == null ? "" : selected.trim();
        if (!normalized.equals(pack) || !languageTags.equals(locales) || density != dpi || night != nightMode) {
            pack = normalized;
            locales = languageTags;
            density = dpi;
            night = nightMode;
            forget(null);
        }
        return version;
    }

    synchronized void forget(String pkg) {
        version++;
        if (pkg == null || Objects.equals(pkg, pack)) {
            entries.clear();
            parsedPack = null;
        } else {
            for (Iterator<String> it = entries.keySet().iterator(); it.hasNext();) {
                if (SlimLogic.labelKeyIsPackage(it.next(), pkg)) it.remove();
            }
        }
    }

    synchronized V get(long stamp, String key) {
        return stamp == version ? entries.get(key) : null;
    }

    synchronized void put(long stamp, String key, V value) {
        if (stamp != version) return;
        entries.put(key, value);
        if (entries.size() > CAPACITY) {
            Iterator<String> oldest = entries.keySet().iterator();
            oldest.next();
            oldest.remove();
        }
    }

    synchronized P pack(long stamp) {
        return stamp == version ? parsedPack : null;
    }

    synchronized void savePack(long stamp, P value) {
        if (stamp == version) parsedPack = value;
    }
}
