package org.ichthys.cause;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FilterInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Reads the crash records Android has just written and says their cause. Only called on the threads that store those records. */
public final class Dump {
    private static final int MAX_BYTES = 6_000_000, MAX_HOPS = 12;

    /** Apart, so that Dump has no static initializer: one that fails (no memory) throws at the call, outside entry()'s try, and for good. */
    private static final class P {
        static final Pattern THREAD = Pattern.compile("^\"(.*)\" (?:daemon )?prio=\\d+ tid=(\\d+) (\\w+)");
        static final Pattern LOCK = Pattern.compile("^\\s*- waiting to lock <[^>]*> \\(a ([^)]*)\\)(?: held by thread (\\d+))?");
        static final Pattern FRAME = Pattern.compile("^\\s*at ([\\w.$]+)\\.([\\w$<>-]+)\\(");
        static final Pattern MS = Pattern.compile("(\\d+) ?ms\\b");
        static final Pattern BLOCKED = Pattern.compile("Blocked in (monitor|handler)(?: ([\\w.$]+))? on [^,(]*\\(([^()]+)\\)(?: for (\\d+)s)?");
        static final Pattern PLUMBING = Pattern.compile("^(?:java|javax|kotlin|kotlinx|dalvik|sun|jdk|libcore)\\..*|^android\\.os\\.(?:BinderProxy|MessageQueue|Looper|Handler|HandlerThread|Parcel).*|^com\\.android\\.internal\\.os\\..*|^android\\.app\\.ActivityThread.*");
        static final Pattern THROWN = Pattern.compile("^(?:Caused by: )?((?:[\\w$]+\\.)+[\\w$]+)(?::.*)?$");
        static final Pattern WHO = Pattern.compile("^(?:Cmdline: .*\\n)?(?:.*\\n){0,40}?pid: \\d+, (?:ppid: \\d+, )?tid: \\d+, name: (.*?)\\s+>>> (.*?) <<<", Pattern.MULTILINE);
        static final Pattern SIGNAL = Pattern.compile("^signal \\d+ \\(([^)]*)\\)", Pattern.MULTILINE);
        static final Pattern ABORT = Pattern.compile("^Abort message: '([^\\n]*?)'?$", Pattern.MULTILINE);
        static final Pattern NATIVE = Pattern.compile("^\\s+#\\d+ pc [0-9a-f]+\\s+(\\S+)(?: \\(offset 0x[0-9a-f]+\\))?(?: \\(([^\\n]*?)\\+\\d+\\))?", Pattern.MULTILINE);
        static final Pattern RUNTIME = Pattern.compile(".*/(?:libc|libc\\+\\+|libart|libbase|liblog|libutils|linker64|linker|libdl|libclang_rt[^/]*)\\.?(?:so)?$");
        static long budgetNs = 500_000_000L;
    }

    /** Ends a huge or slow dump early, also inside one endless line: the watchdog waits 2 s for the whole record, then restarts without it. */
    private static final class Cut extends FilterInputStream {
        private int left = MAX_BYTES; private final long start = System.nanoTime();
        Cut(File f) throws IOException { super(new FileInputStream(f)); }
        @Override public int read(byte[] b, int off, int len) throws IOException {
            if (left <= 0 || System.nanoTime() - start >= P.budgetNs) return -1;
            int n = super.read(b, off, Math.min(len, left)); left -= Math.max(n, 0); return n;
        }
    }

    private static final class T {
        String name, state, lock; int holder = -1; boolean binder, idle; final ArrayList<String[]> frames = new ArrayList<>();
        String place() {
            for (String[] f : frames) if (!P.PLUMBING.matcher(f[0]).matches()) return f[0].substring(f[0].lastIndexOf('.') + 1) + "." + f[1];
            return null;
        }
    }

    private Dump() {}

    /** @param tag DropBox tag, @param text the entry so far, @param file thread dump or null. The line is added to the entry: that one survives a restart. */
    public static void entry(String tag, StringBuilder text, File file) {
        try {
            String l = null;
            if (tag.endsWith("_anr")) l = anr(text, file);
            else if (tag.endsWith("_watchdog") && !tag.endsWith("_pre_watchdog")) l = watchdog(text, file);
            else if (tag.endsWith("_crash") && !tag.endsWith("_native_crash")) l = crash(text);
            if (l != null) text.append('\n').append(l).append('\n');
        } catch (Throwable t) { /* the record itself matters more */ }
    }

    private static String header(StringBuilder text, String key) {
        String head = text.substring(0, Math.min(text.length(), 8192));
        int a = head.startsWith(key) ? 0 : head.indexOf("\n" + key);
        if (a < 0) return null;
        a = head.indexOf(key, a) + key.length();
        int e = head.indexOf('\n', a);
        return head.substring(a, e < 0 ? head.length() : e).trim();
    }

