package android.graphics;
public class Bitmap {
    public enum Config { HARDWARE, ARGB_8888 }
    public boolean isRecycled() { return false; }
    public int getWidth() { return 1; }
    public int getHeight() { return 1; }
    public Config getConfig() { return Config.ARGB_8888; }
}
