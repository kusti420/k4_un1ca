package com.android.systemui.samsung.quicksetting.shoal;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.DrawableWrapper;
import android.os.SystemClock;
import android.os.SystemProperties;

import com.airbnb.lottie.LottieDrawable;

import java.lang.ref.WeakReference;
import java.util.Arrays;
import java.util.WeakHashMap;

/**
 * Tile icon and label helpers shared by the panel's tiles (ShoalTileView) and the editor's tile views (CommonTile.kt
 * SmallTileContent). The drawable gets bounds at the origin and the canvas is moved instead, because Samsung's Lottie
 * icons (Wi-Fi, auto rotate) scale bounds.left / top with the composition and land in the tile's corner otherwise; the
 * tint is a SrcIn layer because LottieDrawable.setColorFilter does nothing.
 */
final class ShoalIcons {
    // == GEOMETRY ==
    // IchthysOS draws Material QS icons: a 24-unit box at the icon size, the glyph in its 20-unit live area, centred.
    // Samsung's QS art comes on other canvases and fills them unevenly (measured from the decoded SystemUI.apk, see
    // shoal_port/geom/samsung_glyph_bbox.txt): 42 / 46 dp vectors 0.40-0.69 (bluetooth 0.40 x 0.56, data_connection
    // 0.51 x 0.43, wifi 0.65 x 0.49 centred at (0.509, 0.534)), 672 dp Lottie / vectors 0.32-0.62. Drawn like Material
    // art, a 42 dp glyph came out 8-11 dp instead of IchthysOS's ~16.7 dp. So each non-Material drawable's real glyph
    // box is measured once per state (alpha > ALPHA_MIN, faded parts such as empty signal bars included, so the size does not
    // follow the state) and the art is drawn so that box is IchthysOS's glyph size and centred on the icon slot
    // (ShoalLayout.glyphPlacement).
    /** Side of the offscreen probe the glyph box is measured on (px). */
    private static final int PROBE = 192;
    private static final int ALPHA_MIN = 8;
    /** Samsung's 672 dp art fills ~0.54 of it: the fallback while a glyph box cannot be measured (a running Lottie). */
    private static final float SAMSUNG_GLYPH = 0.54f;
    private static final float SAMSUNG_ART_MIN_DP = 100f;
    // Main thread. Never retain the key through a child drawable's callback.
    private static final WeakHashMap<Drawable, Glyph> BOXES = new WeakHashMap<>();

    private static final class State {
        final int[] state;
        final int level, direction, alpha;

        State(Drawable d) {
            int[] current = d.getState();
            state = current != null ? current.clone() : null;
            level = d.getLevel();
            direction = d.getLayoutDirection();
            alpha = d.getAlpha();
        }

        boolean matches(Drawable d) {
            return level == d.getLevel() && direction == d.getLayoutDirection() && alpha == d.getAlpha()
                    && Arrays.equals(state, d.getState());
        }
    }

    private static final class Glyph {
        final float[] box;
        final long retryAfter;
        final State outer, inner;
        final WeakReference<Drawable> child;

        Glyph(float[] box, Drawable d, Drawable current, long retryAfter) {
            this.retryAfter = retryAfter;
            this.box = box;
            outer = new State(d);
            child = current == null ? null : new WeakReference<>(current);
            inner = current == null ? null : new State(current);
        }

        boolean matches(Drawable d, Drawable current) {
            return outer.matches(d) && (current == null ? child == null
                    : child != null && child.get() == current && inner.matches(current));
        }
    }

    private static Bitmap probe;
    private static Canvas probeCanvas;
    private static int[] probePixels;
    // == /GEOMETRY ==
    private static final Paint TINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    static {
        TINT.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
    }

    private ShoalIcons() {
    }

