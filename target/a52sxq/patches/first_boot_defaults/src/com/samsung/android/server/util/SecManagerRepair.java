package com.samsung.android.server.util;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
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
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.SystemProperties;
import android.util.Slog;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Field;
import java.util.HexFormat;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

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
 *
 * It also keeps root working after the manager updated itself to a release for another kernel interface
 * ({@link SecManagerFitRule}, patches/ksu_manager_fit): the ROM's own manager goes back over it, as a downgrade that
 * keeps the package, its uid and with it every grant in the kernel. Once per version and ROM build; when the user
 * installs that version again it stays and a notification offers the way back. PackageManager only accepts an APK of
 * the same signer, and the source is the read-only system partition, so nothing else can become manager this way.
 */
final class SecManagerRepair extends BroadcastReceiver implements Runnable {
    static final String TAG = "SecManagerRepair";
    static final String MANAGER = "com.resukisu.resukisu";
    /** A session that still leaves an unrecognised path must not loop on its own PACKAGE_ADDED. */
    private static final int MAX_ATTEMPTS_PER_BOOT = 2;
    private static final String PREINSTALLER_FINISH = "com.samsung.intent.action.PREINSTALLER_FINISH";
    /** Samsung SessionParams.sessionFlags bit PrePackageInstaller sets: no package verifier for a system session. */
    private static final int SESSION_FLAG_SKIP_VERIFICATION = 0x2000000;

    /** The manager this ROM ships (patches/knox_kernel_compat). */
    private static final File ROM_APK = new File("/system/preload/ReSukiSU/base.apk");
    /**
     * SHA-256 of its signing certificate. Anybody can take the package name while the manager is not installed: such an
     * app is not ours to replace, and ksu_fit must not work as root in its data folder.
     */
    private static final String SIGNER = "d3469712b6214462764a1d8d3e5cbe1d6819a0b629791b9f4101867821f1df64";
    private static final String KSUD = "lib/arm64-v8a/libksud.so";
    /** UAPI of the running kernel, set by ksu_fit at post-fs-data; empty without KernelSU. */
    private static final String KERNEL_UAPI = "sys.k4.ksu_uapi";
    /** Starts ksu_fit prefs (init) for the manager that is installed now. */
    private static final String CHECKED = "sys.k4.ksu_manager";
    /**
     * Version and ROM build of the last restore. The name must not be a retired one: prop_migration deletes those at
     * every boot. Up to 9.3.246 it deleted them live, after which a root module's resetprop -c could ruin the area.
     */
    private static final String RESTORED = "persist.sys.ksu_restored";
    private static final String ACTION_RESTORE = "com.samsung.android.server.util.RESTORE_KSU_MANAGER";
    private static final int NOTICE = 0x6b7375;

    private static boolean sStarted;

