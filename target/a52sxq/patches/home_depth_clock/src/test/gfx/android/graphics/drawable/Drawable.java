package android.graphics.drawable;
public abstract class Drawable {
    public abstract void draw(android.graphics.Canvas c);
    public android.graphics.Rect getBounds() { return new android.graphics.Rect(); }
}
