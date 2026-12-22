package androidx.picker3.app;
/** Stub: the real class extends androidx.appcompat AlertDialog (show() comes from android.app.Dialog). */
public class SeslColorPickerDialog extends android.app.Dialog {
    public interface OnColorSetListener { void onColorSet(int color); }
    public SeslColorPickerDialog(android.content.Context c, OnColorSetListener l, int color, int[] recent, boolean opacity) { super(c); }
}
