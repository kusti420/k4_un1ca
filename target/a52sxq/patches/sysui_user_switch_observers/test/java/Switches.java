import android.content.ContentResolver;
import android.database.ContentObserver;
import com.android.systemui.facewidget.plugin.K4FaceWidgetObservers;
import com.android.systemui.plugins.keyguardstatusview.PluginKeyguardStatusView;
import com.samsung.android.app.aodservice.common.utils.settings.SettingsHelper;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Proxy;

/** args: stock | patched. Six round trips to a second user, as measured on the phone. */
public class Switches {
    static final class Model { public final SettingsHelper G; Model(SettingsHelper h) { G = h; } }
    static final class Plugin implements PluginKeyguardStatusView {
        private final Model mCallback; int connected;
        Plugin(SettingsHelper h) { mCallback = new Model(h); }
        public void setPluginFaceWidgetCallback(Callback c) { connected++; mCallback.G.registerAll(); }
    }
    static final class Other implements PluginKeyguardStatusView {
        final ContentResolver r; final ContentObserver a = new ContentObserver();
        Other(ContentResolver r) { this.r = r; }
        public void setPluginFaceWidgetCallback(Callback c) { r.registerContentObserver(a); }
    }
    static final class Handler implements InvocationHandler {
        final Object mPlugin; Handler(Object p) { mPlugin = p; }
        public Object invoke(Object o, java.lang.reflect.Method m, Object[] a) throws Throwable { return m.invoke(mPlugin, a); }
    }
    static boolean stock;
    static void connect(PluginKeyguardStatusView p) {
        if (stock) p.setPluginFaceWidgetCallback(null); else K4FaceWidgetObservers.connect(p, null, p);
    }
    static void is(String what, int want, int got) {
        System.out.println((want == got ? "ok   " : "FAIL ") + what + ": " + got + " (want " + want + ")");
        if (want != got) failed = true;
    }
    static boolean failed;
    public static void main(String[] a) {
        stock = a[0].equals("stock");
        ContentResolver r = new ContentResolver();
        ContentObserver foreign = new ContentObserver(); r.registerContentObserver(foreign);
        SettingsHelper h = new SettingsHelper(r);
        for (int i = 0; i < 13; i++) { Plugin p = new Plugin(h); connect(p); if (p.connected != 1) failed = true; }
        is("first connection and 12 switches, one plugin", 1 + 115, r.rows.size());
        PluginKeyguardStatusView wrapped = (PluginKeyguardStatusView) Proxy.newProxyInstance(Switches.class.getClassLoader(),
                new Class<?>[] {PluginKeyguardStatusView.class}, new Handler(new Plugin(h)));
        connect(wrapped); connect(wrapped);
        is("behind a proxy", 1 + 115, r.rows.size());
        is("the observer of someone else", 1, (int) r.rows.stream().filter(o -> o == foreign).count());
        Other o = new Other(new ContentResolver()); connect(o); connect(o); connect(o);
        is("a plugin of another shape stays as in stock", 3, o.r.rows.size());
        System.exit(failed ? 1 : 0);
    }
}
