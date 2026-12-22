package android.content;
public class Context {
    public final CharSequence getText(int id) { return id == 1 ? "On" : id == 2 ? "Off" : null; }
}
