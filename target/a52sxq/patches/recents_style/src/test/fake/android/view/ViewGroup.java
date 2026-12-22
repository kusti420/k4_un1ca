package android.view;
public class ViewGroup extends View {
    public static class LayoutParams {
        public static final int MATCH_PARENT = -1, WRAP_CONTENT = -2;
        public int width, height;
        public LayoutParams(int w, int h) { width = w; height = h; }
        public void setMargins(int l, int t, int r, int b) {}
    }
    public final java.util.List<View> children = new java.util.ArrayList<>();
    public ViewGroup(android.content.Context c) { super(c); }
    public void addView(View v) { v.parent = this; children.add(v); }
    public void addView(View v, LayoutParams p) { v.layoutParams = p; addView(v); }
    public void removeAllViews() { children.clear(); }
    public void setClipChildren(boolean b) {}
    public void requestDisallowInterceptTouchEvent(boolean b) {}
    public boolean onInterceptTouchEvent(MotionEvent e) { return false; }
}
