package com.samsung.android.settings.extended.kernel;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.SemSystemProperties;
import android.os.SystemClock;
import android.util.Log;

import androidx.preference.Preference;
import androidx.preference.PreferenceScreen;

import com.android.systemupdater.InstallPower;

import com.android.settings.core.BasePreferenceController;
import com.android.settingslib.widget.BannerMessagePreference;

import java.util.concurrent.TimeUnit;
import java.io.IOException;
import java.io.File;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;

import com.samsung.android.settings.extended.OwnerOnly;
import com.samsung.android.settings.extended.utils.Utils;

/**
 * Settings > K4_UN1CA > UI > Kernel (sec_ext_ui_settings.xml: sec_ext_kernel_active, sec_ext_kernel,
 * sec_ext_kernel_banner). Only shown when the build installed /system/etc/kernels/kernels.conf with a usable default
 * kernel (target/a52sxq/patches/kernel_selector). "Kernel in use" shows the running kernel as it is (uname -r, matched
 * against the built-in list). A ROM update keeps the selected kernel (the ROM zip installs the new build's package of
 * it, twrp/keep-kernel.sh); when it could not, or the ROM's kernel came back another way, the page honestly says 5.4
 * again and a banner says why. "Change kernel" opens KernelSelectorActivity (list, confirm, TWRP install).
 * Each refresh also runs KernelModel.housekeeping() off the main thread (keeps the 5.4 restore zip in
 * /data/ota_package while another kernel runs).
 */
public class KernelPreferenceController extends BasePreferenceController {
    private static final String TAG = "KernelSelector";
    private static final String KEY_ACTIVE = "sec_ext_kernel_active";
    private static final String KEY_BANNER = "sec_ext_kernel_banner";
    private static final AtomicBoolean sHousekeeping = new AtomicBoolean();

    /** The phone side of KernelModel.Env: system properties and the active Tethering APEX's versionCode. */
    static final class SystemEnv implements KernelModel.Env {
        private final Context mContext;

        SystemEnv(Context context) {
            mContext = context;
        }

        @Override
        public String prop(String key) {
            return SemSystemProperties.get(key, "");
        }

        @Override
        public boolean installPowerOk() {
            return InstallPower.ok(mContext);
        }

        @Override
        public int moduleCheck(File netdObject) {
            Process p = null;
            try {
                p = new ProcessBuilder("/system/bin/a52_bpfcheck", "/apex/com.android.tethering/etc/bpf/mainline",
                        netdObject.getPath()).redirectErrorStream(true).start();
                // one line of output, so the pipe cannot fill up before the exit
                if (!p.waitFor(10, TimeUnit.SECONDS)) return 2;
                byte[] out = new byte[512];
                int n = p.getInputStream().read(out);
                int code = p.exitValue();
                Log.i(TAG, "a52_bpfcheck " + code + ": " + new String(out, 0, Math.max(n, 0)).trim());
                return code == 0 || code == 1 ? code : 2;
            } catch (IOException | InterruptedException | RuntimeException x) {
                Log.w(TAG, "a52_bpfcheck did not run", x);
                return 2;
            } finally {
                if (p != null) p.destroy();
            }
        }

        @Override
        public long tetheringVersion() {
            PackageManager pm = mContext.getPackageManager();
            // the Google-signed module's package name, then AOSP's (moduleName com.android.tethering in both)
            for (String name : new String[] {"com.google.android.tethering", "com.android.tethering"}) {
                try {
                    long v = pm.getPackageInfo(name, PackageManager.MATCH_APEX).getLongVersionCode();
                    Log.i(TAG, "active Tethering APEX: " + name + " " + v);
                    return v;
                } catch (PackageManager.NameNotFoundException | RuntimeException ignored) {
                }
            }
            return -1;
        }

        @Override
        public long usableSpace(File dir) {
            return dir.getUsableSpace();
        }
    }

    static KernelModel load(Context context) {
        String release = "";
        try {
            release = android.system.Os.uname().release;
        } catch (RuntimeException e) {
            release = System.getProperty("os.version", "");
        }
        String boot = KernelModel.bootId();
        // boot_id is readable by every domain; this is only a fallback (the boot's start, to the minute)
        if (boot.isEmpty()) boot = "t" + (System.currentTimeMillis() - SystemClock.elapsedRealtime()) / 60000;
        return new KernelModel(new File(KernelModel.MANIFEST), new File(KernelModel.OTA_DIR), release, boot,
                new SystemEnv(context), new File(KernelModel.TETHERING_KNOWN), new File(KernelModel.CACHE_DIR));
    }

    private KernelModel mModel;
    private Preference mPref;
    private Preference mActive;
    private BannerMessagePreference mBanner;

    public KernelPreferenceController(Context context, String key) {
        super(context, key);
    }

    private KernelModel model() {
        if (mModel == null) mModel = load(mContext);
        return mModel;
    }

    @Override
    public int getAvailabilityStatus() {
        if (!OwnerOnly.isOwner(mContext)) return 4 /* DISABLED_FOR_USER */;
        return model().available() ? 0 /* AVAILABLE */ : 3 /* UNSUPPORTED_ON_DEVICE */;
    }

    @Override
    public void displayPreference(PreferenceScreen screen) {
        super.displayPreference(screen);
        mPref = screen.findPreference(getPreferenceKey());
        mActive = screen.findPreference(KEY_ACTIVE);
        mBanner = (BannerMessagePreference) screen.findPreference(KEY_BANNER);
        boolean available = getAvailabilityStatus() == 0;
        if (mActive != null) mActive.setVisible(available);
        if (mBanner != null) {
            mBanner.setVisible(false);
            mBanner.setNegativeButtonVisible(false);
            mBanner.setPositiveButtonOnClickListener(v -> {
                if (!OwnerOnly.isOwner(mContext)) return;
                model().acknowledge();
                refresh();
            });
        }
        refresh();
    }

