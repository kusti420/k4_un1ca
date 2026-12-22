package com.android.systemui.volume.oneui;

import android.app.ActivityManager;
import android.content.Context;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.drawable.Drawable;
import android.os.SystemProperties;
import android.view.SemBlurInfo;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowManager;

import com.android.systemui.BasicRune;
import com.android.systemui.Dependency;
import com.android.systemui.util.SettingsHelper;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.function.Consumer;

/**
 * The framework members IchthysOS's Kotlin calls directly but that android.jar does not expose (SystemUI may use them:
 * a platform app), by reflection; all of them exist in this ROM's framework.jar (checked when the patch was written:
 * Window.addPrivateFlags, LayoutParams.PRIVATE_FLAG_TRUSTED_OVERLAY, TYPE_VOLUME_OVERLAY = 2020,
 * ViewTreeObserver.add/removeOnComputeInternalInsetsListener + InternalInsetsInfo, View.getBoundsInWindow,
 * View.getViewRootImpl + ViewRootImpl.createBackgroundBlurDrawable + BackgroundBlurDrawable.setCornerRadius /
 * setBlurRadius, View.semSetBlurInfo). Any failure degrades to "not available" instead of throwing.
 */
final class Hidden {
    /** WindowManager.LayoutParams.TYPE_VOLUME_OVERLAY */
    static final int TYPE_VOLUME_OVERLAY = 2020;
    /** ViewTreeObserver.InternalInsetsInfo.TOUCHABLE_INSETS_REGION */
    static final int TOUCHABLE_INSETS_REGION = 3;
    private static final String DISABLE_BLUR_PROPERTY = "persist.sysui.disableBlur";

    private Hidden() {}

    static void addTrustedOverlayFlag(Window window) {
        try {
            int flag = WindowManager.LayoutParams.class.getField("PRIVATE_FLAG_TRUSTED_OVERLAY").getInt(null);
            Window.class.getMethod("addPrivateFlags", int.class).invoke(window, flag);
        } catch (ReflectiveOperationException | RuntimeException e) {
            OneUiVolume.logError("trusted overlay", e);
        }
    }

    /** ViewTreeObserver.listenToComputeInternalInsets: returns the removal. */
    static Runnable listenToComputeInternalInsets(ViewTreeObserver observer, Consumer<Object> fillBounds) {
        try {
            Class<?> iface = Class.forName("android.view.ViewTreeObserver$OnComputeInternalInsetsListener");
            Object listener = Proxy.newProxyInstance(iface.getClassLoader(), new Class<?>[] {iface},
                    (proxy, method, args) -> {
                        switch (method.getName()) {
                            case "onComputeInternalInsets":
                                OneUiVolume.safe(() -> fillBounds.accept(args[0]));
                                return null;
                            case "equals":
                                return proxy == args[0];
                            case "hashCode":
                                return System.identityHashCode(proxy);
                            case "toString":
                                return "VolumeDialogInsets";
                            default:
                                return null;
                        }
                    });
            Method add = ViewTreeObserver.class.getMethod("addOnComputeInternalInsetsListener", iface);
            Method remove = ViewTreeObserver.class.getMethod("removeOnComputeInternalInsetsListener", iface);
            add.invoke(observer, listener);
            return () -> {
                try {
                    if (observer.isAlive()) remove.invoke(observer, listener);
                } catch (ReflectiveOperationException | RuntimeException ignored) {
                }
            };
        } catch (ReflectiveOperationException | RuntimeException e) {
            OneUiVolume.logError("insets listener", e);
            return null;
        }
    }

    static void setTouchableInsetsRegion(Object info) {
        try {
            info.getClass().getMethod("setTouchableInsets", int.class).invoke(info, TOUCHABLE_INSETS_REGION);
        } catch (ReflectiveOperationException | RuntimeException e) {
            OneUiVolume.logError("touchable insets", e);
        }
    }

    static Region touchableRegion(Object info) {
        try {
            Field f = info.getClass().getField("touchableRegion");
            return (Region) f.get(info);
        } catch (ReflectiveOperationException | RuntimeException e) {
            return null;
        }
    }

