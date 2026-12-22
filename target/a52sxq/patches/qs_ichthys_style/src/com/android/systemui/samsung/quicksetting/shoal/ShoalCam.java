package com.android.systemui.samsung.quicksetting.shoal;

/*
 * GENERATED from AOSP frameworks/base core/java/com/android/internal/graphics/cam/{Cam,CamUtils,Frame,HctSolver}.java
 * (Copyright (C) 2021 The Android Open Source Project, Apache License 2.0) by gen_cam.py: the four classes nested here
 * verbatim, with their annotations and imports dropped and android.graphics.Color.red/green/blue, MathUtils.lerp and
 * ColorUtils.XYZToColor replaced by the identical helpers below. No Android types, so ShoalContrast (IchthysOS
 * SettingsLib ShoalContrast.kt, which calls Cam.fromInt / Cam.getInt / CamUtils.lstarFromInt) runs on the host in
 * src/test exactly as on the phone. Do not edit by hand.
 */
final class ShoalCam {
    private ShoalCam() {}

    static int red(int c) {
        return (c >> 16) & 0xFF;
    }

    static int green(int c) {
        return (c >> 8) & 0xFF;
    }

    static int blue(int c) {
        return c & 0xFF;
    }

    /** android.util.MathUtils.lerp(float, float, float). */
    static float lerp(float start, float stop, float amount) {
        return start + (stop - start) * amount;
    }

    private static int constrain(int amount, int low, int high) {
        return amount < low ? low : (amount > high ? high : amount);
    }

    /** com.android.internal.graphics.ColorUtils.XYZToColor (opaque, as Color.rgb). */
    static int xyzToColor(double x, double y, double z) {
        double r = (x * 3.2406 + y * -1.5372 + z * -0.4986) / 100;
        double g = (x * -0.9689 + y * 1.8758 + z * 0.0415) / 100;
        double b = (x * 0.0557 + y * -0.2040 + z * 1.0570) / 100;

        r = r > 0.0031308 ? 1.055 * Math.pow(r, 1 / 2.4) - 0.055 : 12.92 * r;
        g = g > 0.0031308 ? 1.055 * Math.pow(g, 1 / 2.4) - 0.055 : 12.92 * g;
        b = b > 0.0031308 ? 1.055 * Math.pow(b, 1 / 2.4) - 0.055 : 12.92 * b;

        return 0xFF000000
                | (constrain((int) Math.round(r * 255), 0, 255) << 16)
                | (constrain((int) Math.round(g * 255), 0, 255) << 8)
                | constrain((int) Math.round(b * 255), 0, 255);
    }

    /**
     * A color appearance model, based on CAM16, extended to use L* as the lightness dimension, and
     * coupled to a gamut mapping algorithm. Creates a color system, enables a digital design system.
     */
    static class Cam {
        // The maximum difference between the requested L* and the L* returned.
        private static final float DL_MAX = 0.2f;
        // The maximum color distance, in CAM16-UCS, between a requested color and the color returned.
        private static final float DE_MAX = 1.0f;
        // When the delta between the floor & ceiling of a binary search for chroma is less than this,
        // the binary search terminates.
        private static final float CHROMA_SEARCH_ENDPOINT = 0.4f;
        // When the delta between the floor & ceiling of a binary search for J, lightness in CAM16,
        // is less than this, the binary search terminates.
        private static final float LIGHTNESS_SEARCH_ENDPOINT = 0.01f;

        // CAM16 color dimensions, see getters for documentation.
        private final float mHue;
        private final float mChroma;
        private final float mJ;
        private final float mQ;
        private final float mM;
        private final float mS;

        // Coordinates in UCS space. Used to determine color distance, like delta E equations in L*a*b*.
        private final float mJstar;
        private final float mAstar;
        private final float mBstar;

        /** Hue in CAM16 */
        public float getHue() {
            return mHue;
        }

        /** Chroma in CAM16 */
        public float getChroma() {
            return mChroma;
        }

        /** Lightness in CAM16 */
        public float getJ() {
            return mJ;
        }

        /**
         * Brightness in CAM16.
         *
         * <p>Prefer lightness, brightness is an absolute quantity. For example, a sheet of white paper
         * is much brighter viewed in sunlight than in indoor light, but it is the lightest object under
         * any lighting.
         */
        public float getQ() {
            return mQ;
        }

        /**
         * Colorfulness in CAM16.
         *
         * <p>Prefer chroma, colorfulness is an absolute quantity. For example, a yellow toy car is much
         * more colorful outside than inside, but it has the same chroma in both environments.
         */
        public float getM() {
            return mM;
        }

        /**
         * Saturation in CAM16.
         *
         * <p>Colorfulness in proportion to brightness. Prefer chroma, saturation measures colorfulness
         * relative to the color's own brightness, where chroma is colorfulness relative to white.
         */
        public float getS() {
            return mS;
        }

        /** Lightness coordinate in CAM16-UCS */
        public float getJstar() {
            return mJstar;
        }

        /** a* coordinate in CAM16-UCS */
        public float getAstar() {
            return mAstar;
        }

        /** b* coordinate in CAM16-UCS */
        public float getBstar() {
            return mBstar;
        }

        /** Construct a CAM16 color */
        Cam(float hue, float chroma, float j, float q, float m, float s, float jstar, float astar,
                float bstar) {
            mHue = hue;
            mChroma = chroma;
            mJ = j;
            mQ = q;
            mM = m;
            mS = s;
            mJstar = jstar;
            mAstar = astar;
            mBstar = bstar;
        }

        /**
         * Given a hue & chroma in CAM16, L* in L*a*b*, return an ARGB integer. The chroma of the color
         * returned may, and frequently will, be lower than requested. Assumes the color is viewed in
         * the
         * frame defined by the sRGB standard.
         */
        public static int getInt(float hue, float chroma, float lstar) {
            return getInt(hue, chroma, lstar, Frame.DEFAULT);
        }

        /**
         * Create a color appearance model from a ARGB integer representing a color. It is assumed the
         * color was viewed in the frame defined in the sRGB standard.
         */
        public static Cam fromInt(int argb) {
            return fromIntInFrame(argb, Frame.DEFAULT);
        }