    private static HashMap<Integer, T> threads(File file, String process) throws Exception {
        HashMap<Integer, T> all = new HashMap<>();
        if (file == null) return all;
        T t = null; boolean mine = false;
        try (BufferedReader r = new BufferedReader(new InputStreamReader(new Cut(file), StandardCharsets.UTF_8), 65536)) {
            for (String l; (l = r.readLine()) != null; ) {
                if (l.startsWith("Cmd line: ")) { mine = l.substring(10).trim().equals(process); continue; }
                if (!mine) continue;
                if (l.startsWith("----- end ")) { if (!all.isEmpty()) break; mine = false; continue; }
                if (l.isEmpty()) { t = null; continue; }
                Matcher m;
                if (l.charAt(0) == '"') {
                    m = P.THREAD.matcher(l); t = null;
                    if (m.find()) { t = new T(); t.name = name(m.group(1)); t.state = m.group(3); all.put(Integer.parseInt(m.group(2)), t); }
                } else if (t != null && l.contains("- waiting to lock")) {
                    m = P.LOCK.matcher(l);
                    if (m.find()) { t.lock = m.group(1); if (m.group(2) != null) t.holder = Integer.parseInt(m.group(2)); }
                } else if (t != null && t.frames.size() < 40) {
                    m = P.FRAME.matcher(l);
                    if (m.find()) {
                        String c = m.group(1);
                        if (t.frames.isEmpty() && c.equals("android.os.MessageQueue")) t.idle = true;
                        if (c.equals("android.os.BinderProxy")) t.binder = true;
                        t.frames.add(new String[] {c, m.group(2)});
                    }
                }
            }
        }
        return all;
    }

    /** Thread names of libraries may carry a host name behind the library's own word. */
    private static String name(String n) { return n.startsWith("OkHttp") ? "OkHttp" : n.contains("://") ? "unknown" : n; }

    private static String at(T t) { String p = t.place(); return p == null ? t.name : t.name + "(" + p + ")"; }

    private static String join(ArrayList<String> hops) {
        String s = String.join(">", hops);
        while (s.length() > 116 && hops.size() > 1) { hops.remove(0); s = "..>" + String.join(">", hops); } // the end is the cause
        return s;
    }

    /** result[0] what the thread was doing, result[1] whom it waited for, to the end of the chain. */
    private static String[] follow(HashMap<Integer, T> all, int start) {
        T t = all.get(start);
        if (t == null) return new String[] {"unknown", "unknown"};
        ArrayList<String> hops = new ArrayList<>(); HashSet<Integer> seen = new HashSet<>(); seen.add(start);
        String got = t.lock != null ? "blocked_on_lock:" + t.lock.substring(t.lock.lastIndexOf('.') + 1) : t.binder ? "waits_for_binder_answer"
                : t.idle ? "idle_when_dumped" : t.place() != null ? t.state.toLowerCase(java.util.Locale.ROOT) + "_in:" + t.place() : "unknown";
        while (t.lock != null && hops.size() < MAX_HOPS) {
            T next = all.get(t.holder);
            if (next == null) { hops.add("unknown"); return new String[] {got, join(hops)}; }
            hops.add(at(next)); t = next;
            if (!seen.add(t == null ? -1 : idOf(all, t))) { hops.add("deadlock"); return new String[] {got, join(hops)}; }
        }
        if (t.binder) { String p = t.place(); hops.add("binder:" + (p == null ? "unknown" : p.replace("$Stub$Proxy", ""))); }
        return new String[] {got, hops.isEmpty() ? (got.equals("unknown") ? "unknown" : "none") : join(hops)};
    }

    private static int idOf(HashMap<Integer, T> all, T t) {
        for (HashMap.Entry<Integer, T> e : all.entrySet()) if (e.getValue() == t) return e.getKey();
        return -1;
    }

    private static String anr(StringBuilder text, File file) throws Exception {
        String process = header(text, "Process: "), subject = header(text, "Subject: ");
        if (process == null) return null;
        if (subject == null) subject = "";
        String want = subject.startsWith("Input dispatching") ? "input_handled" : subject.startsWith("Broadcast of") ? "broadcast_done"
                : subject.startsWith("executing service") ? "service_call_done" : subject.contains("startForeground") ? "startForeground_called"
                : subject.contains("complete startup") ? "startup_done" : "main_thread_answer";
        HashMap<Integer, T> all = threads(file, process);
        String[] r = follow(all, 1);
        Matcher m = P.MS.matcher(subject); long since = m.find() ? Long.parseLong(m.group(1)) : -1;
        return Cause.say("anr", process + "/main", want, r[0], r[1], since, null, "cause_line");
    }

