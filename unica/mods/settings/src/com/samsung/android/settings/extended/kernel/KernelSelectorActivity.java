package com.samsung.android.settings.extended.kernel;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.app.KeyguardManager;
import android.content.res.Configuration;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.util.Log;

import com.android.systemupdater.InstallPower;

import java.io.File;
import java.lang.reflect.Method;
import java.util.List;

import com.samsung.android.settings.extended.OwnerOnly;
import com.samsung.android.settings.extended.utils.Utils;

/**
 * Settings > K4_UN1CA > UI > Kernel > "Change kernel" (sec_ext_ui_settings.xml). A translucent activity that only shows
 * dialogs: the built-in kernels (the running one can be reinstalled), a confirm dialog (experimental warning, what
 * happens, how to roll back, and on a phone with a lock screen credential that recovery may ask for it), then off the
 * main thread KernelModel.prepare (free space on /cache and /data first, then verify the built-in package, stage it in
 * /cache/recovery and this build's own kernel in /data/ota_package, write the TWRP script) and a reboot to recovery.
 * TWRP installs the zip and restarts the phone. With a lock screen credential the reboot goes through
 * RecoverySystem's recovery arguments, naming the zip for K4 recovery and asking TWRP to skip its decrypt page (KernelModel.recoveryArguments). Going back to 5.4 from another kernel is refused while a Tethering train this build does not
 * know is active and its BPF objects do not prove that 5.4 can run it (KernelModel.tetheringBlock).
 */
public class KernelSelectorActivity extends Activity {
    private static final String TAG = "KernelSelector";
    private static final long SPINNER_DELAY_MS = 300;

