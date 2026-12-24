package androidx.recyclerview.widget;

import android.view.View;
import android.view.ViewGroup;

public class RecyclerView extends ViewGroup {
    public RecyclerView(android.content.Context c) { super(c); throw new RuntimeException("stub"); }
    protected void onLayout(boolean changed, int l, int t, int r, int b) { throw new RuntimeException("stub"); }
    public void addOnChildAttachStateChangeListener(OnChildAttachStateChangeListener l) { throw new RuntimeException("stub"); }

    public interface OnChildAttachStateChangeListener {
        void onChildViewAttachedToWindow(View view);
        void onChildViewDetachedFromWindow(View view);
    }
}
