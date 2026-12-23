package com.samsung.android.settings.extended.ui;

import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.content.Context;

import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * anr.txt: what the newest SystemUI and Settings ANR of the last day was stuck on, from the trace
 * Android keeps with the exit record. Nothing of the trace is copied: every line written here is
 * rebuilt from parts that match an allowlist.
 */
final class K4Anr {
    private static final long DAY_MS = 86400000L, CLOCK_SLACK_MS = 300000L;
    static final int MAX_INPUT = 4 << 20;      // decompressed bytes read per trace
    static final int MAX_LINE = 1000;          // longer lines are skipped
    static final int MAX_THREADS = 500;
    static final int MAX_FRAMES = 48;          // per thread, Java and native together
    static final int MAX_LOCKS = 32;           // lock lines per thread
    static final int MAX_CHAIN = 8;            // main and the lock holders behind it
    static final int MAX_SECTION = 12000;      // characters per app

    private static final String OURS =
            "(android|androidx|com[.]android|com[.]samsung|com[.]sec|com[.]google|com[.]qualcomm|vendor[.]qti|"
            + "java|javax|kotlin|kotlinx|dagger|dalvik|libcore|sun)[.]";
    private static final Pattern SYSTEM_NAME = Pattern.compile(OURS + ".*");
    private static final Pattern PRIMITIVE = Pattern.compile("(boolean|byte|char|short|int|long|float|double)(\\[\\]){1,3}");
    private static final Pattern HEADER = Pattern.compile(
            "\"(.*)\" (?:daemon )?prio=-?[0-9]{1,3} (?:tid=([0-9]{1,6}) ([A-Za-z]{1,48})(?: .*)?|[(]not attached[)])");
    private static final Pattern STATE = Pattern.compile(
            "Terminated|Runnable|TimedWaiting|Sleeping|Blocked|Native|Suspended|Starting|Waiting(For[A-Za-z]{1,40}|PerformingGc)?");
    private static final Pattern THREAD_NAME = Pattern.compile(
            "main|RenderThread|Signal Catcher|FinalizerDaemon|FinalizerWatchdogDaemon|ReferenceQueueDaemon|HeapTaskDaemon|"
            + "Profile Saver|android[.](ui|bg|io|fg|display|anim)|wmshell[.](main|anim|splashscreen)|queued-work-looper|"
            + "(binder|Binder|HwBinder):[0-9]{1,7}_[0-9A-F]{1,3}|Jit thread pool worker thread [0-9]{1,2}|"
            + "(Thread-|SystemUIBg-|arch_disk_io_|hwuiTask|AsyncTask #|DefaultDispatcher-worker-)[0-9]{1,3}|"
            + "pool-[0-9]{1,3}-thread-[0-9]{1,3}");
    private static final Pattern FRAME = Pattern.compile(
            " +at ([A-Za-z0-9_$<>-]+(?:[.][A-Za-z0-9_$<>-]+)+)[(]"
            + "([A-Za-z0-9_$-]{1,120}[.](?:java|kt):[0-9]{1,6}|Native method|"
            + "(?:Unknown Source|unavailable|SourceFile|[DR]8[$][$]SyntheticClass|r8-map-id-[0-9a-f]{1,64})?(?::[0-9]{1,6})?)[)]");
    private static final Pattern LOCK = Pattern.compile(
            " +- (waiting to lock|waiting on|locked|sleeping on) <(0x[0-9a-f]{1,16})> "
            + "[(]a ([A-Za-z0-9_$.\\[\\]]{1,200})(?:<([A-Za-z0-9_$.\\[\\]]{1,200})>)?[)](?: held by thread ([0-9]{1,6}))?");
    private static final Pattern NATIVE = Pattern.compile(
            " +(?:native: )?#([0-9]{1,3}) pc ([0-9a-f]{1,16}) +([^ ]{1,300})(.*)");
    private static final Pattern SYMBOL = Pattern.compile(
            "[(]([A-Za-z_][A-Za-z0-9_:$~]{0,150})(?:[(][^()]{0,200}[)](?: const)?)?[+]([0-9]{1,9})[)]");
    private static final Pattern LIBRARY = Pattern.compile(
            "/(?:system|system_ext|apex|vendor|product)/(?:[^ ]*/)?"
            + "([A-Za-z0-9_.@+-]{1,80}[.](?:so|oat|odex|vdex|jar)|app_process(?:32|64))");
    /** The fixed wording of Android's ANR reasons, and our two packages. */
    private static final Pattern REASON = Pattern.compile(
            "(?<![A-Za-z0-9_.])(?:user request after error|bg anr|anr|Input dispatching timed out|"
            + "Application does not have a focused window|is not responding|Waited [0-9]{1,7} ?ms|MotionEvent|KeyEvent|"
            + "FocusEvent|executing service|Broadcast of Intent|ContentProvider not responding|"
            + "Context[.]startForegroundService[(][)] did not then call Service[.]startForeground[(][)]|"
            + "com[.]android[.]systemui|com[.]android[.]settings)(?![A-Za-z0-9_]|[.][A-Za-z0-9_])");

