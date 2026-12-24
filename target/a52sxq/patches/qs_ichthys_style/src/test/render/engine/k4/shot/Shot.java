package k4.shot;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Shader;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Display;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.widget.FrameLayout;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.Shadows;
import org.robolectric.android.controller.ActivityController;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;
import org.robolectric.shadows.ShadowDisplay;
import org.robolectric.shadows.ShadowLooper;

import java.io.BufferedWriter;
import java.io.File;
import java.io.FileOutputStream;
import java.io.OutputStream;
import java.nio.file.Files;
import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/** Runs a Scene's cases: real layout and drawing by Android's own code, one PNG, one tree and the faults per case. */
@RunWith(RobolectricTestRunner.class)
@GraphicsMode(GraphicsMode.Mode.NATIVE)
@Config(sdk = 37, shadows = {MediaSessions.class, Brightness.class, Bars.class}, instrumentedPackages = {"com.android.systemui"})
public class Shot {
    /** 24 September 2026, 10:59:43 UTC, so that two runs give the same picture. */
    private static final long NOW = 1790247583000L;

    @Test
    public void run() throws Exception {
        Scene scene = (Scene) Class.forName(System.getProperty("shot.scene")).getDeclaredConstructor().newInstance();
        String only = System.getProperty("shot.only", "");
        boolean pictures = !"no".equals(System.getProperty("shot.png"));
        File out = new File(System.getProperty("shot.out"));
        out.mkdirs();
        int bad = 0, n = 0;
        try (BufferedWriter report = Files.newBufferedWriter(new File(out, "report.tsv").toPath())) {
            for (Case c : scene.cases()) {
                if (!only.isEmpty() && !c.name.matches(only)) continue;
                n++;
                List<String> faults = new ArrayList<>();
                String note = "";
                try {
                    note = one(scene, c, pictures ? new File(out, c.name + ".png") : null, faults, out);
                } catch (Throwable t) {
                    java.io.StringWriter w = new java.io.StringWriter();
                    t.printStackTrace(new java.io.PrintWriter(w));
                    faults.add("CRASH " + w.toString().replace('\n', ' ').replace('\t', ' '));
                }
                report.write(c.name + "\t" + (faults.isEmpty() ? "ok" : "FAULT") + "\t" + note + "\t"
                        + String.join(" | ", faults) + "\n");
                report.flush();
                if (!faults.isEmpty()) bad++;
            }
            report.write("#end\t" + n + " cases\t" + bad + " with faults\n");
        }
        if (n == 0) throw new AssertionError("no case selected");
    }

