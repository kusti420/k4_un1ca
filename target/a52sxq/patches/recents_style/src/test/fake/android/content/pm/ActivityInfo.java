package android.content.pm;
public class ActivityInfo {
    public CharSequence loadLabel(PackageManager pm) { return pm.label; }
    public android.graphics.drawable.Drawable loadIcon(PackageManager pm) { return new android.graphics.drawable.Drawable(); }
}
