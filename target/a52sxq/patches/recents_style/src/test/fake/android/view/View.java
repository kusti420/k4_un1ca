package android.view;
public class View {
    public static final int VISIBLE = 0, GONE = 8, OVER_SCROLL_NEVER = 2;
    public interface OnClickListener { void onClick(View v); }
    public interface OnLongClickListener { boolean onLongClick(View v); }
    public interface OnTouchListener { boolean onTouch(View v, MotionEvent e); }
    public static class MeasureSpec { public static int getSize(int spec) { return spec; } }
    protected final android.content.Context context;
    private OnClickListener click;
    private OnLongClickListener longClick;
    private OnTouchListener touch;
    private CharSequence description;
    private int visibility;
    private android.graphics.drawable.Drawable background;
    public ViewGroup parent;
    public ViewGroup.LayoutParams layoutParams;
    public View(android.content.Context c) { context = c; }
    public android.content.Context getContext() { return context; }
    public android.content.res.Resources getResources() { return context.getResources(); }
    public ViewGroup getParent() { return parent; }
    public void setOnClickListener(OnClickListener l) { click = l; }
    public void setOnLongClickListener(OnLongClickListener l) { longClick = l; }
    public void setOnTouchListener(OnTouchListener l) { touch = l; }
    public boolean performClick() { if (click == null) return false; click.onClick(this); return true; }
    public boolean performLongClick() { return longClick != null && longClick.onLongClick(this); }
    public boolean dispatchTouchEvent(MotionEvent e) { return touch != null && touch.onTouch(this, e) || onTouchEvent(e); }
    public boolean onTouchEvent(MotionEvent e) {
        if (click != null && e.getActionMasked() == MotionEvent.ACTION_UP) performClick();
        return click != null;
    }
    public void onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo info) {}
    public boolean performAccessibilityAction(int action, android.os.Bundle arguments) { return false; }
    public void setContentDescription(CharSequence d) { description = d; }
    private CharSequence stateDescription;
    public void setStateDescription(CharSequence d) { stateDescription = d; }
    public CharSequence getStateDescription() { return stateDescription; }
    public static class AccessibilityDelegate {
        public void onInitializeAccessibilityNodeInfo(View host, android.view.accessibility.AccessibilityNodeInfo info) {
            host.onInitializeAccessibilityNodeInfo(info);
        }
        public boolean performAccessibilityAction(View host, int action, android.os.Bundle arguments) {
            return host.performAccessibilityAction(action, arguments);
        }
    }
    public AccessibilityDelegate delegate;
    public void setAccessibilityDelegate(AccessibilityDelegate d) { delegate = d; }
    public CharSequence getContentDescription() { return description; }
    public void setVisibility(int v) { visibility = v; }
    public int getVisibility() { return visibility; }
    public void setBackground(android.graphics.drawable.Drawable d) { background = d; }
    public android.graphics.drawable.Drawable getBackground() { return background; }
    public void setBackgroundColor(int c) {}
    public void setClipToOutline(boolean b) {}
    public void setElevation(float e) {}
    private int paddingTop, paddingBottom;
    public void setPadding(int l, int t, int r, int b) { paddingTop = t; paddingBottom = b; }
    public int getPaddingTop() { return paddingTop; }
    public int getPaddingBottom() { return paddingBottom; }
    public void setOverScrollMode(int m) {}
    public void setVerticalScrollBarEnabled(boolean b) {}
    public void setTranslationX(float v) {}
    public void setTranslationY(float v) {}
    public void setAlpha(float v) {}
    public void setRotation(float v) {}
    public void setPressed(boolean b) {}
    public void cancelLongPress() {}
    public int getWidth() { return 300; }
    public int getHeight() { return 60; }
    public int getScrollY() { return 0; }
    public ViewPropertyAnimator animate() { return new ViewPropertyAnimator(); }
    public void startAnimation(android.view.animation.Animation a) {}
    public void clearAnimation() {}
    public void invalidate() {}
    public void post(Runnable r) {}
    public void postDelayed(Runnable r, long d) {}
    public boolean removeCallbacks(Runnable r) { return true; }
    protected void setMeasuredDimension(int w, int h) {}
    protected void onMeasure(int w, int h) {}
    protected void onDraw(android.graphics.Canvas c) {}
    protected void onAttachedToWindow() {}
    protected void onDetachedFromWindow() {}
    protected void onScrollChanged(int l, int t, int oldl, int oldt) {}
    public boolean dispatchKeyEventPreIme(KeyEvent e) { return false; }
    public android.window.OnBackInvokedDispatcher findOnBackInvokedDispatcher() { return null; }
}