    /**
     * {@code d} as IchthysOS draws a {@code size} x {@code size} QS icon centred on (cx, cy), tinted {@code color}:
     * Material art as it is, any other art with its measured glyph at the Material glyph size (see above), never with a
     * glyph larger than {@code size}.
     */
    static void paint(Canvas canvas, Drawable d, float cx, float cy, float size, float density, int color) {
        paint(canvas, d, cx, cy, size, density, color, glyphBox(d));
    }

    /**
     * As above with the glyph box to use ({@link #glyphBox}, or while that is not known yet, a running animation, the
     * box of the icon this one replaced, so a toggle does not change the glyph's size mid-animation).
     */
    static void paint(Canvas canvas, Drawable d, float cx, float cy, float size, float density, int color,
            float[] box) {
        // == GEOMETRY ==
        float[] at = PLACEMENT;
        place(d, cx, cy, size, density, box, at);
        int s = Math.max(1, Math.round(at[2]));
        float left = Math.round(at[0]), top = Math.round(at[1]);
        // == /GEOMETRY ==
        // getBounds() is live. Save coordinates without allocating a Rect on every ordinary tile draw.
        Rect bounds = d.getBounds();
        int l = bounds.left, t = bounds.top, r = bounds.right, b = bounds.bottom;
        Drawable inner = sharedInner(d);
        Rect oldInner = inner == null ? null : inner.copyBounds();
        int alpha = inner == null ? 0 : inner.getAlpha();
        int save = canvas.saveLayer(left, top, left + s, top + s, null);
        try {
            canvas.translate(left, top);
            prepare(d, inner, s);
            d.draw(canvas);
            TINT.setColor(color);
            canvas.drawRect(0, 0, s, s, TINT);
        } catch (RuntimeException e) {
            // A broken tile must not take the panel down with it.
            d.setBounds(l, t, r, b);
            restoreInner(inner, oldInner, alpha);
            android.util.Log.w(ShoalQs.TAG, "Tile icon draw failed", e);
        } finally {
            canvas.restoreToCount(save);
        }
    }

    // == OWNED ICONS ==
    private static Drawable sharedInner(Drawable d) {
        return d instanceof DrawableWrapper && !(d instanceof Owned) && ownIcons()
                ? ((DrawableWrapper) d).getDrawable() : null;
    }

    // Probe and paint must see the same visible glyph even if another wrapper hid or resized it.
    private static void prepare(Drawable d, Drawable inner, int side) {
        d.setBounds(0, 0, side, side);
        if (inner != null) {
            if (!inner.getBounds().equals(d.getBounds())) inner.setBounds(d.getBounds());
            if (inner.getAlpha() == 0) inner.setAlpha(255);
        }
    }

    private static void restoreInner(Drawable inner, Rect bounds, int alpha) {
        if (inner == null) return;
        inner.setBounds(bounds);
        if (inner.getAlpha() != alpha) inner.setAlpha(alpha);
    }
    // == /OWNED ICONS ==

    // == GEOMETRY ==
    private static final float[] PLACEMENT = new float[3]; // UI draw thread; copied to locals before d.draw().

    /** {canvas left, canvas top, canvas size} for {@code d} drawn as a {@code size} px icon centred on (cx, cy). */
    private static void place(Drawable d, float cx, float cy, float size, float density, float[] box, float[] at) {
        float wDp = d.getIntrinsicWidth() / density, hDp = d.getIntrinsicHeight() / density;
        if (!ShoalLayout.materialCanvas(wDp, hDp)) {
            if (box != null && box.length == 4) {
                boolean placed = ShoalLayout.glyphPlacement(at, box[0], box[1], box[2], box[3], cx, cy,
                        size * ShoalLayout.MATERIAL_LIVE);
                if (placed) return;
            }
            if (wDp >= SAMSUNG_ART_MIN_DP) {
                size = size * ShoalLayout.MATERIAL_LIVE / SAMSUNG_GLYPH;
            }
        }
        at[0] = cx - size / 2f;
        at[1] = cy - size / 2f;
        at[2] = size;
    }

