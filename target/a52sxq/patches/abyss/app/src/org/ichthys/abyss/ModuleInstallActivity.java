/*
 * Copyright (C) 2026 IchthysOS
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package org.ichthys.abyss;

import android.app.Activity;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.OpenableColumns;
import android.util.Log;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.Toast;
import android.window.OnBackInvokedDispatcher;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * The install sheet for a picked .abyssapp: verify the signature and every file → show what
 * the module can do and its settings → a person holds "Hold to install" → the module is written
 * to /data/misc/abyss/store/&lt;id&gt;/ and its settings to conf/settings/app-&lt;id&gt;.env
 * (ModuleStore, atomic). Not exported: only ModulesActivity's own picker result reaches it, so
 * no other app can push an install sheet.
 *
 * <p>Trust: a file install has no pinned source key. The signer's key is shown; the first
 * install pins it (install.json), and an update signed by another key is refused until the
 * installed module is removed. A signature only says who made the file, not that it is safe:
 * the sheet says what the module can do in plain words.
 */
public final class ModuleInstallActivity extends Activity {
    private static final String TAG = "AbyssModules";

    private LinearLayout mCol;
    private ModulePackage mPkg;
    private ModuleSpec mSpec;
    private ModuleStore.Installed mOld;
    private String mFileName;
    private ModuleUi.SettingsForm mForm;
    private LinearLayout mPerms;
    private Install mInstall;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        mCol = ModuleUi.page(this, true);
        getOnBackInvokedDispatcher().registerOnBackInvokedCallback(
                OnBackInvokedDispatcher.PRIORITY_DEFAULT, this::cancel);
        if (getLastNonConfigurationInstance() instanceof Install retained) {
            bind(retained);
            return;
        }
        ModuleUi.title(mCol, getString(R.string.mod_checking));
        Uri uri = getIntent().getData();
        if (uri == null) {
            finish();
            return;
        }
        mFileName = displayName(uri);
        new Thread(() -> load(uri), "abyss-module-check").start();
    }

    private String displayName(Uri uri) {
        try (Cursor c = getContentResolver().query(uri,
                new String[] {OpenableColumns.DISPLAY_NAME}, null, null, null)) {
            if (c != null && c.moveToFirst()) {
                return c.getString(0);
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "display name of " + uri, e);
        }
        return null;
    }

    private void load(Uri uri) {
        String refusal;
        try (InputStream in = getContentResolver().openInputStream(uri)) {
            if (in == null) {
                throw new IOException("no stream");
            }
            ModulePackage pkg = ModulePackage.read(in);
            ModuleSpec spec = ModuleSpec.parse(pkg, ModuleSpec.servedFeatures());
            ModuleStore.Installed old = new ModuleStore(new File(ModuleStore.ROOT)).get(spec.id);
            runOnUiThread(() -> show(pkg, spec, old));
            return;
        } catch (ModulePackage.Refused e) {
            refusal = refusalMessage(e);
        } catch (ModuleSpec.Invalid e) {
            refusal = getString(R.string.mod_invalid, e.getMessage());
        } catch (IOException | RuntimeException e) {
            Log.w(TAG, "read " + uri, e);
            refusal = getString(R.string.mod_unreadable);
        }
        String r = refusal;
        runOnUiThread(() -> refuse(r));
    }

    private String refusalMessage(ModulePackage.Refused e) {
        switch (e.template) {
            case ModulePackage.Refused.DUPLICATE:
                return getString(R.string.zzzzz_refusal_duplicate, e.args);
            case ModulePackage.Refused.COUNT:
                return getString(R.string.zzzzz_refusal_count, e.args);
            case ModulePackage.Refused.SIZE:
                return getString(R.string.zzzzz_refusal_size, e.args);
            case ModulePackage.Refused.UNSIGNED:
                return getString(R.string.zzzzz_refusal_unsigned, e.args);
            case ModulePackage.Refused.HEADER:
                return getString(R.string.zzzzz_refusal_header, e.args);
            case ModulePackage.Refused.LINE:
                return getString(R.string.zzzzz_refusal_line, e.args);
            case ModulePackage.Refused.ORDER:
                return getString(R.string.zzzzz_refusal_order, e.args);
            case ModulePackage.Refused.MISSING:
                return getString(R.string.zzzzz_refusal_missing, e.args);
            case ModulePackage.Refused.CHANGED:
                return getString(R.string.zzzzz_refusal_changed, e.args);
            case ModulePackage.Refused.UNLISTED:
                return getString(R.string.zzzzz_refusal_unlisted, e.args);
            case ModulePackage.Refused.LIMITS:
                return getString(R.string.zzzzz_refusal_limits, e.args);
            case ModulePackage.Refused.SIGNATURE:
                return getString(R.string.zzzzz_refusal_signature, e.args);
            case ModulePackage.Refused.PATH:
                return getString(R.string.zzzzz_refusal_path, e.args);
            case ModulePackage.Refused.FILE:
                return getString(R.string.zzzzz_refusal_file, e.args);
            default:
                return e.getMessage();
        }
    }

    private void refuse(String why) {
        mCol.removeAllViews();
        ModuleUi.title(mCol, getString(R.string.mod_cant_install));
        if (mFileName != null) {
            ModuleUi.dim(mCol, mFileName);
        }
        ModuleUi.body(mCol, why);
        ModuleUi.button(mCol, getString(R.string.mod_close), v -> finish(), 28);
    }

    private void show(ModulePackage pkg, ModuleSpec spec, ModuleStore.Installed old) {
        mPkg = pkg;
        mSpec = spec;
        mOld = old;
        mCol.removeAllViews();
        ModuleUi.title(mCol, spec.name);
        ModuleUi.dim(mCol, getString(R.string.mod_sheet_sub, spec.version, spec.category,
                spec.authors.isEmpty() ? "?" : String.join(", ", spec.authors)));
        ModuleUi.body(mCol, spec.about);
        if (old != null) {
            int cmp = compareVersions(spec.version, old.version());
            String line = cmp > 0 ? getString(R.string.mod_update_from, old.version(),
                    spec.version) : cmp == 0 ? getString(R.string.mod_reinstall, old.version())
                    : getString(R.string.mod_downgrade, old.version(), spec.version);
            if (cmp < 0) {
                ModuleUi.warn(mCol, line);
            } else {
                ModuleUi.dim(mCol, line);
            }
        }

        // Who signed it.
        ModuleUi.section(mCol, getString(R.string.mod_sec_signed));
        LinearLayout sc = ModuleUi.card(mCol);
        ModuleUi.body(sc, pkg.signer.fingerprint).setTextIsSelectable(true);
        ModuleUi.dim(sc, pkg.signer.keyType + " · " + getString(R.string.mod_files_checked,
                pkg.files.size()));
        boolean keyChanged = old != null && old.fingerprint() != null
                && !old.fingerprint().equals(pkg.signer.fingerprint);
        if (keyChanged) {
            ModuleUi.warn(sc, getString(R.string.mod_key_changed, old.fingerprint()));
        } else if (old != null) {
            ModuleUi.dim(sc, getString(R.string.mod_key_same));
        } else {
            ModuleUi.dim(sc, getString(R.string.mod_key_new));
        }

        // What it can do (follows the settings below: the server address is a setting).
        ModuleUi.section(mCol, getString(R.string.mod_sec_can_do));
        mPerms = ModuleUi.card(mCol);

        ModuleUi.section(mCol, getString(R.string.mod_sec_settings));
        LinearLayout set = ModuleUi.card(mCol);
        ModuleStore store = new ModuleStore(new File(ModuleStore.ROOT));
        Map<String, Object> start = mInstall != null ? mInstall.draft
                : old != null ? ModuleSettingsActivity.readForForm(store, spec) : new LinkedHashMap<>();
        if (start == null) {
            refuse(getString(R.string.mod_unreadable));
            return;
        }
        mForm = new ModuleUi.SettingsForm(set, spec, start);
        mForm.setOnChange(this::showPermissions);
        ModuleUi.dim(set, getString(R.string.mod_settings_when));
        showPermissions();

        ModuleUi.dim(mCol, getString(R.string.mod_honesty)).setPadding(0, ModuleUi.dp(this,
                12), 0, 0);
        ModuleUi.HoldToApprove h = ModuleUi.hold(mCol, getString(old == null
                ? R.string.mod_hold_install : R.string.mod_hold_update), this::install);
        if (keyChanged) {
            h.setEnabled(false);
            h.setAlpha(0.4f);
        }
        ModuleUi.button(mCol, getString(R.string.cancel), v -> cancel(), 12);
    }

    private void showPermissions() {
        if (mPerms == null) {
            return;
        }
        mPerms.removeAllViews();
        Map<String, Object> vals = mForm == null ? new LinkedHashMap<>() : mForm.values();
        boolean first = true;
        for (ModuleSpec.Permission p : mSpec.permissions(vals, ModuleUi.words(this))) {
            ModuleUi.body(mPerms, "· " + p.words).setPadding(0, first ? 0 : ModuleUi.dp(this,
                    4), 0, 0);
            first = false;
        }
    }

    private void install() {
        if (mInstall != null || isFinishing() || isDestroyed() || !mForm.validate()) {
            return;
        }
        Install job = new Install(mPkg, mSpec, mOld, mFileName, mForm.values(), mForm.draft());
        bind(job);
        new Thread(job, "abyss-module-install").start();
    }

    private void cancel() {
        if (mInstall == null && !isFinishing() && !isDestroyed()) finish();
    }

    @Override
    public void onBackPressed() {
        cancel();
    }

    // Only the approved operation crosses a configuration change. Never put its
    // package or settings in saved state, or run the writer again on recreation.
    @Override
    public Object onRetainNonConfigurationInstance() {
        detach();
        return mInstall;
    }

    @Override
    protected void onDestroy() {
        detach();
        super.onDestroy();
    }

    private void detach() {
        if (mInstall != null && mInstall.owner == this) mInstall.owner = null;
    }

    private void bind(Install job) {
        mInstall = job;
        job.owner = this;
        if (job.done) {
            complete(job);
            return;
        }
        mCol.removeAllViews();
        ModuleUi.title(mCol, job.spec.name);
        ProgressBar progress = new ProgressBar(this);
        progress.setIndeterminate(true);
        mCol.addView(progress, ModuleUi.lp(this, 24));
    }

    private void complete(Install job) {
        job.owner = null;
        if (job.success) {
            Toast.makeText(this, getString(R.string.mod_installed, job.spec.name),
                    Toast.LENGTH_LONG).show();
            setResult(RESULT_OK, new Intent().putExtra(ModuleSettingsActivity.EXTRA_ID, job.spec.id));
            finish();
        } else {
            // Return to the reviewed package and choices. Retrying needs a fresh hold.
            mFileName = job.fileName;
            show(job.pkg, job.spec, job.old);
            mInstall = null;
            Toast.makeText(this, R.string.mod_install_failed, Toast.LENGTH_LONG).show();
        }
    }

    private static final class Install implements Runnable {
        final ModulePackage pkg;
        final ModuleSpec spec;
        final ModuleStore.Installed old;
        final String fileName;
        final Map<String, Object> values;
        final Map<String, Object> draft;

        // Accessed only on the main thread, including the gap between activities.
        ModuleInstallActivity owner;
        boolean done;
        boolean success;

        Install(ModulePackage pkg, ModuleSpec spec, ModuleStore.Installed old, String fileName,
                Map<String, Object> values, Map<String, Object> draft) {
            this.draft = draft;
            this.pkg = pkg;
            this.spec = spec;
            this.old = old;
            this.fileName = fileName;
            this.values = values;
        }

        @Override
        public void run() {
            boolean ok;
            try {
                new ModuleStore(new File(ModuleStore.ROOT)).install(pkg, spec, values,
                        "touch", fileName, System.currentTimeMillis(), old);
                ok = true;
            } catch (IOException | RuntimeException e) {
                Log.w(TAG, "install " + spec.id, e);
                ok = false;
            }
            boolean installed = ok;
            new Handler(Looper.getMainLooper()).post(() -> {
                success = installed;
                done = true;
                if (owner != null) owner.complete(this);
            });
        }
    }

    /** Build metadata never contributes to precedence. Numeric identifiers have no long limit. */
    static int compareVersions(String a, String b) {
        String[] x = a.split("\\+", 2)[0].split("-", 2);
        String[] y = b.split("\\+", 2)[0].split("-", 2);
        String[] left = x[0].split("\\.", -1);
        String[] right = y[0].split("\\.", -1);
        if (!numericCore(left) || !numericCore(right)) {
            // An unrecognized installed manifest keeps the previous ordering.
            return legacyOrder(a, b);
        }
        for (int i = 0; i < 3; i++) {
            int cmp = compareNumber(left[i], right[i]);
            if (cmp != 0) return cmp;
        }
        if (x.length == 1 || y.length == 1) return y.length - x.length;
        left = x[1].split("\\.", -1);
        right = y[1].split("\\.", -1);
        for (int i = 0; i < Math.min(left.length, right.length); i++) {
            boolean n = left[i].matches("[0-9]+");
            boolean m = right[i].matches("[0-9]+");
            if (n != m) return n ? -1 : 1;
            int cmp = n ? compareNumber(left[i], right[i]) : left[i].compareTo(right[i]);
            if (cmp != 0) return cmp;
        }
        return left.length - right.length;
    }

    private static boolean numericCore(String[] parts) {
        return parts.length == 3 && parts[0].matches("[0-9]+") && parts[1].matches("[0-9]+")
                && parts[2].matches("[0-9]+");
    }

    private static int compareNumber(String a, String b) {
        a = a.replaceFirst("^0+", "");
        b = b.replaceFirst("^0+", "");
        return a.length() == b.length() ? a.compareTo(b) : a.length() - b.length();
    }

    private static int legacyOrder(String a, String b) {
        String[] x = a.split("[-+]", 2)[0].split("\\.");
        String[] y = b.split("[-+]", 2)[0].split("\\.");
        for (int i = 0; i < 3; i++) {
            long p = i < x.length ? parse(x[i]) : 0;
            long q = i < y.length ? parse(y[i]) : 0;
            if (p != q) {
                return Long.compare(p, q);
            }
        }
        boolean pa = a.contains("-");
        boolean pb = b.contains("-");
        return pa == pb ? a.compareTo(b) : pa ? -1 : 1;
    }

    private static long parse(String s) {
        try {
            return Long.parseLong(s);
        } catch (NumberFormatException e) {
            return 0;
        }
    }
}
