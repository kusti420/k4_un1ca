package com.samsung.android.settings.extended.ui;

import java.io.BufferedReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Reads the runs of actions out of SystemUI's step ring and of the camera log. Log lines are matched,
 * never copied: only the time, the process number and the request number are used.
 * The app's request and the camera service's frame have different numbers and no line names both, so
 * they stay two runs (photo and camera_hal). No Android classes.
 */
final class K4PathLog {
    private K4PathLog() {}
    static final int MAX_CHARS = 16*1024*1024;

    private static final Pattern STEP = Pattern.compile("([0-9]{1,13})\t([a-z_]{1,20})\t([a-z0-9_]{1,40})\tunknown");

    /** What the ring says about one boot: its number and what the phone's clock showed when. */
    static final class Clock {
        long count;
        final List<long[]> bases = new ArrayList<>();   // since when (elapsed ms), UTC ms of the start by that clock
        /** @param boot UTC ms of that start, used until the ring tells otherwise */
        Clock(String text, long count, long boot) {
            this.count = count;
            for (Matcher m : steps(text)) {
                if (!"mark".equals(m.group(2))) continue;
                String v = m.group(3);
                if (v.matches("begin_[0-9]{1,8}")) this.count = Long.parseLong(v.substring(6));
                if (!v.matches("clock_[0-9a-z]{1,9}")) continue;
                long at = Long.parseLong(m.group(1)), base = Long.parseLong(v.substring(6),36);
                if (bases.isEmpty()) bases.add(new long[]{0,base});
                // The network corrects the clock by a little all the time.
                else if (Math.abs(base-bases.get(bases.size()-1)[1]) > 2000) bases.add(new long[]{at,base});
            }
            if (bases.isEmpty()) bases.add(new long[]{0,boot});
        }
        int part(long elapsed) {
            int i = 0;
            while (i+1 < bases.size() && bases.get(i+1)[0] <= elapsed) i++;
            return i;
        }
        long base(long elapsed) { return bases.get(part(elapsed))[1]; }
        boolean changedAfter(long elapsed) { return part(elapsed) < bases.size()-1; }
    }
    private static List<Matcher> steps(String text) {
        List<Matcher> all = new ArrayList<>();
        for (String line : text == null ? new String[0] : text.split("\n")) {
            Matcher m = STEP.matcher(line);
            if (m.matches()) all.add(m);
        }
        return all;
    }

    /** @param now ms since the start while that boot still runs, -1 for an earlier one; @param slept how much of it the phone slept */
    static List<K4PathRun> journal(String text, Clock clock, long now, long slept) {
        Map<String,K4PathRun> runs = new LinkedHashMap<>();
        Map<K4PathRun,Long> sleeps = new HashMap<>();   // the sleep before the last step of a run
        long last = 0, sleep = 0;
        for (Matcher m : steps(text)) {
            long at = Long.parseLong(m.group(1));
            String action = m.group(2), value = m.group(3);
            last = Math.max(last,at);
            if ("mark".equals(action)) {
                if (value.matches("begin_[0-9]{1,8}")) {
                    // Callbacks of the time between are gone, and so are the devices behind the runs.
                    for (K4PathRun r : runs.values()) if (r.open()) r.close(K4PathRun.UNKNOWN,"recorder_restart",r.base+at);
                } else if ("stop".equals(value)) {
                    for (K4PathRun r : runs.values()) { r.look(at,sleep-sleeps.get(r)); r.settle("recorder_stopped"); }
                } else if ("user".equals(value)) {
                    for (K4PathRun r : runs.values()) if (r.open()) r.mark = "user_switch";
                } else if (value.matches("sleep_[0-9a-z]{1,9}")) sleep = Long.parseLong(value.substring(6),36);
                continue;
            }
            int cut = value.indexOf('_');
            if (!K4PathRun.ACTIONS.containsKey(action) || cut < 1) continue;
            String id = value.substring(0,cut), step = value.substring(cut+1), key = action+" "+id;
            K4PathRun run = runs.get(key);
            if (run == null) {
                if (id.length() > 7) continue;
                // The ring dropped the begin: a run that starts in the middle would look like a fault.
                if (K4PathRun.ACTIONS.get(action).index(step) != 0) continue;
                run = new K4PathRun(action,"b"+clock.count+"r"+id,K4PathRun.order(clock.count,Long.parseLong(id,36)));
                run.base = clock.base(at);
                runs.put(key,run);
            }
            boolean ends = step.matches("[xcu]_.*");
            if (ends) {
                String why = step.substring(2);
                run.close(step.startsWith("x_") ? K4PathRun.FAILED : step.startsWith("c_") ? K4PathRun.CANCELLED : K4PathRun.UNKNOWN,
                    why.matches(K4PathRun.GOTS) ? why : "none",run.base+at);
            } else run.step(step,run.base+at);
            sleeps.put(run,sleep);
        }
        for (K4PathRun r : runs.values()) {
            r.look(now < 0 ? last : now,(now < 0 ? sleep : Math.max(sleep,slept))-sleeps.get(r));
            if (now < 0) r.settle("reboot");
            else if (r.mark != null && r.overdue()) r.settle(r.mark);
        }
        return new ArrayList<>(runs.values());
    }

