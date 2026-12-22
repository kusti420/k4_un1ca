package android.graphics;
/** One flat colour. */
public class Bitmap {
    public enum Config { ARGB_8888, HARDWARE }
    public int color;
    private final int w, h;
    private boolean recycled;
    private Bitmap(int w, int h) { this.w = w; this.h = h; }
    public static Bitmap createBitmap(int w, int h, Config c) { return new Bitmap(w, h); }
    public int getWidth() { return w; }
    public int getHeight() { return h; }
    public int getPixel(int x, int y) { return color; }
    public void getPixels(int[] out, int off, int stride, int x, int y, int pw, int ph) { java.util.Arrays.fill(out, color); }
    public Config getConfig() { return Config.ARGB_8888; }
    public boolean isRecycled() { return recycled; }
    public void recycle() { recycled = true; }
}
