package android.view;
public class GestureDetector {
    public static class SimpleOnGestureListener {
        public boolean onFling(MotionEvent a, MotionEvent b, float vx, float vy) { return false; }
    }
    public GestureDetector(android.content.Context c, SimpleOnGestureListener l) {}
    public boolean onTouchEvent(MotionEvent e) { return false; }
}
