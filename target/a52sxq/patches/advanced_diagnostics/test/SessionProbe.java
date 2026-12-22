package com.android.systemui.k4;

import android.content.Context;
import android.content.Intent;
import android.os.*;
import android.os.Process;
import java.nio.file.Files;
import java.nio.file.Path;

/** One JVM per mode. Real provider, recorder and watcher, simulated framework callbacks. */
public final class SessionProbe {
    private static final K4Diagnostics provider = new K4Diagnostics();
    private static final String SWITCH = "android.intent.action.USER_SWITCHED";

    private static String snapshot() {
        return provider.call("snapshot", null, null).get("events");
    }

    private static void denied() {
        for (String method : new String[]{"start","stop","clear","snapshot","status"}) {
            try {
                provider.call(method, null, null);
                throw new AssertionError(method);
            } catch (SecurityException expected) {}
        }
    }

    private static void expect(int time, String key, String value) {
        String line = time + "\t" + key + "\t" + value + "\tunknown";
        long count = snapshot().lines().filter(line::equals).count();
        assert count == 1 : line + " count=" + count;
    }

    private static void calls(K4Network.Sink sink) {
        String[][] fields = {
            {"call_window","on","off","unknown"},
            {"call_phase","idle","ringing","offhook","unknown"},
            {"audio_mode","normal","ringtone","call","communication","other","unknown"},
            {"mic_mute","on","off","unknown"},
            {"comm_route","earpiece","speaker","wired","bluetooth","usb","other","none","unknown"},
            {"audio_gap","dropped","unknown"}
        };
        String initial = snapshot();
        for (String[] target : fields) {
            String key = target[0];
            for (String[] source : fields) {
                for (int i = 1; i < source.length; i++) {
                    if (!java.util.Arrays.asList(target).contains(source[i])) sink.event(key,source[i]);
                }
            }
            sink.event(key,"1");
            sink.event(key,"1012345");
            sink.event(key,"PRIVATE");
            sink.event("off_"+key,"1");
        }
        assert initial.equals(snapshot()) : "invalid call fields accepted";
        SystemClock.elapsed = 199;
        for (String value : new String[]{"unknown","on","off"}) {
            sink.event("call_window",value);
            expect(199,"call_window",value);
        }
        SystemClock.elapsed = 200;
        sink.event("call_phase","ringing");
        expect(200,"call_phase","ringing");
        sink.event("call","active");
        sink.event("audio_mode","ringtone");
        SystemClock.elapsed = 210;
        sink.event("call_phase","offhook");
        sink.event("audio_mode","call");
        sink.event("comm_route","earpiece");
        sink.event("mic_mute","on");
        SystemClock.elapsed = 220;
        sink.event("screen","off");
        SystemClock.elapsed = 230;
        sink.event("comm_route","none");
        expect(230,"comm_route","none");
        SystemClock.elapsed = 240;
        sink.event("screen","on");
        sink.event("audio_gap","dropped");
        sink.event("mic_mute","off");
        sink.event("comm_route","speaker");
        SystemClock.elapsed = 250;
        sink.event("call_phase","idle");
        sink.event("call","idle");
        sink.event("audio_mode","normal");
        sink.event("comm_route","none");
        // Exercise the remaining allowed vocabulary separately from the recovery sequence.
        for (String[] field : fields) {
            for (int i = 1; i < field.length; i++) {
                int time = (int) ++SystemClock.elapsed;
                sink.event(field[0],field[i]);
                expect(time,field[0],field[i]);
            }
        }
        expect(210,"mic_mute","on");
        expect(240,"mic_mute","off");
        expect(240,"audio_gap","dropped");
        expect(250,"call_phase","idle");
    }

