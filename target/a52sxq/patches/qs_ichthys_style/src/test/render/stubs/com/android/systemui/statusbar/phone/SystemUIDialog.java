package com.android.systemui.statusbar.phone;

/**
 * SystemUI's dialog as the pictures need it. With shot.daynightdialog set it is light or dark by its caller's context,
 * as Theme.SystemUI.DayNightDialog's two parents are. SystemUI's own style is not used: its Material colours do not
 * resolve on AOSP's framework here (dark text on a black ground in the light theme).
 */
public class SystemUIDialog extends android.app.AlertDialog {
    protected SystemUIDialog(android.content.Context context) { super(context); }
    public SystemUIDialog(android.content.Context context, int theme, boolean dismissOnDeviceLock) { super(context, dayNight(context)); }
    public static void applyFlags(android.app.AlertDialog dialog, boolean showWhenLocked) {}

    /** 0 = the context's own alert dialog theme, as the other dialogs' pictures have it. */
    private static int dayNight(android.content.Context context) {
        if (!Boolean.getBoolean("shot.daynightdialog")) return 0;
        int night = context.getResources().getConfiguration().uiMode & android.content.res.Configuration.UI_MODE_NIGHT_MASK;
        return night == android.content.res.Configuration.UI_MODE_NIGHT_YES ? android.R.style.Theme_DeviceDefault_Dialog
                : android.R.style.Theme_DeviceDefault_Light_Dialog;
    }
}
