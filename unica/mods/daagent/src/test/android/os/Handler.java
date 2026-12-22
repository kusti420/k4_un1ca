package android.os;
import java.util.concurrent.LinkedBlockingQueue;
public class Handler {
    public static final LinkedBlockingQueue<Runnable> timers = new LinkedBlockingQueue<>();
    public Handler(Looper looper) {}
    public boolean postDelayed(Runnable task, long delay) {
        if (delay != 4000) throw new AssertionError();
        return timers.add(task);
    }
    public void removeCallbacks(Runnable task) { timers.remove(task); }
}
