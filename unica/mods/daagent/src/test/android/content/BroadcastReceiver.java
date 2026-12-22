package android.content;
import java.util.concurrent.LinkedBlockingQueue;
public class BroadcastReceiver {
    public static final LinkedBlockingQueue<PendingResult> finished = new LinkedBlockingQueue<>();
    public static class PendingResult {
        public void finish() { finished.add(this); }
    }
    public PendingResult current;
    public PendingResult goAsync() { return current = new PendingResult(); }
}
