package com.android.systemui.samsung.quicksetting.shoal;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.pm.ServiceInfo;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import com.android.systemui.plugins.qs.QSTile;
import com.android.systemui.qs.QSHost;
import com.android.systemui.util.DeviceState;

import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Consumer;

/**
 * Every tile the editor can show: the current ones (live QSTile objects of the host) and the ones Samsung offers to add,
 * the IchthysOS editor's "tiles" list (EditTileViewModel: spec, icon, label, category, isCurrent). The catalog is
 * Samsung's own, as its editors build it:
 * <ul>
 * <li>stock tiles: the resource sec_quick_settings_tiles_stock (StockTilesRepository with QUICK_PANEL_COMPOSE), minus
 * custom(...) entries, isUnsupportedTile, !isAvailableCustomTile, shouldBeHiddenByKnox; each is created with
 * QSHost.createTile, kept only if isAvailable(), its state collected and the tile destroyed — Samsung's
 * QSCMainViewController.show + SecTileQueryHelper$TileCollector flow (listen until isTileReady, copy the state, take
 * getTileLabel, destroy).</li>
 * <li>installed tile services: PackageManager intent android.service.quicksettings.action.QS_TILE with meta-data, spec
 * CustomTile.toSpec ("custom(" + flattenToShortString + ")"), filtered like SecTileQueryHelper$$ExternalSyntheticLambda0:
 * SEM_DEFAULT_TILE_USER_POLICY = OWNER on a secondary user, SEM_DEFAULT_TILE_DEXMODE_ONLY, isUnsupportedTile,
 * !isAvailableCustomTile, the Wi-Fi calling tile while VoWiFi is off, shouldBeHiddenByKnox. Label and icon from the
 * ServiceInfo, as IconAndNameCustomRepository does; no tile is bound.</li>
 * </ul>
 */
final class ShoalEditTiles {
    /** One tile of the editor (IchthysOS EditTileViewModel). */
    static final class Tile implements ShoalTileRules.Categorized {
        final String spec;
        CharSequence label;
        Drawable icon;
        int category;
        boolean current;
        /** Reuse metadata only while the host keeps the same live instance. */
        QSTile liveSource;
        boolean filledLive;
        /** IchthysOS EditTileViewModel.isRemovable; Samsung's editors let every tile go. */
        final boolean removable = true;

        Tile(String spec) {
            this.spec = spec;
            label = spec;
            category = ShoalTileRules.UNKNOWN;
        }

        @Override
        public int category() {
            return category;
        }

        @Override
        public String name() {
            return label != null ? label.toString() : spec;
        }
    }

    private static final String QS_TILE_ACTION = "android.service.quicksettings.action.QS_TILE";
    private static final String META_USER_POLICY = "android.service.quicksettings.SEM_DEFAULT_TILE_USER_POLICY";
    private static final String META_DEX_ONLY = "android.service.quicksettings.SEM_DEFAULT_TILE_DEXMODE_ONLY";
    private static final String META_CATEGORY = "android.service.quicksettings.TILE_CATEGORY";
    private static final String WFC_CLASS = "com.sec.unifiedwfc.ux.quicksettings.WFCQSTileService";
    /** How long a created catalog tile may take to report isTileReady before its state is taken as it is. */
    private static final long READY_TIMEOUT_MS = 1500L;

    private final Context context;
    private final QSHost host;
    private final int user;
    private final Handler main = new Handler(Looper.getMainLooper());
    /** Every tile known while the editor is open (current or not), by spec, one object each. */
    private final LinkedHashMap<String, Tile> known = new LinkedHashMap<>();
    /** Category of custom tiles, from their service. */
    private final HashMap<String, Integer> customCategory = new HashMap<>();
    /** Catalog tiles still collecting their state, with the step that finishes (and destroys) each. */
    private final LinkedHashMap<QSTile, Runnable> collecting = new LinkedHashMap<>();
    private boolean released;
    private int loadGeneration;

    ShoalEditTiles(Context context, QSHost host, int user) {
        this.user = user;
        this.context = context;
        this.host = host;
    }

    /**
     * The current tiles in host order, then every other known tile (the catalog, and tiles that were current while the
     * editor was open: once removed they are offered again, as IchthysOS lists every tile). One Tile object per spec for
     * the editor's life, so its views keep their place for the slide. Main thread.
     */
    List<Tile> all() {
        ArrayList<Tile> out = new ArrayList<>();
        HashMap<String, Tile> seen = new HashMap<>();
        try {
            Collection<?> live = host.getTiles();
            if (live != null) {
                for (Object o : live) {
                    if (!(o instanceof QSTile)) continue;
                    QSTile q = (QSTile) o;
                    String spec = q.getTileSpec();
                    if (spec == null || seen.containsKey(spec)) continue;
                    Tile t = known.get(spec);
                    if (t == null) {
                        t = new Tile(spec);
                        known.put(spec, t);
                    }
                    if (!t.filledLive || t.liveSource != q) {
                        // the editor shows a tile's icon and name, not its live state (ShoalEditWideTile :1085-1088)
                        // A new instance can publish its metadata after the first refresh.
                        // Retry incomplete state on the next host or catalog notification.
                        t.liveSource = fill(t, q, q.getState()) ? q : null;
                        t.filledLive = true;
                    }
                    t.category = categoryOf(spec);
                    t.current = true;
                    seen.put(spec, t);
                    out.add(t);
                }
            }
        } catch (Throwable e) {
            Log.w(ShoalQs.TAG, "editor tiles: getTiles", e);
        }
        for (Tile t : known.values()) {
            if (seen.containsKey(t.spec)) continue;
            t.current = false;
            t.liveSource = null;
            if (t.spec.startsWith("custom(")) t.category = categoryOf(t.spec);
            out.add(t);
        }
        return out;
    }