        /**
         * Create a color appearance model from a ARGB integer representing a color, specifying the
         * frame in which the color was viewed. Prefer Cam.fromInt.
         */
        public static Cam fromIntInFrame(int argb, Frame frame) {
            // Transform ARGB int to XYZ
            float[] xyz = CamUtils.xyzFromInt(argb);

            // Transform XYZ to 'cone'/'rgb' responses
            float[][] matrix = CamUtils.XYZ_TO_CAM16RGB;
            float rT = (xyz[0] * matrix[0][0]) + (xyz[1] * matrix[0][1]) + (xyz[2] * matrix[0][2]);
            float gT = (xyz[0] * matrix[1][0]) + (xyz[1] * matrix[1][1]) + (xyz[2] * matrix[1][2]);
            float bT = (xyz[0] * matrix[2][0]) + (xyz[1] * matrix[2][1]) + (xyz[2] * matrix[2][2]);

            // Discount illuminant
            float rD = frame.getRgbD()[0] * rT;
            float gD = frame.getRgbD()[1] * gT;
            float bD = frame.getRgbD()[2] * bT;

            // Chromatic adaptation
            float rAF = (float) Math.pow(frame.getFl() * Math.abs(rD) / 100.0, 0.42);
            float gAF = (float) Math.pow(frame.getFl() * Math.abs(gD) / 100.0, 0.42);
            float bAF = (float) Math.pow(frame.getFl() * Math.abs(bD) / 100.0, 0.42);
            float rA = Math.signum(rD) * 400.0f * rAF / (rAF + 27.13f);
            float gA = Math.signum(gD) * 400.0f * gAF / (gAF + 27.13f);
            float bA = Math.signum(bD) * 400.0f * bAF / (bAF + 27.13f);

            // redness-greenness
            float a = (float) (11.0 * rA + -12.0 * gA + bA) / 11.0f;
            // yellowness-blueness
            float b = (float) (rA + gA - 2.0 * bA) / 9.0f;

            // auxiliary components
            float u = (20.0f * rA + 20.0f * gA + 21.0f * bA) / 20.0f;
            float p2 = (40.0f * rA + 20.0f * gA + bA) / 20.0f;

            // hue
            float atan2 = (float) Math.atan2(b, a);
            float atanDegrees = atan2 * 180.0f / (float) Math.PI;
            float hue =
                    atanDegrees < 0
                            ? atanDegrees + 360.0f
                            : atanDegrees >= 360 ? atanDegrees - 360.0f : atanDegrees;
            float hueRadians = hue * (float) Math.PI / 180.0f;

            // achromatic response to color
            float ac = p2 * frame.getNbb();

            // CAM16 lightness and brightness
            float j = 100.0f * (float) Math.pow(ac / frame.getAw(), frame.getC() * frame.getZ());
            float q =
                    4.0f
                            / frame.getC()
                            * (float) Math.sqrt(j / 100.0f)
                            * (frame.getAw() + 4.0f)
                            * frame.getFlRoot();

            // CAM16 chroma, colorfulness, and saturation.
            float huePrime = (hue < 20.14) ? hue + 360 : hue;
            float eHue = 0.25f * (float) (Math.cos(huePrime * Math.PI / 180.0 + 2.0) + 3.8);
            float p1 = 50000.0f / 13.0f * eHue * frame.getNc() * frame.getNcb();
            float t = p1 * (float) Math.sqrt(a * a + b * b) / (u + 0.305f);
            float alpha =
                    (float) Math.pow(t, 0.9) * (float) Math.pow(1.64 - Math.pow(0.29, frame.getN()),
                            0.73);
            // CAM16 chroma, colorfulness, saturation
            float c = alpha * (float) Math.sqrt(j / 100.0);
            float m = c * frame.getFlRoot();
            float s = 50.0f * (float) Math.sqrt((alpha * frame.getC()) / (frame.getAw() + 4.0f));

            // CAM16-UCS components
            float jstar = (1.0f + 100.0f * 0.007f) * j / (1.0f + 0.007f * j);
            float mstar = 1.0f / 0.0228f * (float) Math.log(1.0f + 0.0228f * m);
            float astar = mstar * (float) Math.cos(hueRadians);
            float bstar = mstar * (float) Math.sin(hueRadians);

            return new Cam(hue, c, j, q, m, s, jstar, astar, bstar);
        }

        /**
         * Create a CAM from lightness, chroma, and hue coordinates. It is assumed those coordinates
         * were measured in the sRGB standard frame.
         */
        private static Cam fromJch(float j, float c, float h) {
            return fromJchInFrame(j, c, h, Frame.DEFAULT);
        }

        /**
         * Create a CAM from lightness, chroma, and hue coordinates, and also specify the frame in which
         * the color is being viewed.
         */
        private static Cam fromJchInFrame(float j, float c, float h, Frame frame) {
            float q =
                    4.0f
                            / frame.getC()
                            * (float) Math.sqrt(j / 100.0)
                            * (frame.getAw() + 4.0f)
                            * frame.getFlRoot();
            float m = c * frame.getFlRoot();
            float alpha = c / (float) Math.sqrt(j / 100.0);
            float s = 50.0f * (float) Math.sqrt((alpha * frame.getC()) / (frame.getAw() + 4.0f));

            float hueRadians = h * (float) Math.PI / 180.0f;
            float jstar = (1.0f + 100.0f * 0.007f) * j / (1.0f + 0.007f * j);
            float mstar = 1.0f / 0.0228f * (float) Math.log(1.0 + 0.0228 * m);
            float astar = mstar * (float) Math.cos(hueRadians);
            float bstar = mstar * (float) Math.sin(hueRadians);
            return new Cam(h, c, j, q, m, s, jstar, astar, bstar);
        }

        /**
         * Distance in CAM16-UCS space between two colors.
         *
         * <p>Much like L*a*b* was designed to measure distance between colors, the CAM16 standard
         * defined a color space called CAM16-UCS to measure distance between CAM16 colors.
         */
        public float distance(Cam other) {
            float dJ = getJstar() - other.getJstar();
            float dA = getAstar() - other.getAstar();
            float dB = getBstar() - other.getBstar();
            double dEPrime = Math.sqrt(dJ * dJ + dA * dA + dB * dB);
            double dE = 1.41 * Math.pow(dEPrime, 0.63);
            return (float) dE;
        }

        /** Returns perceived color as an ARGB integer, as viewed in standard sRGB frame. */
        public int viewedInSrgb() {
            return viewed(Frame.DEFAULT);
        }

        /** Returns color perceived in a frame as an ARGB integer. */
        public int viewed(Frame frame) {
            float alpha =
                    (getChroma() == 0.0 || getJ() == 0.0)
                            ? 0.0f
                            : getChroma() / (float) Math.sqrt(getJ() / 100.0);

            float t =
                    (float) Math.pow(alpha / Math.pow(1.64 - Math.pow(0.29, frame.getN()), 0.73),
                            1.0 / 0.9);
            float hRad = getHue() * (float) Math.PI / 180.0f;

            float eHue = 0.25f * (float) (Math.cos(hRad + 2.0) + 3.8);
            float ac = frame.getAw() * (float) Math.pow(getJ() / 100.0,
                    1.0 / frame.getC() / frame.getZ());
            float p1 = eHue * (50000.0f / 13.0f) * frame.getNc() * frame.getNcb();
            float p2 = (ac / frame.getNbb());

            float hSin = (float) Math.sin(hRad);
            float hCos = (float) Math.cos(hRad);

            float gamma =
                    23.0f * (p2 + 0.305f) * t / (23.0f * p1 + 11.0f * t * hCos + 108.0f * t * hSin);
            float a = gamma * hCos;
            float b = gamma * hSin;
            float rA = (460.0f * p2 + 451.0f * a + 288.0f * b) / 1403.0f;
            float gA = (460.0f * p2 - 891.0f * a - 261.0f * b) / 1403.0f;
            float bA = (460.0f * p2 - 220.0f * a - 6300.0f * b) / 1403.0f;

            float rCBase = (float) Math.max(0, (27.13 * Math.abs(rA)) / (400.0 - Math.abs(rA)));
            float rC = Math.signum(rA) * (100.0f / frame.getFl()) * (float) Math.pow(rCBase,
                    1.0 / 0.42);
            float gCBase = (float) Math.max(0, (27.13 * Math.abs(gA)) / (400.0 - Math.abs(gA)));
            float gC = Math.signum(gA) * (100.0f / frame.getFl()) * (float) Math.pow(gCBase,
                    1.0 / 0.42);
            float bCBase = (float) Math.max(0, (27.13 * Math.abs(bA)) / (400.0 - Math.abs(bA)));
            float bC = Math.signum(bA) * (100.0f / frame.getFl()) * (float) Math.pow(bCBase,
                    1.0 / 0.42);
            float rF = rC / frame.getRgbD()[0];
            float gF = gC / frame.getRgbD()[1];
            float bF = bC / frame.getRgbD()[2];


            float[][] matrix = CamUtils.CAM16RGB_TO_XYZ;
            float x = (rF * matrix[0][0]) + (gF * matrix[0][1]) + (bF * matrix[0][2]);
            float y = (rF * matrix[1][0]) + (gF * matrix[1][1]) + (bF * matrix[1][2]);
            float z = (rF * matrix[2][0]) + (gF * matrix[2][1]) + (bF * matrix[2][2]);

            int argb = ShoalCam.xyzToColor(x, y, z);
            return argb;
        }

