package android.content.pm;

public class ResolveInfo {
    public final ResolveInfo activityInfo = this;
    public final ResolveInfo applicationInfo = this;
    public String packageName = "visible", name = ".Main";
    public CharSequence loadLabel(PackageManager pm) { return "Visible"; }
}
