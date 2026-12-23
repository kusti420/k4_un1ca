package android.view.accessibility;
public class AccessibilityNodeInfo {
    public static final int ACTION_DISMISS = 1 << 20;
    public static class AccessibilityAction {
        public static final AccessibilityAction ACTION_DISMISS = new AccessibilityAction(1 << 20);
        public static final AccessibilityAction ACTION_EXPAND = new AccessibilityAction(1 << 18);
        public static final AccessibilityAction ACTION_COLLAPSE = new AccessibilityAction(1 << 19);
        private final int id;
        private AccessibilityAction(int id) { this.id = id; }
        public int getId() { return id; }
    }
    public final java.util.List<AccessibilityAction> actions = new java.util.ArrayList<>();
    public void addAction(AccessibilityAction a) { actions.add(a); }
    public void setDismissable(boolean b) {}
    public CharSequence className;
    public void setClassName(CharSequence c) { className = c; }
}