    private static String watchdog(StringBuilder text, File file) throws Exception {
        String subject = header(text, "Subject: ");
        if (subject == null) return null;
        HashMap<Integer, T> all = threads(file, "system_server");
        Matcher m = P.BLOCKED.matcher(subject); String[] best = null; int rank = -1; String thread = "unknown", want = "watchdog_answer"; long since = -1;
        while (m.find()) {
            int id = -1;
            for (HashMap.Entry<Integer, T> e : all.entrySet()) if (e.getValue().name.equals(m.group(3))) id = e.getKey();
            String[] r = follow(all, id);
            int k = !r[1].equals("unknown") && !r[1].equals("none") ? 2 : r[0].startsWith("blocked_") ? 1 : 0; // idle by now says less than blocked
            if (k <= rank) continue;
            rank = k; best = r; thread = m.group(3); since = m.group(4) == null ? -1 : Long.parseLong(m.group(4)) * 1000;
            want = m.group(1) + (m.group(2) == null ? "" : ":" + m.group(2).substring(m.group(2).lastIndexOf('.') + 1)) + "_answer";
        }
        if (best == null) best = new String[] {"unknown", "unknown"};
        return Cause.say("watchdog", "system_server/" + thread, want, best[0], best[1], since, null, "cause_line");
    }

    /** The root exception's class and the first place outside the runtime. Its message is left out: it can hold personal data. */
    private static String crash(StringBuilder text) {
        String process = header(text, "Process: "), thrown = null, place = null; boolean body = false, cause = false;
        if (process == null) return null;
        for (String l : text.substring(0, Math.min(text.length(), 200_000)).split("\n")) {
            if (l.isEmpty()) { body = true; continue; }
            if (!body) continue;
            boolean root = l.startsWith("Caused by: ");
            Matcher m = l.charAt(0) == '\t' || l.charAt(0) == ' ' ? null : P.THROWN.matcher(l);
            if (m != null && (thrown == null || root) && m.find()) { thrown = m.group(1); place = null; cause = true; continue; }
            if (cause && place == null && (m = P.FRAME.matcher(l)).find() && !P.PLUMBING.matcher(m.group(1)).matches()) place = m.group(1).substring(m.group(1).lastIndexOf('.') + 1) + "." + m.group(2);
        }
        if (thrown == null) return null;
        return Cause.say("crash", process + "/" + (place == null ? "unknown" : place), "no_exception", thrown.substring(thrown.lastIndexOf('.') + 1), "none", -1, null, "cause_line");
    }


    /** Without the parameters: "A::(anonymous namespace)::b(int, char*) (.cfi)" is "A::b". */
    private static String function(String f) {
        f = f.replace("(anonymous namespace)::", ""); int a = f.indexOf('(', 1);
        return a < 0 || f.startsWith("operator()", Math.max(0, a - 8)) ? f : f.substring(0, a);
    }

    /** A finished text tombstone. The proto copy of the same crash (.pb) and unfinished files are skipped. */
    public static void tombstone(File file) {
        try {
            if (!file.getName().matches("tombstone_\\d+")) return;
            if (Math.abs(System.currentTimeMillis() - file.lastModified()) > 120_000) return; // at boot Android hands over every old tombstone again
            byte[] b = new byte[65536]; int n = 0;
            try (FileInputStream in = new FileInputStream(file)) { for (int k; n < b.length && (k = in.read(b, n, b.length - n)) > 0; ) n += k; }
            String s = new String(b, 0, n, StandardCharsets.UTF_8);
            int other = s.indexOf("--- --- ---"); if (other > 0) s = s.substring(0, other);
            Matcher who = P.WHO.matcher(s), sig = P.SIGNAL.matcher(s), abort = P.ABORT.matcher(s), f = P.NATIVE.matcher(s);
            if (!who.find() || !sig.find() || sig.group(1).contains("debuggerd")) return; // a dump somebody asked for is no crash
            String place = null;
            while (f.find()) if (!P.RUNTIME.matcher(f.group(1)).matches()) {
                place = f.group(1).substring(f.group(1).lastIndexOf('/') + 1) + (f.group(2) == null ? "" : "(" + function(f.group(2)) + ")"); break;
            }
            String p = who.group(2).trim(); p = p.startsWith("/") ? p.substring(p.lastIndexOf('/') + 1) : p;
            if (place == null) place = "unknown";
            String step = p + "/" + name(who.group(1)) + "/" + place;
            if (step.length() > 120) step = p + "/" + place; // the function says more than the thread and would be cut off
            Cause.say("native_crash", step, "running",
                    sig.group(1) + (abort.find() ? ":" + abort.group(1) : ""), "unknown", -1, null, "cause_line");
        } catch (Throwable t) { /* see entry() */ }
    }
}
