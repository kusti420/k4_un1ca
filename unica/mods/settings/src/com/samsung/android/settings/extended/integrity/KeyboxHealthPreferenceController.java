package com.samsung.android.settings.extended.integrity;

import android.content.Context;
import android.graphics.Color;
import android.os.Handler;
import android.os.Looper;
import android.os.SemSystemProperties;
import android.os.SystemClock;
import android.util.Log;

import androidx.preference.Preference;
import androidx.preference.PreferenceScreen;

import com.android.settings.core.BasePreferenceController;
import com.samsung.android.settings.extended.OwnerOnly;
import com.samsung.android.settings.extended.utils.Utils;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;

/**
 * Settings > K4_UN1CA > Spoof settings > Keybox health (sec_ext_spoof_settings.xml: sec_ext_kbhealth, plus the
 * uncontrolled sec_ext_kbhealth_warning row under it).
 *
 * Settings (system_app) cannot read /data/adb, where the user's keybox module (TEESimulator / Tricky Store) keeps its
 * keybox, and must never read keybox files itself. So on every open (and on a tap) it asks the root helper
 * (target/a52sxq/patches/k4_kbhealth: init starts it on sys.k4.kbhealth.req) for its report, which holds only public
 * certificate fields and booleans, then fetches Google's public revocation list (nothing about the device is sent; a
 * fixed generic User-Agent) and compares the serials of every certificate of every chain. Both run on a background
 * thread; the UI thread only gets the finished verdict.
 */
public class KeyboxHealthPreferenceController extends BasePreferenceController {
    private static final String TAG = "KeyboxHealth";
    static final String KEY_WARNING = "sec_ext_kbhealth_warning";
    // Names compiled into the helper (k4_kbhealth/customize.sh checks the binary for them).
    static final String PROP_REQ = "sys.k4.kbhealth.req";
    static final String PROP_RESULT = "sys.k4.kbhealth.result";
    static final File REPORT_DIR = new File("/data/misc/k4");
    static final File REPORT = new File(REPORT_DIR, "kbhealth.json");
    static final File HELPER_RC = new File("/system_ext/etc/init/kbhealth.rc");
    static final String PROP_ROM_KEYBOX = "persist.sys.keystore_compat"; // KeyboxUtils.isKeyboxSpoofEnabled
    static final String STATUS_URL = "https://android.googleapis.com/attestation/status";
    private static final long HELPER_TIMEOUT_MS = 6000;
    private static final long LIST_TTL_MS = 60 * 60 * 1000;

    /** The last report, for the PIF switch decoration (UI thread only). */
    private static Map<String, String[]> sRevoked;
    private static long sRevokedAt;

    private final Handler mMain = new Handler(Looper.getMainLooper());
    private Preference mPref;
    private Preference mWarning;
    private boolean mRunning;
    private long mLastStart;

    public KeyboxHealthPreferenceController(Context context, String key) {
        super(context, key);
    }

    @Override
    public int getAvailabilityStatus() {
        if (!OwnerOnly.isOwner(mContext)) return 4 /* DISABLED_FOR_USER */;
        // The helper's init script (system_file, readable here; the binary's own label is not). Not the report
        // directory: nothing of the helper runs at boot, init creates /data/misc/k4 on the first request.
        return HELPER_RC.isFile() ? 0 /* AVAILABLE */ : 3 /* UNSUPPORTED_ON_DEVICE */;
    }

    @Override
    public void displayPreference(PreferenceScreen screen) {
        super.displayPreference(screen);
        mPref = screen.findPreference(getPreferenceKey());
        mWarning = screen.findPreference(KEY_WARNING);
        if (mWarning != null) mWarning.setVisible(false);
        if (getAvailabilityStatus() == 0) start();
    }

    @Override
    public void updateState(Preference preference) {
        super.updateState(preference);
        // displayPreference and the first updateState come together when the page opens; later ones are resumes.
        if (SystemClock.elapsedRealtime() - mLastStart > 3000) start();
    }