    /** View.getBoundsInWindow(outRect, clipToParent = false) */
    static void getBoundsInWindow(View v, Rect out) {
        try {
            View.class.getMethod("getBoundsInWindow", Rect.class, boolean.class).invoke(v, out, false);
        } catch (ReflectiveOperationException | RuntimeException e) {
            int[] loc = new int[2];
            v.getLocationInWindow(loc);
            out.set(loc[0], loc[1], loc[0] + v.getWidth(), loc[1] + v.getHeight());
        }
    }

    /**
     * WindowRootViewBlurRepository.isBlurSupported: cross-window blur enabled and isBlurAllowed()
     * (ActivityManager.isHighEndGfx() && !persist.sysui.disableBlur).
     */
    static boolean isBlurCurrentlySupported(Context context) {
        try {
            WindowManager wm = context.getSystemService(WindowManager.class);
            return isBlurAllowed() && wm != null && wm.isCrossWindowBlurEnabled();
        } catch (RuntimeException e) {
            return false;
        }
    }

    private static boolean isBlurAllowed() {
        boolean highEnd;
        try {
            highEnd = (Boolean) ActivityManager.class.getMethod("isHighEndGfx").invoke(null);
        } catch (ReflectiveOperationException | RuntimeException e) {
            highEnd = false;
        }
        return highEnd && !SystemProperties.getBoolean(DISABLE_BLUR_PROPERTY, false);
    }

    /** crossWindowBlurListeners.addListener: called on changes; returns the removal. */
    static Runnable observeBlurSupported(Context context, Consumer<Boolean> onChange) {
        try {
            WindowManager wm = context.getSystemService(WindowManager.class);
            if (wm == null) return null;
            Consumer<Boolean> listener = enabled -> onChange.accept(isBlurAllowed() && enabled);
            wm.addCrossWindowBlurEnabledListener(context.getMainExecutor(), listener);
            return () -> {
                try {
                    wm.removeCrossWindowBlurEnabledListener(listener);
                } catch (RuntimeException ignored) {
                }
            };
        } catch (RuntimeException e) {
            OneUiVolume.logError("blur listener", e);
            return null;
        }
    }

    /** viewRootImpl?.createBackgroundBlurDrawable()?.apply { setCornerRadius(radius); setBlurRadius(blurRadius) } */
    static Drawable createBackgroundBlurDrawable(View v, float cornerRadius, int blurRadius) {
        try {
            Object root = View.class.getMethod("getViewRootImpl").invoke(v);
            if (root == null) return null;
            Object d = root.getClass().getMethod("createBackgroundBlurDrawable").invoke(root);
            if (!(d instanceof Drawable)) return null;
            d.getClass().getMethod("setCornerRadius", float.class).invoke(d, cornerRadius);
            d.getClass().getMethod("setBlurRadius", int.class).invoke(d, blurRadius);
            return (Drawable) d;
        } catch (ReflectiveOperationException | RuntimeException e) {
            return null;
        }
    }

    /** One UI's BlurEffect.setRealTimeBlur gate: BasicRune.VOLUME_PARTIAL_BLUR and no Reduce transparency. */
    static boolean samsungRealtimeBlurAvailable() {
        try {
            if (!BasicRune.VOLUME_PARTIAL_BLUR) return false;
            Dependency dep = Dependency.sDependency;
            Object helper = dep == null ? null : dep.getDependencyInner(SettingsHelper.class);
            return !(helper instanceof SettingsHelper) || !((SettingsHelper) helper).isReduceTransparencyEnabled();
        } catch (RuntimeException | LinkageError e) {
            return false;
        }
    }

    /** One UI's realtime blur (SemBlurInfo mode 0) behind the view, or none. */
    static void setSamsungRealtimeBlur(View v, boolean on, int radius, float cornerRadius) {
        try {
            Method m = View.class.getMethod("semSetBlurInfo", SemBlurInfo.class);
            SemBlurInfo info = on ? new SemBlurInfo.Builder(0).setRadius(radius).setBackgroundColor(0)
                    .setBackgroundCornerRadius(cornerRadius).build() : null;
            m.invoke(v, info);
        } catch (ReflectiveOperationException | RuntimeException | LinkageError e) {
            if (on) OneUiVolume.logError("realtime blur", e);
        }
    }
}