    /** Every spec the editor may write: the current ones and those Samsung offers or created while it was open. */
    ArrayList<String> allowedSpecs() {
        ArrayList<String> out = new ArrayList<>(ShoalTileStore.specs(host));
        for (String s : known.keySet()) if (!out.contains(s)) out.add(s);
        return out;
    }

    private int categoryOf(String spec) {
        if (spec.startsWith("custom(")) {
            Integer c = customCategory.get(spec);
            return c != null ? c : ShoalTileRules.PROVIDED_BY_APP;
        }
        return ShoalTileRules.stockCategory(spec);
    }

    private boolean fill(Tile t, QSTile q, QSTile.State s) {
        CharSequence label = null;
        try {
            label = q.getTileLabel();
        } catch (Throwable ignored) {
        }
        if ((label == null || label.length() == 0) && s != null) label = s.label;
        if (label != null && label.length() > 0) t.label = ShoalIcons.oneLine(label);
        if (s == null) return false;
        if (ShoalNightGlyph.is(t.spec)) {
            t.icon = new ShoalNightGlyph(s.state == 2);          // Tile.STATE_ACTIVE
            return label != null && label.length() > 0;
        }
        QSTile.Icon ic = null;
        try {
            if (s.iconSupplier != null) ic = (QSTile.Icon) s.iconSupplier.get();
        } catch (Throwable ignored) {
        }
        if (ic == null) ic = s.icon;
        if (ic != null) {
            try {
                Drawable d = ShoalIcons.own(ic.getDrawable(context), context.getResources());
                if (d != null) {
                    t.icon = d.mutate();
                    return label != null && label.length() > 0;
                }
            } catch (Throwable e) {
                Log.w(ShoalQs.TAG, "editor tiles: icon " + t.spec, e);
            }
        }
        return false;
    }

    /**
     * Loads the catalog: custom tiles on a background thread, then the stock tiles on the main thread. {@code done}
     * runs on the main thread each time more tiles are known. Main thread.
     */
    void load(Runnable done) {
        // A locale change can start another query before the old labels reach the main thread.
        final int generation = ++loadGeneration;
        new Thread(() -> {
            LinkedHashMap<String, Tile> custom = new LinkedHashMap<>();
            HashMap<String, Integer> categories = new HashMap<>();
            boolean complete = false;
            try {
                complete = queryCustom(custom, categories);
            } catch (Throwable e) {
                Log.w(ShoalQs.TAG, "editor tiles: custom query", e);
            }
            final boolean replaceCategories = complete;
            main.post(() -> {
                if (released || generation != loadGeneration) return;
                // An absent service invalidates old metadata only after a complete query.
                if (replaceCategories) customCategory.clear();
                customCategory.putAll(categories);
                List<String> current = ShoalTileStore.specs(host);
                for (Tile t : custom.values()) if (!known.containsKey(t.spec)) known.put(t.spec, t);
                done.run();
                loadStock(current, done);
            });
        }, "ShoalEditTiles").start();
    }

    private boolean queryCustom(Map<String, Tile> out, Map<String, Integer> categories) {
        PackageManager pm = context.getPackageManager();
        List<ResolveInfo> services = pm.queryIntentServices(new Intent(QS_TILE_ACTION), PackageManager.GET_META_DATA);
        boolean vowifi = true;
        try {
            vowifi = DeviceState.getVoWifiEnableState(context) != 0;
        } catch (Throwable ignored) {
        }
        boolean complete = true;
        for (ResolveInfo ri : services) {
            ServiceInfo si = ri.serviceInfo;
            if (si == null) continue;
            ComponentName cn = new ComponentName(si.packageName, si.name);
            Bundle meta = si.metaData;
            if (meta != null) {
                if ("OWNER".equals(meta.getString(META_USER_POLICY, "")) && user != 0) continue;
                if (meta.getBoolean(META_DEX_ONLY, false)) continue;
            }
            String spec = "custom(" + cn.flattenToShortString() + ")";
            try {
                if (host.isUnsupportedTile(spec)) continue;
                if (!host.isAvailableCustomTile(spec)) continue;
                if (WFC_CLASS.equalsIgnoreCase(cn.getClassName()) && !vowifi) continue;
                if (host.shouldBeHiddenByKnox(spec)) continue;
            } catch (Throwable e) {
                complete = false;
                Log.w(ShoalQs.TAG, "editor tiles: filter " + spec, e);
                continue;
            }
            Tile t = new Tile(spec);
            try {
                CharSequence l = si.loadLabel(pm);
                if (l != null && l.length() > 0) t.label = ShoalIcons.oneLine(l);
                t.icon = si.loadIcon(pm);
            } catch (Throwable e) {
                Log.w(ShoalQs.TAG, "editor tiles: label " + spec, e);
            }
            // IconAndNameCustomRepository: the service's TILE_CATEGORY, else system app / app (TileCategory.kt:70-79)
            int c = ShoalTileRules.categoryFor(meta != null ? meta.getString(META_CATEGORY) : null);
            if (c < 0) {
                ApplicationInfo ai = si.applicationInfo;
                boolean system = ai != null && (ai.flags & ApplicationInfo.FLAG_SYSTEM) != 0;
                c = system ? ShoalTileRules.PROVIDED_BY_SYSTEM_APP : ShoalTileRules.PROVIDED_BY_APP;
            }
            t.category = c;
            categories.put(spec, c);
            out.put(spec, t);
        }
        return complete;
    }

