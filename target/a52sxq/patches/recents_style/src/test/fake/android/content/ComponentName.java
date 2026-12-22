package android.content;
public class ComponentName {
    private final String name;
    private ComponentName(String name) { this.name = name; }
    public static ComponentName unflattenFromString(String s) { return new ComponentName(s); }
    public String flattenToShortString() { return name; }
}