    public static void main(String[] args) throws Exception {
        String mode = args[0];
        boolean stop = mode.equals("stop"), switched = mode.equals("switch");
        boolean other = switched || mode.equals("managed");
        Context owner = provider.getContext(), secondary = new Context();
        Process.uid = 1001000;
        secondary.prefs.opt = true;
        K4Events.init(secondary);
        Handler.drain();
        assert K4Network.count == 0;
        Process.uid = 1000;
        boolean restart = mode.equals("restart");
        owner.prefs.opt = restart;
        UserManager.foreground = !restart;
        SystemClock.elapsed = 111;
        provider.onCreate();
        Handler.drain();
        assert (snapshot() != null) == restart;
        Binder.uid = 1001000;
        denied();
        Binder.uid = 1000;
        provider.pkg = "other";
        denied();
        provider.pkg = "com.android.settings";
        owner.permission = mode.equals("denied") ? -1 : 0;
        UserManager.denied = mode.equals("unknown");
        if (!restart) provider.call("start", null, null);
        Handler.drain();
        assert owner.r.listener != null && secondary.r.listener == null;
        assert owner.userSwitch : "missing switch subscription";
        var receiver = owner.receiver;
        var camera = owner.ops.listener;
        var sink = K4Network.live;
        expect(111,"screen","on");
        expect(111,"owner_foreground",UserManager.denied ? "unknown" : restart ? "off" : "on");
        expect(111,"camera_other","unknown");
        String initial = snapshot();
        if (restart) {
            assert !initial.contains("\tuser_switch\t");
            for (String key : new String[]{"owner_foreground","camera_other","user_switch"}) {
                sink.event(key,"1");
                sink.event(key,"1012345");
                sink.event("off_"+key,"1");
            }
            sink.event("owner_foreground","active");
            sink.event("camera_other","on");
            sink.event("user_switch","unknown");
            assert snapshot().equals(initial) : "invalid session field accepted";
        }
        if (mode.equals("calls")) {
            calls(sink);
        } else if (mode.equals("denied")) {
            assert camera == null;
            expect(111,"watch","unknown");
        } else {
            assert camera != null;
            if (stop) {
                provider.call("stop", null, null);
                Handler.drain();
                assert owner.receiver == null && owner.ops.listener == null && owner.r.listener == null;
            }
            if (switched || stop) {
                Binder.uid = 1001000;
                denied();
                Binder.uid = 1000;
                SystemClock.elapsed = 180;
                UserManager.foreground = false;
                receiver.onReceive(owner,new Intent(SWITCH));
                if (!stop) {
                    expect(180,"user_switch","changed");
                    expect(180,"owner_foreground","off");
                    SystemClock.elapsed = 181;
                    receiver.onReceive(owner,new Intent(SWITCH));
                    expect(181,"user_switch","changed");
                    expect(181,"owner_foreground","off");
                }
            }
            SystemClock.elapsed = 222;
            int uid = other ? 1012345 : 12345;
            camera.onOpActiveChanged("camera",uid,"PRIVATE",true);
            sink.event("call","active");
            K4Events.geometry(true);
            if (!stop) {
                expect(222,"camera","active");
                if (other) expect(222,"camera_other","active");
                assert !snapshot().contains("camera_other\tidle");
                expect(222,"status_icons","bad");
                expect(222,"call","active");
            }
            if (other) {
                camera.onOpActiveChanged("camera",12345,"PRIVATE",true);
                camera.onOpActiveChanged("camera",1112345,"PRIVATE",true);
            }
            SystemClock.elapsed = 223;
            camera.onOpActiveChanged("camera",uid,"PRIVATE",false);
            if (other) {
                assert !snapshot().contains("223\tcamera_other\tidle");
                SystemClock.elapsed = 224;
                camera.onOpActiveChanged("camera",1112345,"PRIVATE",false);
                expect(224,"camera_other","observed_end");
                assert !snapshot().contains("224\tcamera\tidle");
                SystemClock.elapsed = 225;
                camera.onOpActiveChanged("camera",12345,"PRIVATE",false);
            }
            if (!stop) expect(other ? 225 : 223,"camera","observed_end");
            receiver.onReceive(owner,new Intent(Intent.ACTION_SCREEN_OFF));
            String asleep = snapshot();
            int reads = UserManager.reads;
            SystemClock.elapsed = 300;
            camera.onOpActiveChanged("camera",1012345,"PRIVATE",true);
            if (switched || stop) {
                UserManager.foreground = true;
                receiver.onReceive(owner,new Intent(SWITCH));
                receiver.onReceive(owner,new Intent(SWITCH));
            }
            Handler.drain();
            assert snapshot().equals(asleep) && UserManager.reads == reads;
            SystemClock.elapsed = 323;
            receiver.onReceive(owner,new Intent(Intent.ACTION_SCREEN_ON));
            owner.r.raw = "OWNER_NEW";
            if (owner.r.listener != null) owner.r.listener.onChange(false);
            Handler.drain();
            if (stop) assert snapshot().equals(initial);
            else {
                expect(323,"screen","on");
                expect(323,"font_scale","changed");
                expect(323,"camera_other","unknown");
                if (switched) {
                    expect(323,"user_switch","changed");
                    expect(323,"owner_foreground","on");
                } else assert !snapshot().contains("\tuser_switch\t");
            }
        }
        assert secondary.r.reads == 0;
        String after = snapshot();
        provider.call("stop", null, null);
        Handler.drain();
        assert snapshot().equals(after);
        assert owner.receiver == null && owner.ops.listener == null && owner.r.listener == null;
        Files.writeString(Path.of(mode+".txt"),after);
        provider.call("clear", null, null);
        assert snapshot() == null;
    }
}