    private static final Pattern LINE = Pattern.compile(
            "\\s*([0-9]{9,11})\\.([0-9]{3})[0-9]*\\s+([A-Za-z0-9_]{1,20}):?\\s+([0-9]{1,7})\\s+([0-9]{1,7})\\s+[VDIWEF]\\s+([A-Za-z0-9_-]{1,40})\\s*: (.*)");
    /** Any app can write under any tag: only the user id that logd adds says who wrote a line. */
    static int appId(String uid) {
        if (uid.matches("[0-9]{1,9}")) return Integer.parseInt(uid)%100000;
        // logcat prints a name of up to five letters instead of the number; those of apps have a digit.
        return "shell".equals(uid) || !uid.matches("[a-z]{2,6}") ? -1 : 0;
    }
    static boolean system(int id) { return id >= 0 && id < 10000 && id != 2000; }
    static final String[] TAGS = {"IntelligentPresenter:I","SingleCaptureController:I","TakePictureSequenceController:I",
        "CamDeviceImpl-0:I","CamDeviceImpl-1:I","AutoBeautyPhotoMaker:I","CHI:I","Unihal:I"};
    private static final Pattern START = Pattern.compile("startTakePictureSequence \\[sequenceId : ([0-9]{1,9})\\].*");
    private static final Pattern RESULT = Pattern.compile(
            "PicCaptureCallback onCapture(Progressed|Started|Completed) - session ([0-9a-f]{1,16}),(?:.* sequenceId ([0-9]{1,9}),)?.* frameNumber ([0-9]{1,9})\\b.*");
    private static final Pattern STOPPED = Pattern.compile("handleTakePictureStopped\\b.*\\[sequenceId : ([0-9]{1,9})\\].*");
    private static final Pattern LOST = Pattern.compile("PicCaptureCallback onCaptureFailed - session .* sequenceId ([0-9]{1,9}),.* reason ([0-9]{1,3})\\b.*");
    private static final Pattern CLOSED = Pattern.compile("close E\\b.*|CameraDeviceStateCallbacks onDisconnected\\b.*");
    private static final Pattern SENT = Pattern.compile(".*Transmitting first .*\\(CAPTURE\\) buffer to FWK\\. : frameNumber=([0-9]{1,9})\\b.*");
    private static final Pattern RECEIVED = Pattern.compile(".*onCaptureAvailable \\[sequence id : ([0-9]{1,9})\\].*");
    private static final Pattern DONE = Pattern.compile("completeTakePictureSequence \\[sequenceId : ([0-9]{1,9})\\].*");
    private static final Pattern[] HAL = {Pattern.compile(".*Enqueue Offline Request, frameNumber = ([0-9]{1,9})\\b.*"),
        Pattern.compile(".*Submitting Offline Request from Thread: frame_no = ([0-9]{1,9})\\b.*"),
        Pattern.compile(".*Sending Basic snapshot framenum: ([0-9]{1,9})\\b.*"),
        Pattern.compile(".*Sending Yuv2Jpeg snapshot frameNumber: ([0-9]{1,9})\\b.*")};
    private static final String[] HAL_STEPS = {"queued","submitted","snapshot","jpeg"};

