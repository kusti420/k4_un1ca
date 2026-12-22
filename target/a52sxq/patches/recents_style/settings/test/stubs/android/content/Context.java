package android.content;

public class Context {
    public ContentResolver getContentResolver() { return new ContentResolver(); }
    public android.content.pm.PackageManager getPackageManager() { return new android.content.pm.PackageManager(); }
    public Context getResources() { return this; }
    public Context getConfiguration() { return this; }
    public java.util.List<java.util.Locale> getLocales() { return java.util.List.of(java.util.Locale.ENGLISH); }
}