    private static List<String> stockSpecs(Context context) {
        ArrayList<String> out = new ArrayList<>();
        int id = context.getResources().getIdentifier("sec_quick_settings_tiles_stock", "string",
                "com.android.systemui");
        if (id == 0) return out;
        for (String s : context.getResources().getString(id).split(",")) {
            s = s.trim();
            if (!s.isEmpty() && !s.startsWith("custom(") && !out.contains(s)) out.add(s);
        }
        return out;
    }

    private void loadStock(List<String> current, Runnable done) {
        List<String> stock;
        try {
            stock = stockSpecs(context);
        } catch (Throwable e) {
            Log.w(ShoalQs.TAG, "editor tiles: stock list", e);
            return;
        }
        for (String spec : stock) {
            if (current.contains(spec) || known.containsKey(spec)) continue;
            QSTile q;
            try {
                if (host.isUnsupportedTile(spec) || !host.isAvailableCustomTile(spec)
                        || host.shouldBeHiddenByKnox(spec)) {
                    continue;
                }
                q = host.createTile(spec);
                if (q == null) continue;
                if (!q.isAvailable()) {
                    q.destroy();
                    continue;
                }
            } catch (Throwable e) {
                Log.w(ShoalQs.TAG, "editor tiles: create " + spec, e);
                continue;
            }
            Tile t = new Tile(spec);
            t.category = ShoalTileRules.stockCategory(spec);
            known.put(spec, t);
            collect(q, t, done);
        }
        done.run();
    }

    /** SecTileQueryHelper$TileCollector for one tile: listen until ready (or a timeout), take its state, destroy it. */
    private void collect(QSTile q, Tile t, Runnable done) {
        final int generation = loadGeneration;
        final boolean[] finished = {false};
        final Object owner = this;
        final QSTile.Callback[] cb = new QSTile.Callback[1];
        Runnable finish = () -> {
            if (finished[0]) return;
            finished[0] = true;
            collecting.remove(q);
            try {
                q.removeCallback(cb[0]);
                q.setListening(owner, false);
                // The host can promote this spec while the temporary tile is waiting.
                // Still detach and destroy the collector, but never replace live metadata.
                if (!released && generation == loadGeneration && known.get(t.spec) == t && !t.filledLive) {
                    QSTile.State s = q.getState();
                    fill(t, q, s != null ? s.copy() : null);
                }
            } catch (Throwable e) {
                Log.w(ShoalQs.TAG, "editor tiles: state " + t.spec, e);
            }
            try {
                q.destroy();
            } catch (Throwable e) {
                Log.w(ShoalQs.TAG, "editor tiles: destroy " + t.spec, e);
            }
            if (!released) done.run();
        };
        cb[0] = state -> main.post(() -> {
            try {
                if (q.isTileReady()) finish.run();
            } catch (Throwable e) {
                finish.run();
            }
        });
        collecting.put(q, finish);
        try {
            q.addCallback(cb[0]);
            q.setListening(owner, true);
            q.refreshState();
        } catch (Throwable e) {
            Log.w(ShoalQs.TAG, "editor tiles: listen " + t.spec, e);
        }
        main.postDelayed(finish, READY_TIMEOUT_MS);
    }

    /**
     * EditModeViewModel.onAnyConfigurationChange (:109-174): a locale or font change reloads the names. The current
     * tiles are read again from their live tiles; the catalog's are collected again (call {@link #load} after this).
     * Main thread.
     */
    void relabel() {
        java.util.Iterator<Map.Entry<String, Tile>> it = known.entrySet().iterator();
        while (it.hasNext()) {
            Tile t = it.next().getValue();
            if (t.current) t.filledLive = false;
            else it.remove();
        }
    }

    /** The editor is gone: tiles still collecting are destroyed now. Main thread. */
    void release() {
        released = true;
        for (Runnable finish : new ArrayList<>(collecting.values())) finish.run();
        collecting.clear();
    }
}