        /**
         * Given a hue & chroma in CAM16, L* in L*a*b*, and the frame in which the color will be
         * viewed,
         * return an ARGB integer.
         *
         * <p>The chroma of the color returned may, and frequently will, be lower than requested. This
         * is
         * a fundamental property of color that cannot be worked around by engineering. For example, a
         * red
         * hue, with high chroma, and high L* does not exist: red hues have a maximum chroma below 10
         * in
         * light shades, creating pink.
         */
        public static int getInt(float hue, float chroma, float lstar, Frame frame) {
            // This is a crucial routine for building a color system, CAM16 itself is not sufficient.
            //
            // * Why these dimensions?
            // Hue and chroma from CAM16 are used because they're the most accurate measures of those
            // quantities. L* from L*a*b* is used because it correlates with luminance, luminance is
            // used to measure contrast for a11y purposes, thus providing a key constraint on what
            // colors
            // can be used.
            //
            // * Why is this routine required to build a color system?
            // In all perceptually accurate color spaces (i.e. L*a*b* and later), `chroma` may be
            // impossible for a given `hue` and `lstar`.
            // For example, a high chroma light red does not exist - chroma is limited to below 10 at
            // light red shades, we call that pink. High chroma light green does exist, but not dark
            // Also, when converting from another color space to RGB, the color may not be able to be
            // represented in RGB. In those cases, the conversion process ends with RGB values
            // outside 0-255
            // The vast majority of color libraries surveyed simply round to 0 to 255. That is not an
            // option for this library, as it distorts the expected luminance, and thus the expected
            // contrast needed for a11y
            //
            // * What does this routine do?
            // Dealing with colors in one color space not fitting inside RGB is, loosely referred to as
            // gamut mapping or tone mapping. These algorithms are traditionally idiosyncratic, there is
            // no universal answer. However, because the intent of this library is to build a system for
            // digital design, and digital design uses luminance to measure contrast/a11y, we have one
            // very important constraint that leads to an objective algorithm: the L* of the returned
            // color _must_ match the requested L*.
            //
            // Intuitively, if the color must be distorted to fit into the RGB gamut, and the L*
            // requested *must* be fulfilled, than the hue or chroma of the returned color will need
            // to be different from the requested hue/chroma.
            //
            // After exploring both options, it was more intuitive that if the requested chroma could
            // not be reached, it used the highest possible chroma. The alternative was finding the
            // closest hue where the requested chroma could be reached, but that is not nearly as
            // intuitive, as the requested hue is so fundamental to the color description.

            // If the color doesn't have meaningful chroma, return a gray with the requested Lstar.
            //
            // Yellows are very chromatic at L = 100, and blues are very chromatic at L = 0. All the
            // other hues are white at L = 100, and black at L = 0. To preserve consistency for users of
            // this system, it is better to simply return white at L* > 99, and black and L* < 0.
            if (frame == Frame.DEFAULT) {
                // If the viewing conditions are the same as the default sRGB-like viewing conditions,
                // skip to using HctSolver: it uses geometrical insights to find the closest in-gamut
                // match to hue/chroma/lstar.
                return HctSolver.solveToInt(hue, chroma, lstar);
            }

            if (chroma < 1.0 || Math.round(lstar) <= 0.0 || Math.round(lstar) >= 100.0) {
                return CamUtils.intFromLstar(lstar);
            }

            hue = hue < 0 ? 0 : Math.min(360, hue);

            // The highest chroma possible. Updated as binary search proceeds.
            float high = chroma;

            // The guess for the current binary search iteration. Starts off at the highest chroma,
            // thus, if a color is possible at the requested chroma, the search can stop after one try.
            float mid = chroma;
            float low = 0.0f;
            boolean isFirstLoop = true;

            Cam answer = null;

            while (Math.abs(low - high) >= CHROMA_SEARCH_ENDPOINT) {
                // Given the current chroma guess, mid, and the desired hue, find J, lightness in
                // CAM16 color space, that creates a color with L* = `lstar` in the L*a*b* color space.
                Cam possibleAnswer = findCamByJ(hue, mid, lstar);

                if (isFirstLoop) {
                    if (possibleAnswer != null) {
                        return possibleAnswer.viewed(frame);
                    } else {
                        // If this binary search iteration was the first iteration, and this point
                        // has been reached, it means the requested chroma was not available at the
                        // requested hue and L*.
                        // Proceed to a traditional binary search that starts at the midpoint between
                        // the requested chroma and 0.
                        isFirstLoop = false;
                        mid = low + (high - low) / 2.0f;
                        continue;
                    }
                }

                if (possibleAnswer == null) {
                    // There isn't a CAM16 J that creates a color with L* `lstar`. Try a lower chroma.
                    high = mid;
                } else {
                    answer = possibleAnswer;
                    // It is possible to create a color. Try higher chroma.
                    low = mid;
                }

                mid = low + (high - low) / 2.0f;
            }

            // There was no answer: meaning, for the desired hue, there was no chroma low enough to
            // generate a color with the desired L*.
            // All values of L* are possible when there is 0 chroma. Return a color with 0 chroma, i.e.
            // a shade of gray, with the desired L*.
            if (answer == null) {
                return CamUtils.intFromLstar(lstar);
            }

            return answer.viewed(frame);
        }

        // Find J, lightness in CAM16 color space, that creates a color with L* = `lstar` in the L*a*b*
        // color space.
        //
        // Returns null if no J could be found that generated a color with L* `lstar`.
        private static Cam findCamByJ(float hue, float chroma, float lstar) {
            float low = 0.0f;
            float high = 100.0f;
            float mid = 0.0f;
            float bestdL = 1000.0f;
            float bestdE = 1000.0f;

            Cam bestCam = null;
            while (Math.abs(low - high) > LIGHTNESS_SEARCH_ENDPOINT) {
                mid = low + (high - low) / 2;
                // Create the intended CAM color
                Cam camBeforeClip = Cam.fromJch(mid, chroma, hue);
                // Convert the CAM color to RGB. If the color didn't fit in RGB, during the conversion,
                // the initial RGB values will be outside 0 to 255. The final RGB values are clipped to
                // 0 to 255, distorting the intended color.
                int clipped = camBeforeClip.viewedInSrgb();
                float clippedLstar = CamUtils.lstarFromInt(clipped);
                float dL = Math.abs(lstar - clippedLstar);

                // If the clipped color's L* is within error margin...
                if (dL < DL_MAX) {
                    // ...check if the CAM equivalent of the clipped color is far away from intended CAM
                    // color. For the intended color, use lightness and chroma from the clipped color,
                    // and the intended hue. Callers are wondering what the lightness is, they know
                    // chroma may be distorted, so the only concern here is if the hue slipped too far.
                    Cam camClipped = Cam.fromInt(clipped);
                    float dE = camClipped.distance(
                            Cam.fromJch(camClipped.getJ(), camClipped.getChroma(), hue));
                    if (dE <= DE_MAX) {
                        bestdL = dL;
                        bestdE = dE;
                        bestCam = camClipped;
                    }
                }

                // If there's no error at all, there's no need to search more.
                //
                // Note: this happens much more frequently than expected, but this is a very delicate
                // property which relies on extremely precise sRGB <=> XYZ calculations, as well as fine
                // tuning of the constants that determine error margins and when the binary search can
                // terminate.
                if (bestdL == 0 && bestdE == 0) {
                    break;
                }

                if (clippedLstar < lstar) {
                    low = mid;
                } else {
                    high = mid;
                }
            }

            return bestCam;
        }

    }

    /**
     * Collection of methods for transforming between color spaces.
     *
     * <p>Methods are named $xFrom$Y. For example, lstarFromInt() returns L* from an ARGB integer.
     *
     * <p>These methods, generally, convert colors between the L*a*b*, XYZ, and sRGB spaces.
     *
     * <p>L*a*b* is a perceptually accurate color space. This is particularly important in the L*
     * dimension: it measures luminance and unlike lightness measures traditionally used in UI work via
     * RGB or HSL, this luminance transitions smoothly, permitting creation of pleasing shades of a
     * color, and more pleasing transitions between colors.
     *
     * <p>XYZ is commonly used as an intermediate color space for converting between one color space to
     * another. For example, to convert RGB to L*a*b*, first RGB is converted to XYZ, then XYZ is
     * convered to L*a*b*.
     *
     * <p>sRGB is a "specification originated from work in 1990s through cooperation by Hewlett-Packard
     * and Microsoft, and it was designed to be a standard definition of RGB for the internet, which it
     * indeed became...The standard is based on a sampling of computer monitors at the time...The whole
     * idea of sRGB is that if everyone assumed that RGB meant the same thing, then the results would be
     * consistent, and reasonably good. It worked." - Fairchild, Color Models and Systems: Handbook of
     * Color Psychology, 2015
     */
    static final class CamUtils {
        private CamUtils() {
        }

        // Transforms XYZ color space coordinates to 'cone'/'RGB' responses in CAM16.
        static final float[][] XYZ_TO_CAM16RGB = {
                {0.401288f, 0.650173f, -0.051461f},
                {-0.250268f, 1.204414f, 0.045854f},
                {-0.002079f, 0.048952f, 0.953127f}
        };

