package k4.shot;

import android.content.ComponentName;
import android.media.session.MediaController;
import android.media.session.MediaSessionManager;
import android.os.UserHandle;

import org.robolectric.annotation.Implementation;
import org.robolectric.annotation.Implements;
import org.robolectric.shadows.ShadowMediaSessionManager;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Executor;

/** The per-user session calls SystemUI makes (hidden in the SDK): whatever the scene put in {@link #ACTIVE}. */
@Implements(MediaSessionManager.class)
public class MediaSessions extends ShadowMediaSessionManager {
    public static final List<MediaController> ACTIVE = new ArrayList<>();

    @Implementation
    protected List<MediaController> getActiveSessionsForUser(ComponentName listener, UserHandle user) {
        return new ArrayList<>(ACTIVE);
    }

    @Implementation
    protected void addOnActiveSessionsChangedListener(ComponentName listener, UserHandle user, Executor executor,
            MediaSessionManager.OnActiveSessionsChangedListener l) { }

    @Implementation
    protected void removeOnActiveSessionsChangedListener(MediaSessionManager.OnActiveSessionsChangedListener l) { }
}