    private static final class Frames {
        final String name;
        final int tid;            // -1 for a thread the runtime has not attached
        final String state;
        final List<String> lines = new ArrayList<>();
        int frames, locks, holder = -1;
        boolean cut, transact;
        String binderCall;

        Frames(String name, int tid, String state) {
            this.name = name;
            this.tid = tid;
            this.state = state;
        }
    }

    private static final class Trace {
        final Map<Integer, Frames> byTid = new HashMap<>();
        Frames main;
        boolean inputCut, linesCut, threadsCut, readError;
    }

    private K4Anr() {}

    static String report(Context c) {
        StringBuilder out = new StringBuilder("K4ANR v1\n");
        section(out, c, "systemui", "com.android.systemui");
        section(out, c, "settings", c.getPackageName());
        return out.toString();
    }

    private static void section(StringBuilder out, Context c, String label, String host) {
        out.append('[').append(label).append("]\n");
        ApplicationExitInfo newest = null;
        try {
            long now = System.currentTimeMillis();
            for (ApplicationExitInfo exit : c.getSystemService(ActivityManager.class)
                    .getHistoricalProcessExitReasons(host, 0, 0)) {
                long time = exit.getTimestamp();
                if (exit.getReason() == ApplicationExitInfo.REASON_ANR && K4Exits.helper(exit, host) == null
                        && now - time <= DAY_MS && time - now <= CLOCK_SLACK_MS
                        && (newest == null || time > newest.getTimestamp())) newest = exit;
            }
        } catch (SecurityException denied) {
            out.append("status=no_permission\n");
            return;
        } catch (RuntimeException | LinkageError failure) {
            out.append("status=history_unavailable\n");
            return;
        }
        if (newest == null) {
            out.append("status=no_anr_in_24h\n");
            return;
        }
        out.append("status=anr\n");
        try {
            out.append("time_utc=").append(Instant.ofEpochSecond(newest.getTimestamp() / 1000)).append('\n');
            out.append("reason=").append(reason(newest.getDescription())).append('\n');
        } catch (RuntimeException | LinkageError failure) {
            out.append("reason=unavailable\n");
        }
        try (InputStream in = newest.getTraceInputStream()) {
            if (in == null) out.append("trace=none_kept\n");
            else write(out, parse(in));
        } catch (SecurityException denied) {
            out.append("trace=no_permission\n");
        } catch (IOException | RuntimeException | LinkageError failure) {
            out.append("trace=unreadable\n");
        }
    }

    static String reason(String text) {
        if (text == null || text.isEmpty()) return "none";
        String input = text.length() > 600 ? text.substring(0, 600) : text;
        StringBuilder kept = new StringBuilder();
        Matcher match = REASON.matcher(input);
        int end = 0;
        while (match.find()) {
            gap(kept, input.substring(end, match.start()));
            kept.append(match.group());
            end = match.end();
        }
        gap(kept, input.substring(end));
        if (text.length() > 600) kept.append(" (cut)");
        return kept.toString();
    }

    /** Text between two known phrases: punctuation stays, anything with a letter or digit goes. */
    private static void gap(StringBuilder out, String gap) {
        for (int i = 0; i < gap.length(); i++) {
            if (Character.isLetterOrDigit(gap.charAt(i))) {
                if (gap.startsWith(" ")) out.append(' ');
                out.append("[removed]");
                if (gap.endsWith(" ")) out.append(' ');
                return;
            }
        }
        for (int i = 0; i < gap.length(); i++) if (" :(),.".indexOf(gap.charAt(i)) >= 0) out.append(gap.charAt(i));
    }

    private static Trace parse(InputStream in) {
        Trace trace = new Trace();
        byte[] buffer = new byte[8192];
        StringBuilder line = new StringBuilder();
        Frames thread = null;
        boolean tooLong = false, ended = false;
        int total = 0, threads = 0;
        try {
            while (!ended) {
                int count = in.read(buffer, 0, Math.min(buffer.length, MAX_INPUT - total + 1));
                if (count < 0) break;
                if (total + count > MAX_INPUT) {
                    trace.inputCut = true;
                    count = MAX_INPUT - total;
                    ended = true;
                }
                total += count;
                for (int i = 0; i < count; i++) {
                    char ch = (char) (buffer[i] & 0xff);
                    if (ch != '\n') {
                        if (line.length() < MAX_LINE) line.append(ch); else tooLong = true;
                        continue;
                    }
                    String text = line.toString();
                    line.setLength(0);
                    if (tooLong) {
                        tooLong = false;
                        trace.linesCut = true;
                        continue;
                    }
                    // One process only: the record's own dump ends here.
                    if (text.startsWith("----- end ")) return trace;
                    if (text.isEmpty()) {
                        thread = null;
                    } else if (text.charAt(0) == '"') {
                        Matcher header = HEADER.matcher(text);
                        thread = null;
                        if (!header.matches()) continue;
                        if (threads == MAX_THREADS) {
                            trace.threadsCut = true;
                            continue;
                        }
                        threads++;
                        String raw = header.group(1), state = header.group(3);
                        int tid = header.group(2) == null ? -1 : Integer.parseInt(header.group(2));
                        thread = new Frames(THREAD_NAME.matcher(raw).matches() ? raw : "other-thread", tid,
                                state == null ? "not_attached" : STATE.matcher(state).matches() ? state : "unknown");
                        if (tid >= 0) trace.byTid.putIfAbsent(tid, thread);
                        if (trace.main == null && "main".equals(raw)) trace.main = thread;
                    } else if (thread != null) {
                        stackLine(thread, text);
                    }
                }
            }
        } catch (IOException | RuntimeException failure) {
            trace.readError = true;
        }
        return trace;
    }

