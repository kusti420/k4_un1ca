package android.view;
public class MotionEvent {
    public static final int ACTION_DOWN = 0, ACTION_UP = 1, ACTION_MOVE = 2, ACTION_CANCEL = 3;
    private final int action;
    private float x, y;
    public MotionEvent(int action, float x, float y) { this.action = action; this.x = x; this.y = y; }
    public static MotionEvent obtain(MotionEvent e) { return new MotionEvent(e.action, e.x, e.y); }
    public void setLocation(float x, float y) { this.x = x; this.y = y; }
    public void recycle() {}
    public int getActionMasked() { return action; }
    public float getX() { return x; }
    public float getY() { return y; }
    public float getRawX() { return x; }
    public float getRawY() { return y; }
}