        // Transforms 'cone'/'RGB' responses in CAM16 to XYZ color space coordinates.
        static final float[][] CAM16RGB_TO_XYZ = {
                {1.86206786f, -1.01125463f, 0.14918677f},
                {0.38752654f, 0.62144744f, -0.00897398f},
                {-0.01584150f, -0.03412294f, 1.04996444f}
        };

        // Need this, XYZ coordinates in internal ColorUtils are private

        // sRGB specification has D65 whitepoint - Stokes, Anderson, Chandrasekar, Motta - A Standard
        // Default Color Space for the Internet: sRGB, 1996
        static final float[] WHITE_POINT_D65 = {95.047f, 100.0f, 108.883f};

        // This is a more precise sRGB to XYZ transformation matrix than traditionally
        // used. It was derived using Schlomer's technique of transforming the xyY
        // primaries to XYZ, then applying a correction to ensure mapping from sRGB
        // 1, 1, 1 to the reference white point, D65.
        static final double[][] SRGB_TO_XYZ =
                new double[][] {
                        new double[] {0.41233895, 0.35762064, 0.18051042},
                        new double[] {0.2126, 0.7152, 0.0722},
                        new double[] {0.01932141, 0.11916382, 0.95034478},
                };

        static final double[][] XYZ_TO_SRGB =
                new double[][] {
                        new double[] {
                                3.2413774792388685, -1.5376652402851851, -0.49885366846268053,
                        },
                        new double[] {
                                -0.9691452513005321, 1.8758853451067872, 0.04156585616912061,
                        },
                        new double[] {
                                0.05562093689691305, -0.20395524564742123, 1.0571799111220335,
                        },
                };

        /**
         * The signum function.
         *
         * @return 1 if num > 0, -1 if num < 0, and 0 if num = 0
         */
        public static int signum(double num) {
            if (num < 0) {
                return -1;
            } else if (num == 0) {
                return 0;
            } else {
                return 1;
            }
        }

        /**
         * Converts an L* value to an ARGB representation.
         *
         * @param lstar L* in L*a*b*
         * @return ARGB representation of grayscale color with lightness matching L*
         */
        public static int argbFromLstar(double lstar) {
            double fy = (lstar + 16.0) / 116.0;
            double fz = fy;
            double fx = fy;
            double kappa = 24389.0 / 27.0;
            double epsilon = 216.0 / 24389.0;
            boolean lExceedsEpsilonKappa = lstar > 8.0;
            double y = lExceedsEpsilonKappa ? fy * fy * fy : lstar / kappa;
            boolean cubeExceedEpsilon = fy * fy * fy > epsilon;
            double x = cubeExceedEpsilon ? fx * fx * fx : lstar / kappa;
            double z = cubeExceedEpsilon ? fz * fz * fz : lstar / kappa;
            float[] whitePoint = WHITE_POINT_D65;
            return argbFromXyz(x * whitePoint[0], y * whitePoint[1], z * whitePoint[2]);
        }

        /** Converts a color from ARGB to XYZ. */
        public static int argbFromXyz(double x, double y, double z) {
            double[][] matrix = XYZ_TO_SRGB;
            double linearR = matrix[0][0] * x + matrix[0][1] * y + matrix[0][2] * z;
            double linearG = matrix[1][0] * x + matrix[1][1] * y + matrix[1][2] * z;
            double linearB = matrix[2][0] * x + matrix[2][1] * y + matrix[2][2] * z;
            int r = delinearized(linearR);
            int g = delinearized(linearG);
            int b = delinearized(linearB);
            return argbFromRgb(r, g, b);
        }

        /** Converts a color from linear RGB components to ARGB format. */
        public static int argbFromLinrgb(double[] linrgb) {
            int r = delinearized(linrgb[0]);
            int g = delinearized(linrgb[1]);
            int b = delinearized(linrgb[2]);
            return argbFromRgb(r, g, b);
        }

        /** Converts a color from linear RGB components to ARGB format. */
        public static int argbFromLinrgbComponents(double r, double g, double b) {
            return argbFromRgb(delinearized(r), delinearized(g), delinearized(b));
        }

        /**
         * Delinearizes an RGB component.
         *
         * @param rgbComponent 0.0 <= rgb_component <= 100.0, represents linear R/G/B channel
         * @return 0 <= output <= 255, color channel converted to regular RGB space
         */
        public static int delinearized(double rgbComponent) {
            double normalized = rgbComponent / 100.0;
            double delinearized = 0.0;
            if (normalized <= 0.0031308) {
                delinearized = normalized * 12.92;
            } else {
                delinearized = 1.055 * Math.pow(normalized, 1.0 / 2.4) - 0.055;
            }
            return clampInt(0, 255, (int) Math.round(delinearized * 255.0));
        }

        /**
         * Clamps an integer between two integers.
         *
         * @return input when min <= input <= max, and either min or max otherwise.
         */
        public static int clampInt(int min, int max, int input) {
            if (input < min) {
                return min;
            } else if (input > max) {
                return max;
            }

            return input;
        }

        /** Converts a color from RGB components to ARGB format. */
        public static int argbFromRgb(int red, int green, int blue) {
            return (255 << 24) | ((red & 255) << 16) | ((green & 255) << 8) | (blue & 255);
        }

        static int intFromLstar(float lstar) {
            if (lstar < 1) {
                return 0xff000000;
            } else if (lstar > 99) {
                return 0xffffffff;
            }

            // XYZ to LAB conversion routine, assume a and b are 0.
            float fy = (lstar + 16.0f) / 116.0f;

            // fz = fx = fy because a and b are 0
            float fz = fy;
            float fx = fy;

            float kappa = 24389f / 27f;
            float epsilon = 216f / 24389f;
            boolean lExceedsEpsilonKappa = (lstar > 8.0f);
            float yT = lExceedsEpsilonKappa ? fy * fy * fy : lstar / kappa;
            boolean cubeExceedEpsilon = (fy * fy * fy) > epsilon;
            float xT = cubeExceedEpsilon ? fx * fx * fx : (116f * fx - 16f) / kappa;
            float zT = cubeExceedEpsilon ? fz * fz * fz : (116f * fx - 16f) / kappa;

            return ShoalCam.xyzToColor(xT * CamUtils.WHITE_POINT_D65[0],
                    yT * CamUtils.WHITE_POINT_D65[1], zT * CamUtils.WHITE_POINT_D65[2]);
        }

        /** Returns L* from L*a*b*, perceptual luminance, from an ARGB integer (ColorInt). */
        public static float lstarFromInt(int argb) {
            return lstarFromY(yFromInt(argb));
        }

        static float lstarFromY(float y) {
            y = y / 100.0f;
            final float e = 216.f / 24389.f;
            float yIntermediate;
            if (y <= e) {
                return ((24389.f / 27.f) * y);
            } else {
                yIntermediate = (float) Math.cbrt(y);
            }
            return 116.f * yIntermediate - 16.f;
        }

        static float yFromInt(int argb) {
            final float r = linearized(ShoalCam.red(argb));
            final float g = linearized(ShoalCam.green(argb));
            final float b = linearized(ShoalCam.blue(argb));
            double[][] matrix = SRGB_TO_XYZ;
            double y = (r * matrix[1][0]) + (g * matrix[1][1]) + (b * matrix[1][2]);
            return (float) y;
        }
        static float[] xyzFromInt(int argb) {
            final float r = linearized(ShoalCam.red(argb));
            final float g = linearized(ShoalCam.green(argb));
            final float b = linearized(ShoalCam.blue(argb));

            double[][] matrix = SRGB_TO_XYZ;
            double x = (r * matrix[0][0]) + (g * matrix[0][1]) + (b * matrix[0][2]);
            double y = (r * matrix[1][0]) + (g * matrix[1][1]) + (b * matrix[1][2]);
            double z = (r * matrix[2][0]) + (g * matrix[2][1]) + (b * matrix[2][2]);
            return new float[]{(float) x, (float) y, (float) z};
        }

        /**
         * Converts an L* value to a Y value.
         *
         * <p>L* in L*a*b* and Y in XYZ measure the same quantity, luminance.
         *
         * <p>L* measures perceptual luminance, a linear scale. Y in XYZ measures relative luminance, a
         * logarithmic scale.
         *
         * @param lstar L* in L*a*b*
         * @return Y in XYZ
         */
        public static double yFromLstar(double lstar) {
            double ke = 8.0;
            if (lstar > ke) {
                return Math.pow((lstar + 16.0) / 116.0, 3.0) * 100.0;
            } else {
                return lstar / (24389.0 / 27.0) * 100.0;
            }
        }

