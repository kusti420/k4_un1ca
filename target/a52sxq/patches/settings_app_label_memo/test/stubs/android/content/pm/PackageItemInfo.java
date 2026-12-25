package android.content.pm;
public class PackageItemInfo {
    public String packageName, real; public int labelRes; public CharSequence nonLocalizedLabel;
    public CharSequence loadLabel(PackageManager pm) { pm.reads++; return real; }
}
