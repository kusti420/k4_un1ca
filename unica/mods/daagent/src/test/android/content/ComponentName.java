package android.content;
public class ComponentName {
    public ComponentName(Context context, Class<?> cls) {
        if (!cls.getSimpleName().equals("PackageRefreshJob")) throw new AssertionError();
    }
}
