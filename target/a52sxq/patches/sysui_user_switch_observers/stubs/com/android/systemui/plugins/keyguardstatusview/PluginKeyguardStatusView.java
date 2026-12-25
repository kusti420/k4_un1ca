package com.android.systemui.plugins.keyguardstatusview;

public interface PluginKeyguardStatusView {
    interface Callback {}
    void setPluginFaceWidgetCallback(Callback callback);
}
