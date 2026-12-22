package android.graphics;
public class Rect {
    public int left, top, right, bottom;
    public boolean isEmpty() { return left >= right || top >= bottom; }
    public int height() { return bottom - top; }
}
