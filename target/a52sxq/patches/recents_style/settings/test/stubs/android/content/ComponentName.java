package android.content;

public class ComponentName {
    private final String id;
    public ComponentName(String pkg, String name) { id = pkg + "/" + name; }
    public String flattenToShortString() { return id; }
    public static ComponentName unflattenFromString(String id) {
        int slash = id.indexOf('/');
        return slash > 0 ? new ComponentName(id.substring(0, slash), id.substring(slash + 1)) : null;
    }
}
