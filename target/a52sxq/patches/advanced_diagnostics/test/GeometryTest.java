package com.android.systemui.k4;

import static com.android.systemui.k4.Geometry.flags;
import static com.android.systemui.k4.Geometry.overlaps;

/** Run with javac --release 11 -d CLASSES Geometry*.java then java -cp CLASSES com.android.systemui.k4.GeometryTest. */
public final class GeometryTest {
    private static int cases;
    private static void check(String label, int expected, int actual) {
        cases++;
        if (expected != actual) throw new AssertionError(label + " expected " + expected + " got " + actual);
    }

    private static void pair(String label, boolean expected, int x, int y, int w, int h,
                             int x2, int y2, int w2, int h2) {
        check(label, expected ? 1 : 0, overlaps(x,y,w,h,x2,y2,w2,h2) ? 1 : 0);
        check(label + " reversed", expected ? 1 : 0, overlaps(x2,y2,w2,h2,x,y,w,h) ? 1 : 0);
    }

    public static void main(String[] args) {
        final int hi = Integer.MAX_VALUE, lo = Integer.MIN_VALUE;
        check("wide RTL mirror", 0, flags(100,40,37,20,37,20,63,10,37,20,-1000,1000));
        check("one pixel and scale threshold", 0, flags(100,40,36,21,37,20,-1,10,1,19,-1020,1000));
        check("width", 1, flags(100,40,39,20,37,20,0,10,37,20,1000,1000));
        check("height", 2, flags(100,40,37,18,37,20,0,10,37,20,1000,1000));
        check("left", 4, flags(100,40,37,20,37,20,-2,10,37,20,1000,1000));
        check("right tolerance", 0, flags(100,40,37,20,37,20,64,10,37,20,1000,1000));
        check("right", 4, flags(100,40,37,20,37,20,65,10,37,20,1000,1000));
        check("top tolerance", 0, flags(100,40,37,40,37,40,0,-1,37,40,1000,1000));
        check("top", 8, flags(100,40,37,40,37,40,0,-2,37,40,1000,1000));
        check("bottom", 8, flags(100,40,37,40,37,40,0,2,37,40,1000,1000));
        check("zero visible", 16, flags(100,40,37,20,37,20,0,10,37,0,1000,1000));
        check("zero overrides others", 64, flags(100,40,37,0,39,20,hi,lo,37,0,0,1000));
        check("no parent width", 8, flags(0,40,37,40,37,40,hi,2,37,40,1000,1000));
        check("no parent height", 4, flags(100,0,37,40,37,40,65,hi,37,40,1000,1000));
        check("clipped", 16, flags(100,40,37,20,37,20,0,10,37,18,1000,1000));
        check("unequal mirror", 32, flags(100,40,37,20,37,20,0,10,37,20,-1021,1000));
        check("invalid measurements", 64, flags(100,40,-1,0,37,20,0,10,0,0,1000,1000));
        check("zero layout", 64, flags(100,40,37,20,0,0,hi,lo,1,1,1000,1000));
        check("unknown parent and crop", 0, flags(-1,0,37,20,37,20,hi,lo,0,-1,1000,1000));
        check("exact eighth", 0, flags(100,40,37,20,37,20,0,15,37,20,1000,1000));
        check("past eighth", 128, flags(100,40,37,20,37,20,0,4,37,20,1000,1000));
        check("two pixel minimum", 0, flags(100,12,37,6,37,6,0,5,37,6,1000,1000));
        check("half pixel above minimum", 128, flags(100,12,37,5,37,5,0,6,37,5,1000,1000));
        check("combined", 191, flags(100,40,39,22,37,20,65,31,37,18,0,1000));
        check("opposite extremes", 140, flags(hi,hi,2,2,2,2,hi,lo,2,2,lo,hi));
        check("extreme scale", 32, flags(hi,hi,hi,hi,hi,hi,1,1,hi,hi,lo,0));
        pair("adjacent", false, 0,0,10,10,10,0,10,10);
        pair("horizontal seam", false, 0,0,10,10,9,0,10,10);
        pair("vertical seam", false, 0,0,10,10,0,9,10,10);
        pair("two pixels each", true, 0,0,10,10,8,8,10,10);
        pair("contained narrow", false, 0,0,10,10,1,1,1,8);
        pair("invalid size", false, 0,0,0,10,-1,0,10,10);
        pair("negative origins", true, -3,-3,5,5,0,0,20,20);
        pair("wide coordinates", true, hi-1,hi-1,10,10,hi,hi,10,10);
        pair("separated extremes", false, lo,lo,hi,hi,hi,hi,hi,hi);
        System.out.println("Geometry checks passed " + cases);
    }
}
