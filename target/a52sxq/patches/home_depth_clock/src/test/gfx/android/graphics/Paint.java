package android.graphics;
public class Paint {
    public static final int ANTI_ALIAS_FLAG = 1, SUBPIXEL_TEXT_FLAG = 128;
    public enum Align { CENTER }
    int color;
    private float size;
    public Paint(int flags) {}
    public void setColor(int c) { color = c; }
    public Typeface setTypeface(Typeface t) { return t; }
    public void setTextAlign(Align a) {}
    public void setFontFeatureSettings(String s) {}
    public void setTextSize(float s) { size = s; }
    public float getTextSize() { return size; }
    public float measureText(String s) { return 0.55f * size * s.length(); }
    public void getTextBounds(String s, int a, int b, Rect r) { r.top = (int) (-0.72f * size); }
}
