package com.android.systemui.k4;

import java.util.*;

// Same state machine on the host and in SystemUI. Callers supply elapsed time.
final class K4Rules {
    private static final long NEVER = Long.MAX_VALUE;
    private static final class Rule {
        final String id, kind, key, expected, applies, severity;
        final String[] exceptions, fields;
        final long grace;
        final Map<String,String> before = new HashMap<>();
        long due = NEVER;
        boolean armed, restoring, fired, interrupted;
        String writer;
        Rule(String row) {
            String[] c = row.split("\t");
            id=c[0]; kind=c[1]; key=c[2]; expected=c[3]; applies=c[4];
            grace=Long.parseLong(c[5]); exceptions=c[6].split(","); severity=c[7];
            fields=expected.split(",");
        }
        void reset() { due=NEVER; fired=false; }
        void emit(StringBuilder out,long when,String owner) {
            out.append(when).append('\t').append(id).append('\t').append("call_restore".equals(id) && "unknown".equals(owner) ? "warn" : severity)
               .append('\t').append(owner).append('\n');
        }
        void flush(StringBuilder out,long now) {
            if (due!=NEVER && due<=now) {
                emit(out,due,writer); fired=true; due=NEVER;
            }
        }
    }
    private final Map<String,String> state = new HashMap<>();
    private final Rule[] rules = new Rule[K4Catalog.ROWS.length];
    K4Rules() {
        for(int i=0;i<rules.length;i++) rules[i]=new Rule(K4Catalog.ROWS[i]);
    }
    private static boolean active(String s) {
        return "active".equals(s)||"begin".equals(s)||"on".equals(s);
    }
    private boolean exception(Rule r,String owner) {
        for(String e:r.exceptions)
            if(e.equals(owner)||active(state.get(e))) return true;
        return false;
    }
    private boolean restore(Rule r,String k,String v,String owner) {
        if ("call".equals(r.key)) {
            if ("call_window".equals(k) || ("call".equals(k) && "unknown".equals(v))
                    || ((r.armed || r.restoring) && ("user_switch".equals(k)
                        || "subscriptions".equals(k) || ("off_subscriptions".equals(k) && !"1".equals(v))
                        || "off_airplane".equals(k) || "airplane".equals(k)))) {
                r.interrupted="call_window".equals(k) ? "unknown".equals(v) : r.armed;
                r.before.clear();
                r.restoring=false;
                r.armed="call_window".equals(k) && ("on".equals(v) || "off".equals(v));
                if (r.armed) r.before.put("wifi",v);
                return false;
            }
            if (r.interrupted && "call".equals(k)) {
                if ("idle".equals(v) || "end".equals(v)) r.interrupted=false;
                return false;
            }
            if ("unknown".equals(v)) r.before.remove(k);
            // Defer a pending warning until wake has delivered queued recovery.
            if ("off".equals(state.get("screen"))) return false;
        }
        if(k.equals(r.key)) {
            if ("camera".equals(k) && "unknown".equals(v) && r.armed) {
                r.before.clear();
                r.armed=false;
            }
            if(active(v) && !r.armed) {
                r.before.clear();
                for(String f:r.fields) if(state.containsKey(f)) r.before.put(f,state.get(f));
                r.armed=true; r.restoring=false;
            } else if(r.armed && ("observed_end".equals(v)||"idle".equals(v)||"end".equals(v)||"off".equals(v))) {
                r.armed=false; r.restoring=true;
            }
        }
        if(exception(r,owner)) r.before.remove(k);
        if(!r.restoring) return false;
        boolean gap=false;
        for(Map.Entry<String,String> e:r.before.entrySet()) {
            String current=state.get(e.getKey());
            if(current==null) gap=true;
            else if(!current.equals(e.getValue())) return true;
        }
        if(!gap) r.restoring=false;
        return false;
    }
    private boolean broken(Rule r,String k,String v,String owner) {
        if("restore".equals(r.kind)) return restore(r,k,v,owner);
        if("awake".equals(r.applies) && "screen".equals(k) && "off".equals(v)) return false;
        if(("boot".equals(r.applies)||"awake".equals(r.applies)||"export".equals(r.applies))
                && !k.equals(r.key)) return r.fired;
        if(("wifi_on".equals(r.applies)||"screen_on".equals(r.applies)||r.applies.startsWith("after_"))
                && "off".equals(state.get("screen"))) return false;
        String actual=state.get(r.key);
        if("display".equals(r.key) && !"bad".equals(actual)) return false;
        // Only a recovery that never completed is a finding; recovering is transient.
        if("wifi_fw".equals(r.key) && !"stuck".equals(actual)) return false;
        if(r.applies.startsWith("after_") && r.expected.equals(actual)) r.armed=true;
        if("wake_request".equals(r.applies)) {
            if(k.equals("wake_request")) r.armed=active(v);
            if("on".equals(actual)||active(state.get("cancelled"))) r.armed=false;
            return r.armed;
        }
        if(actual==null || r.expected.equals(actual)) return false;
        if(r.key.equals(k) && exception(r,owner)) return false;
        if(exception(r,"unknown")) return false;
        if("unchanged".equals(r.kind) && !k.equals(r.key)) return r.fired;
        switch(r.applies) {
            case "wifi_on": return "on".equals(state.get("wifi"));
            case "screen_off": return "off".equals(state.get("screen"));
            case "awake": return !"off".equals(state.get("screen"));
            default: return !r.applies.startsWith("after_") || r.armed;
        }
    }
    long deadline() {
        long next=NEVER;
        for(Rule r:rules) next=Math.min(next,r.due);
        return next;
    }
    String accept(long now,String k,String v,String owner) {
        StringBuilder out=new StringBuilder();
        if("unknown".equals(v)) state.remove(k); else state.put(k,v);
        for(Rule r:rules) {
            r.flush(out,now);
            if(!broken(r,k,v,owner)) r.reset();
            else if(!r.fired && r.due==NEVER) {
                r.due=now+r.grace; r.writer=owner; r.flush(out,now);
            }
        }
        return out.toString();
    }
}
