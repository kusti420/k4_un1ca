package android.app;

import android.content.Context;
import android.content.DialogInterface;

public class AlertDialog {
    public static DialogInterface.OnClickListener save;
    public static DialogInterface.OnMultiChoiceClickListener toggle;
    public static boolean[] selected;
    public static class Builder {
        public Builder(Context c) {}
        public Builder setTitle(CharSequence title) { return this; }
        public Builder setMultiChoiceItems(CharSequence[] labels, boolean[] checked,
                DialogInterface.OnMultiChoiceClickListener listener) {
            toggle = listener;
            selected = checked;
            return this;
        }
        public Builder setSingleChoiceItems(CharSequence[] labels, int checked,
                DialogInterface.OnClickListener listener) { return this; }
        public Builder setItems(CharSequence[] labels, DialogInterface.OnClickListener listener) { return this; }
        public Builder setNegativeButton(int label, DialogInterface.OnClickListener listener) { return this; }
        public Builder setPositiveButton(int label, DialogInterface.OnClickListener listener) {
            save = listener;
            return this;
        }
        public AlertDialog show() { return new AlertDialog(); }
    }
}
