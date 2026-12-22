package com.android.systemui.volume.oneui;

/**
 * Port of IchthysOS sliders/ui/viewmodel/VolumeDialogSliderIconProvider.kt plus the glyph swap of
 * OneUiVolumeSlider.kt (oneUiStreamIconRes).
 *
 * IchthysOS picks an AOSP drawable (getIconRes) and OneUiVolumeSlider then swaps every one of them for the One UI glyph
 * family. One UI's SystemUI has none of those AOSP drawables, so the drawable ids are kept here as symbolic constants
 * (same names, same decisions) and {@link #oneUiStreamIconRes} maps them onto {@link OneUiVolumeGlyphs} exactly as the
 * Kotlin `when` does. {@link #ICON_ZEN_MODE} stands for "the active mode's own icon" (Icon.Loaded without resId), which
 * IchthysOS draws unchanged with the glyph tint.
 *
 * Not 1:1 (One UI): the stream number first goes through {@link SamsungStreams#glyphStream} (SCO = voice call,
 * 21 / 22 = media) and One UI's Smart View (20) / Buds together (23) streams take the cast / audio sharing icon,
 * and a stream IchthysOS has no icon for takes the system glyph instead of IchthysOS's error() (a crash).
 */
public final class VolumeDialogSliderIconProvider {
    // R.drawable.* of IchthysOS (+ SettingsLib's remote and framework's ic_phone)
    public static final int IC_VOLUME_MEDIA = 1;
    public static final int IC_VOLUME_MEDIA_LOW = 2;
    public static final int IC_VOLUME_MEDIA_MUTE = 3;
    public static final int IC_VOLUME_MEDIA_BT = 4;
    public static final int IC_VOLUME_MEDIA_BT_MUTE = 5;
    public static final int IC_VOLUME_BT_SCO = 6;
    public static final int IC_VOLUME_REMOTE = 7;
    public static final int IC_VOLUME_REMOTE_MUTE = 8;
    public static final int IC_RING_VOLUME = 9;
    public static final int IC_RING_VOLUME_OFF = 10;
    public static final int IC_VOLUME_RINGER_VIBRATE = 11;
    public static final int IC_VOLUME_RINGER = 12;
    public static final int IC_VOLUME_RINGER_MUTE = 13;
    public static final int IC_ALARM = 14;
    public static final int IC_VOLUME_ALARM_MUTE = 15;
    public static final int IC_VOLUME_SYSTEM = 16;
    public static final int IC_VOLUME_SYSTEM_MUTE = 17;
    public static final int IC_VOLUME_VOICE_CHAT = 18;
    public static final int IC_VOLUME_VOICE_CHAT_MUTE = 19;
    public static final int IC_VOLUME_ACCESSIBILITY = 20;
    public static final int IC_PHONE = 21;
    /** The active Zen mode's icon (no resId). */
    public static final int ICON_ZEN_MODE = -1;

    static final int RINGER_MODE_SILENT = 0;
    static final int RINGER_MODE_VIBRATE = 1;

    private VolumeDialogSliderIconProvider() {}

    public static int getAudioSharingIcon(boolean isMuted) {
        return isMuted ? IC_VOLUME_MEDIA_BT_MUTE : IC_VOLUME_MEDIA_BT;
    }

    public static int getCastIcon(boolean isMuted) {
        return isMuted ? IC_VOLUME_REMOTE_MUTE : IC_VOLUME_REMOTE;
    }

    /**
     * getStreamIcon: the mode's icon while an active Zen mode blocks the stream, else getIconRes. ringerMode is the
     * ringer mode for RING / NOTIFICATION and null otherwise (ringerModeForStream).
     */
    public static int getStreamIcon(int stream, int level, int levelMin, int levelMax, boolean isMuted,
            boolean isRoutedToBluetooth, int ringerModeInternal, boolean zenBlocksStream) {
        if (zenBlocksStream) return ICON_ZEN_MODE;
        int s = SamsungStreams.glyphStream(stream);
        Integer ringerMode =
                s == SamsungStreams.STREAM_RING || s == SamsungStreams.STREAM_NOTIFICATION ? ringerModeInternal : null;
        return getIconRes(s, level, levelMin, levelMax, isMuted, isRoutedToBluetooth, ringerMode);
    }

    static int getIconRes(int stream, int level, int levelMin, int levelMax, boolean isMuted,
            boolean isRoutedToBluetooth, Integer ringerMode) {
        boolean isStreamOffline = level == 0 || isMuted;
        if (isRoutedToBluetooth) {
            if (stream == SamsungStreams.STREAM_VOICE_CALL) {
                return IC_VOLUME_BT_SCO;
            } else {
                return isStreamOffline ? IC_VOLUME_MEDIA_BT_MUTE : IC_VOLUME_MEDIA_BT;
            }
        }

        boolean isLevelLow = level < (levelMax + levelMin) / 2;
        if (isStreamOffline) {
            if (ringerMode != null) {
                if (ringerMode == RINGER_MODE_VIBRATE) return IC_VOLUME_RINGER_VIBRATE;
                if (ringerMode == RINGER_MODE_SILENT) return IC_RING_VOLUME_OFF;
            }
            Integer ringerOfflineIcon = null;
            switch (stream) {
                case SamsungStreams.STREAM_MUSIC: return IC_VOLUME_MEDIA_MUTE;
                case SamsungStreams.STREAM_NOTIFICATION: return IC_VOLUME_RINGER_MUTE;
                case SamsungStreams.STREAM_RING: return IC_VOLUME_RINGER_VIBRATE;
                case SamsungStreams.STREAM_ALARM: return IC_VOLUME_ALARM_MUTE;
                case SamsungStreams.STREAM_SYSTEM: return IC_VOLUME_SYSTEM_MUTE;
                case SamsungStreams.STREAM_ASSISTANT: return IC_VOLUME_VOICE_CHAT_MUTE;
                default: break;
            }
        }
        return getIconForStream(stream, isLevelLow);
    }

