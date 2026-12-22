package android.content.res;
public class Resources {
    private final android.content.Context c;
    public Resources(android.content.Context c) { this.c = c; }
    public android.util.DisplayMetrics getDisplayMetrics() {
        android.util.DisplayMetrics m = new android.util.DisplayMetrics();
        m.density = c.density;
        m.scaledDensity = c.density * c.fontScale;
        return m;
    }
    public Configuration getConfiguration() { return new Configuration(); }
}