    /**
     * The glyph box of {@code d} as fractions {l, t, r, b} of its square bounds, measured on the drawable at rest (what
     * the tile shows once any animation has finished), or null when nothing is drawn or it is mid-animation (retried on
     * a later frame; the caller keeps the previous icon's box meanwhile). An animation-list is measured on its last
     * frame, where a one-shot list (Samsung's sound mode / Wi-Fi / hotspot frames) comes to rest: its frames' boxes
     * differ by up to a quarter (soundmode_on 0.46 -> 0.58 wide, shoal_port/geom/anim_frames_bbox.txt).
     */
    // == OWNED ICONS ==
    /**
     * Diagnostic switch, default on: "0" draws a TileService tile's icon the way Shoal did up to 9.3.212 (the wrapper
     * Samsung hands out), to show the blank-glyph fault on a test phone.
     */
    static final String PROP_OWN = "debug.shoal.own_icon";

    /** Read once: the switch is for a test run and takes a SystemUI restart. */
    private static final boolean OWN = !"0".equals(SystemProperties.get(PROP_OWN, "1"));

    static boolean ownIcons() {
        return OWN;
    }

    /**
     * The drawable Shoal may keep and draw for {@code d}, what {@code QSTile.Icon.getDrawable} returned.
     *
     * A TileService tile's icon (CustomTile's icon supplier) is a new ScalingDrawableWrapper on every call, but every
     * one of them wraps the SAME loaded drawable: bounds, alpha and callback set through any wrapper land on that one
     * drawable. Samsung's own tile views and Shoal's other views of the tile (panel, collapsed row, editor) hold
     * wrappers of it too, each at its own size. Shoal sets its wrapper's bounds on every draw, but a DrawableWrapper
     * only passes bounds on when they CHANGE, so once another wrapper has resized the shared drawable, Shoal's draw
     * keeps using that size: the glyph is drawn at the wrong size or, when the other bounds are empty or outside
     * Shoal's clip, not at all (the blank third-party tiles, 2026-12).
     *
     * So such an icon is replaced by a private copy: the inner drawable's constant state gives a new instance nobody
     * else holds, in a wrapper that reports the same intrinsic size (Shoal's geometry reads it). Other drawables
     * (resource icons are loaded anew for every caller) are returned as they are.
     */
    static Drawable own(Drawable d, android.content.res.Resources res) {
        if (!(d instanceof DrawableWrapper) || !ownIcons()) return d;
        Drawable inner = ((DrawableWrapper) d).getDrawable();
        Drawable.ConstantState cs = inner != null ? inner.getConstantState() : null;
        if (cs == null) return d;                      // cannot be copied: paint() re-asserts its bounds instead
        Drawable copy;
        try {
            copy = cs.newDrawable(res).mutate();
        } catch (RuntimeException e) {
            return d;
        }
        return new Owned(copy, d.getIntrinsicWidth(), d.getIntrinsicHeight());
    }

    /** A private copy of a shared icon, with the intrinsic size of the wrapper it replaces. */
    static final class Owned extends DrawableWrapper {
        private final int width, height;

        Owned(Drawable copy, int width, int height) {
            super(copy);
            this.width = width;
            this.height = height;
        }

        @Override
        public int getIntrinsicWidth() {
            return width;
        }

        @Override
        public int getIntrinsicHeight() {
            return height;
        }
    }

    /**
     * What is wrong with a wrapped icon right before it is drawn, or null: the wrapped drawable has other bounds than
     * its wrapper, belongs to another wrapper (callback) or is transparent. Never the case for an {@link Owned} icon.
     */
    static String disturbed(Drawable d) {
        if (!(d instanceof DrawableWrapper)) return null;
        Drawable inner = ((DrawableWrapper) d).getDrawable();
        if (inner == null) return null;
        boolean bounds = !inner.getBounds().equals(d.getBounds());
        boolean callback = inner.getCallback() != d;
        boolean alpha = inner.getAlpha() == 0;
        if (!bounds && !callback && !alpha) return null;
        return (bounds ? "bounds " + inner.getBounds().toShortString() + " want " + d.getBounds().toShortString() + " " : "")
                + (callback ? "callback " + (inner.getCallback() != null ? inner.getCallback().getClass().getName() : "null") + " " : "")
                + (alpha ? "alpha 0 " : "") + "owned=" + (d instanceof Owned);
    }
    // == /OWNED ICONS ==

