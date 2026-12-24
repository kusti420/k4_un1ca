package k4.shot;

import android.app.Activity;
import android.content.res.Configuration;
import android.view.View;
import android.view.ViewGroup;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * The shade is taken down while it is open, as SystemUI does when the text size, language or theme changes: the resources
 * already have the new values, the views have not been told, and an ancestor of the whole tree is removed at once.
 *
 * ViewGroup.dispatchDetachedFromWindow walks its children by a count taken up front. A view that moves, adds or removes
 * views of a parent still in that walk makes it hit an empty slot (SystemUI crashes) or skip or repeat a view. So: no
 * crash, and every view that was attached is detached exactly once.
 */
final class Teardown {
    private Teardown() {}

    static void check(Activity a, ViewGroup window, List<String> faults) {
        Configuration now = new Configuration(a.getResources().getConfiguration());
        now.fontScale = now.fontScale >= 1.5f ? 1f : 2f;
        a.getResources().updateConfiguration(now, null);
        List<View> top = remove(window, "text size", faults);
        if (top == null) return;
        // attached again, then taken down right after a turn: laid out in the new shape, what that layout posted still waits
        for (View v : top) window.addView(v);
        Shot.settle();
        int w = window.getHeight(), h = window.getWidth();
        window.measure(View.MeasureSpec.makeMeasureSpec(w, View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(h, View.MeasureSpec.EXACTLY));
        window.layout(0, 0, w, h);
        remove(window, "turn", faults);
    }

    /** Null when it crashed. */
    private static List<View> remove(ViewGroup window, String when, List<String> faults) {
        Map<View, int[]> seen = new LinkedHashMap<>();
        List<View> top = new ArrayList<>();
        for (int i = 0; i < window.getChildCount(); i++) {
            top.add(window.getChildAt(i));
            watch(window.getChildAt(i), seen);
        }
        try {
            for (View v : top) window.removeView(v);
        } catch (RuntimeException e) {
            StringBuilder s = new StringBuilder("TEARDOWN (" + when + ") " + e);
            for (StackTraceElement at : e.getStackTrace()) {
                if (s.length() > 700) break;
                s.append(" < ").append(at.getClassName().replaceAll(".*[.]", "")).append('.').append(at.getMethodName());
            }
            faults.add(s.toString());
            return null;
        }
        for (Map.Entry<View, int[]> e : seen.entrySet()) {
            int n = e.getValue()[0];
            if (n != 1) faults.add("TEARDOWN (" + when + ") " + e.getKey().getClass().getSimpleName() + " detached " + n + " times");
        }
        return top;
    }

    private static void watch(View v, Map<View, int[]> seen) {
        if (v.isAttachedToWindow()) {
            int[] n = new int[1];
            seen.put(v, n);
            v.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                @Override public void onViewAttachedToWindow(View x) {}
                @Override public void onViewDetachedFromWindow(View x) { n[0]++; }
            });
        }
        if (!(v instanceof ViewGroup)) return;
        for (int i = 0; i < ((ViewGroup) v).getChildCount(); i++) watch(((ViewGroup) v).getChildAt(i), seen);
    }
}
