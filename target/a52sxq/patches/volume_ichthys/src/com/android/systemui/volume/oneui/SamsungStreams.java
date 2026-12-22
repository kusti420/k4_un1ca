package com.android.systemui.volume.oneui;

/**
 * The one place where One UI's VolumeDialogController differs from the AOSP one IchthysOS's code was written against.
 * Not IchthysOS code: an adapter, so that the ported code keeps the AOSP meaning of a stream model.
 *
 * - Units: One UI reports the media streams (3, and its own 21 "app/pin device" and 22 "second dual-audio device";
 *   VolumeDialogControllerImpl.isMediaStream) in fine units, StreamState.level = semGetFineVolume(3) x 10, i.e. 100
 *   per step, while levelMin / levelMax stay in steps (getStreamMinVolumeInt / getStreamMaxVolume). Writes take the
 *   same units back (setStreamVolume -> semSetFineVolume(3, level / 10)). IchthysOS works in whole steps.
 * - SCO: One UI's own panel writes Bluetooth SCO (6) one below the level it shows unless the call uses the remote
 *   mic (AudioManagerController.applyState: VolumePanelValues.isBluetoothSco && !isRemoteMic -> realLevel - 1).
 * - Streams AOSP does not have: 6 (SCO, AOSP folds it into the voice call), 20 (Smart View), 21 / 22 (media, see
 *   above), 23 (Buds together / audio sharing). Only the glyph choice needs them (IchthysOS's
 *   VolumeDialogSliderIconProvider ends in error() for an unknown stream).
 */
public final class SamsungStreams {
    public static final int STREAM_VOICE_CALL = 0;
    public static final int STREAM_SYSTEM = 1;
    public static final int STREAM_RING = 2;
    public static final int STREAM_MUSIC = 3;
    public static final int STREAM_ALARM = 4;
    public static final int STREAM_NOTIFICATION = 5;
    public static final int STREAM_BLUETOOTH_SCO = 6;
    public static final int STREAM_ACCESSIBILITY = 10;
    public static final int STREAM_ASSISTANT = 11;
    public static final int SEM_STREAM_SMART_VIEW = 20;
    public static final int SEM_STREAM_MULTI_SOUND = 21;
    public static final int SEM_STREAM_DUAL_AUDIO = 22;
    public static final int SEM_STREAM_AUDIO_SHARING = 23;
    /** AOSP / One UI VolumeDialogControllerImpl.DYNAMIC_STREAM_BROADCAST and DYNAMIC_STREAM_REMOTE_START_INDEX. */
    public static final int DYNAMIC_STREAM_BROADCAST = 99;
    public static final int DYNAMIC_STREAM_REMOTE_START_INDEX = 100;

    static final int FINE_PER_STEP = 100;

    private SamsungStreams() {}

    /** One UI VolumeDialogControllerImpl.isMediaStream. */
    public static boolean isFineMedia(int stream) {
        return stream == STREAM_MUSIC || stream == SEM_STREAM_MULTI_SOUND || stream == SEM_STREAM_DUAL_AUDIO;
    }

    /** One UI level -> IchthysOS level (whole steps). */
    public static int levelToSteps(int stream, int level) {
        return isFineMedia(stream) ? Math.round(level / (float) FINE_PER_STEP) : level;
    }

    /** IchthysOS level (whole steps) -> what One UI's VolumeDialogController.setStreamVolume takes. */
    public static int stepsToLevel(int stream, int steps, boolean remoteMic) {
        if (isFineMedia(stream)) return steps * FINE_PER_STEP;
        if (stream == STREAM_BLUETOOTH_SCO && !remoteMic) return Math.max(0, steps - 1);
        return steps;
    }

    /** The AOSP stream whose glyph a One UI stream takes (SCO = the voice call, 21 / 22 = media). */
    public static int glyphStream(int stream) {
        if (stream == STREAM_BLUETOOTH_SCO) return STREAM_VOICE_CALL;
        if (stream == SEM_STREAM_MULTI_SOUND || stream == SEM_STREAM_DUAL_AUDIO) return STREAM_MUSIC;
        return stream;
    }

    /** One UI streams that look like IchthysOS's cast (remote) slider or audio-sharing slider. */
    public static boolean looksRemote(int stream) {
        return stream == SEM_STREAM_SMART_VIEW;
    }

    public static boolean looksAudioSharing(int stream) {
        return stream == SEM_STREAM_AUDIO_SHARING;
    }
}
