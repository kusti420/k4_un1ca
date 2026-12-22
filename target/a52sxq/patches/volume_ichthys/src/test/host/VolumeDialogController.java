package com.android.systemui.plugins;
public class VolumeDialogController {
    public boolean visible;
    public void notifyVisible(boolean value) { visible = value; }
    public void userActivity() {}

    public int writes;
    public int level;
    public String address;
    public void getState() {}
    public void setStreamVolume(int stream, int volume, boolean fromUser) {
        address = null;
        level = volume;
        writes++;
    }
    public void setStreamVolumeDualAudio(int stream, int volume, String target) {
        address = target;
        level = volume;
        writes++;
    }
    public void setActiveStream(int stream, boolean fromUser) {}
    public static class State {
        public final android.util.SparseArray<StreamState> states = new android.util.SparseArray<>();
        public int activeStream, ringerModeInternal = 2, ringerModeExternal = 2, zenMode;
        public boolean aodEnabled, disallowAlarms, disallowMedia, disallowSystem, disallowRinger;
        public boolean fixedSCOVolume, remoteMic, dualAudio;
    }
    public static class StreamState {
        public int level, levelMin, levelMax = 15, name;
        public boolean dynamic, muted, muteSupported, routedToBluetooth, remoteFixedVolume;
        public String remoteLabel, bluetoothDeviceAddress, bluetoothDeviceName;
    }
}
