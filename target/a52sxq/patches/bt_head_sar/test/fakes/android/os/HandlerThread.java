package android.os;
public class HandlerThread {
    private boolean started;
    public HandlerThread(String name) {}
    public void start() { started = true; }
    public Looper getLooper() { if (!started) throw new IllegalStateException("not started"); return new Looper(); }
}
