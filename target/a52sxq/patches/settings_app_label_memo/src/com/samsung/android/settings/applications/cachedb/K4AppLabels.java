package com.samsung.android.settings.applications.cachedb;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.LocaleList;
import android.os.SystemProperties;
import android.util.Log;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;

/**
 * Names of the installed apps, kept from one rebuild of Samsung's app list cache to the next.
 *
 * AppListCacheIndexingManager empties and refills its table after every boot, and reads the name of every installed app
 * out of that app's APK for it. A name is taken from the last run instead while everything it is made from is the same:
 * ROM build, languages, and for the app its files, version, label resource and overlays. Anything else, or anything that
 * cannot be read, asks the package manager as before. The table itself is still rebuilt in full.
 *
 * One instance per run, used on the one thread of the manager's executor. The locale receiver runs in another process
 * (:remote), so the file is replaced by a rename and never changed in place.
 */
public final class K4AppLabels {
    private static final String TAG = "K4AppLabels";
    private static final String FILE = "k4_app_labels";
    private static final int VERSION = 1;
    private static final int MAX = 20000;

    private final File mFile;
    /** Null while names may come from a device policy (Knox app rename): nothing is reused or stored then. */
    private final String mHead;
    /** Package to {key, name} of the last run and of this one. */
    private final Map<String, String[]> mOld = new HashMap<>();
    private final Map<String, String[]> mNew = new HashMap<>();
    private int mReused;

    private static K4AppLabels sRun;

    private K4AppLabels(Context c) {
        mFile = new File(c.getFilesDir(), FILE);
        mHead = SystemProperties.getBoolean("sys.knox.app_name_change", false) ? null
                : Build.DISPLAY + "|" + Build.VERSION.INCREMENTAL + "|" + LocaleList.getDefault().toLanguageTags();
        if (mHead != null) read();
    }

    /** Before the first app of a run. */
    public static void begin(Context c) {
        sRun = null;
        try {
            sRun = new K4AppLabels(c);
        } catch (RuntimeException e) {
            Log.w(TAG, "off for this run: " + e);
        }
    }

    /** In place of ApplicationInfo.loadLabel(). */
    public static CharSequence label(ApplicationInfo ai, PackageManager pm) {
        K4AppLabels r = sRun;
        String key = r != null && r.mHead != null ? key(ai) : null;
        if (key == null) return ai.loadLabel(pm);
        String[] old = r.mOld.get(ai.packageName);
        if (old != null && old[0].equals(key)) {
            r.mReused++;
            r.mNew.put(ai.packageName, old);
            return old[1];
        }
        CharSequence name = ai.loadLabel(pm);
        // the package name is also what a failed read gives back
        if (name != null && !name.toString().equals(ai.packageName)) {
            r.mNew.put(ai.packageName, new String[] {key, name.toString()});
        }
        return name;
    }

    /** After the last app of a run that was not cancelled. */
    public static void end() {
        K4AppLabels r = sRun;
        sRun = null;
        if (r == null || r.mHead == null) return;
        Log.i(TAG, r.mReused + " names kept, " + (r.mNew.size() - r.mReused) + " read");
        if (r.mReused != r.mNew.size() || r.mNew.size() != r.mOld.size()) r.write();
    }

    /** Everything ApplicationInfo.loadLabel() depends on besides mHead, or null for an app that has to be asked. */
    private static String key(ApplicationInfo ai) {
        if (ai.packageName == null || ai.sourceDir == null || ai.labelRes == 0 || ai.nonLocalizedLabel != null) return null;
        StringBuilder b = new StringBuilder(160);
        b.append(ai.labelRes).append('|').append(ai.longVersionCode);
        if (!file(b, ai.sourceDir)) return null;
        if (ai.splitSourceDirs != null) {
            for (String s : ai.splitSourceDirs) if (!file(b, s)) return null;
        }
        return b.append('|').append(Arrays.toString(ai.resourceDirs)).append('|')
                .append(Arrays.toString(ai.overlayPaths)).toString();
    }

    private static boolean file(StringBuilder b, String path) {
        File f = new File(path);
        long time = f.lastModified();
        if (time == 0) return false;
        b.append('|').append(path).append(',').append(time).append(',').append(f.length());
        return true;
    }

    private void read() {
        if (!mFile.exists()) return;
        try (DataInputStream in = new DataInputStream(new BufferedInputStream(new FileInputStream(mFile), 32768))) {
            if (in.readInt() != VERSION || !in.readUTF().equals(mHead)) return;
            int n = in.readInt();
            if (n < 0 || n > MAX) return;
            for (int i = 0; i < n; i++) mOld.put(in.readUTF(), new String[] {in.readUTF(), in.readUTF()});
            if (in.readInt() != ~n) mOld.clear();
        } catch (Exception e) {
            mOld.clear();
            Log.w(TAG, "names not read: " + e);
        }
    }

    private void write() {
        File tmp = new File(mFile.getPath() + "." + android.os.Process.myPid());
        try {
            try (FileOutputStream raw = new FileOutputStream(tmp);
                    DataOutputStream out = new DataOutputStream(new BufferedOutputStream(raw, 32768))) {
                out.writeInt(VERSION);
                out.writeUTF(mHead);
                out.writeInt(mNew.size());
                for (Map.Entry<String, String[]> e : mNew.entrySet()) {
                    out.writeUTF(e.getKey());
                    out.writeUTF(e.getValue()[0]);
                    out.writeUTF(e.getValue()[1]);
                }
                out.writeInt(~mNew.size());
                out.flush();
                raw.getFD().sync();
            }
            if (!tmp.renameTo(mFile)) throw new java.io.IOException("rename");
        } catch (Exception e) {
            tmp.delete();
            Log.w(TAG, "names not kept: " + e);
        }
    }
}