        static float linearized(int rgbComponent) {
            float normalized = (float) rgbComponent / 255.0f;

            if (normalized <= 0.04045f) {
                return (normalized / 12.92f) * 100.0f;
            } else {
                return (float) Math.pow(((normalized + 0.055f) / 1.055f), 2.4f) * 100.0f;
            }
        }
    }

    /**
     * The frame, or viewing conditions, where a color was seen. Used, along with a color, to create a
     * color appearance model representing the color.
     *
     * <p>To convert a traditional color to a color appearance model, it requires knowing what
     * conditions the color was observed in. Our perception of color depends on, for example, the tone
     * of the light illuminating the color, how bright that light was, etc.
     *
     * <p>This class is modelled separately from the color appearance model itself because there are a
     * number of calculations during the color => CAM conversion process that depend only on the viewing
     * conditions. Caching those calculations in a Frame instance saves a significant amount of time.
     */
    static final class Frame {
        // Standard viewing conditions assumed in RGB specification - Stokes, Anderson, Chandrasekar,
        // Motta - A Standard Default Color Space for the Internet: sRGB, 1996.
        //
        // White point = D65
        // Luminance of adapting field: 200 / Pi / 5, units are cd/m^2.
        //   sRGB ambient illuminance = 64 lux (per sRGB spec). However, the spec notes this is
        //     artificially low and based on monitors in 1990s. Use 200, the sRGB spec says this is the
        //     real average, and a survey of lux values on Wikipedia confirms this is a comfortable
        //     default: somewhere between a very dark overcast day and office lighting.
        //   Per CAM16 introduction paper (Li et al, 2017) Ew = pi * lw, and La = lw * Yb/Yw
        //   Ew = ambient environment luminance, in lux.
        //   Yb/Yw is taken to be midgray, ~20% relative luminance (XYZ Y 18.4, CIELAB L* 50).
        //   Therefore La = (Ew / pi) * .184
        //   La = 200 / pi * .184
        // Image surround to 10 degrees = ~20% relative luminance = CIELAB L* 50
        //
        // Not from sRGB standard:
        // Surround = average, 2.0.
        // Discounting illuminant = false, doesn't occur for self-luminous displays
        public static final Frame DEFAULT =
                Frame.make(
                        CamUtils.WHITE_POINT_D65,
                        (float) (200.0f / Math.PI * CamUtils.yFromLstar(50.0f) / 100.f), 50.0f, 2.0f,
                        false);

        private final float mAw;
        private final float mNbb;
        private final float mNcb;
        private final float mC;
        private final float mNc;
        private final float mN;
        private final float[] mRgbD;
        private final float mFl;
        private final float mFlRoot;
        private final float mZ;
        public float getAw() {
            return mAw;
        }
        public float getN() {
            return mN;
        }
        public float getNbb() {
            return mNbb;
        }

        float getNcb() {
            return mNcb;
        }

        float getC() {
            return mC;
        }

        float getNc() {
            return mNc;
        }
        public float[] getRgbD() {
            return mRgbD;
        }

        float getFl() {
            return mFl;
        }
        public float getFlRoot() {
            return mFlRoot;
        }

        float getZ() {
            return mZ;
        }

        private Frame(float n, float aw, float nbb, float ncb, float c, float nc, float[] rgbD,
                float fl, float fLRoot, float z) {
            mN = n;
            mAw = aw;
            mNbb = nbb;
            mNcb = ncb;
            mC = c;
            mNc = nc;
            mRgbD = rgbD;
            mFl = fl;
            mFlRoot = fLRoot;
            mZ = z;
        }

        /** Create a custom frame. */
        public static Frame make(float[] whitepoint, float adaptingLuminance,
                float backgroundLstar, float surround, boolean discountingIlluminant) {
            // Transform white point XYZ to 'cone'/'rgb' responses
            float[][] matrix = CamUtils.XYZ_TO_CAM16RGB;
            float[] xyz = whitepoint;
            float rW = (xyz[0] * matrix[0][0]) + (xyz[1] * matrix[0][1]) + (xyz[2] * matrix[0][2]);
            float gW = (xyz[0] * matrix[1][0]) + (xyz[1] * matrix[1][1]) + (xyz[2] * matrix[1][2]);
            float bW = (xyz[0] * matrix[2][0]) + (xyz[1] * matrix[2][1]) + (xyz[2] * matrix[2][2]);

            // Scale input surround, domain (0, 2), to CAM16 surround, domain (0.8, 1.0)
            float f = 0.8f + (surround / 10.0f);
            // "Exponential non-linearity"
            float c = (f >= 0.9) ? ShoalCam.lerp(0.59f, 0.69f, ((f - 0.9f) * 10.0f)) : ShoalCam.lerp(
                    0.525f, 0.59f, ((f - 0.8f) * 10.0f));
            // Calculate degree of adaptation to illuminant
            float d = discountingIlluminant ? 1.0f : f * (1.0f - ((1.0f / 3.6f) * (float) Math.exp(
                    (-adaptingLuminance - 42.0f) / 92.0f)));
            // Per Li et al, if D is greater than 1 or less than 0, set it to 1 or 0.
            d = (d > 1.0) ? 1.0f : (d < 0.0) ? 0.0f : d;
            // Chromatic induction factor
            float nc = f;

            // Cone responses to the whitepoint, adjusted for illuminant discounting.
            //
            // Why use 100.0 instead of the white point's relative luminance?
            //
            // Some papers and implementations, for both CAM02 and CAM16, use the Y
            // value of the reference white instead of 100. Fairchild's Color Appearance
            // Models (3rd edition) notes that this is in error: it was included in the
            // CIE 2004a report on CIECAM02, but, later parts of the conversion process
            // account for scaling of appearance relative to the white point relative
            // luminance. This part should simply use 100 as luminance.
            float[] rgbD = new float[]{d * (100.0f / rW) + 1.0f - d, d * (100.0f / gW) + 1.0f - d,
                    d * (100.0f / bW) + 1.0f - d, };
            // Luminance-level adaptation factor
            float k = 1.0f / (5.0f * adaptingLuminance + 1.0f);
            float k4 = k * k * k * k;
            float k4F = 1.0f - k4;
            float fl = (k4 * adaptingLuminance) + (0.1f * k4F * k4F * (float) Math.cbrt(
                    5.0 * adaptingLuminance));

            // Intermediate factor, ratio of background relative luminance to white relative luminance
            float n = (float) CamUtils.yFromLstar(backgroundLstar) / whitepoint[1];

            // Base exponential nonlinearity
            // note Schlomer 2018 has a typo and uses 1.58, the correct factor is 1.48
            float z = 1.48f + (float) Math.sqrt(n);

            // Luminance-level induction factors
            float nbb = 0.725f / (float) Math.pow(n, 0.2);
            float ncb = nbb;

            // Discounted cone responses to the white point, adjusted for post-chromatic
            // adaptation perceptual nonlinearities.
            float[] rgbAFactors = new float[]{(float) Math.pow(fl * rgbD[0] * rW / 100.0, 0.42),
                    (float) Math.pow(fl * rgbD[1] * gW / 100.0, 0.42), (float) Math.pow(
                    fl * rgbD[2] * bW / 100.0, 0.42)};

            float[] rgbA = new float[]{(400.0f * rgbAFactors[0]) / (rgbAFactors[0] + 27.13f),
                    (400.0f * rgbAFactors[1]) / (rgbAFactors[1] + 27.13f),
                    (400.0f * rgbAFactors[2]) / (rgbAFactors[2] + 27.13f), };

            float aw = ((2.0f * rgbA[0]) + rgbA[1] + (0.05f * rgbA[2])) * nbb;

            return new Frame(n, aw, nbb, ncb, c, nc, rgbD, fl, (float) Math.pow(fl, 0.25), z);
        }
    }

