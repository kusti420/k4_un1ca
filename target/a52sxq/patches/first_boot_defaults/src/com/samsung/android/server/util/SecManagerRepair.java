package com.samsung.android.server.util;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.IIntentReceiver;
import android.content.IIntentSender;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.IntentSender;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.util.Slog;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Field;

/**
 * Keeps the preinstalled KernelSU manager in a code path the kernel recognises (see {@link SecManagerPathRule}).
 * On a clean install the manager ends up as /data/app/ReSukiSU/base.apk; the kernel derives the package name from the
 * directory name ("&lt;package&gt;-&lt;random&gt;"), finds none and never crowns it: "No KernelSU driver detected",
 * no root. Installing the very same APK again through an ordinary PackageInstaller session moves it to
 * /data/app/~~x/&lt;package&gt;-y/base.apk, PackageManager rewrites packages.list and the kernel rescans.
 *
 * Runs every boot (not tied to the once-per-device marker) and again whenever the package is added, so devices that
 * were clean-installed with an earlier build are repaired by the update. Rules:
 * <ul>
 * <li>package absent (never installed yet, or uninstalled by the user): nothing is done; installing preloads is
 * PrePackageInstaller's job and it remembers what the user removed;</li>
 * <li>code path already recognised (every manager the user installed or updated himself): nothing is done;</li>
 * <li>otherwise the installed APK(s) themselves are the source of the session, so the version can never change.</li>
 * </ul>
 */
final class SecManagerRepair extends BroadcastReceiver implements Runnable {
    static final String TAG = "SecManagerRepair";
    static final String MANAGER = "com.resukisu.resukisu";
    /** A session that still leaves an unrecognised path must not loop on its own PACKAGE_ADDED. */
    private static final int MAX_ATTEMPTS_PER_BOOT = 2;
    private static final String PREINSTALLER_FINISH = "com.samsung.intent.action.PREINSTALLER_FINISH";
    /** Samsung SessionParams.sessionFlags bit PrePackageInstaller sets: no package verifier for a system session. */
    private static final int SESSION_FLAG_SKIP_VERIFICATION = 0x2000000;

    private static boolean sStarted;

    private final Context mContext;
    private int mAttempts;

    private SecManagerRepair(Context context) {
        mContext = context;
    }

    /** Called from SecFirstBootDefaults.apply() (ActivityManagerService.finishBooting); returns at once. */
    static synchronized void start(Context context) {
        if (sStarted || context == null) return;
        sStarted = true;
        try {
            HandlerThread thread = new HandlerThread(TAG);
            thread.start();
            Handler handler = new Handler(thread.getLooper());
            SecManagerRepair repair = new SecManagerRepair(context);
            IntentFilter added = new IntentFilter(Intent.ACTION_PACKAGE_ADDED);
            added.addDataScheme("package");
            added.addDataSchemeSpecificPart(MANAGER, 0 /* PatternMatcher.PATTERN_LITERAL */);
            handler.post(repair);
            // Both come from the system uid, which a not-exported receiver still gets.
            context.registerReceiver(repair, added, null, handler, Context.RECEIVER_NOT_EXPORTED);
            try {
                context.registerReceiver(repair, new IntentFilter(PREINSTALLER_FINISH), null, handler,
                        Context.RECEIVER_NOT_EXPORTED);
            } catch (Throwable t) {
                Slog.w(TAG, "no PREINSTALLER_FINISH receiver: " + t);
            }
        } catch (Throwable t) {
            Slog.w(TAG, "not started", t);
        }
    }

    @Override
    public void onReceive(Context context, Intent intent) {
        run();
    }

    @Override
    public void run() {
        try {
            check();
        } catch (Throwable t) {
            Slog.w(TAG, "check failed", t);
        }
    }

    private void check() throws Exception {
        PackageManager pm = mContext.getPackageManager();
        ApplicationInfo ai;
        try {
            ai = pm.getApplicationInfo(MANAGER, 0);
        } catch (PackageManager.NameNotFoundException e) {
            return;     // not installed (yet) or removed by the user: never install it from here
        }
        String base = ai.sourceDir;
        if (!SecManagerPathRule.needsReinstall(base, MANAGER)) {
            Slog.i(TAG, "manager code path is fine: " + base);
            return;
        }
        if (mAttempts >= MAX_ATTEMPTS_PER_BOOT) {
            Slog.w(TAG, "manager still at " + base + " after " + mAttempts + " reinstalls, giving up until next boot");
            return;
        }
        mAttempts++;
        Slog.i(TAG, "manager at " + base + " is invisible to KernelSU, installing the same APK again (try "
                + mAttempts + ")");
        reinstall(pm, ai);
    }

