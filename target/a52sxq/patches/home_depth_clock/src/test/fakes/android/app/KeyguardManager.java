package android.app;

import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.Executor;

/** One UI updates the local listener map before calling WindowManager on its first add and last removal. */
public final class KeyguardManager {
    public interface KeyguardLockedStateListener {
        void onKeyguardLockedStateChanged(boolean locked);
    }

    private final Map<KeyguardLockedStateListener, Executor> listeners = new HashMap<>();
    public boolean failAdd, failRemove, failRead, connected, locked;
    public int adds, removes, reads;
    public Runnable queued;

    public void addKeyguardLockedStateListener(Executor executor, KeyguardLockedStateListener listener) {
        listeners.put(listener, executor);
        if (listeners.size() > 1) return;
        adds++;
        if (failAdd) throw new IllegalStateException("registration failed");
        connected = true;
        queued = () -> listener.onKeyguardLockedStateChanged(false);
    }

    public void removeKeyguardLockedStateListener(KeyguardLockedStateListener listener) {
        listeners.remove(listener);
        if (!listeners.isEmpty()) return;
        removes++;
        if (failRemove) throw new IllegalStateException("removal failed");
        connected = false;
    }

    public boolean isKeyguardLocked() {
        reads++;
        if (failRead) throw new IllegalStateException("initial read failed");
        return locked;
    }

    public int size() {
        return listeners.size();
    }

    public void push(boolean next) {
        locked = next;
        if (connected) listeners.forEach((listener, executor) ->
                executor.execute(() -> listener.onKeyguardLockedStateChanged(next)));
    }
}