    static int getIconForStream(int stream, boolean isLevelLow) {
        switch (stream) {
            case SamsungStreams.STREAM_ACCESSIBILITY: return IC_VOLUME_ACCESSIBILITY;
            // This icon is different on TV
            case SamsungStreams.STREAM_MUSIC: return isLevelLow ? IC_VOLUME_MEDIA_LOW : IC_VOLUME_MEDIA;
            case SamsungStreams.STREAM_RING: return IC_RING_VOLUME;
            case SamsungStreams.STREAM_NOTIFICATION: return IC_VOLUME_RINGER;
            case SamsungStreams.STREAM_ALARM: return IC_ALARM;
            case SamsungStreams.STREAM_VOICE_CALL: return IC_PHONE;
            case SamsungStreams.STREAM_SYSTEM: return IC_VOLUME_SYSTEM;
            case SamsungStreams.STREAM_ASSISTANT: return IC_VOLUME_VOICE_CHAT;
            // IchthysOS: error("Unsupported stream: $stream")
            default: return IC_VOLUME_SYSTEM;
        }
    }

    /**
     * OneUiVolumeSlider.kt oneUiStreamIconRes: maps every drawable getIconRes can emit onto the One UI volume glyph
     * family; -1 when there is none (the zen mode icon), in which case the caller keeps the stock icon.
     */
    public static int oneUiStreamIconRes(int resId) {
        switch (resId) {
            // Media
            case IC_VOLUME_MEDIA:
            case IC_VOLUME_MEDIA_LOW: return OneUiVolumeGlyphs.MEDIA_NOTE_WAVES;
            case IC_VOLUME_MEDIA_MUTE: return OneUiVolumeGlyphs.MEDIA_MUTE;
            // Media routed to Bluetooth
            case IC_VOLUME_MEDIA_BT: return OneUiVolumeGlyphs.BLUETOOTH;
            case IC_VOLUME_MEDIA_BT_MUTE: return OneUiVolumeGlyphs.BLUETOOTH_MUTE;
            // Call audio routed to a Bluetooth headset (SCO)
            case IC_VOLUME_BT_SCO: return OneUiVolumeGlyphs.BLUETOOTH_CALL;
            // Remote / cast output
            case IC_VOLUME_REMOTE: return OneUiVolumeGlyphs.CAST;
            case IC_VOLUME_REMOTE_MUTE: return OneUiVolumeGlyphs.CAST_MUTE;
            // Ringtone
            case IC_RING_VOLUME: return OneUiVolumeGlyphs.RING;
            case IC_RING_VOLUME_OFF: return OneUiVolumeGlyphs.RING_MUTE;
            case IC_VOLUME_RINGER_VIBRATE: return OneUiVolumeGlyphs.VIBRATE;
            // Notification
            case IC_VOLUME_RINGER: return OneUiVolumeGlyphs.NOTIFICATION;
            case IC_VOLUME_RINGER_MUTE: return OneUiVolumeGlyphs.NOTIFICATION_MUTE;
            // Alarm
            case IC_ALARM: return OneUiVolumeGlyphs.ALARM;
            case IC_VOLUME_ALARM_MUTE: return OneUiVolumeGlyphs.ALARM_MUTE;
            // System sounds
            case IC_VOLUME_SYSTEM: return OneUiVolumeGlyphs.SYSTEM;
            case IC_VOLUME_SYSTEM_MUTE: return OneUiVolumeGlyphs.SYSTEM_MUTE;
            // Assistant / voice chat
            case IC_VOLUME_VOICE_CHAT: return OneUiVolumeGlyphs.VOICE_CHAT;
            case IC_VOLUME_VOICE_CHAT_MUTE: return OneUiVolumeGlyphs.VOICE_CHAT_MUTE;
            // Accessibility
            case IC_VOLUME_ACCESSIBILITY: return OneUiVolumeGlyphs.ACCESSIBILITY;
            // In-call / voice call
            case IC_PHONE: return OneUiVolumeGlyphs.CALL;
            default: return -1;
        }
    }

    /**
     * ZenModeInteractor.canBeBlockedByZenMode + activeModesBlockingStream(...).main != null, from the controller
     * state instead of the zen modes: an active mode (zen mode not off) whose policy disallows the stream's
     * category (MUSIC / ASSISTANT: media, ALARM: alarms, SYSTEM: system). One UI fills disallow* from the same
     * consolidated notification policy.
     */
    public static boolean zenBlocksStream(int stream, VolumeDialogStateModel state) {
        if (state.zenMode == 0) return false;
        switch (stream) {
            case SamsungStreams.STREAM_MUSIC:
            case SamsungStreams.SEM_STREAM_MULTI_SOUND:
            case SamsungStreams.SEM_STREAM_DUAL_AUDIO:
            case SamsungStreams.STREAM_ASSISTANT: return state.disallowMedia;
            case SamsungStreams.STREAM_NOTIFICATION: return state.disallowRinger;
            case SamsungStreams.STREAM_ALARM: return state.disallowAlarms;
            case SamsungStreams.STREAM_SYSTEM: return state.disallowSystem;
            default: return false;
        }
    }
}
