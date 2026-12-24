package com.android.systemui.statusbar.phone;
public class KeyguardSecBottomAreaView extends android.widget.FrameLayout {
    public static class ConfigurationBasedDimensions { public int shortcutBottomMargin, shortcutSideMargin; }
    public kotlin.Lazy shortcutManager$delegate;
    public boolean isKeyguardVisible;
    public LockShortcutPosition shortcutPosition;   // added by customize.sh
    public KeyguardSecBottomAreaView(android.content.Context c) { super(c); }
    public native void updateLayout();
}
