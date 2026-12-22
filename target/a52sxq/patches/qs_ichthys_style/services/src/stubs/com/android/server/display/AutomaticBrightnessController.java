package com.android.server.display;

import android.content.Context;
import android.os.Handler;

// Mirrors the members of Samsung's AutomaticBrightnessController that K4AutoBrightnessFloor links against
// (services.sh checks each descriptor against the decoded services.jar). Not shipped. No field initializers:
// a final field with a constant initializer would be inlined by javac.
public class AutomaticBrightnessController {
    public Context mContext;
    public AutomaticBrightnessHandler mHandler;
    public boolean mLightSensorEnabled;

    public final void updateAutoBrightness(boolean sendUpdate) { throw new RuntimeException(); }

    public final class AutomaticBrightnessHandler extends Handler {
        AutomaticBrightnessHandler(android.os.Looper looper) { super(looper); }
    }
}
