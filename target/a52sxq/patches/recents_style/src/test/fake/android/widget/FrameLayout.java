package android.widget;
public class FrameLayout extends android.view.ViewGroup {
    public static class LayoutParams extends android.view.ViewGroup.LayoutParams {
        public LayoutParams(int w, int h) { super(w, h); }
        public LayoutParams(int w, int h, int gravity) { super(w, h); }
    }
    public FrameLayout(android.content.Context c) { super(c); }
    public void setClipToPadding(boolean b) {}
}
