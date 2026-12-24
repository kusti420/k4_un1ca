package android.content.res;
public class Resources {
    public final java.util.Map<String, Integer> ids = new java.util.HashMap<>();
    public int getIdentifier(String name, String type, String pkg) {
        return "id".equals(type) && "com.android.settings".equals(pkg) ? ids.getOrDefault(name, 0) : 0;
    }
}