    private KernelModel mModel;
    private AlertDialog mDialog;
    private boolean mBusy;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        mModel = KernelPreferenceController.load(this);
        if (savedInstanceState != null) {  // recreated (configChanges covers the usual causes): start over from the page
            finish();
            return;
        }
        if (!OwnerOnly.isOwner(this) || !mModel.available()) {
            finish();
            return;
        }
        showList();
    }

    @Override
    protected void onDestroy() {
        if (mDialog != null) mDialog.dismiss();
        super.onDestroy();
    }

    @Override
    public void onBackPressed() {
        if (!mBusy) super.onBackPressed();
    }

    private void showList() {
        List<KernelModel.Entry> list = mModel.choices();
        String running = mModel.runningId();
        CharSequence[] labels = new CharSequence[list.size()];
        int checked = -1;
        for (int i = 0; i < labels.length; i++) {
            KernelModel.Entry e = list.get(i);
            boolean on = e.id.equals(running);
            labels[i] = on ? str("sec_ext_kernel_list_running", e.label) : e.label;
            if (on) checked = i;
        }
        mDialog = builder().setTitle(str("sec_ext_kernel_list_title"))
                .setSingleChoiceItems(labels, checked, (d, which) -> {
                    mDialog.setOnDismissListener(null);
                    d.dismiss();
                    confirm(list.get(which));
                })
                .setNegativeButton(str("sec_ext_kernel_cancel"), null).create();
        mDialog.setOnDismissListener(d -> finish());
        mDialog.show();
    }

    private void confirm(KernelModel.Entry e) {
        if (!mModel.tetheringMatters(e)) {
            confirmInstall(e);
            return;
        }
        // the check of an unlisted module may take seconds: off the main thread, with a spinner Back can close
        ProgressDialog wait = new ProgressDialog(builder().getContext());
        wait.setMessage(str("sec_ext_kernel_preparing"));
        wait.setCancelable(true);
        wait.setOnCancelListener(d -> finish());
        mDialog = wait;
        Handler main = new Handler(Looper.getMainLooper());
        Runnable spinner = () -> {
            if (!isFinishing() && !isDestroyed()) wait.show();
        };
        main.postDelayed(spinner, SPINNER_DELAY_MS);
        new Thread(() -> {
            String blocked = mModel.tetheringBlock(e);
            runOnUiThread(() -> {
                main.removeCallbacks(spinner);
                wait.dismiss();
                if (!isFinishing() && !isDestroyed()) confirmChecked(e, blocked);
            });
        }, "kernel-check").start();
    }

    private void confirmChecked(KernelModel.Entry e, String blocked) {
        if (blocked != null && mModel.moduleFails()) {
            // proven by the module's own objects: the phone would not start, so there is nothing to accept
            KernelModel.Entry run = mModel.running();
            error(str("sec_ext_kernel_err_tethering_fails", e.label, blocked,
                    run != null ? run.label : str("sec_ext_kernel_not_built_in")));
            return;
        }
        if (blocked != null) {
            // a warning with an explicit "Switch anyway", Cancel being the safe choice (owner 2026-12-19)
            mDialog = builder()
                    .setTitle(str("sec_ext_kernel_switch_title", e.label))
                    .setMessage(str("sec_ext_kernel_warn_tethering", e.label, blocked))
                    .setPositiveButton(str("sec_ext_kernel_switch_anyway"), (d, w) -> {
                        mDialog.setOnDismissListener(null);
                        mModel.acceptTethering(blocked);
                        confirmInstall(e);
                    })
                    .setNegativeButton(str("sec_ext_kernel_cancel"), null).create();
            mDialog.setOnDismissListener(d -> finish());
            mDialog.show();
            return;
        }
        confirmInstall(e);
    }

    private void confirmInstall(KernelModel.Entry e) {
        KernelModel.Entry def = mModel.defaultEntry();
        boolean reinstall = e.id.equals(mModel.runningId());
        StringBuilder msg = new StringBuilder();
        if (e.experimental) msg.append(str("sec_ext_kernel_msg_experimental")).append("\n\n");
        String notes = notes(e);
        if (!notes.isEmpty()) msg.append(notes).append("\n\n");
        msg.append(str("sec_ext_kernel_msg_how"));
        if (KernelModel.lockNotice(deviceSecure())) msg.append("\n\n").append(str("sec_ext_kernel_msg_lock"));
        if (e.isDefault) {
            msg.append("\n\n").append(str("sec_ext_kernel_msg_default"));
        } else {
            msg.append("\n\n").append(str("sec_ext_kernel_msg_rollback", mModel.restoreZip().getPath()));
            msg.append("\n\n").append(str("sec_ext_kernel_msg_ota", def.label, e.label));
        }
        mDialog = builder()
                .setTitle(str(reinstall ? "sec_ext_kernel_reinstall_title" : "sec_ext_kernel_switch_title", e.label))
                .setMessage(msg.toString())
                .setPositiveButton(str("sec_ext_kernel_install"), (d, w) -> {
                    mDialog.setOnDismissListener(null);
                    run(e);
                })
                .setNegativeButton(str("sec_ext_kernel_cancel"), null).create();
        mDialog.setOnDismissListener(d -> finish());
        mDialog.show();
    }

    private void run(KernelModel.Entry e) {
        mBusy = true;
        ProgressDialog wait = new ProgressDialog(builder().getContext());    // the dialog theme, with a spinner
        wait.setMessage(str("sec_ext_kernel_preparing"));
        wait.setCancelable(false);
        mDialog = wait;
        mDialog.show();
        final boolean secure = deviceSecure();
        new Thread(() -> {
            String err = mModel.prepare(e.id, secure, null);
            if (err == null) {
                KernelModel.Plan plan = mModel.lastPlan();
                Log.i(TAG, "installing " + e.id + " (" + plan.zip + ") through TWRP; lock screen credential: " + secure
                        + "; /cache need " + (plan.cacheNeed >> 10) + " KiB, /data need " + (plan.dataNeed >> 10) + " KiB");
                rebootWithArguments(plan.zip, secure);
                try {
                    getSystemService(PowerManager.class).reboot("recovery");
                } catch (RuntimeException ex) {
                    Log.w(TAG, "reboot to recovery", ex);
                }
                // only returns when the reboot was refused
                mModel.abortPrepared();
                clearRecoveryArguments();
                err = "reboot";
            } else if (KernelModel.ERR_SPACE.equals(err) && mModel.lastShort() != null) {
                KernelModel.Short sh = mModel.lastShort();
                Log.w(TAG, "not enough space in " + sh.where + ": " + sh.free + " free, " + sh.need + " needed");
            }
            String code = err;
            runOnUiThread(() -> failed(e, code));
        }, "kernel-switch").start();
    }

    private void failed(KernelModel.Entry e, String code) {
        mBusy = false;
        if (mDialog != null) mDialog.dismiss();
        if (isFinishing() || isDestroyed()) return;
        String msg;
        switch (code) {
            case KernelModel.ERR_BATTERY:
                msg = getString(Utils.getResourceId("string", "sec_ext_kernel_err_battery"), InstallPower.MIN_PERCENT);
                break;
            case KernelModel.ERR_DAMAGED: msg = str("sec_ext_kernel_err_damaged", e.label); break;
            case KernelModel.ERR_SPACE:
                KernelModel.Short sh = mModel.lastShort();
                msg = sh == null ? str("sec_ext_kernel_err_space")
                        : str("sec_ext_kernel_err_space_at", sh.where, sh.freeMb(), sh.needMb());
                break;
            case KernelModel.ERR_TETHERING:
                KernelModel.Entry run = mModel.running();
                msg = str(mModel.moduleFails() ? "sec_ext_kernel_err_tethering_fails" : "sec_ext_kernel_err_tethering",
                        e.label, mModel.lastBlockedVersion(),
                        run != null ? run.label : str("sec_ext_kernel_not_built_in"));
                break;
            case KernelModel.ERR_QUEUED: msg = str("sec_ext_kernel_err_queued"); break;
            case "reboot": msg = str("sec_ext_kernel_err_reboot"); break;
            default: msg = str("sec_ext_kernel_err_io");
        }
        error(msg);
    }

    private void error(String msg) {
        mDialog = builder().setTitle(str("sec_ext_kernel_err_title")).setMessage(msg)
                .setPositiveButton(str("sec_ext_kernel_ok"), null).create();
        mDialog.setOnDismissListener(d -> finish());
        mDialog.show();
    }

    /** A PIN, pattern or password is set: TWRP cannot open the user's storage by itself. */
    private boolean deviceSecure() {
        try {
            KeyguardManager km = getSystemService(KeyguardManager.class);
            return km != null && km.isDeviceSecure();
        } catch (RuntimeException e) {
            Log.w(TAG, "isDeviceSecure", e);
            return true;  // not knowing: say that recovery may ask, and ask it not to
        }
    }

    /**
     * Restarts to recovery with KernelModel.recoveryArguments() in the bootloader control block (RecoverySystem's own
     * mechanism, the one a system update uses; hidden API, Settings is a platform app). Returns when that is not
     * available or was refused: the caller then restarts the plain way (TWRP runs the script and asks for the
     * credential; a K4 recovery without script support installs nothing).
     */
    private void rebootWithArguments(File zip, boolean secure) {
        try {
            Object rs = getSystemService("recovery");
            Method m = rs.getClass().getDeclaredMethod("rebootRecoveryWithCommand", String.class);
            m.setAccessible(true);
            String arguments = KernelModel.recoveryArguments(zip, secure);
            Log.i(TAG, "restarting with recovery arguments " + arguments.trim().replace('\n', ' '));
            m.invoke(rs, arguments);
            Thread.sleep(5000);  // the restart is on its way when the arguments were written
            Log.w(TAG, "the recovery arguments were not accepted (no restart)");
        } catch (ReflectiveOperationException | RuntimeException ex) {
            Log.w(TAG, "recovery arguments not available", ex);
        } catch (InterruptedException ex) {
            Thread.currentThread().interrupt();
        }
    }

    /** The restart was refused: the arguments must not wait in the bootloader control block for a later one. */
    private void clearRecoveryArguments() {
        try {
            Object rs = getSystemService("recovery");
            Method m = rs.getClass().getDeclaredMethod("clearBcb");
            m.setAccessible(true);
            m.invoke(rs);
        } catch (ReflectiveOperationException | RuntimeException ex) {
            Log.w(TAG, "clearBcb", ex);
        }
    }

    private AlertDialog.Builder builder() {
        boolean night = (getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
        return new AlertDialog.Builder(this, night ? android.R.style.Theme_DeviceDefault_Dialog_Alert
                : android.R.style.Theme_DeviceDefault_Light_Dialog_Alert);
    }

    /** The kernel's note in the phone's language; the manifest's own line for a kernel without a string. */
    private String notes(KernelModel.Entry e) {
        int id = getResources().getIdentifier(KernelModel.notesString(e.id), "string", "com.android.settings");
        return id != 0 ? getString(id) : e.notes;
    }

    private String str(String name, Object... args) {
        return getString(Utils.getResourceId("string", name), args);
    }
}