    @Override
    public boolean handlePreferenceTreeClick(Preference preference) {
        if (preference == null || !getPreferenceKey().equals(preference.getKey())) return false;
        start();
        return true;
    }

    private void start() {
        if (mRunning || mPref == null || getAvailabilityStatus() != 0) return;
        mRunning = true;
        mLastStart = SystemClock.elapsedRealtime();
        mPref.setSummary(string(mContext, "sec_ext_kbhealth_checking"));
        mPref.seslSetSummaryColor(defaultSummaryColor());
        new Thread(this::work, "KeyboxHealth").start();
    }

    private void work() {
        KeyboxHealth.Report report = null;
        Map<String, String[]> revoked = null;
        try {
            report = requestReport();
            if (report != null && report.keyboxPath != null) revoked = revocations();
        } catch (RuntimeException e) {
            Log.w(TAG, "check failed", e);
        }
        final KeyboxHealth.Report r = report;
        final KeyboxHealth.Verdict v = KeyboxHealth.evaluate(r, revoked, false, todayUtc());
        mMain.post(() -> {
            mRunning = false;
            show(v);
        });
    }

    /** Asks the helper for a fresh report; null if it does not answer in time or the report is stale/unreadable. */
    private static KeyboxHealth.Report requestReport() {
        long ts = System.currentTimeMillis() / 1000;
        // Only a result that is there needs clearing: on the first check after a boot this must not create the
        // property before the helper has anything to say. (Never "" to PROP_REQ: any write to it runs the helper.)
        if (!SemSystemProperties.get(PROP_RESULT, "").isEmpty()) SemSystemProperties.set(PROP_RESULT, "");
        SemSystemProperties.set(PROP_REQ, Long.toString(ts));
        long deadline = SystemClock.elapsedRealtime() + HELPER_TIMEOUT_MS;
        String result = "";
        while (result.isEmpty() && SystemClock.elapsedRealtime() < deadline) {
            SystemClock.sleep(100);
            result = SemSystemProperties.get(PROP_RESULT, "");
        }
        if (result.isEmpty()) {
            Log.w(TAG, "helper did not answer");
            return null;
        }
        try {
            KeyboxHealth.Report r = parse(new String(readAll(new FileInputStream(REPORT), 1 << 20),
                    StandardCharsets.UTF_8));
            r.result = result;
            if (r.generatedEpoch + 2 < ts) {
                Log.w(TAG, "stale report");
                return null;
            }
            return r;
        } catch (IOException | org.json.JSONException e) {
            Log.w(TAG, "report unreadable: " + e);
            return null;
        }
    }

    static KeyboxHealth.Report parse(String json) throws org.json.JSONException {
        JSONObject o = new JSONObject(json);
        KeyboxHealth.Report r = new KeyboxHealth.Report();
        r.generatedEpoch = o.optLong("generated_epoch", 0);
        r.provider = str(o, "keybox_provider");
        r.keyboxPath = str(o, "keybox_path");
        JSONArray keys = o.optJSONArray("keys");
        for (int i = 0; keys != null && i < keys.length(); i++) {
            JSONObject k = keys.optJSONObject(i);
            if (k == null) continue;
            KeyboxHealth.Key key = new KeyboxHealth.Key();
            key.algorithm = k.optString("algorithm", "");
            key.rootKind = k.optString("root_kind", "");
            JSONArray certs = k.optJSONArray("certs");
            for (int j = 0; certs != null && j < certs.length(); j++) {
                JSONObject c = certs.optJSONObject(j);
                if (c == null) continue;
                KeyboxHealth.Cert cert = new KeyboxHealth.Cert();
                cert.serial = c.optString("serial", "");
                cert.notAfter = c.optString("not_after", "");
                cert.expired = c.optBoolean("expired", false);
                key.certs.add(cert);
            }
            r.keys.add(key);
        }
        JSONObject pif = o.optJSONObject("pif");
        if (pif != null) {
            r.moduleActive = pif.optBoolean("module_active", false);
            r.moduleId = str(pif, "module_id");
            r.vendingTargeted = pif.optBoolean("vending_targeted", false);
        }
        return r;
    }