    @Override
    public void updateState(Preference preference) {
        super.updateState(preference);
        mModel = null;  // the page comes back after a switch was started or cancelled
        refresh();
    }

    private void refresh() {
        if (mPref == null || getAvailabilityStatus() != 0) return;
        KernelModel m = model();
        KernelModel.Entry run = m.running();
        if (mActive != null) {
            mActive.setSummary(run != null ? string("sec_ext_kernel_running", run.label, m.release())
                    : string("sec_ext_kernel_running_unknown", m.release()));
        }
        StringBuilder labels = new StringBuilder();
        // one line each: the labels carry commas of their own
        for (KernelModel.Entry e : m.choices()) labels.append("\n\u2022 ").append(e.label);
        mPref.setSummary(string("sec_ext_kernel_summary", labels));

        if (mBanner != null) {
            KernelModel.Status st = m.status();
            String runLabel = run != null ? run.label : string("sec_ext_kernel_not_built_in");
            switch (st.kind) {
                case KernelModel.DONE:
                    mBanner.setTitle(string("sec_ext_kernel_done_title"));
                    mBanner.setSummary(string("sec_ext_kernel_done_summary", label(m, st.id), m.release()));
                    mBanner.setAttentionLevel(BannerMessagePreference.AttentionLevel.LOW);
                    break;
                case KernelModel.FAILED:
                    mBanner.setTitle(string("sec_ext_kernel_failed_title"));
                    mBanner.setSummary(string("sec_ext_kernel_failed_summary", label(m, st.id), runLabel, m.release()));
                    mBanner.setAttentionLevel(BannerMessagePreference.AttentionLevel.MEDIUM);
                    break;
                case KernelModel.REVERTED:
                    mBanner.setTitle(string("sec_ext_kernel_reverted_title", runLabel));
                    mBanner.setSummary(string("sec_ext_kernel_reverted_summary", runLabel, label(m, st.id)));
                    mBanner.setAttentionLevel(BannerMessagePreference.AttentionLevel.MEDIUM);
                    break;
                case KernelModel.NOT_KEPT:
                    mBanner.setTitle(string("sec_ext_kernel_reverted_title", runLabel));
                    mBanner.setSummary(KernelModel.WHY_UNAVAILABLE.equals(st.why)
                            ? string("sec_ext_kernel_not_kept_unavailable", runLabel, label(m, st.id), st.rom)
                            : string("sec_ext_kernel_not_kept_summary", runLabel, label(m, st.id), st.rom, st.why));
                    mBanner.setAttentionLevel(BannerMessagePreference.AttentionLevel.MEDIUM);
                    break;
                default:
                    mBanner.setVisible(false);
                    st = null;
            }
            if (st != null) {
                mBanner.setPositiveButtonText(string("sec_ext_kernel_ok"));
                mBanner.setPositiveButtonVisible(true);
                mBanner.setVisible(true);
            }
        }
        if (sHousekeeping.compareAndSet(false, true)) {
            new Thread(() -> {
                try {
                    Log.i(TAG, "running " + m.runningId() + " (" + m.release() + "); " + m.tetheringStatus());
                    String keep = m.keepStatus();
                    if (!keep.isEmpty()) Log.i(TAG, keep);
                    List<String> did = m.housekeeping();
                    for (String d : did) Log.i(TAG, d);
                } catch (RuntimeException e) {
                    Log.w(TAG, "housekeeping", e);
                } finally {
                    sHousekeeping.set(false);
                }
            }, "kernel-housekeeping").start();
        }
    }

    static String label(KernelModel m, String id) {
        KernelModel.Entry e = m.entry(id);
        return e != null ? e.label : id;
    }

    private String string(String name, Object... args) {
        return mContext.getString(Utils.getResourceId("string", name), args);
    }

    // SecSettings is built with interface default methods desugared, so on device BasePreferenceController's
    // Controllable/Sliceable methods are abstract and every subclass carries its own copy (One UI's controllers all
    // have these as bridge methods). Missing them = AbstractMethodError when the Settings command/search indexer
    // (ActionDataConverter.buildActionData) calls isControllable(), which kills Settings. Values match the stock
    // defaults. (Same block as GpuDriverPreferenceController.)
    public Class<?> getBackgroundWorkerClass() { return null; }
    public android.content.IntentFilter getIntentFilter() { return null; }
    public android.content.Intent getLaunchIntent() { return null; }
    public int getSliceHighlightMenuRes() { return 0; }
    public String getStatusText() { return null; }
    public com.samsung.android.settings.cube.ControlValue getValue() { return null; }
    public boolean hasAsyncUpdate() { return false; }
    public void ignoreUserInteraction() {}
    public boolean isControllable() { return false; }
    public boolean isPublicSlice() { return false; }
    public boolean isSliceable() { return false; }
    public com.samsung.android.settings.cube.Controllable.ControllableType needUserInteraction(Object value) {
        return com.samsung.android.settings.cube.Controllable.ControllableType.NO_INTERACTION;
    }
    public boolean runDefaultAction() { return false; }
    public com.samsung.android.settings.cube.ControlResult setValue(com.samsung.android.settings.cube.ControlValue value) {
        return null;
    }
    public boolean useDynamicSliceSummary() { return false; }
}
