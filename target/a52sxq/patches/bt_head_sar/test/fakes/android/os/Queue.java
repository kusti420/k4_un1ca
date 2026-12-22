package android.os;
import java.util.ArrayDeque;
/** The queue of the helper's thread. Nothing runs before drain(), like a thread that is still busy. */
public class Queue {
    private static final ArrayDeque<Runnable> Q = new ArrayDeque<>();
    public static boolean onThread;
    public static void post(Runnable r) { Q.add(r); }
    public static void drain() {
        onThread = true;
        try { while (!Q.isEmpty()) Q.poll().run(); } finally { onThread = false; }
    }
}
