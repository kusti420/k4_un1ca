package com.android.systemui.recents.slim;

import android.app.WallpaperColors;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.MediaSessionManager;
import android.media.session.PlaybackState;
import android.util.Log;

import java.util.List;

/**
 * The now-playing app (RecentController.setMediaPlaying / setMedia, RecentPanelView.getTrackInfo). SlimRoms fed these
 * from SystemUI's NotificationMediaManager; IchthysOS moved Slim into the launcher and nothing calls them there any
 * more. Here SystemUI's own media sessions are read (MEDIA_CONTENT_CONTROL, which SystemUI holds) when the panel loads:
 * the playing app's card gets the track as its name, the album art as its icon and the art's colour as its card
 * colour, and it is listed before the other older apps.
 */
final class SlimMedia {
    private static final String TAG = "SlimRecents";

    final String pkg;
    private final MediaController controller;
    /** "mm:ss | artist - title", "artist - title" or "title - subtitle" (getTrackInfo), or null. */
    String track;
    Bitmap art;
    /** The art's main colour, 0 = none. */
    int color;

    private SlimMedia(MediaController controller) {
        this.controller = controller;
        this.pkg = controller.getPackageName();
    }

    /** Background thread. The first playing session, or null. */
    static SlimMedia playing(Context c) {
        try {
            MediaSessionManager msm = c.getSystemService(MediaSessionManager.class);
            if (msm == null) return null;
            List<MediaController> sessions = msm.getActiveSessions(null);
            if (sessions == null) return null;
            for (MediaController mc : sessions) {
                PlaybackState state = mc.getPlaybackState();
                if (state == null || state.getState() != PlaybackState.STATE_PLAYING) continue;
                return new SlimMedia(mc);
            }
        } catch (Throwable t) {
            Log.w(TAG, "media sessions", t);
        }
        return null;
    }

    /** Called once on the same worker, only if a resulting card uses this session. */
    boolean readMetadata() {
        try {
            MediaMetadata md = controller.getMetadata();
            if (md != null) {
                track = SlimLogic.trackInfo(text(md, MediaMetadata.METADATA_KEY_ARTIST),
                        text(md, MediaMetadata.METADATA_KEY_ALBUM), text(md, MediaMetadata.METADATA_KEY_TITLE),
                        md.getLong(MediaMetadata.METADATA_KEY_DURATION),
                        SlimLogic.joinTitle(text(md, MediaMetadata.METADATA_KEY_DISPLAY_TITLE),
                                text(md, MediaMetadata.METADATA_KEY_DISPLAY_SUBTITLE)));
                Bitmap art = md.getBitmap(MediaMetadata.METADATA_KEY_ALBUM_ART);
                if (art == null) art = md.getBitmap(MediaMetadata.METADATA_KEY_ART);
                if (art == null) art = md.getBitmap(MediaMetadata.METADATA_KEY_DISPLAY_ICON);
                if (art != null && !art.isRecycled()) {
                    this.art = art;
                    color = artColor(art);
                }
            }
            Log.d(TAG, "now playing: " + pkg + (track != null ? " \"" + track + "\"" : "")
                    + (this.art != null ? ", art" : ""));
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "media sessions", t);
            return false;
        }
    }

    private static String text(MediaMetadata md, String key) {
        CharSequence s = md.getText(key);
        return s != null && s.length() > 0 ? s.toString() : null;
    }

    private static int artColor(Bitmap art) {
        try {
            Bitmap small = art;
            if (art.getConfig() == Bitmap.Config.HARDWARE) small = art.copy(Bitmap.Config.ARGB_8888, false);
            if (small.getWidth() > 112 || small.getHeight() > 112) small = Bitmap.createScaledBitmap(small, 112, 112, true);
            Color c = WallpaperColors.fromBitmap(small).getPrimaryColor();
            return c != null ? c.toArgb() | 0xFF000000 : 0;
        } catch (Throwable t) {
            Log.w(TAG, "album art colour", t);
            return 0;
        }
    }
}
