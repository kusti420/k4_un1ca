package com.android.systemui.facewidget.plugin;

import android.content.ContentResolver;
import android.database.ContentObserver;
import android.util.Log;

import com.android.systemui.plugins.keyguardstatusview.PluginKeyguardStatusView;

import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Modifier;
import java.lang.reflect.Proxy;

/**
 * The FaceWidget plugin registers its settings observer each time it is connected and never removes the registration of
 * the connection before. Names inside the plugin are obfuscated and change with its updates, so everything but the name
 * of SettingsHelper is found by type; whatever does not match exactly once is left as stock.
 */
public final class K4FaceWidgetObservers {
    private static final String TAG = "K4FaceWidget";
    private static final String HELPER = "com.samsung.android.app.aodservice.common.utils.settings.SettingsHelper";

    // weak: an updated plugin has a new class loader and the old one must stay collectable
    private static WeakReference<ContentObserver> sObserver;
    private static WeakReference<ContentResolver> sResolver;

    private K4FaceWidgetObservers() {}

    public static synchronized void connect(PluginKeyguardStatusView plugin, PluginKeyguardStatusView.Callback callback,
            Object raw) {
        ContentObserver observer = sObserver == null ? null : sObserver.get();
        ContentResolver resolver = sResolver == null ? null : sResolver.get();
        sObserver = null;
        sResolver = null;
        if (observer != null && resolver != null) resolver.unregisterContentObserver(observer);
        plugin.setPluginFaceWidgetCallback(callback);
        try {
            Object helper = helper(unwrap(raw));
            ContentObserver found = (ContentObserver) only(helper, ContentObserver.class);
            ContentResolver from = (ContentResolver) only(helper, ContentResolver.class);
            if (found != null && from != null) {
                sObserver = new WeakReference<>(found);
                sResolver = new WeakReference<>(from);
                return;
            }
        } catch (ReflectiveOperationException | RuntimeException e) {
            Log.w(TAG, "plugin settings observer", e);
        }
        Log.w(TAG, "plugin settings observer not found, left as it is");
    }

    private static Object unwrap(Object o) throws ReflectiveOperationException {
        for (int i = 0; i < 3 && o != null && Proxy.isProxyClass(o.getClass()); i++) {
            o = only(Proxy.getInvocationHandler(o), PluginKeyguardStatusView.class);
        }
        return o;
    }

    /** plugin -> its view model -> SettingsHelper. */
    private static Object helper(Object plugin) throws ReflectiveOperationException {
        if (plugin == null) return null;
        for (Field f : plugin.getClass().getDeclaredFields()) {
            if (f.getType().isPrimitive() || Modifier.isStatic(f.getModifiers())) continue;
            f.setAccessible(true);
            Object model = f.get(plugin);
            if (model == null || model.getClass().getClassLoader() != plugin.getClass().getClassLoader()) continue;
            for (Field g : model.getClass().getDeclaredFields()) {
                if (Modifier.isStatic(g.getModifiers()) || !HELPER.equals(g.getType().getName())) continue;
                g.setAccessible(true);
                Object helper = g.get(model);
                if (helper != null) return helper;
            }
        }
        return null;
    }

    /** The value of the only instance field that holds a type; null when there is none or more than one. */
    private static Object only(Object owner, Class<?> type) throws ReflectiveOperationException {
        if (owner == null) return null;
        Object found = null;
        for (Field f : owner.getClass().getDeclaredFields()) {
            if (f.getType().isPrimitive() || Modifier.isStatic(f.getModifiers())) continue;
            f.setAccessible(true);
            Object value = f.get(owner);
            if (!type.isInstance(value)) continue;
            if (found != null) return null;
            found = value;
        }
        return found;
    }
}
