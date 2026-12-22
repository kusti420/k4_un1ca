package android.content;
public class Context {
    public float density = 1f, fontScale = 1f;
    public android.content.pm.PackageManager packages = new android.content.pm.PackageManager();
    public android.content.res.Resources getResources() { return new android.content.res.Resources(this); }
    public android.content.pm.PackageManager getPackageManager() { return packages; }
    public void startActivity(Intent i) {}
}
