package com.android.systemui.volume.oneui;

/**
 * Port of IchthysOS sliders/domain/model/VolumeDialogSliderType.kt: the sealed interface (Stream, RemoteMediaStream,
 * AudioSharingStream, each a data class of audioStream) as one value class; equal = same kind and stream.
 */
public final class VolumeDialogSliderType {
    public static final int STREAM = 0;
    public static final int REMOTE_MEDIA_STREAM = 1;
    public static final int AUDIO_SHARING_STREAM = 2;

    public final int kind;
    public final int audioStream;

    public VolumeDialogSliderType(int kind, int audioStream) {
        this.kind = kind;
        this.audioStream = audioStream;
    }

    @Override
    public boolean equals(Object o) {
        if (!(o instanceof VolumeDialogSliderType)) return false;
        VolumeDialogSliderType t = (VolumeDialogSliderType) o;
        return kind == t.kind && audioStream == t.audioStream;
    }

    @Override
    public int hashCode() {
        return kind * 31 + audioStream;
    }

    @Override
    public String toString() {
        return (kind == STREAM ? "Stream(" : kind == REMOTE_MEDIA_STREAM ? "Remote(" : "Sharing(") + audioStream + ")";
    }
}
