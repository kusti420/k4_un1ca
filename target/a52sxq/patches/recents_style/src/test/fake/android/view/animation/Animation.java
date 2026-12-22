package android.view.animation;
public class Animation {
    public interface AnimationListener {
        void onAnimationStart(Animation a);
        void onAnimationRepeat(Animation a);
        void onAnimationEnd(Animation a);
    }
    public void setInterpolator(Object i) {}
    public void setDuration(long d) {}
    public void setAnimationListener(AnimationListener l) {}
}