    /**
     * An efficient algorithm for determining the closest sRGB color to a set of HCT coordinates,
     * based on geometrical insights for finding intersections in linear RGB, CAM16, and L*a*b*.
     *
     * Algorithm identified and implemented by Tianguang Zhang.
     * Copied from //java/com/google/ux/material/libmonet/hct on May 22 2022.
     * ColorUtils/MathUtils functions that were required were added to CamUtils.
     */
    static class HctSolver {
        private HctSolver() {}

        // Matrix used when converting from linear RGB to CAM16.
        static final double[][] SCALED_DISCOUNT_FROM_LINRGB =
                new double[][] {
                        new double[] {
                                0.001200833568784504, 0.002389694492170889, 0.0002795742885861124,
                        },
                        new double[] {
                                0.0005891086651375999, 0.0029785502573438758, 0.0003270666104008398,
                        },
                        new double[] {
                                0.00010146692491640572, 0.0005364214359186694, 0.0032979401770712076,
                        },
                };

        // Matrix used when converting from CAM16 to linear RGB.
        static final double[][] LINRGB_FROM_SCALED_DISCOUNT =
                new double[][] {
                        new double[] {
                                1373.2198709594231, -1100.4251190754821, -7.278681089101213,
                        },
                        new double[] {
                                -271.815969077903, 559.6580465940733, -32.46047482791194,
                        },
                        new double[] {
                                1.9622899599665666, -57.173814538844006, 308.7233197812385,
                        },
                };

        // Weights for transforming a set of linear RGB coordinates to Y in XYZ.
        static final double[] Y_FROM_LINRGB = new double[] {0.2126, 0.7152, 0.0722};

        // Lookup table for plane in XYZ's Y axis (relative luminance) that corresponds to a given
        // L* in L*a*b*. HCT's T is L*, and XYZ's Y is directly correlated to linear RGB, this table
        // allows us to thus find the intersection between HCT and RGB, giving a solution to the
        // RGB coordinates that correspond to a given set of HCT coordinates.
        static final double[] CRITICAL_PLANES =
                new double[] {
                        0.015176349177441876,
                        0.045529047532325624,
                        0.07588174588720938,
                        0.10623444424209313,
                        0.13658714259697685,
                        0.16693984095186062,
                        0.19729253930674434,
                        0.2276452376616281,
                        0.2579979360165119,
                        0.28835063437139563,
                        0.3188300904430532,
                        0.350925934958123,
                        0.3848314933096426,
                        0.42057480301049466,
                        0.458183274052838,
                        0.4976837250274023,
                        0.5391024159806381,
                        0.5824650784040898,
                        0.6277969426914107,
                        0.6751227633498623,
                        0.7244668422128921,
                        0.775853049866786,
                        0.829304845476233,
                        0.8848452951698498,
                        0.942497089126609,
                        1.0022825574869039,
                        1.0642236851973577,
                        1.1283421258858297,
                        1.1946592148522128,
                        1.2631959812511864,
                        1.3339731595349034,
                        1.407011200216447,
                        1.4823302800086415,
                        1.5599503113873272,
                        1.6398909516233677,
                        1.7221716113234105,
                        1.8068114625156377,
                        1.8938294463134073,
                        1.9832442801866852,
                        2.075074464868551,
                        2.1693382909216234,
                        2.2660538449872063,
                        2.36523901573795,
                        2.4669114995532007,
                        2.5710888059345764,
                        2.6777882626779785,
                        2.7870270208169257,
                        2.898822059350997,
                        3.0131901897720907,
                        3.1301480604002863,
                        3.2497121605402226,
                        3.3718988244681087,
                        3.4967242352587946,
                        3.624204428461639,
                        3.754355295633311,
                        3.887192587735158,
                        4.022731918402185,
                        4.160988767090289,
                        4.301978482107941,
                        4.445716283538092,
                        4.592217266055746,
                        4.741496401646282,
                        4.893568542229298,
                        5.048448422192488,
                        5.20615066083972,
                        5.3666897647573375,
                        5.5300801301023865,
                        5.696336044816294,
                        5.865471690767354,
                        6.037501145825082,
                        6.212438385869475,
                        6.390297286737924,
                        6.571091626112461,
                        6.7548350853498045,
                        6.941541251256611,
                        7.131223617812143,
                        7.323895587840543,
                        7.5195704746346665,
                        7.7182615035334345,
                        7.919981813454504,
                        8.124744458384042,
                        8.332562408825165,
                        8.543448553206703,
                        8.757415699253682,
                        8.974476575321063,
                        9.194643831691977,
                        9.417930041841839,
                        9.644347703669503,
                        9.873909240696694,
                        10.106627003236781,
                        10.342513269534024,
                        10.58158024687427,
                        10.8238400726681,
                        11.069304815507364,
                        11.317986476196008,
                        11.569896988756009,
                        11.825048221409341,
                        12.083451977536606,
                        12.345119996613247,
                        12.610063955123938,
                        12.878295467455942,
                        13.149826086772048,
                        13.42466730586372,
                        13.702830557985108,
                        13.984327217668513,
                        14.269168601521828,
                        14.55736596900856,
                        14.848930523210871,
                        15.143873411576273,
                        15.44220572664832,
                        15.743938506781891,
                        16.04908273684337,
                        16.35764934889634,
                        16.66964922287304,
                        16.985093187232053,
                        17.30399201960269,
                        17.62635644741625,
                        17.95219714852476,
                        18.281524751807332,
                        18.614349837764564,
                        18.95068293910138,
                        19.290534541298456,
                        19.633915083172692,
                        19.98083495742689,
                        20.331304511189067,
                        20.685334046541502,
                        21.042933821039977,
                        21.404114048223256,
                        21.76888489811322,
                        22.137256497705877,
                        22.50923893145328,
                        22.884842241736916,
                        23.264076429332462,
                        23.6469514538663,
                        24.033477234264016,
                        24.42366364919083,
                        24.817520537484558,
                        25.21505769858089,
                        25.61628489293138,
                        26.021211842414342,
                        26.429848230738664,
                        26.842203703840827,
                        27.258287870275353,
                        27.678110301598522,
                        28.10168053274597,
                        28.529008062403893,
                        28.96010235337422,
                        29.39497283293396,
                        29.83362889318845,
                        30.276079891419332,
                        30.722335150426627,
                        31.172403958865512,
                        31.62629557157785,
                        32.08401920991837,
                        32.54558406207592,
                        33.010999283389665,
                        33.4802739966603,
                        33.953417292456834,
                        34.430438229418264,
                        34.911345834551085,
                        35.39614910352207,
                        35.88485700094671,
                        36.37747846067349,
                        36.87402238606382,
                        37.37449765026789,
                        37.87891309649659,
                        38.38727753828926,
                        38.89959975977785,
                        39.41588851594697,
                        39.93615253289054,
                        40.460400508064545,
                        40.98864111053629,
                        41.520882981230194,
                        42.05713473317016,
                        42.597404951718396,
                        43.141702194811224,
                        43.6900349931913,
                        44.24241185063697,
                        44.798841244188324,
                        45.35933162437017,
                        45.92389141541209,
                        46.49252901546552,
                        47.065252796817916,
                        47.64207110610409,
                        48.22299226451468,
                        48.808024568002054,
                        49.3971762874833,
                        49.9904556690408,
                        50.587870934119984,
                        51.189430279724725,
                        51.79514187861014,
                        52.40501387947288,
                        53.0190544071392,
                        53.637271562750364,
                        54.259673423945976,
                        54.88626804504493,
                        55.517063457223934,
                        56.15206766869424,
                        56.79128866487574,
                        57.43473440856916,
                        58.08241284012621,
                        58.734331877617365,
                        59.39049941699807,
                        60.05092333227251,
                        60.715611475655585,
                        61.38457167773311,
                        62.057811747619894,
                        62.7353394731159,
                        63.417162620860914,
                        64.10328893648692,
                        64.79372614476921,
                        65.48848194977529,
                        66.18756403501224,
                        66.89098006357258,
                        67.59873767827808,
                        68.31084450182222,
                        69.02730813691093,
                        69.74813616640164,
                        70.47333615344107,
                        71.20291564160104,
                        71.93688215501312,
                        72.67524319850172,
                        73.41800625771542,
                        74.16517879925733,
                        74.9167682708136,
                        75.67278210128072,
                        76.43322770089146,
                        77.1981124613393,
                        77.96744375590167,
                        78.74122893956174,
                        79.51947534912904,
                        80.30219030335869,
                        81.08938110306934,
                        81.88105503125999,
                        82.67721935322541,
                        83.4778813166706,
                        84.28304815182372,
                        85.09272707154808,
                        85.90692527145302,
                        86.72564993000343,
                        87.54890820862819,
                        88.3767072518277,
                        89.2090541872801,
                        90.04595612594655,
                        90.88742016217518,
                        91.73345337380438,
                        92.58406282226491,
                        93.43925555268066,
                        94.29903859396902,
                        95.16341895893969,
                        96.03240364439274,
                        96.9059996312159,
                        97.78421388448044,
                        98.6670533535366,
                        99.55452497210776,
                };

