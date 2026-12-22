import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.os.SemSystemProperties;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Map;

/** The plain clock's colour against the picture under it: home-only and shared home+lock builds (real classes). */
public final class ColorTest {
    static final String PKG = "com.samsung.android.wallpaper.live.homeclock.";
    static final String PROP = "persist.sys.home_depth_clock";
    static int passed, failed;

    static void check(String what, boolean ok) {
        if (ok) passed++; else { failed++; System.out.println("FAIL " + what); }
    }

    static Object field(Object o, Class<?> k, String name) throws Exception {
        Field f = k.getDeclaredField(name);
        f.setAccessible(true);
        return f.get(o);
    }

    static Bitmap flat(int color) {
        Bitmap b = Bitmap.createBitmap(1080, 2340, Bitmap.Config.ARGB_8888);
        b.color = color;
        return b;
    }

    static int drawn(String prop, int background) throws Exception {
        SemSystemProperties.P.put(PROP + "_color", prop);
        Constructor<?> c = Class.forName(PKG + "ClockNode").getDeclaredConstructors()[0];
        c.setAccessible(true);
        Object node = c.newInstance(new android.content.Context(), 1080, 2340, -1f, flat(background), null, null, false);
        Canvas canvas = new Canvas();
        ((i3.j) node).a(canvas);
        return canvas.textColor;
    }

    public static void main(String[] args) throws Exception {
        int white = 0xffffffff, black = 0xff000000, dark = 0xff252525;
        check("default on a white picture is dark", drawn("", white) == dark);
        check("auto on a white picture is dark", drawn("auto", white) == dark);
        check("default on a black picture is white", drawn("", black) == white);
        check("chosen white stays white", drawn("white", white) == white);
        check("#RRGGBB stays", drawn("#ff0000", white) == 0xffff0000);

        // shared home+lock wallpaper: afterBuild must give the clock the picture under it
        SemSystemProperties.P.put(PROP, "1");
        SemSystemProperties.P.put(PROP + "_color", "accent");
        android.content.Context ctx = new android.content.Context();
        ctx.keyguard = new android.app.KeyguardManager();
        h3.b p = new h3.b(ctx, 3, 0, null);
        p.g = 1080;
        p.h = 2340;
        p.f = new i3.k(ctx);
        p.e = new g0.a();
        i3.c back = new i3.c(ctx, null, 0);
        back.c = new BitmapDrawable(flat(white));
        p.e.c = back;
        Class<?> hd = Class.forName(PKG + "HomeDepthClock");
        Method after = hd.getDeclaredMethod("afterBuild", h3.a.class);
        after.invoke(null, p);
        Object clock = ((Map<?, ?>) field(null, hd, "CLOCKS")).get(p);
        check("shared build made a clock", clock != null);
        check("shared build saw the light picture",
                clock != null && (Boolean) field(clock, Class.forName(PKG + "ClockNode"), "lightBackground"));
        System.out.println("clock colour: " + passed + " passed, " + failed + " failed");
        System.exit(failed == 0 ? 0 : 1);
    }
}
