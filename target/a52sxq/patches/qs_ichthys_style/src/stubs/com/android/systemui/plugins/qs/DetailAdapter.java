package com.android.systemui.plugins.qs;
public interface DetailAdapter {
    android.content.Intent getSettingsIntent();
    // == DIALOGS == (ShoalDetailDialog hosts the detail view; checked in customize.sh)
    CharSequence getTitle();
    Boolean getToggleState();
    void setToggleState(boolean state);
    android.view.View createDetailView(android.content.Context context, android.view.View convertView,
            android.view.ViewGroup parent);
    default boolean getToggleEnabled() { return true; }
    default int getDoneText() { return 0; }
    default int getSettingsText() { return 0; }
    // == /DIALOGS ==
}
