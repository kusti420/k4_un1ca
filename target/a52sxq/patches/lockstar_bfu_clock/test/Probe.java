// Appended to the real helper by lock_snapshot.py. The provider and handler are
// deterministic, and the JSON token registry only models immutable string answers.
class File extends java.io.File {
    static String denied;
    File(String s) { super(s); }
    File(java.io.File dir, String s) { super(dir, s); }
    @Override public boolean renameTo(java.io.File to) {
        return !getName().equals(denied) && super.renameTo(to);
    }
}
class Bundle extends LinkedHashMap<String, Object> {
    void putString(String k, String v) { put(k, v); }
    void putBoolean(String k, boolean v) { put(k, v); }
    void putInt(String k, int v) { put(k, v); }
    void putLong(String k, long v) { put(k, v); }
    void putFloat(String k, float v) { put(k, v); }
    void putDouble(String k, double v) { put(k, v); }
    void putStringArray(String k, String[] v) { put(k, v); }
    void putBundle(String k, Bundle v) { put(k, v); }
}
class Log {
    static void i(String k, String v) {}
    static void w(String k, String v, Throwable... ts) {}
}
class UserManager {
    static boolean unlocked = true;
    boolean isUserUnlocked() { return unlocked; }
}
class Context {
    UserManager getSystemService(Class<?> type) { return new UserManager(); }
    Context createDeviceProtectedStorageContext() { return this; }
    File getFilesDir() { return new File("."); }
}
class Application extends Context {
    String getPackageName() { return "com.android.systemui"; }
}
class ActivityThread {
    static Application currentApplication() { return new Application(); }
}
class SystemProperties {
    static int value = 1;
    static int getInt(String k, int d) { return value; }
}
class Process {
    static int THREAD_PRIORITY_BACKGROUND;
}
class HandlerThread {
    HandlerThread(String s, int p) {}
    void start() {}
    int getLooper() { return 0; }
}
class Handler {
    static Runnable pending;
    static boolean reject;
    Handler(int l) {}
    boolean postDelayed(Runnable task, long ms) {
        if (ms != 1000 || pending != null)
            throw new AssertionError();
        if (reject)
            return false;
        pending = task;
        return true;
    }
    static void flush() {
        if (pending != null) {
            Runnable r = pending;
            pending = null;
            r.run();
        }
    }
}
class AtomicFile {
    static boolean fail, silent;
    static Runnable during;
    File f;
    AtomicFile(File file) { f = file; }
    static int failures, attempts, writes;
    byte[] readFully() throws Exception {
        attempts++;
        if (failures > 0) {
            failures--;
            throw new java.io.IOException("snapshot read");
        }
        File backup = new File(f + ".bak");
        if (backup.exists() && !backup.renameTo(f)) throw new java.io.IOException("restore");
        return java.nio.file.Files.readAllBytes(f.toPath());
    }
    FileOutputStream startWrite() throws Exception {
        writes++;
        if (fail)
            throw new java.io.IOException();
        return new FileOutputStream(new File("pending"));
    }
    void finishWrite(FileOutputStream s) throws Exception {
        s.close();
        if (during != null) {
            Runnable r = during;
            during = null;
            r.run();
        }
        if (!silent && !new File("pending").renameTo(f))
            throw new java.io.IOException();
    }
    void failWrite(FileOutputStream s) {}
}
// Token stand-in for JSON. Only immutable strings in test answers.
class JSONObject {
    static Object NULL = new Object();
    static Map<String, JSONObject> registry = new LinkedHashMap<>();
    Map<String, Object> data = new LinkedHashMap<>();
    JSONObject() {}
    JSONObject(String token) { data = registry.get(token).data; }
    public String toString() {
        String t = data.toString();
        registry.put(t, this);
        return t;
    }
    JSONObject put(String k, Object v) {
        data.put(k, v);
        return this;
    }
    JSONObject getJSONObject(String k) { return (JSONObject) data.get(k); }
    JSONArray getJSONArray(String k) { return (JSONArray) data.get(k); }
    String getString(String k) { return (String) data.get(k); }
    int optInt(String k) { return (Integer) data.get(k); }
    int getInt(String k) { return optInt(k); }
    boolean getBoolean(String k) { return (Boolean) data.get(k); }
    Iterator<String> keys() { return data.keySet().iterator(); }
}
class JSONArray extends ArrayList<Object> {
    void put(Object x) { add(x); }
    int length() { return size(); }
    boolean isNull(int i) { return get(i) == JSONObject.NULL; }
    String getString(int i) { return (String) get(i); }
}
class ContentResolver {
    String value;
    int calls;
    Runnable afterRead;
    Bundle call(String a, String m, String arg, Bundle extras) {
        calls++;
        String captured = value;
        if (afterRead != null)
            afterRead.run();
        if (captured == null)
            return null;
        Bundle b = new Bundle();
        b.putString("clock", captured);
        return b;
    }
}
class Probe {
    static final String A = "com.samsung.systemui.lockstar.provider.LockScreenDataContent";
    static ContentResolver provider = new ContentResolver();
    static void require(boolean ok, String msg) {
        if (!ok)
            throw new AssertionError(msg);
    }
    static String read() {
        require(LockSnapshot.handles(A), "hook inactive");
        Bundle b = LockSnapshot.call(provider, A, "get", "item", null);
        return b == null ? null : (String) b.get("clock");
    }
    static void reboot() throws Exception {
        Handler.pending = null;
        for (java.lang.reflect.Field f : LockSnapshot.class.getDeclaredFields()) {
            if (!f.getName().startsWith("s") || java.lang.reflect.Modifier.isFinal(f.getModifiers()))
                continue;
            f.setAccessible(true);
            if (f.getType() == boolean.class)
                f.setBoolean(null, false);
            else if (f.getType() == int.class)
                f.setInt(null, 0);
            else if (f.getType() == long.class)
                f.setLong(null, 0);
            else
                f.set(null, null);
        }
        UserManager.unlocked = false;
        provider.value = "fallback";
    }
    static String items() {
        return (String) LockSnapshot.call(provider, A, "get", "items", null).get("clock");
    }
    static void coldLoad(String test) throws Exception {
        File file = new File("lockstar_snapshot.json");
        byte[] before = java.nio.file.Files.readAllBytes(file.toPath());
        int writes = AtomicFile.writes;
        reboot();
        boolean absent = test.equals("missing");
        boolean corrupt = test.equals("corrupt");
        boolean persistent = test.startsWith("denied");
        boolean delete = test.equals("deniedDelete");
        if (absent) require(file.delete(), "missing fixture");
        if (corrupt) java.nio.file.Files.write(file.toPath(), new byte[] {1, 2});
        if (test.equals("backup")) require(file.renameTo(new File(file + ".bak")), "backup fixture");
        if (test.equals("lockedRead")) {
            AtomicFile.failures = 1;
            require("fallback".equals(read()), "locked read failure");
            require("old".equals(read()), "locked read retry");
        }
        int attempts = AtomicFile.attempts;
        if (persistent || test.equals("coldRead")) AtomicFile.failures = persistent ? 100 : 1;
        UserManager.unlocked = true;
        provider.value = "new";
        require("new".equals(items()), "live items");
        if (delete) {
            provider.value = null;
            require(read() == null, "live deletion");
        }
        Handler.flush();
        if (persistent) {
            Handler.flush();
            require(Handler.pending == null, "unbounded cold retry");
            require(AtomicFile.writes == writes, "replaced unreadable file");
            require(Arrays.equals(before, java.nio.file.Files.readAllBytes(file.toPath())), "disk changed");
            require(AtomicFile.attempts > attempts, "fault absent");
            AtomicFile.failures = 0;
            provider.value = delete ? "new" : "latest";
            require(provider.value.equals(items()), "later edit");
            Handler.flush();
        }
        require(AtomicFile.failures == 0, "missing fault");
        require(Handler.pending == null, "write outstanding");
        reboot();
        String a = read(), b = items();
        require((absent || corrupt || delete ? "fallback" : "old").equals(a), "unexpected original " + a);
        require((persistent && !delete ? "latest" : "new").equals(b), "unexpected update " + b);
        System.out.println(test + " BFU=" + a + "/" + b);
    }
    static void legacy(String test) throws Exception {
        File base = new File("lockstar_snapshot.json");
        File old = new File("k4_" + base);
        File backup = new File(old + ".bak");
        if (test.equals("legacyConflict") || test.equals("legacyCurrentBackup")) {
            if (test.equals("legacyCurrentBackup"))
                require(base.renameTo(new File(base + ".bak")), "current backup fixture");
            java.nio.file.Files.writeString(backup.toPath(), "stale");
            java.nio.file.Files.writeString(old.toPath(), "obsolete");
            reboot();
            require("old".equals(read()), "legacy companion replaced current snapshot");
            return;
        }
        if (test.equals("legacyStageConflict")) {
            require(base.renameTo(old), "legacy base fixture");
            File stage = new File(old + ".new");
            java.nio.file.Files.writeString(stage.toPath(), "uncommitted");
            File.denied = stage.getName();
            reboot();
            require("old".equals(read()), "staging failure blocked committed base");
            require(base.isFile() && !old.exists(), "committed base not retired");
            return;
        }
        boolean pair = test.equals("legacyPair");
        boolean staged = test.equals("legacy.new");
        String suffix = pair ? ".bak" : test.substring("legacy".length());
        File source = new File(old + suffix);
        require(base.renameTo(source), "legacy fixture");
        if (pair) java.nio.file.Files.writeString(old.toPath(), "interrupted");
        byte[] before = java.nio.file.Files.readAllBytes(source.toPath());
        int writes = AtomicFile.writes;
        reboot();
        File.denied = source.getName();
        require("fallback".equals(read()), "unavailable snapshot should fall back");
        require(source.isFile() && Arrays.equals(before, java.nio.file.Files.readAllBytes(source.toPath())),
                "failed move lost " + suffix);
        UserManager.unlocked = true;
        provider.value = "fresh";
        require("fresh".equals(items()), "live edit");
        Handler.flush();
        require(AtomicFile.writes == writes && source.isFile(), "replaced pending snapshot");
        File.denied = null;
        Handler.flush();
        require(!source.exists(), "migration did not retry");
        reboot();
        require((staged ? "fallback" : "old").equals(read()), "wrong committed record");
        require("fresh".equals(items()), "lost deferred edit");
        System.out.println(test + " pending, retry and later edit passed");
    }
    public static void main(String[] args) throws Exception {
        String test = args[0];
        require(!LockSnapshot.handles("other"), "authority");
        SystemProperties.value = 0;
        require(!LockSnapshot.handles(A), "off");
        SystemProperties.value = 1;
        require(LockSnapshot.key(1, "post", "item", null) == null, "write interception");
        require(LockSnapshot.key(1, "lock-star-get", "lock_star_enabled", null) == null, "mode1");
        require(LockSnapshot.key(2, "lock-star-get", "lock_star_enabled", null) != null, "mode2");
        provider.value = "old";
        require(read().equals("old"), "live");
        Handler.flush();
        if (test.startsWith("legacy")) {
            legacy(test);
            return;
        }
        if (Arrays.asList("coldRead", "lockedRead", "denied", "deniedDelete", "missing", "corrupt", "backup").contains(test)) {
            coldLoad(test);
            return;
        }
        String expected = test.startsWith("null") ? "fallback" : "new";
        if (test.equals("interrupted") || test.equals("older"))
            expected = "old";
        if (Arrays.asList("race", "nullrace", "older", "unrelated", "newerthrows").contains(test)) {
            String first = test.endsWith("race") ? "old" : "new";
            provider.value = first;
            provider.afterRead = () -> {
                provider.afterRead = null;
                provider.value = test.equals("nullrace") ? null : test.equals("race") ? "new" : "old";
                java.util.concurrent.FutureTask<String> other = new java.util.concurrent.FutureTask<>(() -> {
                    if (test.equals("unrelated")) {
                        return (String) LockSnapshot.call(provider, A, "get", "items", null).get("clock");
                    }
                    if (test.equals("newerthrows")) {
                        provider.afterRead = () -> {
                            throw new IllegalArgumentException("provider");
                        };
                        try {
                            read();
                            throw new AssertionError("provider exception swallowed");
                        } catch (IllegalArgumentException ex) {
                            require("provider".equals(ex.getMessage()), "exception");
                        } finally {
                            provider.afterRead = null;
                        }
                        return "old";
                    }
                    return read();
                });
                new Thread(other).start();
                try {
                    require(java.util.Objects.equals(
                                provider.value, other.get(3, java.util.concurrent.TimeUnit.SECONDS)),
                        "concurrent live");
                } catch (Exception e) {
                    throw new AssertionError(e);
                }
            };
            require(read().equals(first), "older live answer changed");
        } else {
            Handler.reject = test.equals("rejected");
            provider.value = test.startsWith("null") ? null : "new";
            require(java.util.Objects.equals(read(), provider.value), "second read");
            Handler.reject = false;
        }
        if (Arrays.asList("io", "nullio", "changed", "retry", "exhausted").contains(test)) {
            AtomicFile.fail = true;
            Handler.flush();
            if (test.equals("exhausted")) {
                require(Handler.pending != null, "missing retry");
                Handler.flush();
                require(Handler.pending == null, "unbounded retry");
            }
            AtomicFile.fail = false;
            if (test.equals("changed")) {
                provider.value = "different";
                read();
                provider.value = "new";
            }
            if (!test.equals("retry"))
                require(java.util.Objects.equals(provider.value, read()), "repeat after recovery");
        }
        if (test.equals("rejected"))
            read();
        if (test.equals("silent")) {
            AtomicFile.silent = true;
            Handler.flush();
            AtomicFile.silent = false;
        }
        if (test.equals("during")) {
            expected = "final";
            AtomicFile.during = () -> {
                provider.value = "final";
                read();
            };
            Handler.flush();
        }
        // The existing one-second window before the first write is deliberately asynchronous.
        if (!test.equals("interrupted"))
            Handler.flush();
        int calls = provider.calls;
        reboot();
        String got = read();
        require(provider.calls == calls + ("fallback".equals(got) ? 1 : 0), "unexpected fallback path");
        UserManager.unlocked = true;
        provider.value = "live";
        require("live".equals(read()), "unlock");
        System.out.println(test + " BFU=" + got + " expected=" + expected + " unlocked=live");
        if (!expected.equals(got))
            System.exit(3);
    }
}
