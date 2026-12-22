package com.samsung.android.settings.extended.ui;

import android.content.Context;
import androidx.preference.PreferenceScreen;
import androidx.preference.TwoStatePreference;

public class PageTest {
    static void check(boolean ok, String what) {
        if (!ok) throw new AssertionError(what);
    }
    public static void main(String[] a) {
        for (boolean on : new boolean[] {true, false}) {
            ShoalQsStyleController.on = on;
            PreferenceScreen s = new PreferenceScreen();
            TwoStatePreference row = new TwoStatePreference();
            row.checked = !on;
            s.rows.put("sec_ext_shoal_qs", row);
            new ShoalPageSwitchController(new Context(), "sec_ext_shoal_qs").displayPreference(s);
            check(row.checked == on, "a hidden switch must carry the real state");
            check((on ? "On" : "Off").contentEquals(new ShoalPageEntryController(new Context(), "sec_ext_shoal_page").getSummary()),
                    "entry row summary");
        }
        new ShoalPageSwitchController(new Context(), "sec_ext_shoal_qs").displayPreference(new PreferenceScreen());
        System.out.println("PageTest passed");
    }
}
