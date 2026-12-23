package com.android.systemui.plugins.qs;
import com.android.systemui.animation.Expandable;
public interface QSTile {
    interface Callback { void onStateChanged(State state); }
    abstract class Icon {
        public abstract android.graphics.drawable.Drawable getDrawable(android.content.Context context);
    }
    class State {
        public CharSequence contentDescription;
        public boolean disabledByPolicy;
        public String expandedAccessibilityClassName;
        public boolean handlesLongClick;
        public Icon icon;
        public java.util.function.Supplier iconSupplier;
        public CharSequence label;
        public CharSequence secondaryLabel;
        public int state;
        public CharSequence stateDescription;
        public State copy() {
            State o = new State();
            o.contentDescription = contentDescription;
            o.disabledByPolicy = disabledByPolicy;
            o.expandedAccessibilityClassName = expandedAccessibilityClassName;
            o.handlesLongClick = handlesLongClick;
            o.icon = icon;
            o.iconSupplier = iconSupplier;
            o.label = label;
            o.secondaryLabel = secondaryLabel;
            o.state = state;
            o.stateDescription = stateDescription;
            return o;
        }
        public CharSequence getStateText(int arrayResId, android.content.res.Resources res) { return null; }
    }
    void addCallback(Callback callback);
    void removeCallback(Callback callback);
    void click(Expandable expandable);
    void secondaryClick(Expandable expandable);
    void longClick(Expandable expandable);
    State getState();
    int getCurrentTileUser();
    CharSequence getTileLabel();
    String getTileSpec();
    void setListening(Object owner, boolean listening);
    default DetailAdapter getDetailAdapter() { return null; }
    default boolean isDetailAvailable() { return true; }
    default void doDetailUnavailableAction() {}
    // == DIALOGS == (ShoalDetailDialog: the tile listens for its detail while the dialog shows)
    void setDetailListening(boolean listening);
    // == /DIALOGS ==
    // == EDITOR == (ShoalEditTiles: Samsung's SecTileQueryHelper$TileCollector flow; checked in customize.sh)
    void destroy();
    boolean isAvailable();
    default boolean isTileReady() { return false; }
    void refreshState();
    // == /EDITOR ==
}