    private void reinstall(PackageManager pm, ApplicationInfo ai) throws Exception {
        PackageInfo before = pm.getPackageInfo(MANAGER, 0);
        PackageInstaller installer = installer(pm);
        PackageInstaller.SessionParams params =
                new PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL);
        params.setAppPackageName(MANAGER);
        try {
            Field flags = PackageInstaller.SessionParams.class.getField("sessionFlags");
            flags.setInt(params, flags.getInt(params) | SESSION_FLAG_SKIP_VERIFICATION);
        } catch (Throwable t) {
            Slog.w(TAG, "sessionFlags not set: " + t);
        }
        int id = installer.createSession(params);
        boolean committed = false;
        try (PackageInstaller.Session session = installer.openSession(id)) {
            copy(session, "base.apk", new File(ai.sourceDir));
            if (ai.splitSourceDirs != null) {
                for (String split : ai.splitSourceDirs) {
                    File f = new File(split);
                    copy(session, f.getName(), f);
                }
            }
            // The user may have installed another manager build meanwhile: then this session is stale, drop it.
            PackageInfo now = pm.getPackageInfo(MANAGER, 0);
            if (now.lastUpdateTime != before.lastUpdateTime || now.getLongVersionCode() != before.getLongVersionCode()
                    || !ai.sourceDir.equals(now.applicationInfo.sourceDir)) {
                Slog.i(TAG, "manager changed while copying, session dropped");
                return;
            }
            IntentSender sender = IntentSender.class.getConstructor(IIntentSender.class).newInstance(new Status());
            session.commit(sender);
            committed = true;
        } finally {
            if (!committed) {
                try {
                    installer.abandonSession(id);
                } catch (Throwable t) {
                    // already gone
                }
            }
        }
    }

    /**
     * The installer PrePackageInstaller itself uses (name "PrePackageInstaller" from the system uid, which Samsung's
     * unknown-source check in PackageInstallerSession.verifyNonStaged lets through); the plain one as a fallback.
     */
    private PackageInstaller installer(PackageManager pm) {
        try {
            Object ipm = Class.forName("android.app.AppGlobals").getMethod("getPackageManager").invoke(null);
            Object ipi = ipm.getClass().getMethod("getPackageInstaller").invoke(ipm);
            return PackageInstaller.class
                    .getConstructor(Class.forName("android.content.pm.IPackageInstaller"), String.class, String.class,
                            int.class)
                    .newInstance(ipi, "PrePackageInstaller", mContext.getAttributionTag(), 0);
        } catch (Throwable t) {
            Slog.w(TAG, "PrePackageInstaller identity not available (" + t + "), using the default installer");
            return pm.getPackageInstaller();
        }
    }

    private static void copy(PackageInstaller.Session session, String name, File file) throws Exception {
        try (InputStream in = new FileInputStream(file);
                OutputStream out = session.openWrite(name, 0, file.length())) {
            byte[] buf = new byte[65536];
            for (int n = in.read(buf); n != -1; n = in.read(buf)) out.write(buf, 0, n);
            session.fsync(out);
        }
    }

    /** Receives the session result in-process (no broadcast), like PrePackageInstaller's LocalIntentReceiver. */
    static final class Status extends IIntentSender.Stub {
        Status() {}     // not private: no synthetic accessor class

        @Override
        public void send(int code, Intent intent, String resolvedType, IBinder whitelistToken,
                IIntentReceiver finishedReceiver, String requiredPermission, Bundle options) {
            try {
                int status = intent.getIntExtra(PackageInstaller.EXTRA_STATUS, PackageInstaller.STATUS_FAILURE);
                if (status == PackageInstaller.STATUS_SUCCESS) {
                    Slog.i(TAG, "manager installed again");
                } else {
                    Slog.w(TAG, "manager reinstall failed: status " + status + ", "
                            + intent.getStringExtra(PackageInstaller.EXTRA_STATUS_MESSAGE));
                }
            } catch (Throwable t) {
                Slog.w(TAG, "result not read", t);
            }
        }
    }
}
