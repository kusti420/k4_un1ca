package com.android.systemui.plugins;

import android.content.ComponentName;
import android.os.Handler;
import android.util.SparseArray;

/** Compile-time mirror of One UI 9's plugin interface (smali_classes2, checked by customize.sh). Not shipped. */
public interface VolumeDialogController {
    void addCallback(Callbacks callbacks, Handler handler);
    void removeCallback(Callbacks callbacks);
    void getState();
    void notifyVisible(boolean visible);
    void userActivity();
    void setActiveStream(int stream, boolean sync);
    void setStreamVolumeDualAudio(int stream, int level, String address);
    void setStreamVolume(int stream, int level, boolean fromUser);
    void setRingerMode(int ringerModeNormal, boolean external);
    boolean isVolumeStarEnabled();

    interface Callbacks {
        void onAccessibilityModeChanged(Boolean showA11yStream);
        void onCaptionComponentStateChanged(Boolean isComponentEnabled, Boolean fromTooltip);
        void onCaptionEnabledStateChanged(Boolean isEnabled, Boolean checkBeforeSwitch);
        void onConfigurationChanged();
        void onDismissRequested(int reason);
        default void onKeyEvent(boolean isKeyDown, boolean isVibrating) {}
        void onLayoutDirectionChanged(int layoutDirection);
        default void onPlaySound(int stream, boolean fromKey) {}
        default void onPlaySound(int stream, boolean fromKey, int direction) {}
        void onScreenOff();
        void onShowCsdWarning(int csdWarning, int durationMs);
        void onShowRequested(int reason, boolean keyguardLocked, int lockTaskModeState);
        void onShowSafetyWarning(int flags);
        void onShowSilentHint();
        void onShowVibrateHint();
        default void onShowVolumeLimiterToast() {}
        void onStateChanged(State state);
        void onVolumeChangedFromKey();
    }

    final class State {
        public int activeStream;
        public boolean aodEnabled;
        public boolean disallowAlarms;
        public boolean disallowMedia;
        public boolean disallowRinger;
        public boolean disallowSystem;
        public ComponentName effectsSuppressor;
        public String effectsSuppressorName;
        public boolean dualAudio;
        public boolean fixedSCOVolume;
        public boolean remoteMic;
        public int ringerModeExternal;
        public int ringerModeInternal;
        public final SparseArray<StreamState> states = new SparseArray<>();
        public int zenMode;
    }

    final class StreamState {
        public String bluetoothDeviceAddress;
        public String bluetoothDeviceName;
        public boolean remoteFixedVolume;
        public boolean dynamic;
        public int level;
        public int levelMax;
        public int levelMin;
        public boolean muteSupported;
        public boolean muted;
        public int name;
        public String remoteLabel;
        public boolean routedToBluetooth;
    }
}