    private static String str(JSONObject o, String key) {
        return o.isNull(key) ? null : o.optString(key, null);
    }

    /** Google's revocation list as serial -> {status, reason}; cached for an hour; null if it cannot be fetched. */
    private static synchronized Map<String, String[]> revocations() {
        if (sRevoked != null && SystemClock.elapsedRealtime() - sRevokedAt < LIST_TTL_MS) return sRevoked;
        HttpURLConnection c = null;
        try {
            c = (HttpURLConnection) new URL(STATUS_URL).openConnection();
            c.setConnectTimeout(8000);
            c.setReadTimeout(10000);
            c.setUseCaches(false);
            c.setInstanceFollowRedirects(true);
            // Nothing about the device: a fixed generic agent instead of Dalvik's (which names model and build).
            c.setRequestProperty("User-Agent", "Mozilla/5.0");
            c.setRequestProperty("Accept", "application/json");
            c.setRequestProperty("Accept-Encoding", "identity");
            c.setRequestProperty("Cache-Control", "no-cache");
            if (c.getResponseCode() != HttpURLConnection.HTTP_OK) {
                Log.w(TAG, "revocation list: HTTP " + c.getResponseCode());
                return null;
            }
            String body = new String(readAll(c.getInputStream(), 16 << 20), StandardCharsets.UTF_8);
            JSONObject entries = new JSONObject(body).getJSONObject("entries");
            Map<String, String[]> map = new HashMap<>();
            for (Iterator<String> it = entries.keys(); it.hasNext(); ) {
                String serial = it.next();
                JSONObject e = entries.optJSONObject(serial);
                String status = e == null ? "REVOKED" : e.optString("status", "REVOKED");
                String reason = e == null ? "" : e.optString("reason", "");
                map.put(KeyboxHealth.normalizeSerial(serial), new String[] {status, reason});
            }
            sRevoked = map;
            sRevokedAt = SystemClock.elapsedRealtime();
            return map;
        } catch (IOException | org.json.JSONException | RuntimeException e) {
            Log.w(TAG, "revocation list: " + e);
            return null;
        } finally {
            if (c != null) c.disconnect();
        }
    }

    private static byte[] readAll(InputStream in, int limit) throws IOException {
        try (InputStream is = in) {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[16384];
            int n;
            while ((n = is.read(buf)) > 0) {
                out.write(buf, 0, n);
                if (out.size() > limit) throw new IOException("too large");
            }
            return out.toByteArray();
        }
    }

