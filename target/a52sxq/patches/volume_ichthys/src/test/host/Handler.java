package android.os;
import java.util.*;

public class Handler {
    final Map<Runnable, Long> tasks = new LinkedHashMap<>();
    public void removeCallbacks(Runnable r) { tasks.remove(r); }
    public boolean postDelayed(Runnable r, long delay) {
        tasks.put(r, SystemClock.now + delay);
        return true;
    }
    public void advance(long ms) {
        SystemClock.now += ms;
        for (Runnable r : new ArrayList<>(tasks.keySet())) {
            if (tasks.getOrDefault(r, Long.MAX_VALUE) <= SystemClock.now) {
                tasks.remove(r);
                r.run();
            }
        }
    }
    public int count() { return tasks.size(); }
}
