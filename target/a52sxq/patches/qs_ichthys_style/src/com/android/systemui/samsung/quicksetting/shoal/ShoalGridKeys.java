package com.android.systemui.samsung.quicksetting.shoal;

import android.content.ContentResolver;
import android.database.ContentObserver;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;

import java.util.ArrayList;
import java.util.List;

/**
 * The Settings.Secure keys the grid reads (it never writes them; the editor's ShoalTileStore does):
 * <ul>
 * <li>{@link #BIG} (shared contract): the big tiles, comma-separated specs in order; unset = IchthysOS's default set
 * (ShoalJunctions.DEFAULT_BIG), "" = none.</li>
 * <li>{@link #JUNCTIONS}: the junction slots, IchthysOS ichthys_qs_junctions' format (QSPreferencesRepository.kt:537-560):
 * specs from the top junction down joined with ",", "-" for a free slot; unset = no junction tiles.</li>
 * </ul>
 */
final class ShoalGridKeys {
    static final String BIG = "k4_shoal_big_tiles";
    static final String JUNCTIONS = "k4_shoal_junctions";

    private ShoalGridKeys() {}

    /** The panel's arrangement of {@code specs} from the stored keys (see ShoalJunctions.arrange). */
    static List<ShoalJunctions.Page> arrange(ContentResolver cr, int user, List<String> specs) {
        List<String> big = ShoalJunctions.bigSpecs(cr == null ? null : ShoalTileStore.readChecked(cr, user, BIG), specs);
        List<String> slots = ShoalJunctions.decodeSlots(cr == null ? null : ShoalTileStore.readChecked(cr, user, JUNCTIONS));
        return ShoalJunctions.arrange(specs, big, slots);
    }

    /** Watches both keys (main thread callbacks); IchthysOS rebuilds on either (QSPreferencesRepository.kt:105-139). */
    static ContentObserver watch(ContentResolver cr, Runnable onChange) {
        ContentObserver o = new ContentObserver(new Handler(Looper.getMainLooper())) {
            @Override
            public void onChange(boolean selfChange) {
                onChange.run();
            }
        };
        try {
            cr.registerContentObserver(Settings.Secure.getUriFor(BIG), false, o);
            cr.registerContentObserver(Settings.Secure.getUriFor(JUNCTIONS), false, o);
            // the collapsed-only tiles leave the expanded panel (ShoalTileRules.expandedSpecs reads both)
            cr.registerContentObserver(Settings.Secure.getUriFor(ShoalTileRules.KEY_QUICK_ONLY), false, o);
            cr.registerContentObserver(Settings.Secure.getUriFor(ShoalTileRules.KEY_QUICK), false, o);
        } catch (Throwable t) {
            unwatch(cr, o);
            Log.w(ShoalQs.TAG, "watch grid keys", t);
            return null;
        }
        return o;
    }

    static void unwatch(ContentResolver cr, ContentObserver o) {
        if (o == null) return;
        try {
            cr.unregisterContentObserver(o);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "unwatch grid keys", t);
        }
    }

    /**
     * The specs of {@code tiles}, as the grid sees them. A tile without one (or with one already taken) gets a name no
     * key can hold, so it still shows as a circle of its own.
     */
    static List<String> specs(List<? extends com.android.systemui.plugins.qs.QSTile> tiles) {
        ArrayList<String> out = new ArrayList<>(tiles.size());
        java.util.HashSet<String> seen = new java.util.HashSet<>();
        for (int i = 0; i < tiles.size(); i++) {
            String s = null;
            try {
                s = tiles.get(i).getTileSpec();
            } catch (Throwable ignored) {
            }
            if (s == null || !seen.add(s)) s = "\u0000tile" + i;
            out.add(s);
        }
        return out;
    }
}