    private final Context mContext;
    private int mAttempts;
    /** Version this boot already tried to replace: a failed restore waits for the next boot or the user's tap. */
    private long mTried = -1;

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
            context.registerReceiver(repair, new IntentFilter(ACTION_RESTORE), null, handler,
                    Context.RECEIVER_NOT_EXPORTED);
        } catch (Throwable t) {
            Slog.w(TAG, "not started", t);
        }
    }

    @Override
    public void onReceive(Context context, Intent intent) {
        if (ACTION_RESTORE.equals(intent.getAction())) {
            try {
                fit(true);
            } catch (Throwable t) {
                Slog.w(TAG, "restore failed", t);
            }
            return;
        }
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
            fit(false);
            return;
        }
        if (mAttempts >= MAX_ATTEMPTS_PER_BOOT) {
            Slog.w(TAG, "manager still at " + base + " after " + mAttempts + " reinstalls, giving up until next boot");
            return;
        }
        mAttempts++;
        Slog.i(TAG, "manager at " + base + " is invisible to KernelSU, installing the same APK again (try "
                + mAttempts + ")");
        reinstall(pm, ai, null);
    }

    /** {@code asked}: the user tapped the notification. */
    private void fit(boolean asked) throws Exception {
        PackageManager pm = mContext.getPackageManager();
        PackageInfo info;
        try {
            info = pm.getPackageInfo(MANAGER, 0);
        } catch (PackageManager.NameNotFoundException e) {
            return;
        }
        if (!pm.hasSigningCertificate(MANAGER, HexFormat.of().parseHex(SIGNER), PackageManager.CERT_INPUT_SHA256)) {
            Slog.w(TAG, "manager of another signer, left alone");
            return;
        }
        // Switched off by the user: installing over it would switch it on again
        if (!info.applicationInfo.enabled) return;
        long version = info.getLongVersionCode();
        String key = version + "@" + Integer.toHexString(Build.VERSION.INCREMENTAL.hashCode());
        int kernel = SystemProperties.getInt(KERNEL_UAPI, 0);
        int installed = kernel > 0 ? uapiOf(new File(info.applicationInfo.sourceDir)) : 0;
        int rom = installed > 0 && installed != kernel ? uapiOf(ROM_APK) : 0;
        boolean restored = !asked && key.equals(SystemProperties.get(RESTORED, ""));
        int todo = SecManagerFitRule.decide(kernel, installed, rom, restored);
        Slog.i(TAG, "manager " + version + " UAPI " + installed + ", kernel " + kernel + ", ROM manager " + rom
                + (restored ? ", restored before" : "") + ": " + todo);
        if (todo == SecManagerFitRule.RESTORE) {
            if (mTried == version && !asked) return;
            mTried = version;
            reinstall(pm, info.applicationInfo, key);
            return;
        }
        if (todo == SecManagerFitRule.TELL) tell(false, rom == kernel);
        SystemProperties.set(CHECKED, Long.toString(info.lastUpdateTime));
    }

    private static int uapiOf(File apk) {
        try (ZipFile zip = new ZipFile(apk)) {
            ZipEntry ksud = zip.getEntry(KSUD);
            if (ksud == null) return 0;
            try (InputStream in = zip.getInputStream(ksud)) {
                return SecManagerFitRule.uapiOf(in);
            }
        } catch (Exception e) {
            Slog.w(TAG, "UAPI of " + apk + " not read: " + e);
            return 0;
        }
    }

    /** The restore session ended. */
    void restored(String key, boolean ok) {
        if (ok) SystemProperties.set(RESTORED, key);
        tell(ok, true);
    }

    /** {@code done}: the ROM's manager is back; else the installed one does not fit ({@code wayBack}: ours would). */
    private void tell(boolean done, boolean wayBack) {
        try {
            String[] text = text();
            NotificationManager nm = mContext.getSystemService(NotificationManager.class);
            nm.createNotificationChannel(new NotificationChannel(TAG, "KernelSU", NotificationManager.IMPORTANCE_DEFAULT));
            String body = done ? text[1] : wayBack ? text[2] + " " + text[3] : text[2];
            Notification.Builder n = new Notification.Builder(mContext, TAG)
                    .setSmallIcon(android.R.drawable.stat_sys_warning)
                    .setContentTitle(text[0]).setContentText(body)
                    .setStyle(new Notification.BigTextStyle().bigText(body))
                    .setOnlyAlertOnce(true).setAutoCancel(true)
                    .setVisibility(Notification.VISIBILITY_SECRET);
            if (!done && wayBack) {
                n.setContentIntent(PendingIntent.getBroadcast(mContext, NOTICE,
                        new Intent(ACTION_RESTORE).setPackage(mContext.getPackageName()), PendingIntent.FLAG_IMMUTABLE));
            }
            nm.notify(TAG, NOTICE, n.build());
        } catch (Throwable t) {
            Slog.w(TAG, "notification not shown", t);
        }
    }

    /** Title, put back, does not fit, tap to put back. */
    private static String[] text() {
        switch (Locale.getDefault().getLanguage()) {
            case "ar": return new String[]{"مدير الروت",
                    "الإصدار الجديد لا يتوافق مع نواة هذا الروم. تمت استعادة الإصدار المتوافق مع الاحتفاظ بجميع أذونات الروت.",
                    "هذا الإصدار لا يتوافق مع النواة ولا يمكنه إدارة الروت. تم الاحتفاظ بأذونات الروت.",
                    "انقر لتثبيت الإصدار المتوافق."};
            case "de": return new String[]{"Root-Manager",
                    "Die neue Version passt nicht zum Kernel dieser ROM. Die passende Version ist wieder installiert, alle Root-Freigaben sind erhalten.",
                    "Diese Version passt nicht zum Kernel. Root lässt sich damit nicht verwalten, die Freigaben sind erhalten.",
                    "Tippen, um die passende Version zu installieren."};
            case "es": return new String[]{"Gestor de root",
                    "La nueva versión no es compatible con el kernel de esta ROM. Se ha restaurado la versión adecuada y se conservan todos los permisos de root.",
                    "Esta versión no es compatible con el kernel. No puede gestionar el root; los permisos se conservan.",
                    "Toca para instalar la versión adecuada."};
            case "fr": return new String[]{"Gestionnaire root",
                    "La nouvelle version n'est pas compatible avec le noyau de cette ROM. La version adaptée a été réinstallée et toutes les autorisations root sont conservées.",
                    "Cette version n'est pas compatible avec le noyau et ne peut pas gérer le root. Les autorisations root sont conservées.",
                    "Appuyez pour installer la version adaptée."};
            case "ja": return new String[]{"root 管理アプリ",
                    "新しいバージョンはこの ROM のカーネルに対応していません。対応するバージョンに戻しました。root 権限の許可はすべて保持されています。",
                    "このバージョンはカーネルに対応していないため、root を管理できません。root 権限の許可は保持されています。",
                    "タップすると対応するバージョンをインストールします。"};
            case "ru": return new String[]{"Менеджер root",
                    "Новая версия не подходит к ядру этой прошивки. Подходящая версия возвращена, все права root сохранены.",
                    "Эта версия не подходит к ядру и не может управлять root. Выданные права сохранены.",
                    "Нажмите, чтобы установить подходящую версию."};
            case "tr": return new String[]{"Root yöneticisi",
                    "Yeni sürüm bu ROM'un çekirdeğiyle uyumlu değil. Uyumlu sürüm geri yüklendi, tüm root izinleri korundu.",
                    "Bu sürüm çekirdekle uyumlu değil ve root'u yönetemez. Root izinleri korundu.",
                    "Uyumlu sürümü yüklemek için dokunun."};
            default: return new String[]{"Root manager",
                    "The new version does not fit this ROM's kernel. The matching version is back and all root grants are kept.",
                    "This version does not fit the kernel, so it cannot manage root. Your root grants are kept.",
                    "Tap to install the matching version."};
        }
    }

    /** Installs the installed APK(s) again, or with {@code restoreKey} the ROM's own manager over them. */
    private void reinstall(PackageManager pm, ApplicationInfo ai, String restoreKey) throws Exception {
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
        if (restoreKey != null) {
            // Older version over a newer one, data kept: PackageInstallerService allows it to the system uid
            PackageInstaller.SessionParams.class.getMethod("setRequestDowngrade", boolean.class).invoke(params, true);
        }
        int id = installer.createSession(params);
        boolean committed = false;
        try (PackageInstaller.Session session = installer.openSession(id)) {
            copy(session, "base.apk", restoreKey != null ? ROM_APK : new File(ai.sourceDir));
            if (restoreKey == null && ai.splitSourceDirs != null) {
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
            IntentSender sender = IntentSender.class.getConstructor(IIntentSender.class).newInstance(new Status(restoreKey != null ? this : null, restoreKey));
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
        private final SecManagerRepair mOwner;
        private final String mRestoreKey;

        Status(SecManagerRepair owner, String restoreKey) {     // not private: no synthetic accessor class
            mOwner = owner;
            mRestoreKey = restoreKey;
        }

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
                if (mOwner != null) mOwner.restored(mRestoreKey, status == PackageInstaller.STATUS_SUCCESS);
            } catch (Throwable t) {
                Slog.w(TAG, "result not read", t);
            }
        }
    }
}
