package com.android.systemui.k4;

import java.io.*;
import java.util.*;

public final class Replay {
    static boolean valid(String k,String v) {
        if (k.length()>48) return false;
        if (k.equals("call_phase")) return v.matches("idle|ringing|offhook|unknown");
        if (k.equals("audio_mode")) return v.matches("normal|ringtone|call|communication|other|unknown");
        if (k.equals("mic_mute")) return v.matches("on|off|unknown");
        if (k.equals("comm_route")) return v.matches("earpiece|speaker|wired|bluetooth|usb|other|none|unknown");
        if (k.equals("audio_gap")) return v.matches("dropped|unknown");
        if (k.equals("owner_foreground") || k.equals("call_window")) return v.matches("on|off|unknown");
        if (k.equals("camera_other") || k.equals("camera")) return v.matches("active|idle|observed_end|unknown");
        if (k.equals("user_switch")) return v.equals("changed");
        if (k.matches("off_(call_window|owner_foreground|camera_other|user_switch|call_phase|audio_mode|mic_mute|comm_route|audio_gap)")) return false;
        if (k.startsWith("off_"))
            return valid(k.substring(4),"unknown") && v.matches("[0-9]{1,10}");
        if (k.matches("drain_(s|q0|q1|c0|c1)")) return v.matches("[0-9]{1,10}");
        String allowed;
        switch(k) {
            case "wifi_loss": case "data_loss": case "sim_loss": case "sim0_loss": case "sim1_loss":
            case "elapsed_ms": case "uptime_ms": case "suspend_ms": return v.equals("unknown");
            case "display": allowed="on|off|bad"; break;
            case "wifi_fw": allowed="ok|recovering|stuck"; break;
            case "standby_wifi": case "standby": allowed="ok|bad"; break;
            case "sim_boot": case "wifi_off": case "wifi_rx": case "drain": allowed="ok|bad"; break;
            case "tick": return v.equals("time") || v.equals("ok");
            case "rescueparty": case "samsung_bootchecker": allowed="ok|bad|triggered"; break;
            case "unexpected_reboot": allowed="ok|bad|watchdog"; break;
            case "system_server": allowed="single|multiple"; break;
            case "crash": allowed="ok|bad|fatal|anr"; break;
            case "share": allowed="empty|nonempty"; break;
            case "status_icons": allowed="ok|bad"; break;
            case "package_version": allowed="good|bad"; break;
            case "suspend": allowed="sleeping|blocked|awake"; break;
            case "wifi_network": case "data": allowed="connected|disconnected"; break;
            case "ims": allowed="registered|unregistered"; break;
            case "sim": case "sim0": case "sim1": allowed="absent|present"; break;
            case "radio0": case "radio1": allowed="on|off|unavailable|absent"; break;
            case "svc0": case "svc1": allowed="in|emergency|out|off|absent"; break;
            case "ps0": case "ps1": allowed="in|out|absent"; break;
            case "rej0": case "rej1": allowed="none|absent|cause_[0-9]{1,3}"; break;
            case "pdn0": case "pdn1": allowed="connected|suspended|disconnected|absent"; break;
            case "data_slot": allowed="[01]"; break;
            case "camera": case "hotspot": case "abyss": case "dex": case "call":
                allowed="active|idle"; break;
            case "reboot": case "update": case "baseline": allowed="begin|end"; break;
            case "recorder": return v.equals("begin");
            case "screen": case "wifi": case "airplane": case "charging": case "planned":
            case "wake_request": case "cancelled": allowed="on|off"; break;
            case "watch": case "subscriptions": return v.equals("unknown");
            case "battery": allowed="low|normal"; break;
            case "thermal": allowed="[0-6]"; break;
            case "wake": allowed="interactive"; break;
            default:
                for(String row:K4Catalog.ROWS)
                    if(row.contains("\tunchanged\t"+k+"\t")) return v.matches("same|changed|unknown");
                return false;
        }
        return v.equals("unknown") || v.matches(allowed);
    }
    public static void main(String[] args) {
        boolean red=false, gap=args.length==0;
        for(String path:args) {
            K4Rules engine=new K4Rules();
            long last=-1;
            boolean baseline=false;
            Set<String> refresh=new HashSet<>();
            Set<String> open=new HashSet<>();
            try(BufferedReader in=new BufferedReader(new FileReader(path))) {
                for(String line;(line=in.readLine())!=null;) {
                    String[] f=line.split("\t",-1);
                    if(f.length!=4 || !valid(f[1],f[2]) ||
                       !f[3].matches("user|settings|samsung|patch|system|unknown")) throw new IOException();
                    long now=Long.parseLong(f[0]);
                    if(now<0 || now<last || now>Long.MAX_VALUE-60001) throw new IOException();
                    last=now;
                    String key=f[1], value=f[2];
                    // A SystemUI restart resumed the persisted timeline. Production starts a new
                    // engine there, so replay does too: no pending window spans the restart.
                    if (key.equals("recorder")) {
                        engine=new K4Rules();
                        baseline=false;
                        refresh.clear();
                        open.clear();
                        continue;
                    }
                    if (key.matches("call_window|owner_foreground|camera_other|user_switch|call_phase|audio_mode|mic_mute|comm_route|audio_gap") && !f[3].equals("unknown")) throw new IOException();
                    if (value.equals("observed_end")) {
                        if (!f[3].equals("unknown")) throw new IOException();
                        gap=true;
                        open.remove(key);
                    }
                    if(key.equals("baseline")) {
                        if((value.equals("begin") && baseline) || (value.equals("end") && !baseline))
                            gap=true;
                        baseline=value.equals("begin");
                    }
                    // During restore, SystemUI deliberately invalidates the four prior
                    // observations. Each one needs a fresh reading before a clean verdict.
                    if(value.equals("unknown")) {
                        if(baseline && key.matches("wifi|sim|data|airplane")) refresh.add(key);
                        else gap=true;
                    } else if(!baseline) refresh.remove(key);
                    if(key.matches("abyss|hotspot|call|camera|camera_other|dex|reboot|update")) {
                        if(value.matches("begin|active")) open.add(key);
                        else if(value.matches("end|idle")) open.remove(key);
                    }
                    if (key.equals("call_window") && !open.add(key)) gap=true;
                    if (key.equals("call")) open.remove("call_window");
                    if (key.equals("call_phase")) {
                        if (value.equals("idle")) open.remove(key);
                        else open.add(key);
                    }
                    if (key.equals("audio_gap")) gap=true;
                    if (key.matches("call_phase|audio_mode|mic_mute|comm_route|audio_gap")) continue;
                    String hits=engine.accept(now,f[1],f[2],f[3]);
                    if(!hits.isEmpty()) { red=true; System.out.print(hits); }
                }
                if(last<0 || baseline || !refresh.isEmpty() || !open.isEmpty() || engine.deadline()!=Long.MAX_VALUE) gap=true;
            } catch(IOException|NumberFormatException e) { gap=true; }
        }
        if(gap) System.err.println("Incomplete observation or invalid event stream");
        System.exit(red?1:gap?2:0);
    }
}