    private static void stackLine(Frames thread, String text) {
        Matcher match;
        String clean = null;
        boolean frame = true;
        if ((match = FRAME.matcher(text)).matches()) {
            String method = match.group(1);
            boolean known = SYSTEM_NAME.matcher(method).matches();
            clean = known ? "at " + method + "(" + match.group(2) + ")" : "at <other code>";
            if (method.startsWith("android.os.BinderProxy.transact")) {
                thread.transact = true;
            } else if (thread.transact && thread.binderCall == null) {
                thread.binderCall = known ? method : "<other code>";
            }
        } else if ((match = NATIVE.matcher(text)).matches()) {
            Matcher library = LIBRARY.matcher(match.group(3)), symbol = SYMBOL.matcher(match.group(4));
            boolean system = library.matches();
            clean = "native: #" + match.group(1) + " pc " + match.group(2) + " "
                    + (system ? library.group(1) : "<other library>")
                    + (system && symbol.find() ? " (" + symbol.group(1) + "+" + symbol.group(2) + ")" : "");
        } else if ((match = LOCK.matcher(text)).matches()) {
            frame = false;
            clean = "- " + match.group(1) + " <" + match.group(2) + "> (a " + className(match.group(3))
                    + (match.group(4) == null ? "" : "<" + className(match.group(4)) + ">") + ")";
            if (match.group(5) != null) {
                clean += " held by thread " + match.group(5);
                if (thread.holder < 0 && "waiting to lock".equals(match.group(1))) {
                    thread.holder = Integer.parseInt(match.group(5));
                }
            }
        }
        if (clean == null) return;
        if (frame ? thread.frames == MAX_FRAMES : thread.locks == MAX_LOCKS) {
            thread.cut = true;
            return;
        }
        if (frame) thread.frames++; else thread.locks++;
        thread.lines.add("  " + clean);
    }

    private static String className(String name) {
        return SYSTEM_NAME.matcher(name).matches() || PRIMITIVE.matcher(name).matches() ? name : "<other class>";
    }

    private static void write(StringBuilder out, Trace trace) {
        if (trace.main == null) {
            out.append("trace=unreadable\n");
            return;
        }
        out.append("trace=").append(trace.readError ? "partial_read_error" : "read").append('\n');
        if (trace.inputCut) out.append("cut=input_over_").append(MAX_INPUT).append("_bytes\n");
        if (trace.linesCut) out.append("cut=long_lines\n");
        if (trace.threadsCut) out.append("cut=threads_over_").append(MAX_THREADS).append('\n');
        int start = out.length();
        Set<Frames> seen = new HashSet<>();
        Frames thread = trace.main;
        while (true) {
            seen.add(thread);
            StringBuilder block = new StringBuilder("thread=").append(thread.name).append(" tid=")
                    .append(thread.tid < 0 ? "none" : Integer.toString(thread.tid))
                    .append(" state=").append(thread.state).append('\n');
            if (thread.binderCall != null) block.append("binder_call=").append(thread.binderCall).append('\n');
            for (String line : thread.lines) block.append(line).append('\n');
            if (thread.cut) block.append("cut=frames\n");
            if (out.length() - start + block.length() > MAX_SECTION) {
                // Whole lines only, so that nothing is half a name.
                int room = MAX_SECTION - (out.length() - start);
                out.append(block, 0, block.lastIndexOf("\n", room) + 1).append("cut=size\n");
                return;
            }
            out.append(block);
            if (thread.holder < 0) return;
            Frames next = trace.byTid.get(thread.holder);
            if (next == null) {
                out.append("chain=holder_not_in_trace tid=").append(thread.holder).append('\n');
                return;
            }
            if (seen.contains(next)) {
                out.append("chain=lock_cycle back_to_tid=").append(next.tid).append('\n');
                return;
            }
            if (seen.size() == MAX_CHAIN) {
                out.append("cut=lock_chain\n");
                return;
            }
            thread = next;
        }
    }
}
