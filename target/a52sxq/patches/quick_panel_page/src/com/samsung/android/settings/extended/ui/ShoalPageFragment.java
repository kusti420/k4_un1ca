package com.samsung.android.settings.extended.ui;

import com.android.settings.dashboard.DashboardFragment;
import com.android.settings.search.BaseSearchIndexProvider;
import com.samsung.android.settings.extended.utils.Utils;

/** K4_UN1CA Settings > UI settings > IchthysOS quick panel: res/xml/sec_ext_shoal_settings.xml, written by settings.sh. */
public class ShoalPageFragment extends DashboardFragment {
    /** The options were found by Settings search on the UI settings page and must stay so (registered by settings.sh). */
    public static final BaseSearchIndexProvider SEARCH_INDEX_DATA_PROVIDER =
            new BaseSearchIndexProvider(Utils.getResourceId("xml", "sec_ext_shoal_settings"));

    @Override
    public String getLogTag() {
        return "ShoalPage";
    }

    @Override
    public int getMetricsCategory() {
        return 0x2e8;
    }

    @Override
    public int getPreferenceScreenResId() {
        return Utils.getResourceId("xml", "sec_ext_shoal_settings");
    }
}
