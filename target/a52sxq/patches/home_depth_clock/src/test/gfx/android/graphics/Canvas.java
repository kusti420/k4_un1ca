package android.graphics;
public class Canvas {
    public Bitmap target;
    public int textColor;
    public Canvas() {}
    public Canvas(Bitmap b) { target = b; }
    public int save() { return 0; }
    public void restoreToCount(int n) {}
    public void scale(float x, float y, float px, float py) {}
    public void drawText(String t, float x, float y, Paint p) { textColor = p.color; }
}
