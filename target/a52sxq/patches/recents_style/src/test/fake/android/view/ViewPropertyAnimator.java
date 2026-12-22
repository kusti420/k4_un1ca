package android.view;
public class ViewPropertyAnimator {
    /** Animations end when the test says so. */
    public static final java.util.ArrayDeque<Runnable> PENDING = new java.util.ArrayDeque<>();
    private android.animation.AnimatorListenerAdapter listener;
    public ViewPropertyAnimator translationX(float v) { return this; }
    public ViewPropertyAnimator translationY(float v) { return this; }
    public ViewPropertyAnimator alpha(float v) { return this; }
    public ViewPropertyAnimator rotation(float v) { return this; }
    public ViewPropertyAnimator setDuration(long v) { return this; }
    public ViewPropertyAnimator setListener(android.animation.AnimatorListenerAdapter l) { listener = l; return this; }
    public void start() {
        android.animation.AnimatorListenerAdapter l = listener;
        if (l != null) PENDING.add(() -> l.onAnimationEnd(null));
    }
}
