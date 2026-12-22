package android.graphics.drawable;
public class BitmapDrawable extends Drawable {
    private final android.graphics.Bitmap bitmap;
    public BitmapDrawable(android.graphics.Bitmap b) { bitmap = b; }
    public android.graphics.Bitmap getBitmap() { return bitmap; }
    public void draw(android.graphics.Canvas c) { c.target.color = bitmap.color; }
}
