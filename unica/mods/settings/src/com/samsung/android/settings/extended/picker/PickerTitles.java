package com.samsung.android.settings.extended.picker;

import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import android.view.View;
import android.widget.TextView;

import androidx.recyclerview.widget.RecyclerView;

/**
 * Lets row titles of the app lists this ROM builds wrap to a second line. The picker library's row layouts are
 * single-line and shared with Samsung's own pages, so only the list handed in here is changed, row by row as each
 * one is attached (after its bind, before its measure). The library never sets the title's line count in code.
 */
public final class PickerTitles implements RecyclerView.OnChildAttachStateChangeListener {
    private static final String TAG = "PickerTitles";
    private static boolean sLogged;

    private final int mTitle;
    private final int mTitleFrame;

    private PickerTitles(int title, int titleFrame) {
        mTitle = title;
        mTitleFrame = titleFrame;
    }

    public static void wrap(RecyclerView list) {
        Context context = list.getContext();
        int title = context.getResources().getIdentifier("title", "id", context.getPackageName());
        if (title == 0) {
            logOnce("no id/title, app names stay on one line");
            return;
        }
        PickerTitles titles = new PickerTitles(title,
                context.getResources().getIdentifier("title_frame", "id", context.getPackageName()));
        list.addOnChildAttachStateChangeListener(titles);
        for (int i = 0; i < list.getChildCount(); i++) {
            titles.onChildViewAttachedToWindow(list.getChildAt(i));
        }
    }

    @Override
    public void onChildViewAttachedToWindow(View row) {
        View title = row.findViewById(mTitle);
        if (title instanceof TextView) {
            TextView text = (TextView) title;
            text.setSingleLine(false);
            text.setMaxLines(2);
            text.setEllipsize(TextUtils.TruncateAt.END);
        } else if (mTitleFrame != 0 && row.findViewById(mTitleFrame) != null) {
            // separators have neither; a title area without a title means the library changed
            logOnce("row without a title view, its name stays on one line");
        }
    }

    @Override
    public void onChildViewDetachedFromWindow(View row) {}

    private static void logOnce(String message) {
        if (sLogged) return;
        sLogged = true;
        Log.w(TAG, message);
    }
}
