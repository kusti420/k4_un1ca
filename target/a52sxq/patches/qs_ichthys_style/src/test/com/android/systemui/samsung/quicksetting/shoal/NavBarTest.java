package com.android.systemui.samsung.quicksetting.shoal;

/** ShoalNavBar: what the editor reports, and when the light bar controller's own answer stands. */
public final class NavBarTest {
    private static void expect(boolean ok, String what) {
        if (!ok) throw new AssertionError(what);
    }

    public static void main(String[] args) {
        expect(ShoalNavBar.surface(true, 144, 0xfff7f9fa) == ShoalNavBar.LIGHT, "light editor under the buttons");
        expect(ShoalNavBar.surface(true, 144, 0xff0f1214) == ShoalNavBar.DARK, "dark editor under the buttons");
        expect(ShoalNavBar.surface(true, 0, 0xfff7f9fa) == ShoalNavBar.NONE, "landscape: buttons beside the editor");
        expect(ShoalNavBar.surface(false, 144, 0xfff7f9fa) == ShoalNavBar.NONE, "editor gone");
        for (boolean stock : new boolean[] {false, true}) {
            expect(ShoalNavBar.dark(stock, ShoalNavBar.LIGHT, true, false), "light surface: dark buttons");
            expect(!ShoalNavBar.dark(stock, ShoalNavBar.DARK, true, false), "dark surface: light buttons");
            expect(ShoalNavBar.dark(stock, ShoalNavBar.NONE, true, false) == stock, "no surface");
            expect(ShoalNavBar.dark(stock, ShoalNavBar.LIGHT, false, false) == stock, "shade closed or covered");
            expect(ShoalNavBar.dark(stock, ShoalNavBar.LIGHT, true, true) == stock, "NavStar's opaque bar");
        }
        System.out.println("Navigation bar rules passed");
    }
}
