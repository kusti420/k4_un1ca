package com.android.systemui.samsung.quicksetting.shoal;

/**
 * The colour of the navigation buttons while a Shoal surface lies under them. LightBarControllerImpl owns it and takes
 * it from the app below the shade: white buttons on a light tile editor over the home screen. The editor tells the
 * controller what it is (ShoalEditView.reportNavSurface), and the controller asks dark() before it stores its answer
 * (customize.sh, NAVBAR). Public: the controller is in another package.
 */
public final class ShoalNavBar {
    private ShoalNavBar() {}

    public static final int NONE = 0, LIGHT = 1, DARK = 2;

    /** What lies under the buttons: navOverlap is the part of the navigation bar the surface covers. */
    public static int surface(boolean attached, int navOverlap, int ground) {
        if (!attached || navOverlap <= 0) return NONE;
        int luma = 299 * (ground >> 16 & 0xff) + 587 * (ground >> 8 & 0xff) + 114 * (ground & 0xff);
        return luma > 127_500 ? LIGHT : DARK;
    }

    /**
     * True for dark buttons. stock is the controller's own answer and stays whenever the surface is not what is seen:
     * Quick Settings not fully open, bouncer or power menu in front, or an opaque bar (NavStar's background colour).
     */
    public static boolean dark(boolean stock, int surface, boolean qsShown, boolean opaqueBar) {
        if (surface == NONE || !qsShown || opaqueBar) return stock;
        return surface == LIGHT;
    }
}
