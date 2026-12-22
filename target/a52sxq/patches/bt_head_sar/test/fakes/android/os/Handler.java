package android.os;
public class Handler {
    public Handler(Looper looper) { if (looper == null) throw new NullPointerException(); }
    public void handleMessage(Message msg) {}
    public final Message obtainMessage(int what, int arg1, int arg2) {
        Message m = new Message();
        m.what = what; m.arg1 = arg1; m.arg2 = arg2; m.target = this;
        return m;
    }
}
