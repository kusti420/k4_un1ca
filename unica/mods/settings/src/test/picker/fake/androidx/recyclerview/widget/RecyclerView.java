package androidx.recyclerview.widget;
import android.view.View;
public class RecyclerView {
    public interface OnChildAttachStateChangeListener {
        void onChildViewAttachedToWindow(View view);
        void onChildViewDetachedFromWindow(View view);
    }
    public final android.content.Context context = new android.content.Context();
    public final java.util.List<View> rows = new java.util.ArrayList<>();
    public final java.util.List<OnChildAttachStateChangeListener> listeners = new java.util.ArrayList<>();
    public android.content.Context getContext() { return context; }
    public int getChildCount() { return rows.size(); }
    public View getChildAt(int i) { return rows.get(i); }
    public void addOnChildAttachStateChangeListener(OnChildAttachStateChangeListener l) { listeners.add(l); }
    public void attach(View row) { rows.add(row); for (OnChildAttachStateChangeListener l : listeners) l.onChildViewAttachedToWindow(row); }
}