    private void show(KeyboxHealth.Verdict v) {
        if (mPref == null) return;
        String summary;
        int color = defaultSummaryColor();
        switch (v.kind) {
            case KeyboxHealth.NO_KEYBOX:
                summary = string(mContext, SemSystemProperties.getBoolean(PROP_ROM_KEYBOX, false)
                        ? "sec_ext_kbhealth_none_rom" : "sec_ext_kbhealth_none");
                break;
            case KeyboxHealth.REVOKED:
                if ("KEY_COMPROMISE".equals(v.reason)) {
                    summary = string(mContext, "sec_ext_kbhealth_revoked");
                } else if ("SOFTWARE_FLAW".equals(v.reason)) {
                    summary = string(mContext, "sec_ext_kbhealth_revoked_flaw");
                } else if ("SUSPENDED".equals(v.reason)) {
                    summary = string(mContext, "sec_ext_kbhealth_suspended");
                } else {
                    summary = string(mContext, "sec_ext_kbhealth_revoked_other");
                }
                color = SummaryColors.bad(mContext);
                break;
            case KeyboxHealth.EXPIRED:
                summary = string(mContext, "sec_ext_kbhealth_expired", date(v.date));
                color = SummaryColors.bad(mContext);
                break;
            case KeyboxHealth.SOFTWARE:
                summary = string(mContext, "sec_ext_kbhealth_software");
                color = SummaryColors.bad(mContext);
                break;
            case KeyboxHealth.UNREADABLE:
                summary = string(mContext, "sec_ext_kbhealth_unreadable");
                color = SummaryColors.bad(mContext);
                break;
            case KeyboxHealth.UNCHECKED:
                summary = string(mContext, "sec_ext_kbhealth_unchecked", date(v.date));
                color = SummaryColors.pending(mContext);
                break;
            case KeyboxHealth.VALID:
                summary = string(mContext, "sec_ext_kbhealth_valid", date(v.date));
                color = primaryColor();
                break;
            default:
                summary = string(mContext, "sec_ext_kbhealth_unavailable");
                break;
        }
        String source = providerName(v.provider);
        if (source != null && v.kind != KeyboxHealth.NO_KEYBOX && v.kind != KeyboxHealth.UNAVAILABLE) {
            summary += "\n" + string(mContext, "sec_ext_kbhealth_source", source);
        }
        mPref.setSummary(summary);
        mPref.seslSetSummaryColor(color);

        if (mWarning == null) return;
        StringBuilder w = new StringBuilder();
        for (int kind : v.warnings) {
            if (w.length() > 0) w.append('\n');
            w.append(string(mContext, kind == KeyboxHealth.WARN_DOUBLE_PIF
                    ? "sec_ext_kbhealth_warn_double_pif" : "sec_ext_kbhealth_warn_vending"));
        }
        if (w.length() == 0) {
            mWarning.setVisible(false);
            return;
        }
        mWarning.setSummary(w.toString());
        mWarning.seslSetSummaryColor(SummaryColors.bad(mContext));
        mWarning.setVisible(true);
    }

    private static String providerName(String provider) {
        if (provider == null || provider.isEmpty()) return null;
        if ("teesim".equals(provider)) return "TEESimulator";
        if ("trickystore".equals(provider)) return "Tricky Store";
        return provider;
    }

    private static String todayUtc() {
        SimpleDateFormat f = new SimpleDateFormat("yyyy-MM-dd", Locale.ROOT);
        f.setTimeZone(TimeZone.getTimeZone("UTC"));
        return f.format(new Date());
    }

    /** YYYY-MM-DD -> the locale's medium date ("25 Nov 2026"); unchanged if it does not parse. */
    private static String date(String iso) {
        try {
            SimpleDateFormat in = new SimpleDateFormat("yyyy-MM-dd", Locale.ROOT);
            in.setTimeZone(TimeZone.getTimeZone("UTC"));
            DateFormat out = DateFormat.getDateInstance(DateFormat.MEDIUM);
            out.setTimeZone(TimeZone.getTimeZone("UTC"));
            return out.format(in.parse(iso));
        } catch (ParseException | RuntimeException e) {
            return iso;
        }
    }

    private int primaryColor() {
        try {
            return mContext.getColor(Utils.getResourceId("color", "sec_widget_color_primary"));
        } catch (RuntimeException e) {
            return defaultSummaryColor();
        }
    }

    private int defaultSummaryColor() {
        try {
            android.content.res.TypedArray a = mContext.obtainStyledAttributes(
                    new int[] {android.R.attr.textColorSecondary});
            int c = a.getColor(0, Color.GRAY);
            a.recycle();
            return c;
        } catch (RuntimeException e) {
            return Color.GRAY;
        }
    }

    static String string(Context context, String name, Object... args) {
        return context.getString(Utils.getResourceId("string", name), args);
    }

    // SecSettings is built with interface default methods desugared: every controller carries its own copies of the
    // Controllable/Sliceable methods (see GpuDriverPreferenceController). Values match the stock defaults.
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
