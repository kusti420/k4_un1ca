package android.content;
public class Intent {
    private final Integer state;
    public Intent(Integer state) { this.state = state; }
    public int getIntExtra(String name, int def) {
        return state != null && name.equals("android.bluetooth.adapter.extra.STATE") ? state : def;
    }
}
