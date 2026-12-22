package android.view.accessibility;
public class AccessibilityNodeInfo {
    public static final int ACTION_DISMISS = 1 << 20;
    public static class AccessibilityAction {
        public static final AccessibilityAction ACTION_DISMISS = new AccessibilityAction();
    }
    public final java.util.List<AccessibilityAction> actions = new java.util.ArrayList<>();
    public void addAction(AccessibilityAction a) { actions.add(a); }
    public void setDismissable(boolean b) {}
}
