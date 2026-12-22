package com.android.systemui.statusbar.phone;
public class SystemUIDialog extends android.app.AlertDialog {
    protected SystemUIDialog(android.content.Context context) { super(context); }
    // == DIALOGS == (ShoalDetailDialog / ShoalColorDialogs: dependencies from Dependency; checked in customize.sh)
    public SystemUIDialog(android.content.Context context, int theme, boolean dismissOnDeviceLock) { super(context); }
    // == /DIALOGS ==
    // == EDITOR == (ShoalEditView reset confirmation; checked in customize.sh)
    public static void applyFlags(android.app.AlertDialog dialog, boolean showWhenLocked) {}
    // == /EDITOR ==
}
