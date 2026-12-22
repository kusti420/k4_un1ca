package com.android.systemui.qs;
public interface QSHost {
    interface Callback { void onTilesChanged(); }
    void addCallback(Callback callback);
    void removeCallback(Callback callback);
    java.util.Collection getTiles();
    // == EDITOR == (ShoalTileStore / ShoalEditTiles; checked in customize.sh)
    java.util.List getSpecs();
    void changeTilesByUser(java.util.List previousTiles, java.util.List newTiles, boolean reset);
    com.android.systemui.plugins.qs.QSTile createTile(String spec);
    java.util.List getDefaultTileList();
    boolean isUnsupportedTile(String spec);
    boolean isAvailableCustomTile(String spec);
    default boolean shouldBeHiddenByKnox(String spec) { return false; }
    android.content.Context getUserContext();
    int getUserId();
    // == /EDITOR ==
}
