package k4.shot;

import android.graphics.Insets;
import android.view.WindowInsets;

import org.robolectric.annotation.Implementation;
import org.robolectric.annotation.Implements;
import org.robolectric.shadows.ShadowViewRootImpl;

/**
 * The window's insets, both as dispatched and as getRootWindowInsets() answers. Robolectric's window manager reports
 * none and every relayout overwrites what is put into the InsetsController, so ViewRootImpl itself answers.
 */
@Implements(className = "android.view.ViewRootImpl", isInAndroidSdk = false)
public class Bars extends ShadowViewRootImpl {
    static volatile WindowInsets current = WindowInsets.CONSUMED;

    /** Status bar on top; three navigation buttons at the bottom, at the side in landscape (right of the screen). */
    public static void set(Case c) {
        int top = Math.round(c.statusBar * c.density()), nav = Math.round(c.navigationBar * c.density());
        boolean land = c.width > c.height;
        Insets status = Insets.of(0, top, 0, 0), bar = land ? Insets.of(0, 0, nav, 0) : Insets.of(0, 0, 0, nav);
        current = new WindowInsets.Builder()
                .setInsets(WindowInsets.Type.statusBars(), status)
                .setInsetsIgnoringVisibility(WindowInsets.Type.statusBars(), status)
                .setInsets(WindowInsets.Type.navigationBars(), bar)
                .setInsetsIgnoringVisibility(WindowInsets.Type.navigationBars(), bar)
                .build();
    }

    @Implementation
    protected WindowInsets getWindowInsets(boolean forceConstruct) {
        return current;
    }
}
