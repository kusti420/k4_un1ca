package com.android.systemui.volume.oneui;

import java.util.ArrayList;

/**
 * The CoroutineScope of IchthysOS's dialog (VolumeDialogScope, and the slider scopes inside it): everything a binder
 * launches registers its cancellation here; dispose() cancels all of it (repeatWhenAttached on detach).
 */
final class DialogScope {
    private final ArrayList<Runnable> disposers = new ArrayList<>();
    private boolean disposed;

    void add(Runnable disposer) {
        if (disposer == null) return;
        if (disposed) {
            disposer.run();
        } else {
            disposers.add(disposer);
        }
    }

    boolean isActive() {
        return !disposed;
    }

    void dispose() {
        if (disposed) return;
        disposed = true;
        for (int i = disposers.size() - 1; i >= 0; i--) {
            try {
                disposers.get(i).run();
            } catch (RuntimeException e) {
                OneUiVolume.logError("dispose", e);
            }
        }
        disposers.clear();
    }
}