    /** The runs of one read, and from where the next read has to start (ms since the phone's start). */
    static final class Shots { final List<K4PathRun> runs = new ArrayList<>(); long next; }

    /** @param from since when to look, @param now both in ms since the start; @param app user id of the Camera app */
    static Shots camera(BufferedReader reader, Clock clock, long from, long now, int app) throws IOException {
        Shots shots = new Shots();
        List<K4PathRun> all = shots.runs;
        Map<String,Long> tap = new HashMap<>();            // by process and thread: the tap calls the request
        Map<String,List<K4PathRun>> waiting = new HashMap<>(); // by process: requests that have no number yet
        Map<String,K4PathRun> numbered = new HashMap<>(), places = new HashMap<>(), frames = new HashMap<>(), hal = new HashMap<>();
        Map<K4PathRun,Long> closed = new HashMap<>();      // when the app gave its camera back, or lost it
        Map<K4PathRun,Long> errors = new HashMap<>();
        int part = clock.part(from);
        long seen = from;
        long chars = 0;
        for (String line; (line = reader.readLine()) != null && (chars += line.length()) <= MAX_CHARS;) {
            Matcher m = LINE.matcher(line);
            if (!m.matches()) continue;
            int writer = appId(m.group(3));
            String pid = m.group(4), thread = pid+"/"+m.group(5), tag = m.group(6), text = m.group(7);
            if (!("CHI".equals(tag) || "Unihal".equals(tag) ? system(writer) : writer == app && app >= 0)) continue;
            // The log shows the clock of that moment. Lines are in order, so one that would go back is of the next setting.
            long wall = Long.parseLong(m.group(1))*1000+Integer.parseInt(m.group(2)), at = -1;
            for (int i = part; i < clock.bases.size() && at < 0; i++) {
                long e = wall-clock.bases.get(i)[1], end = i+1 < clock.bases.size() ? clock.bases.get(i+1)[0] : now;
                if (e >= Math.max(seen-5000,clock.bases.get(i)[0]-1000) && e <= end+1000) { at = e; part = i; }
            }
            if (at < from) continue;
            seen = Math.max(seen,at);
            Matcher f;
            if ("CHI".equals(tag)) {
                for (int i = 0; i < HAL.length; i++) if ((f = HAL[i].matcher(text)).matches()) {
                    String key = pid+"f"+f.group(1);
                    if (i == 0) {
                        K4PathRun r = run("camera_hal",pid,"f"+f.group(1),at,clock);
                        all.add(r); hal.put(key,r);
                    }
                    if (hal.containsKey(key)) step(hal.get(key),HAL_STEPS[i],at);
                }
            } else if ("Unihal".equals(tag)) {
                if ((f = SENT.matcher(text)).matches() && frames.get(f.group(1)) != null) step(frames.get(f.group(1)),"image_sent",at);
            } else if (text.startsWith("handleTextScanButtonClicked")) tap.put(thread,at);
            else if (text.startsWith("requestSingleCapture : SINGLE")) {
                Long tapped = tap.remove(thread);
                K4PathRun r = run(tapped == null ? "photo" : "text_scan",pid,"",at,clock);
                if (tapped != null) step(r,"tap",tapped);
                step(r,"request",at);
                all.add(r);
                waiting.computeIfAbsent(pid,k -> new ArrayList<>()).add(r);
            } else if ((f = START.matcher(text)).matches()) {
                List<K4PathRun> list = waiting.remove(pid);
                if (list == null) continue;
                if (list.size() == 1) { numbered.put(pid+"s"+f.group(1),list.get(0)); step(list.get(0),"sequence",at); }
                // Two requests and one number: nothing says whose it is.
                else for (K4PathRun r : list) r.close(K4PathRun.UNKNOWN,"id_missing",r.base+at);
            } else if ((f = RESULT.matcher(text)).matches()) {
                // "Started" names no request, only the session and frame that "Progressed" tied to one.
                String place = pid+"/"+f.group(2)+"/"+f.group(4), frame = f.group(4);
                K4PathRun r = f.group(3) == null ? places.get(place) : numbered.get(pid+"s"+f.group(3));
                if (r == null) continue;
                places.put(place,r);
                K4PathRun other = frames.get(frame);
                // Two unfinished requests with the same frame number: its later lines belong to nobody.
                if (other == null && !frames.containsKey(frame) || other == r || other != null && !other.open()) frames.put(frame,r);
                else frames.put(frame,null);
                step(r,"Progressed".equals(f.group(1)) ? "accepted" : "Started".equals(f.group(1)) ? "capture_started" : "captured",at);
            } else if ((f = RECEIVED.matcher(text)).matches()) numbered(numbered,pid,f,"image_received",at);
            else if ((f = DONE.matcher(text)).matches()) numbered(numbered,pid,f,"done",at);
            else if ((f = STOPPED.matcher(text)).matches()) {
                K4PathRun r = numbered.get(pid+"s"+f.group(1));
                // The app gave up. Without the line before nothing says why.
                if (r != null && r.open() && !errors.containsKey(r)) r.close(K4PathRun.UNKNOWN,"none",r.base+at);
            } else if ((f = LOST.matcher(text)).matches()) {
                K4PathRun r = numbered.get(pid+"s"+f.group(1));
                if (r == null || !r.open() || errors.containsKey(r)) continue;
                // CaptureFailure: 0 = error, 1 = the app itself threw its requests away, as it does when it closes.
                if (!"0".equals(f.group(2))) r.close(K4PathRun.CANCELLED,"camera_closed",r.base+at);
                else if (closed.containsKey(r)) r.close(K4PathRun.UNKNOWN,"camera_closed",r.base+at);
                else errors.put(r,at);
            } else if (CLOSED.matcher(text).matches()) {
                for (K4PathRun r : all) if (r.open() && r.pid == Integer.parseInt(pid)) closed.putIfAbsent(r,at);
            }
        }
        for (K4PathRun r : all) {
            Long gone = closed.get(r), error = errors.get(r);
            if (error != null && r.open()) {
                // Another app that takes the camera ends the picture with the same error a moment before the loss is told.
                if (gone != null && gone-error < 1000) r.close(K4PathRun.UNKNOWN,"camera_closed",r.base+error);
                else if (now-error >= 1000) r.close(K4PathRun.FAILED,"camera_error",r.base+error);
            }
            r.look(now,0);
            if (!r.overdue()) continue;
            // Closed within its time: the service may go on by itself, and says nothing about the picture any more.
            if (gone != null && gone-r.seen() <= r.missing().limit) r.close(K4PathRun.UNKNOWN,"camera_closed",r.base+Math.max(gone,r.seen()));
            else r.settle("none");
        }
        shots.next = Math.max(from,now-2000);
        for (K4PathRun r : all) if (!r.open()) shots.next = Math.max(shots.next,r.seen()+1);
        for (K4PathRun r : all) if (r.open()) shots.next = Math.min(shots.next,r.begin()-r.base);
        for (long at : tap.values()) shots.next = Math.min(shots.next,at);
        return shots;
    }
    private static K4PathRun run(String action, String pid, String frame, long at, Clock clock) {
        K4PathRun r = new K4PathRun(action,"b"+clock.count+"p"+pid+frame+"t"+Long.toString(at,36),K4PathRun.order(clock.count,at));
        r.base = clock.base(at);
        r.pid = Integer.parseInt(pid);
        return r;
    }
    private static void numbered(Map<String,K4PathRun> runs, String pid, Matcher f, String step, long at) {
        K4PathRun r = runs.get(pid+"s"+f.group(1));
        if (r != null) step(r,step,at);
    }
    private static void step(K4PathRun r, String step, long at) { r.step(step,r.base+at); }