    static float[] glyphBox(Drawable d) {
        try {
            boolean animated = d instanceof Animatable;
            if (d instanceof AnimationDrawable) {
                AnimationDrawable animation = (AnimationDrawable) d;
                int n = animation.getNumberOfFrames();
                if (n > 0) d = animation.getFrame(n - 1);
            } else if (d instanceof Animatable && ((Animatable) d).isRunning()) {
                BOXES.remove(d);
                return null;
            }
            Drawable child = d instanceof DrawableWrapper ? ((DrawableWrapper) d).getDrawable() : d.getCurrent();
            if (child == d) child = null;
            Glyph cached = BOXES.get(d);
            boolean unchanged = cached != null && cached.matches(d, child);
            if (unchanged && cached.box != null) return cached.box;
            if (unchanged && SystemClock.uptimeMillis() < cached.retryAfter) return null;
            float[] box;
            try {
                box = measure(d);
            } catch (RuntimeException e) {
                box = null;
            }
            // Probing changes bounds and can request another draw. Retry once immediately,
            // then back off even for a stopped animation or a blank animation-list end frame.
            // Live artwork still paints every frame. A running animation clears the cached
            // measurement above, so its final geometry is measured as soon as it stops.
            long retry = box == null && unchanged
                    ? SystemClock.uptimeMillis() + (animated ? 250 : 1000) : 0;
            BOXES.put(d, new Glyph(box, d, child, retry));
            return box;
        } catch (Throwable t) {
            return null;
        }
    }

    private static float[] measure(Drawable d) {
        if (probe == null) {
            probe = Bitmap.createBitmap(PROBE, PROBE, Bitmap.Config.ARGB_8888);
            probeCanvas = new Canvas(probe);
            probePixels = new int[PROBE * PROBE];
        }
        probe.eraseColor(0);
        Rect old = d.copyBounds();
        Drawable inner = sharedInner(d);
        Rect oldInner = inner == null ? null : inner.copyBounds();
        int alpha = inner == null ? 0 : inner.getAlpha();
        int save = probeCanvas.save();
        try {
            prepare(d, inner, PROBE);
            d.draw(probeCanvas);
        } finally {
            probeCanvas.restoreToCount(save);
            d.setBounds(old);
            // Restoring wrapper bounds propagates to the child, so restore its own bounds last.
            restoreInner(inner, oldInner, alpha);
        }
        probe.getPixels(probePixels, 0, PROBE, 0, 0, PROBE, PROBE);
        return ShoalLayout.alphaBox(probePixels, PROBE, PROBE, ALPHA_MIN);
    }
    // == /GEOMETRY ==

    /** An animated Lottie icon shows its end state (a fresh LottieDrawable sits on frame 0, often empty). */
    static void finalFrame(Drawable d) {
        if (!(d instanceof LottieDrawable)) return;
        try {
            ((LottieDrawable) d).setProgress(1f);
        } catch (Throwable ignored) {
        }
    }

    /** Samsung tile labels carry line breaks for its two-line tiles ("Mobile\ndata"); Shoal draws them on one line. */
    static CharSequence oneLine(CharSequence l) {
        if (l == null) return null;
        String s = l.toString();
        if (s.indexOf('\n') < 0 && s.indexOf('\r') < 0) return l;
        return s.replace('\r', ' ').replace('\n', ' ').replaceAll(" {2,}", " ").trim();
    }
}
