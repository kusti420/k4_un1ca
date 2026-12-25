package com.samsung.android.settings.extended.ui;

import android.app.Activity;
import android.content.Context;
import android.text.Layout;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.List;
import k4.shot.Case;
import k4.shot.Scene;
import k4.shot.ShotCanvas;
import org.robolectric.Robolectric;
import org.robolectric.shadows.ShadowProcess;

/** The real page with a stored result: nothing recorded, a failure, an unknown end. Without SystemUI behind it. */
public final class PathScene implements Scene {
    @Override public List<Case> cases() {
        List<Case> all = new ArrayList<>();
        String[] locales = {"en-US","ar-EG","de-DE","es-ES","ja-JP","ru-RU","tr-TR","fr-FR"};
        for (String state : new String[]{"none","failed","unknown"}) for (String locale : locales)
            for (float font : new float[]{1f,2f}) for (boolean night : new boolean[]{false,true}) {
                Case c = new Case(state+"-"+locale.substring(0,2)+"-"+(int)(font*10)+(night ? "-dark" : "-light"));
                c.locale = locale; c.fontScale = font; c.night = night;
                all.add(c.set("state",state));
            }
        return all;
    }

    private static K4PathBook book(String state) {
        K4PathBook book = new K4PathBook();
        long t = 1790240000000L;
        if (!"none".equals(state)) {
            K4PathRun good = new K4PathRun("text_scan","b1p1t1",K4PathRun.order(1,1));
            int[] at = {0,28,39,116,268,302,510,517,530};
            for (int i = 0; i < at.length; i++) good.step(good.action.steps[i].name,t+at[i]);
            K4PathRun bad = new K4PathRun("text_scan","b1p1t2",K4PathRun.order(1,2));
            at = new int[]{0,75,148,302,415};
            for (int i = 0; i < at.length; i++) bad.step(bad.action.steps[i].name,t+500000+at[i]);
            boolean failed = "failed".equals(state);
            bad.close(failed ? K4PathRun.FAILED : K4PathRun.UNKNOWN,failed ? "camera_error" : "camera_closed",t+505383);
            book.add(List.of(good,bad),"9.3.246");
        }
        return book;
    }

    @Override public View build(Activity host, FrameLayout window, Case c) throws Exception {
        ShadowProcess.setUid(1000);
        host.getApplicationContext().createDeviceProtectedStorageContext().getSharedPreferences("k4_paths",Context.MODE_PRIVATE)
            .edit().putString("book",book(c.get("state","")).text()).commit();
        K4DiagnosticsActivity page = Robolectric.buildActivity(K4DiagnosticsActivity.class).get();
        page.setTheme(android.R.style.Theme_DeviceDefault_NoActionBar);
        page.onCreate(null);
        page.onResume();
        TextView text = text(page);
        String waiting = text.getText().toString();
        for (int i = 0; i < 100 && waiting.contentEquals(text.getText()); i++) { Thread.sleep(20); k4.shot.Shot.settle(); }
        ViewGroup content = page.findViewById(android.R.id.content);
        View view = content.getChildAt(0);
        content.removeView(view);
        window.setBackgroundColor(new K4Page(page).background());
        window.addView(view,new FrameLayout.LayoutParams(-1,-1));
        view.setTag(text);
        return view;
    }
    private static TextView text(K4DiagnosticsActivity page) throws Exception {
        java.lang.reflect.Field f = K4DiagnosticsActivity.class.getDeclaredField("happened");
        f.setAccessible(true);
        return (TextView)f.get(page);
    }

    @Override public List<String> check(View view, Case c, ShotCanvas drawn) {
        List<String> faults = new ArrayList<>();
        TextView text = (TextView)view.getTag();
        String want = K4PathText.lead(book(c.get("state","")),c.locale.substring(0,2),java.time.ZoneId.systemDefault());
        if (!text.getText().toString().startsWith(want)) faults.add("TEXT "+text.getText());
        Layout l = text.getLayout();
        if (l.getHeight() > text.getHeight()) faults.add("CUT "+l.getHeight()+">"+text.getHeight());
        // getLineWidth also counts the space nobody sees at the end of a wrapped line.
        for (int i = 0; i < l.getLineCount(); i++) if (l.getEllipsisCount(i) > 0 || l.getLineMax(i) > l.getWidth()+1) faults.add("WIDE line "+i);
        return faults;
    }
}
