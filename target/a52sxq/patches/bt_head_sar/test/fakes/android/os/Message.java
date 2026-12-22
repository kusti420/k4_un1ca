package android.os;
public class Message {
    public int what, arg1, arg2;
    Handler target;
    public void sendToTarget() { Queue.post(() -> target.handleMessage(this)); }
}
