package android.content;

public class Intent {
    public static final String ACTION_MAIN = "main", CATEGORY_LAUNCHER = "launcher";
    public Intent(String action) {}
    public Intent addCategory(String category) { return this; }
}
