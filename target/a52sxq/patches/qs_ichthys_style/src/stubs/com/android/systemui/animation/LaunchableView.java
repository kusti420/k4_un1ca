package com.android.systemui.animation;
public interface LaunchableView {
    default android.graphics.Rect getPaddingForLaunchAnimation() { return null; }
    default void onActivityLaunchAnimationEnd() { }
    void setShouldBlockVisibilityChanges(boolean block);
}