        /**
         * Sanitizes a small enough angle in radians.
         *
         * @param angle An angle in radians; must not deviate too much from 0.
         * @return A coterminal angle between 0 and 2pi.
         */
        static double sanitizeRadians(double angle) {
            return (angle + Math.PI * 8) % (Math.PI * 2);
        }

        /**
         * Delinearizes an RGB component, returning a floating-point number.
         *
         * @param rgbComponent 0.0 <= rgb_component <= 100.0, represents linear R/G/B channel
         * @return 0.0 <= output <= 255.0, color channel converted to regular RGB space
         */
        static double trueDelinearized(double rgbComponent) {
            double normalized = rgbComponent / 100.0;
            double delinearized;
            if (normalized <= 0.0031308) {
                delinearized = normalized * 12.92;
            } else {
                delinearized = 1.055 * Math.pow(normalized, 1.0 / 2.4) - 0.055;
            }
            return delinearized * 255.0;
        }

        static double chromaticAdaptation(double component) {
            double af = Math.pow(Math.abs(component), 0.42);
            return CamUtils.signum(component) * 400.0 * af / (af + 27.13);
        }

        /**
         * Returns the hue of a linear RGB color in CAM16.
         *
         * @param linrgb The linear RGB coordinates of a color.
         * @return The hue of the color in CAM16, in radians.
         */
        static double hueOf(double[] linrgb) {
            // Calculate scaled discount components using in-lined matrix multiplication to avoid
            // an array allocation.
            double[][] matrix = SCALED_DISCOUNT_FROM_LINRGB;
            double[] row = linrgb;
            double rD = linrgb[0] * matrix[0][0] + row[1] * matrix[0][1] + row[2] * matrix[0][2];
            double gD = linrgb[0] * matrix[1][0] + row[1] * matrix[1][1] + row[2] * matrix[1][2];
            double bD = linrgb[0] * matrix[2][0] + row[1] * matrix[2][1] + row[2] * matrix[2][2];

            double rA = chromaticAdaptation(rD);
            double gA = chromaticAdaptation(gD);
            double bA = chromaticAdaptation(bD);
            // redness-greenness
            double a = (11.0 * rA + -12.0 * gA + bA) / 11.0;
            // yellowness-blueness
            double b = (rA + gA - 2.0 * bA) / 9.0;
            return Math.atan2(b, a);
        }

        /**
         * Cyclic order is the idea that 330° → 5° → 200° is in order, but, 180° → 270° → 210° is not.
         * Visually, A B and C are angles, and they are in cyclic order if travelling from A to C
         * in a way that increases angle (ex. counter-clockwise if +x axis = 0 degrees and +y = 90)
         * means you must cross B.
         * @param a first angle in possibly cyclic triplet
         * @param b second angle in possibly cyclic triplet
         * @param c third angle in possibly cyclic triplet
         * @return true if B is between A and C
         */
        static boolean areInCyclicOrder(double a, double b, double c) {
            double deltaAB = sanitizeRadians(b - a);
            double deltaAC = sanitizeRadians(c - a);
            return deltaAB < deltaAC;
        }

        /**
         * Find an intercept using linear interpolation.
         *
         * @param source The starting number.
         * @param mid The number in the middle.
         * @param target The ending number.
         * @return A number t such that lerp(source, target, t) = mid.
         */
        static double intercept(double source, double mid, double target) {
            if (target == source) {
                return target;
            }
            return (mid - source) / (target - source);
        }

        /**
         * Linearly interpolate between two points in three dimensions.
         *
         * @param source three dimensions representing the starting point
         * @param t the percentage to travel between source and target, from 0 to 1
         * @param target three dimensions representing the end point
         * @return three dimensions representing the point t percent from source to target.
         */
        static double[] lerpPoint(double[] source, double t, double[] target) {
            return new double[] {
                    source[0] + (target[0] - source[0]) * t,
                    source[1] + (target[1] - source[1]) * t,
                    source[2] + (target[2] - source[2]) * t,
            };
        }

        /**
         * Intersects a segment with a plane.
         *
         * @param source The coordinates of point A.
         * @param coordinate The R-, G-, or B-coordinate of the plane.
         * @param target The coordinates of point B.
         * @param axis The axis the plane is perpendicular with. (0: R, 1: G, 2: B)
         * @return The intersection point of the segment AB with the plane R=coordinate, G=coordinate,
         *     or B=coordinate
         */
        static double[] setCoordinate(double[] source, double coordinate, double[] target, int axis) {
            double t = intercept(source[axis], coordinate, target[axis]);
            return lerpPoint(source, t, target);
        }

        /** Ensure X is between 0 and 100. */
        static boolean isBounded(double x) {
            return 0.0 <= x && x <= 100.0;
        }

        /**
         * Returns the nth possible vertex of the polygonal intersection.
         *
         * @param y The Y value of the plane.
         * @param n The zero-based index of the point. 0 <= n <= 11.
         * @return The nth possible vertex of the polygonal intersection of the y plane and the RGB cube
         *     in linear RGB coordinates, if it exists. If the possible vertex lies outside of the cube,
         *     [-1.0, -1.0, -1.0] is returned.
         */
        static double[] nthVertex(double y, int n) {
            double kR = Y_FROM_LINRGB[0];
            double kG = Y_FROM_LINRGB[1];
            double kB = Y_FROM_LINRGB[2];
            double coordA = n % 4 <= 1 ? 0.0 : 100.0;
            double coordB = n % 2 == 0 ? 0.0 : 100.0;
            if (n < 4) {
                double g = coordA;
                double b = coordB;
                double r = (y - g * kG - b * kB) / kR;
                if (isBounded(r)) {
                    return new double[] {r, g, b};
                } else {
                    return new double[] {-1.0, -1.0, -1.0};
                }
            } else if (n < 8) {
                double b = coordA;
                double r = coordB;
                double g = (y - r * kR - b * kB) / kG;
                if (isBounded(g)) {
                    return new double[] {r, g, b};
                } else {
                    return new double[] {-1.0, -1.0, -1.0};
                }
            } else {
                double r = coordA;
                double g = coordB;
                double b = (y - r * kR - g * kG) / kB;
                if (isBounded(b)) {
                    return new double[] {r, g, b};
                } else {
                    return new double[] {-1.0, -1.0, -1.0};
                }
            }
        }

        /**
         * Finds the segment containing the desired color.
         *
         * @param y The Y value of the color.
         * @param targetHue The hue of the color.
         * @return A list of two sets of linear RGB coordinates, each corresponding to an endpoint of
         *     the segment containing the desired color.
         */
        static double[][] bisectToSegment(double y, double targetHue) {
            double[] left = new double[] {-1.0, -1.0, -1.0};
            double[] right = left;
            double leftHue = 0.0;
            double rightHue = 0.0;
            boolean initialized = false;
            boolean uncut = true;
            for (int n = 0; n < 12; n++) {
                double[] mid = nthVertex(y, n);
                if (mid[0] < 0) {
                    continue;
                }
                double midHue = hueOf(mid);
                if (!initialized) {
                    left = mid;
                    right = mid;
                    leftHue = midHue;
                    rightHue = midHue;
                    initialized = true;
                    continue;
                }
                if (uncut || areInCyclicOrder(leftHue, midHue, rightHue)) {
                    uncut = false;
                    if (areInCyclicOrder(leftHue, targetHue, midHue)) {
                        right = mid;
                        rightHue = midHue;
                    } else {
                        left = mid;
                        leftHue = midHue;
                    }
                }
            }
            return new double[][] {left, right};
        }

        static int criticalPlaneBelow(double x) {
            return (int) Math.floor(x - 0.5);
        }

