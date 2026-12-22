package android.graphics.drawable;
public class Drawable {
    public static class ConstantState { public Drawable newDrawable() { return new Drawable(); } }
    public ConstantState getConstantState() { return null; }
    public Drawable mutate() { return this; }
    public void setBounds(android.graphics.Rect r) {}
}
