package android.view;
public class View {
    public int id;
    public final java.util.List<View> children = new java.util.ArrayList<>();
    public View(int id, View... kids) { this.id = id; children.addAll(java.util.Arrays.asList(kids)); }
    public View findViewById(int want) {
        if (want == 0) return null;
        if (id == want) return this;
        for (View v : children) { View found = v.findViewById(want); if (found != null) return found; }
        return null;
    }
}