    private static String one(Scene scene, Case c, File png, List<String> faults, File out) throws Exception {
        SystemClock.setCurrentTimeMillis(NOW);
        java.util.TimeZone.setDefault(java.util.TimeZone.getTimeZone("UTC"));
        Locale l = Locale.forLanguageTag(c.locale);
        Locale.setDefault(l);
        RuntimeEnvironment.setQualifiers(l.getLanguage() + "-r" + l.getCountry() + "-"
                + (android.text.TextUtils.getLayoutDirectionFromLocale(l) == View.LAYOUT_DIRECTION_RTL ? "ldrtl" : "ldltr")
                + "-w" + (int) (c.width / c.density()) + "dp-h" + (int) (c.height / c.density()) + "dp-"
                + (c.width > c.height ? "land" : "port") + "-" + (c.night ? "night" : "notnight") + "-" + c.dpi + "dpi");
        RuntimeEnvironment.setFontScale(c.fontScale);
        Display d = RuntimeEnvironment.getApplication().getSystemService(WindowManager.class).getDefaultDisplay();
        ShadowDisplay sd = Shadows.shadowOf(d);
        sd.setWidth(c.width); sd.setHeight(c.height); sd.setRealWidth(c.width); sd.setRealHeight(c.height);

        // SystemUI declares supportsRtl; without it every view lays out left to right whatever the language
        RuntimeEnvironment.getApplication().getApplicationInfo().flags |= android.content.pm.ApplicationInfo.FLAG_SUPPORTS_RTL;
        ActivityController<Activity> ac = Robolectric.buildActivity(Activity.class);
        Activity a = ac.get();
        a.setTheme(android.R.style.Theme_DeviceDefault_NoActionBar);
        ac.create().start().resume();
        a.getWindow().setDecorFitsSystemWindows(false);
        FrameLayout window = new FrameLayout(a);
        a.setContentView(window, new ViewGroup.LayoutParams(-1, -1));
        ac.visible();
        Robolectric.setupContentProvider(NoSettingsRows.class, "settings");
        Bars.set(c);
        window.requestApplyInsets();
        View view = scene.build(a, window, c);
        settle();

        if (window.getWidth() != c.width || window.getHeight() != c.height) {
            faults.add("RENDERER window is " + window.getWidth() + "x" + window.getHeight() + ", wanted " + c.width + "x" + c.height);
        }
        Bitmap b = Bitmap.createBitmap(c.width, c.height, Bitmap.Config.ARGB_8888);
        ShotCanvas canvas = new ShotCanvas(b);
        picture(window, c, canvas);
        faults.addAll(scene.check(view, c, canvas));
        String note = scene.note(view, c);
        if (png != null) {
            try (OutputStream o = new FileOutputStream(png)) { b.compress(Bitmap.CompressFormat.PNG, 100, o); }
            try (BufferedWriter w = Files.newBufferedWriter(new File(out, c.name + ".tree").toPath())) {
                tree(window, 0, 0, 0, w);
                for (ShotCanvas.Text t : canvas.texts) w.write("text " + t + " clip " + t.clip.toShortString() + "\n");
            }
        }
        Teardown.check(a, window, faults);
        scene.close(view, c);
        ac.pause().stop().destroy();
        settle();
        b.recycle();
        return note;
    }

    /** Lets everything posted, every background read and every animation run to its end. */
    /** What a case's picture shows. Measures that look at pixels draw with this too, or they see another screen. */
    public static void picture(View window, Case c, Canvas canvas) {
        Paint p = new Paint();                  // a stand-in for the blurred screen behind the shade
        p.setShader(c.night ? new LinearGradient(0, 0, c.width, c.height, 0xFF1C2A3A, 0xFF3A2430, Shader.TileMode.CLAMP)
                : new LinearGradient(0, 0, c.width, c.height, 0xFFBFD0E4, 0xFFE8CFC6, Shader.TileMode.CLAMP));
        canvas.drawRect(0, 0, c.width, c.height, p);
        window.draw(canvas);
    }

    public static void settle() {
        for (int i = 0; i < 6; i++) {
            for (Looper l : ShadowLooper.getAllLoopers()) {
                if (l != Looper.getMainLooper() && l.getThread().isAlive()) Shadows.shadowOf(l).idle();
            }
            Shadows.shadowOf(Looper.getMainLooper()).idleFor(Duration.ofMillis(200));
        }
    }

    private static void tree(View v, int depth, int px, int py, BufferedWriter w) throws Exception {
        int x = px + v.getLeft() + (int) v.getTranslationX(), y = py + v.getTop() + (int) v.getTranslationY();
        w.write("  ".repeat(depth) + v.getClass().getSimpleName() + " " + x + "," + y + " " + v.getWidth() + "x" + v.getHeight()
                + (v.getVisibility() == View.VISIBLE ? "" : v.getVisibility() == View.GONE ? " GONE" : " INVISIBLE")
                + (v.isClickable() ? " click" : "") + (v.getAlpha() == 1f ? "" : " alpha=" + v.getAlpha())
                + (v.getContentDescription() == null ? "" : " [" + v.getContentDescription() + "]") + "\n");
        if (!(v instanceof ViewGroup)) return;
        ViewGroup g = (ViewGroup) v;
        for (int i = 0; i < g.getChildCount(); i++) tree(g.getChildAt(i), depth + 1, x - g.getScrollX(), y - g.getScrollY(), w);
    }
}
