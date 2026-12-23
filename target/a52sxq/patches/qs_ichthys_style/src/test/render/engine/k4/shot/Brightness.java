package k4.shot;

import android.view.Display;

import org.robolectric.annotation.Implementation;
import org.robolectric.annotation.Implements;
import org.robolectric.shadows.ShadowDisplay;
import org.robolectric.util.ReflectionHelpers;

/** Display.getBrightnessInfo (hidden): the range 0..1 and {@link #level}, which Robolectric does not report. */
@Implements(Display.class)
public class Brightness extends ShadowDisplay {
    /** Linear brightness; this one reads as 62 % on SettingsLib's curve. */
    public static float level = 0.1403f;

    @Implementation
    protected Object getBrightnessInfo() throws Exception {
        java.lang.reflect.Field f = Class.forName("sun.misc.Unsafe").getDeclaredField("theUnsafe");
        f.setAccessible(true);
        Object info = ((sun.misc.Unsafe) f.get(null)).allocateInstance(Class.forName("android.hardware.display.BrightnessInfo"));
        ReflectionHelpers.setField(info, "brightness", level);
        ReflectionHelpers.setField(info, "brightnessMinimum", 0f);
        ReflectionHelpers.setField(info, "brightnessMaximum", 1f);
        return info;
    }
}
