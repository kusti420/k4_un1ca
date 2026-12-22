package android.widget;

public class Toast {
    public static final int LENGTH_SHORT = 0;
    public static int notices;
    public static Toast makeText(android.content.Context c, CharSequence text, int length) { return new Toast(); }
    public void show() { notices++; }
}
