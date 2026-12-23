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
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.Toast;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Settings › Abyss › ‹app›: everything about one installed module, on one page (the owner's
 * rule: each Abyss app's things on its own page). Its own settings (text, number, bool, enum;
 * secrets masked and write-only), the captures made while it played ({@link CapturesRows},
 * attributed by {@link Captures#owner}), what it can do and the addresses it may reach, its
 * version and signer, Update from file and Remove. Values are written to
 * /data/misc/abyss/conf/settings/app-&lt;id&gt;.env and used from the next entry into Abyss.
 *
 * <p>A setting that changes where the module may connect (a server address) needs the same
 * hold-to-approve as the install: the approved addresses are recorded in install.json and
 * abyssd only connects to those (contract §4). Other changes never need approval.
 * FLAG_SECURE: the page may show secret fields.
 */
public final class ModuleSettingsActivity extends Activity {
    static final String EXTRA_ID = "org.ichthys.abyss.extra.MODULE_ID";
    private static final String TAG = "AbyssModules";

    private Page mPage;
    private ModuleStore mStore;
    private ModuleStore.Installed mMod;
    private ModuleSpec mSpec;
    private ModuleUi.SettingsForm mForm;
    private Map<String, Object> mBaseline;
    private LinearLayout mPerms;
    private LinearLayout mApprove;
    private View mSave;
    private boolean mBusy;

    /** Null blocks editing. Only a genuinely absent file allows using defaults. */
    static Map<String, Object> readForForm(ModuleStore store, ModuleSpec spec) {
        File file = store.settingsFile(spec.id);
        try {
            if (!file.isFile() && !Files.notExists(file.toPath())) {
                return null;
            }
            return store.readSettings(spec);
        } catch (IllegalStateException | SecurityException e) {
            Log.w(TAG, "Reading module settings", e);
            return null;
        }
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        mStore = new ModuleStore(new File(ModuleStore.ROOT));
        String id = getIntent().getStringExtra(EXTRA_ID);
        mMod = id == null ? null : mStore.get(id);
        if (mMod == null) {
            mPage = new Page(this, getString(R.string.mod_gone), true);
            return;
        }
        mPage = new Page(this, mMod.name(), true);
        mPage.restoreResults(savedInstanceState, "module:" + mMod.id);
        String fp = mMod.fingerprint();
        mPage.intro(getString(R.string.mod_row_sub, mMod.version(),
                String.valueOf(mMod.manifest.get("category")),
                fp == null ? "?" : fp.substring(0, Math.min(fp.length(), 15)) + "…"));
        try {
            mSpec = mMod.spec();
        } catch (ModuleSpec.Invalid | RuntimeException e) {
            mPage.group(0).paragraph(0, getString(R.string.mod_broken, e.getMessage()))
                    .setTextColor(getColor(R.color.abyss_warn));
            actions();
            return;
        }
        String about = ModJson.str(mMod.manifest, "about");
        if (about != null) {
            mPage.intro(about);
        }

        // Its settings: the manifest's schema (ModuleUi.SettingsForm), saved with Save.
        LinearLayout set = column();
        Map<String, Object> start = readForForm(mStore, mSpec);
        if (start == null) {
            mPage.group(0).paragraph(0, getString(R.string.mod_unreadable))
                    .setTextColor(getColor(R.color.abyss_warn));
            actions();
            return;
        }
        Object previous = getLastNonConfigurationInstance();
        mBaseline = start;
        if (previous instanceof Draft draft && draft.matches(mMod) && draft.baseline.equals(start)) {
            start = draft.values;
        }
        mForm = new ModuleUi.SettingsForm(set, mSpec, start);
        mForm.setOnChange(this::refreshPermissions);
        ModuleUi.dim(set, getString(R.string.mod_settings_when));
        mApprove = new LinearLayout(this);
        mApprove.setOrientation(LinearLayout.VERTICAL);
        set.addView(mApprove, ModuleUi.lp(this, 0));
        mSave = ModuleUi.button(set, getString(R.string.mod_save), v -> save(false), 16);
        mPage.group(R.string.mod_sec_settings).view(set);

        // Songs saved while it played.
        new CapturesRows(mPage, CapturesRows.of(mMod.id), false)
                .build(getString(R.string.app_captures));

        // What it can do, with the addresses it may reach.
        mPerms = column();
        mPage.group(R.string.mod_sec_can_do).view(mPerms);
        refreshPermissions();

        LinearLayout det = column();
        Map<String, Object> src = ModJson.map(mMod.install.get("source"));
        ModuleUi.dim(det, getString(R.string.mod_details,
                mMod.id,
                String.valueOf(mMod.install.get("installed_at")),
                src != null && src.get("name") != null ? String.valueOf(src.get("name"))
                        : "file",
                treePreview(mMod.install.get("tree_sha256")),
                fp == null ? "?" : fp)).setTextIsSelectable(true);
        mPage.group(R.string.mod_sec_details).view(det);
        actions();
    }

    private static String treePreview(Object value) {
        return value instanceof String && ((String) value).matches("[0-9a-fA-F]{64}")
                ? ((String) value).substring(0, 16) : "?";
    }

    // Keep unfinished input in memory across rotation. Never retain views, approvals
    // or the activity itself. The tree digest covers the settings schema.
    private static final class Draft {
        final String id, version;
        final Object tree, installed;
        final Map<String, Object> baseline, values;

        Draft(ModuleStore.Installed mod, Map<String, Object> baseline, Map<String, Object> values) {
            this.baseline = baseline;
            id = mod.id;
            version = mod.version();
            tree = mod.install.get("tree_sha256");
            installed = mod.install.get("installed_at_ms");
            this.values = values;
        }

        boolean matches(ModuleStore.Installed mod) {
            return id.equals(mod.id) && version.equals(mod.version())
                    && tree instanceof String && tree.equals(mod.install.get("tree_sha256"))
                    && installed instanceof Long && installed.equals(mod.install.get("installed_at_ms"));
        }
    }

    @Override
    public Object onRetainNonConfigurationInstance() {
        return mForm == null || mBusy ? null : new Draft(mMod, mBaseline, mForm.draft());
    }

    @Override
    protected void onSaveInstanceState(Bundle out) {
        if (mPage != null) {
            mPage.saveResults(out);
        }
        super.onSaveInstanceState(out);
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (mPage != null) {
            mPage.refresh();
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (mPage != null) {
            mPage.onActivityResult(requestCode, resultCode, data);
        }
    }

    private LinearLayout column() {
        LinearLayout l = new LinearLayout(this);
        l.setOrientation(LinearLayout.VERTICAL);
        return l;
    }

    /** Update from file (the same install sheet; it shows the version change) and Remove. */
    private void actions() {
        mPage.registerResult(Page.PICK_UPDATE, this::updatePicked);
        mPage.registerResult(Page.INSTALL_UPDATE, (code, data) -> {
            if (code == RESULT_OK) {
                String installed = data == null ? null : data.getStringExtra(EXTRA_ID);
                if (installed != null && !installed.equals(mMod.id)) return;
                mBusy = true; // Reload even if the same revision was reinstalled.
                recreate();
            }
        });
        Page.Group g = mPage.group(0);
        g.link(getString(R.string.app_update), getString(R.string.app_update_sum),
                this::pickUpdate);
        LinearLayout remove = g.link(getString(R.string.mod_remove), null,
                () -> new AlertDialog.Builder(this)
                .setTitle(getString(R.string.mod_remove_title, mMod.name()))
                .setMessage(R.string.mod_remove_body)
                .setPositiveButton(R.string.mod_remove, (d, w) -> remove())
                .setNegativeButton(R.string.cancel, null)
                .show());
        ((android.widget.TextView) ((LinearLayout) remove.getChildAt(0)).getChildAt(0))
                .setTextColor(getColor(R.color.abyss_warn));
    }

    private void pickUpdate() {
        if (mBusy) return;
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT)
                .addCategory(Intent.CATEGORY_OPENABLE)
                .setType("*/*")
                .putExtra(Intent.EXTRA_MIME_TYPES, new String[] {"application/zip",
                        "application/octet-stream", "application/x-abyss-app"});
        try {
            mPage.startForResult(i, Page.PICK_UPDATE);
        } catch (RuntimeException e) {
            Log.w(TAG, "could not open document picker", e);
            Toast.makeText(this, e instanceof ActivityNotFoundException
                    ? R.string.mod_no_picker : R.string.mod_cant_install, Toast.LENGTH_SHORT).show();
        }
    }

    private void updatePicked(int code, Intent data) {
        if (code != RESULT_OK || data == null || data.getData() == null) return;
        try {
            mPage.startForResult(new Intent(this, ModuleInstallActivity.class)
                    .setData(data.getData())
                    .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION), Page.INSTALL_UPDATE);
        } catch (RuntimeException e) {
            Log.w(TAG, "could not open module installer", e);
            Toast.makeText(this, R.string.mod_cant_install, Toast.LENGTH_SHORT).show();
        }
    }

    private Set<String> newOrigins(Map<String, Object> vals) {
        Set<String> o = mSpec.netOrigins(vals);
        o.removeAll(mMod.approvedNet());
        return o;
    }

    private void refreshPermissions() {
        Map<String, Object> vals = mForm.values();
        mPerms.removeAllViews();
        for (ModuleSpec.Permission p : mSpec.permissions(vals, ModuleUi.words(this))) {
            ModuleUi.body(mPerms, "· " + p.words);
        }
        // A new address needs a hold, like the install.
        mApprove.removeAllViews();
        Set<String> fresh = newOrigins(vals);
        mSave.setVisibility(fresh.isEmpty() ? View.VISIBLE : View.GONE);
        if (!fresh.isEmpty()) {
            List<String> l = new ArrayList<>(fresh);
            String o = String.join(", ", l);
            ModuleUi.warn(mApprove, getString(ModuleSpec.isLan(l.get(0))
                    ? R.string.mod_new_address_lan : R.string.mod_new_address_net, o));
            ModuleUi.hold(mApprove, getString(R.string.mod_hold_allow), () -> save(true));
        }
    }

    private void save(boolean approvedNow) {
        if (!mForm.validate()) {
            return;
        }
        Map<String, Object> vals = mForm.values();
        boolean needsApproval = !newOrigins(vals).isEmpty();
        if (needsApproval && !approvedNow) {
            refreshPermissions();
            return;
        }
        commit(false, vals, needsApproval);
    }

    private void remove() {
        commit(true, null, false);
    }

    private void commit(boolean remove, Map<String, Object> values, boolean approve) {
        if (mBusy) return;
        mBusy = true;
        new Thread(() -> {
            try {
                if (remove) {
                    mStore.uninstall(mMod);
                } else {
                    mStore.save(mMod, mSpec, mBaseline, values, approve, System.currentTimeMillis());
                }
            } catch (IOException | RuntimeException e) {
                Log.w(TAG, "module change failed: " + mMod.id, e);
                runOnUiThread(() -> {
                    mBusy = false;
                    if (!isDestroyed()) {
                        Toast.makeText(this, R.string.mod_save_failed, Toast.LENGTH_LONG).show();
                    }
                });
                return;
            }
            runOnUiThread(() -> {
                if (isDestroyed()) return;
                if (remove) {
                    Toast.makeText(this, getString(R.string.mod_removed, mMod.name()),
                            Toast.LENGTH_SHORT).show();
                } else {
                    Toast.makeText(this, R.string.mod_saved, Toast.LENGTH_LONG).show();
                }
                finish();
            });
        }, "abyss-module-settings").start();
    }
}