        static int criticalPlaneAbove(double x) {
            return (int) Math.ceil(x - 0.5);
        }

        /**
         * Finds a color with the given Y and hue on the boundary of the cube.
         *
         * @param y The Y value of the color.
         * @param targetHue The hue of the color.
         * @return The desired color, in linear RGB coordinates.
         */
        static int bisectToLimit(double y, double targetHue) {
            double[][] segment = bisectToSegment(y, targetHue);
            double[] left = segment[0];
            double leftHue = hueOf(left);
            double[] right = segment[1];
            for (int axis = 0; axis < 3; axis++) {
                if (left[axis] != right[axis]) {
                    int lPlane = -1;
                    int rPlane = 255;
                    if (left[axis] < right[axis]) {
                        lPlane = criticalPlaneBelow(trueDelinearized(left[axis]));
                        rPlane = criticalPlaneAbove(trueDelinearized(right[axis]));
                    } else {
                        lPlane = criticalPlaneAbove(trueDelinearized(left[axis]));
                        rPlane = criticalPlaneBelow(trueDelinearized(right[axis]));
                    }
                    for (int i = 0; i < 8; i++) {
                        if (Math.abs(rPlane - lPlane) <= 1) {
                            break;
                        } else {
                            int mPlane = (int) Math.floor((lPlane + rPlane) / 2.0);
                            double midPlaneCoordinate = CRITICAL_PLANES[mPlane];
                            double[] mid = setCoordinate(left, midPlaneCoordinate, right, axis);
                            double midHue = hueOf(mid);
                            if (areInCyclicOrder(leftHue, targetHue, midHue)) {
                                right = mid;
                                rPlane = mPlane;
                            } else {
                                left = mid;
                                leftHue = midHue;
                                lPlane = mPlane;
                            }
                        }
                    }
                }
            }
            return CamUtils.argbFromLinrgbComponents((left[0] + right[0]) / 2,
                    (left[1] + right[1]) / 2, (left[2] + right[2]) / 2);
        }

        /** Equation used in CAM16 conversion that removes the effect of chromatic adaptation. */
        static double inverseChromaticAdaptation(double adapted) {
            double adaptedAbs = Math.abs(adapted);
            double base = Math.max(0, 27.13 * adaptedAbs / (400.0 - adaptedAbs));
            return CamUtils.signum(adapted) * Math.pow(base, 1.0 / 0.42);
        }

        /**
         * Finds a color with the given hue, chroma, and Y.
         *
         * @param hueRadians The desired hue in radians.
         * @param chroma The desired chroma.
         * @param y The desired Y.
         * @return The desired color as a hexadecimal integer, if found; 0 otherwise.
         */
        static int findResultByJ(double hueRadians, double chroma, double y) {
            // Initial estimate of j.
            double j = Math.sqrt(y) * 11.0;
            // ===========================================================
            // Operations inlined from Cam16 to avoid repeated calculation
            // ===========================================================
            Frame viewingConditions = Frame.DEFAULT;
            double tInnerCoeff = 1 / Math.pow(1.64 - Math.pow(0.29, viewingConditions.getN()), 0.73);
            double eHue = 0.25 * (Math.cos(hueRadians + 2.0) + 3.8);
            double p1 = eHue * (50000.0 / 13.0) * viewingConditions.getNc()
                    * viewingConditions.getNcb();
            double hSin = Math.sin(hueRadians);
            double hCos = Math.cos(hueRadians);
            for (int iterationRound = 0; iterationRound < 5; iterationRound++) {
                // ===========================================================
                // Operations inlined from Cam16 to avoid repeated calculation
                // ===========================================================
                double jNormalized = j / 100.0;
                double alpha = chroma == 0.0 || j == 0.0 ? 0.0 : chroma / Math.sqrt(jNormalized);
                double t = Math.pow(alpha * tInnerCoeff, 1.0 / 0.9);
                double acExponent = 1.0 / viewingConditions.getC() / viewingConditions.getZ();
                double ac = viewingConditions.getAw() * Math.pow(jNormalized, acExponent);
                double p2 = ac / viewingConditions.getNbb();
                double gamma = 23.0 * (p2 + 0.305) * t / (23.0 * p1 + 11 * t * hCos + 108.0 * t * hSin);
                double a = gamma * hCos;
                double b = gamma * hSin;
                double rA = (460.0 * p2 + 451.0 * a + 288.0 * b) / 1403.0;
                double gA = (460.0 * p2 - 891.0 * a - 261.0 * b) / 1403.0;
                double bA = (460.0 * p2 - 220.0 * a - 6300.0 * b) / 1403.0;
                double rCScaled = inverseChromaticAdaptation(rA);
                double gCScaled = inverseChromaticAdaptation(gA);
                double bCScaled = inverseChromaticAdaptation(bA);
                double[][] matrix = LINRGB_FROM_SCALED_DISCOUNT;
                double linrgbR = rCScaled * matrix[0][0] + gCScaled * matrix[0][1]
                        + bCScaled * matrix[0][2];
                double linrgbG = rCScaled * matrix[1][0] + gCScaled * matrix[1][1]
                        + bCScaled * matrix[1][2];
                double linrgbB = rCScaled * matrix[2][0] + gCScaled * matrix[2][1]
                        + bCScaled * matrix[2][2];
                // ===========================================================
                // Operations inlined from Cam16 to avoid repeated calculation
                // ===========================================================
                if (linrgbR < 0 || linrgbG < 0 || linrgbB < 0) {
                    return 0;
                }
                double kR = Y_FROM_LINRGB[0];
                double kG = Y_FROM_LINRGB[1];
                double kB = Y_FROM_LINRGB[2];
                double fnj = kR * linrgbR + kG * linrgbG + kB * linrgbB;
                if (fnj <= 0) {
                    return 0;
                }
                if (iterationRound == 4 || Math.abs(fnj - y) < 0.002) {
                    if (linrgbR > 100.01 || linrgbG > 100.01 || linrgbB > 100.01) {
                        return 0;
                    }
                    return CamUtils.argbFromLinrgbComponents(linrgbR, linrgbG, linrgbB);
                }
                // Iterates with Newton method,
                // Using 2 * fn(j) / j as the approximation of fn'(j)
                j = j - (fnj - y) * j / (2 * fnj);
            }
            return 0;
        }

        /**
         * Finds an sRGB color with the given hue, chroma, and L*, if possible.
         *
         * @param hueDegrees The desired hue, in degrees.
         * @param chroma The desired chroma.
         * @param lstar The desired L*.
         * @return A hexadecimal representing the sRGB color. The color has sufficiently close hue,
         *     chroma, and L* to the desired values, if possible; otherwise, the hue and L* will be
         *     sufficiently close, and chroma will be maximized.
         */
        public static int solveToInt(double hueDegrees, double chroma, double lstar) {
            if (chroma < 0.0001 || lstar < 0.0001 || lstar > 99.9999) {
                return CamUtils.argbFromLstar(lstar);
            }
            hueDegrees = sanitizeDegreesDouble(hueDegrees);
            double hueRadians = Math.toRadians(hueDegrees);
            double y = CamUtils.yFromLstar(lstar);
            int exactAnswer = findResultByJ(hueRadians, chroma, y);
            if (exactAnswer != 0) {
                return exactAnswer;
            }
            return bisectToLimit(y, hueRadians);
        }

        /**
         * Sanitizes a degree measure as a floating-point number.
         *
         * @return a degree measure between 0.0 (inclusive) and 360.0 (exclusive).
         */
        public static double sanitizeDegreesDouble(double degrees) {
            degrees = degrees % 360.0;
            if (degrees < 0) {
                degrees = degrees + 360.0;
            }
            return degrees;
        }

        /**
         * Finds an sRGB color with the given hue, chroma, and L*, if possible.
         *
         * @param hueDegrees The desired hue, in degrees.
         * @param chroma The desired chroma.
         * @param lstar The desired L*.
         * @return An CAM16 object representing the sRGB color. The color has sufficiently close hue,
         *     chroma, and L* to the desired values, if possible; otherwise, the hue and L* will be
         *     sufficiently close, and chroma will be maximized.
         */
        public static Cam solveToCam(double hueDegrees, double chroma, double lstar) {
            return Cam.fromInt(solveToInt(hueDegrees, chroma, lstar));
        }
    }
}