    private static final Pattern CAUSE = Pattern.compile(
        "(K4CAUSE action=([A-Za-z0-9._:/@+,()#>$-]+) step=([A-Za-z0-9._:/@+,()#>$-]+) expected=([A-Za-z0-9._:/@+,()#>$-]+) got=([A-Za-z0-9._:/@+,()#>$-]+)"
        +" waiting_on=([A-Za-z0-9._:/@+,()#>$-]+) since=([0-9]{1,15}|unknown) last_good=([A-Za-z0-9._:/@+,()#>$-]+) src=([a-z0-9_]{1,60}))");
    /** The newest cause lines of the system's own parts, told by the writer's user id. One that could hold a number, an account or an address is left out. */
    static String causes(BufferedReader reader, int ours) throws IOException {
        java.util.LinkedHashSet<String> kept = new java.util.LinkedHashSet<>();
        int hidden = 0;
        for (String line; (line = reader.readLine()) != null;) {
            Matcher l = LINE.matcher(line);
            if (!l.matches() || !"K4CAUSE".equals(l.group(6))) continue;
            int writer = appId(l.group(3));
            if (!system(writer) && (ours < 0 || writer != ours)) continue;
            Matcher m = CAUSE.matcher(l.group(7));
            if (!m.matches()) continue;
            boolean safe = true;
            for (int i : new int[]{2,3,4,5,6,8}) {
                String v = m.group(i);
                if (v.length() > 120 || v.contains("@") || v.contains("+") || i != 8 && v.replaceAll("sha256:[0-9a-f]+","").matches(".*([0-9][-.():/]?){7,}.*|.*([0-9a-fA-F]{1,4}:){3,}.*|.*/(data|storage|sdcard)/.*")) safe = false;
            }
            if (!safe) { hidden++; continue; }
            kept.remove(m.group(1)); kept.add(m.group(1));
            if (kept.size() > 20) kept.remove(kept.iterator().next());
        }
        return (kept.isEmpty() ? "" : String.join("\n",kept)+"\n")+(hidden == 0 ? "" : "left out because they may hold private data: "+hidden+"\n");
    }
    /** Elapsed ms since when the recorder has been on, -1 when it is off. */
    static long recordingSince(String text) {
        long since = -1;
        for (Matcher m : steps(text)) {
            boolean stop = "mark".equals(m.group(2)) && "stop".equals(m.group(3));
            if (stop) since = -1; else if (since < 0) since = Long.parseLong(m.group(1));
        }
        return since;
    }

    private static final Pattern BOOT = Pattern.compile("(?:.* )?boot_progress_([a-z_]+): ([0-9]{1,10})");
    /** This start's own milestones; their value is the time since power-on. A framework restart is a second run. */
    static List<K4PathRun> boot(BufferedReader reader, long boot, long count) throws IOException {
        List<K4PathRun> all = new ArrayList<>();
        K4PathRun run = null;
        for (String line; (line = reader.readLine()) != null;) {
            Matcher m = BOOT.matcher(line);
            if (!m.matches()) continue;
            String step;
            switch (m.group(1)) {
                case "start": step = "started"; break;
                case "preload_end": step = "preloaded"; break;
                case "system_run": step = "system"; break;
                case "pms_ready": step = "packages"; break;
                case "ams_ready": step = "activities"; break;
                case "enable_screen": step = "screen"; break;
                default: continue;
            }
            long at = Long.parseLong(m.group(2));
            if ("started".equals(step)) { run = new K4PathRun("boot","b"+count+"r"+at,K4PathRun.order(count,at)); run.base = boot; all.add(run); }
            if (run != null) run.step(step,boot+at);
        }
        return all;
    }
}
