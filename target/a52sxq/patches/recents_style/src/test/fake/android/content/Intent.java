package android.content;
public class Intent {
    public static final String ACTION_MAIN = "main", CATEGORY_LAUNCHER = "launcher";
    public static final int FLAG_ACTIVITY_NEW_TASK = 1, FLAG_ACTIVITY_RESET_TASK_IF_NEEDED = 2;
    public Intent(String action) {}
    public Intent addCategory(String c) { return this; }
    public Intent setComponent(ComponentName c) { return this; }
    public Intent addFlags(int flags) { return this; }
    public ComponentName getComponent() { return null; }
}
