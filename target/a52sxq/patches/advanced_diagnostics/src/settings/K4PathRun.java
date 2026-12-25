package com.samsung.android.settings.extended.ui;

import com.android.systemui.k4.K4PathTable;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * One try of one action. The only place that changes its state: begun, step n reached, then exactly
 * one of finished, failed, cancelled, unknown. Steps only go forward; every other move is refused
 * and counted. No Android classes.
 */
final class K4PathRun {
    static final class Step {
        final String name, who; final long limit; final boolean optional;
        Step(String text) {
            String[] f = text.split(":");
            name = f[0]; who = f[1]; limit = Long.parseLong(f[2]); optional = f.length > 3;
        }
    }
    static final class Action {
        final String name, source; final boolean detail; final Step[] steps;
        Action(String line) {
            String[] f = line.split("\\|");
            name = f[0]; source = f[1]; detail = "detail".equals(f[2]);
            String[] list = f[3].split(" ");
            steps = new Step[list.length];
            for (int i = 0; i < list.length; i++) steps[i] = new Step(list[i]);
        }
        int index(String step) {
            for (int i = 0; i < steps.length; i++) if (steps[i].name.equals(step)) return i;
            return -1;
        }
    }
    static final Map<String,Action> ACTIONS = new LinkedHashMap<>();
    static { for (String line : K4PathTable.TABLE.split("\n")) { Action a = new Action(line); ACTIONS.put(a.name,a); } }

    static final String REACHED = "reached", FINISHED = "finished", FAILED = "failed", CANCELLED = "cancelled", UNKNOWN = "unknown";
    static final String STATES = REACHED+"|"+FINISHED+"|"+FAILED+"|"+CANCELLED+"|"+UNKNOWN;
    static final String GOTS = "none|timeout|camera_error|disconnected|turned_off|hung_up|not_installed|replaced|no_connection|switched_off"
            + "|camera_closed|sim_gone|new_call"
            + "|recorder_restart|recorder_stopped|reboot|user_switch|id_missing";

    final Action action;
    final String id;      // boot count and run number, or process and request number: joins the steps
    final long order;     // boot count and time since that start: grows with the begin, whatever the clock says
    final long[] at;      // UTC ms per step, -1 = not seen. All by the clock of the begin: a change in between is no wait
    long base;            // UTC ms of the phone's start by that clock; not stored
    long wait, asleep;    // since the last step, and how much of it the phone slept; not stored
    int reached = -1, refused, pid;
    String state = REACHED, got = "none", mark;
    long end = -1;

    K4PathRun(String action, String id, long order) {
        this.action = ACTIONS.get(action); this.id = id; this.order = order;
        at = new long[this.action.steps.length];
        java.util.Arrays.fill(at,-1);
    }
    boolean open() { return REACHED.equals(state); }
    long begin() { for (long t : at) if (t >= 0) return t; return end; }
    long last() { return reached < 0 ? end : at[reached]; }

    boolean step(String name, long time) {
        int i = action.index(name);
        if (!open() || i <= reached || (reached >= 0 && time < at[reached])) { refused++; return false; }
        reached = i;
        at[i] = time;
        if (i == at.length-1) { state = FINISHED; end = time; }
        return true;
    }
    boolean close(String to, String why, long time) {
        if (!open() || REACHED.equals(to) || FINISHED.equals(to)) { refused++; return false; }
        state = to; got = why; end = Math.max(time,last());
        return true;
    }
    /** The next step that has to come, or null after the last one. */
    Step missing() {
        for (int i = reached+1; i < at.length; i++) if (!action.steps[i].optional) return action.steps[i];
        return null;
    }
    /** Steps passed over although they always come: the run is no model for a good one. */
    int gaps() {
        int n = 0;
        for (int i = 0; i < reached; i++) if (at[i] < 0 && !action.steps[i].optional) n++;
        return n;
    }
    static long order(long boot, long elapsed) { return boot*100_000_000_000L+elapsed; }
    long seen() { return last()-base; }
    /** Looks at an unfinished run at this time since the start of its boot. */
    void look(long elapsed, long slept) { wait = Math.max(0,elapsed-seen()); asleep = Math.max(0,Math.min(wait,slept)); }
    boolean overdue() {
        Step next = missing();
        return open() && next != null && next.limit > 0 && wait-asleep > next.limit;
    }
    /** Nothing more can come from this source. Only a wait that was already too long is a failure. */
    void settle(String why) {
        if (!open()) return;
        boolean late = overdue();
        if (late && mark == null && !action.detail) close(FAILED,"timeout",last()+wait);
        else close(UNKNOWN,late && mark != null ? mark : late ? "timeout" : why,last()+wait);
    }

    String line() {
        StringBuilder s = new StringBuilder("run="+action.name+" id="+id+" order="+order+" pid="+pid+" state="+state+" got="+got
                +" end="+end+" refused="+refused+" steps=");
        for (int i = 0; i < at.length; i++) s.append(i == 0 ? "" : ",").append(action.steps[i].name).append(':').append(at[i] < 0 ? "none" : at[i]);
        return s.toString();
    }
    private static final java.util.regex.Pattern LINE = java.util.regex.Pattern.compile(
            "run=([a-z_]{1,20}) id=([a-z0-9]{1,40}) order=([0-9]{1,18}) pid=([0-9]{1,7}) state=("+STATES+") got=("+GOTS
            +") end=(-1|[0-9]{1,14}) refused=([0-9]{1,6}) steps=([a-z_:0-9,]{1,600})");
    /** Null for anything this class could not have written. */
    static K4PathRun parse(String line) {
        java.util.regex.Matcher m = LINE.matcher(line);
        if (!m.matches() || !ACTIONS.containsKey(m.group(1))) return null;
        K4PathRun r = new K4PathRun(m.group(1),m.group(2),Long.parseLong(m.group(3)));
        String[] steps = m.group(9).split(",");
        if (steps.length != r.at.length) return null;
        for (int i = 0; i < steps.length; i++) {
            String[] f = steps[i].split(":");
            if (f.length != 2 || !f[0].equals(r.action.steps[i].name) || !f[1].matches("none|[0-9]{1,14}")) return null;
            if (!"none".equals(f[1])) { r.at[i] = Long.parseLong(f[1]); r.reached = i; }
        }
        r.pid = Integer.parseInt(m.group(4)); r.state = m.group(5); r.got = m.group(6);
        r.end = Long.parseLong(m.group(7)); r.refused = Integer.parseInt(m.group(8));
        return r;
    }
}
