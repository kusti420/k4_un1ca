"""Persisted timeline: ring file, write throttle, boot rotation, and a SystemUI process restart.

The restart check runs the real K4Events in two separate JVMs that share one files
directory, with no stop in between, exactly like a process death. Set K4_EVENTS_SRC
to an older K4Events.java to see it fail on the in-memory-only recorder.
"""
import limits
import os
import subprocess
import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from test_events import STUBS  # noqa: E402

UNIT = r'''package com.android.systemui.k4;
import java.io.*;
import java.nio.file.*;
public class PersistTest {
    static String line(long t,String k,String v){return t+"\t"+k+"\t"+v+"\tunknown\n";}
    public static void main(String[] a) throws Exception {
        File dir=new File(a[0]);
        K4Persist p=new K4Persist(dir);
        assert p.open("0a0a-1",1700000000L).isEmpty();
        // Throttle: nothing pending, nothing written; batch inside 30 s, one sync at the deadline.
        assert !p.flush(0,false) && p.syncs==0;
        p.append(line(1,"wifi","on"));
        assert p.flush(1,true) && p.syncs==1;
        for(int t=2;t<30001;t+=1000){ p.append(line(t,"screen","on")); assert !p.flush(t,false); }
        assert p.syncs==1 && p.dirty();
        assert p.flush(30001,false) && p.syncs==2 && !p.dirty();
        p.append(line(30002,"screen","off"));
        assert p.flush(30002,true) && p.syncs==3;   // screen off forces a sync
        // Same boot again (process restart): the earlier lines come back.
        K4Persist q=new K4Persist(dir);
        String back=q.open("0a0a-1",1700000000L);
        assert back.startsWith(line(1,"wifi","on")) && back.endsWith(line(30002,"screen","off")) : back;
        // A crash mid-write leaves a partial line; private text never comes back.
        Files.write(new File(dir,"cur.0").toPath(),"40000\twifi\toff\tunknown\n4000".getBytes(),StandardOpenOption.APPEND);
        Files.write(new File(dir,"cur.0").toPath(),"\nx\tMyHomeSSID\ton\tunknown\n".getBytes(),StandardOpenOption.APPEND);
        back=new K4Persist(dir).open("0a0a-1",1700000000L);
        assert back.endsWith(line(40000,"wifi","off")) && !back.contains("SSID") && !back.contains("\n4000\n");
        // Rotation keeps the boot within two segments.
        for(int i=0;i<60000;i++) q.append(line(50000+i,"off_watch","7"));
        q.flush(100000,true);
        for(int i=0;i<60000;i++) q.append(line(200000+i,"off_watch","7"));
        q.flush(200000,true);
        long total=0; for(File f:dir.listFiles()) total+=f.length();
        assert new File(dir,"cur.1").isFile() && total<=2L*K4Persist.SEGMENT+4096 : total;
        // New boot: this boot becomes the previous one, exported as a bounded tail of whole lines.
        K4Persist next=new K4Persist(dir);
        assert next.open("0b0b-2",1700003600L).isEmpty();
        String prev=next.previous();
        assert prev.length()<=K4Persist.EXPORT && prev.endsWith(line(259999,"off_watch","7")) && prev.matches("([0-9]+\toff_watch\t7\tunknown\n)++");
        assert next.previousStart()==1700000000L-1700000000L%60;
        next.append(line(5,"wifi","on")); next.flush(5,true);
        // A third boot drops the first: at most two boots on disk.
        K4Persist third=new K4Persist(dir);
        third.open("0c0c-3",1700007200L);
        assert third.previous().equals(line(5,"wifi","on"));
        total=0; for(File f:dir.listFiles()) total+=f.length();
        assert total<=4L*K4Persist.SEGMENT;
        third.clear();
        assert dir.list().length==0;
        // Unreadable boot_id: the boot start decides, so files still rotate on a reboot.
        K4Persist u=new K4Persist(dir);
        u.open("unknown",1000000L); u.append(line(1,"wifi","on")); u.flush(1,true);
        assert new K4Persist(dir).open("unknown",1000030L).equals(line(1,"wifi","on"));
        K4Persist v=new K4Persist(dir);
        assert v.open("unknown",1009000L).isEmpty() && v.previous().equals(line(1,"wifi","on"));
        v.clear();
        // A nonempty directory blocks rename even if the recorder can still append.
        Path root=dir.toPath(), cur=root.resolve("cur.0"), older=root.resolve("cur.1");
        String on=line(12345678,"screen","on"), off=line(12345679,"screen","off");
        String full=on.repeat(K4Persist.SEGMENT/on.length());
        K4Persist ring=new K4Persist(dir);
        ring.open("aa",120);
        Files.writeString(cur,full);
        Files.createDirectory(older);
        Files.writeString(older.resolve("block"),"x");
        ring.append(off);
        boolean wrote=ring.flush(1,true);
        System.out.println("blocked rollover size="+Files.size(cur)+" failures="+ring.failures);
        assert !wrote && ring.syncs==0 && ring.failures==1 && ring.lost()==1 && Files.readString(cur).equals(full);
        Files.delete(older.resolve("block")); Files.delete(older);
        ring.append(off); assert ring.flush(2,true);
        assert Files.readString(cur).equals(off) && Files.readString(older).equals(full);
        for(String target:new String[]{"prev.0","prev.1","boot.prev","boot.tmp","boot.next"}) {
            Path blocked=root.resolve(target);
            Files.createDirectory(blocked); Files.writeString(blocked.resolve("block"),"x");
            K4Persist nextBoot=new K4Persist(dir);
            nextBoot.open("bb",240);
            assert nextBoot.failures==1 && Files.readString(root.resolve("boot")).equals("aa 120");
            nextBoot.append(on);
            assert !nextBoot.flush(3,true) && nextBoot.syncs==0;
            assert Files.readString(cur).equals(off) && Files.readString(older).equals(full);
            Files.delete(blocked.resolve("block")); Files.delete(blocked);
        }
        K4Persist recovered=new K4Persist(dir);
        assert recovered.open("bb",240).isEmpty();
        assert recovered.previous().endsWith(off) && recovered.previousStart()==120;
        recovered.append(on); assert recovered.flush(4,true);
        assert new K4Persist(dir).open("bb",240).equals(on);
        // A process death between moves must not mix two boots on export.
        Files.writeString(older,off);
        Files.writeString(root.resolve("boot.next"),"cc 360");
        Files.move(cur,root.resolve("prev.0"),StandardCopyOption.REPLACE_EXISTING);
        K4Persist resumed=new K4Persist(dir);
        assert resumed.previous().isEmpty() && resumed.previousStart()==-1;
        assert resumed.open("cc",360).isEmpty();
        assert resumed.previous().equals(off+on) && resumed.previousStart()==240;
        assert !Files.exists(root.resolve("boot.next"));
        // Lines wait for a late open, bounded to one segment of whole lines.
        K4Persist waiting=new K4Persist(new File(dir,"boot"));
        waiting.open("dd",480);
        assert !waiting.ready();
        for(int i=0;i<30000;i++) waiting.append(line(50000+i,"off_watch","7"));
        assert !waiting.flush(1,true) && waiting.dirty() && waiting.dropped==1 && waiting.syncs==0;
        java.lang.reflect.Field kept=K4Persist.class.getDeclaredField("pending"); kept.setAccessible(true);
        String text=kept.get(waiting).toString();
        assert text.length()<=K4Persist.SEGMENT && text.length()>K4Persist.SEGMENT-64
            && text.matches("(?s)[0-9]{5}\\toff_watch.*") && text.endsWith(line(79999,"off_watch","7"));
        waiting.clear(); assert !waiting.dirty();
        recovered.clear();
        System.out.println("PASS failed segment and boot rotation, restart and recovery");
        System.out.println("PASS persist ring, throttle, truncation, rotation, previous boot, clear");
    }
}
'''

RESTART = r'''package com.android.systemui.k4;
import android.content.Context;
import android.os.*;
import java.io.File;
public class Restart {
    static void drain() throws Exception {
        Handler.drain();
        try { K4Events.class.getDeclaredMethod("drainIo").invoke(null); }
        catch (NoSuchMethodException old) { Thread.sleep(200); }
    }
    public static void main(String[] a) throws Exception {
        Context c=new Context();
        android.os.Process.uid=1000;
        c.prefs.opt=true;                      // Record diagnostics is on
        File cur=new File(System.getProperty("k4dir"),"k4events/cur.0");
        if (a[0].equals("race")) {
            // Callbacks on one thread, provider commands on another: no lock-order deadlock,
            // and callers never wait for the disk.
            K4Events.init(c);
            drain();
            K4Network.Sink s=K4Network.live;
            Thread callbacks=new Thread(() -> {
                for (int i=0;i<20000;i++) { s.event("wifi",(i&1)==0?"on":"off"); if (i%997==0) { s.event("screen","off"); s.event("screen","on"); } }
            });
            Thread provider=new Thread(() -> {
                for (int i=0;i<2000;i++) K4Events.command("snapshot");
            });
            callbacks.start(); provider.start();
            callbacks.join(20000); provider.join(20000);
            assert !callbacks.isAlive() && !provider.isAlive() : "deadlock between callbacks and provider";
            drain();
            System.out.println("PASS no deadlock under concurrent callbacks and snapshots");
            System.exit(0);
        }
        if (a[0].equals("before")) {
            SystemClock.now=1000;
            K4Events.init(c);
            drain();
            K4Network.Sink s=K4Network.live;
            SystemClock.now=2000; s.event("wifi","on");
            SystemClock.now=3000; s.event("wifi_network","disconnected");
            drain();
            // No sync of its own before the 30 s batch or a screen off.
            assert !cur.isFile() || cur.length()==0 : "unthrottled write";
            SystemClock.now=4000; s.event("screen","off");
            drain();
            // The freeze snapshot: listed words only, on disk before the answer.
            SystemClock.now=4100;
            boolean[] stored={false};
            K4Events.freeze("freeze_focus=shade\nfreeze_focus=PRIVATE\nevil=on\nfreeze=saved\n",ok->stored[0]=ok);
            drain();
            assert stored[0] : "snapshot not stored";
            String disk=new String(java.nio.file.Files.readAllBytes(cur.toPath()));
            assert disk.contains("4100\tfreeze_focus\tshade\tunknown\n4100\tfreeze\tsaved\tunknown\n") : disk;
            assert !disk.contains("PRIVATE") && !disk.contains("evil") : disk;
            System.out.println("before restart: "+K4Events.command("snapshot").get("events").replace("\n","|"));
            return;                            // process dies here, no stop
        }
        if (a[0].equals("late")) {
            // Storage fails when SystemUI starts and works later: nothing of this boot may be lost.
            File dir=cur.getParentFile(), saved=new File(dir.getPath()+".saved");
            assert dir.renameTo(saved) && dir.createNewFile();
            SystemClock.now=20000;
            K4Events.init(c);
            drain();
            K4Network.Sink s=K4Network.live;
            SystemClock.now=21000; s.event("wifi","off");
            SystemClock.now=22000; s.event("screen","off");
            drain();
            assert K4Events.command("previous").isEmpty();
            assert dir.delete() && saved.renameTo(dir);
            SystemClock.now=23000; s.event("screen","on");
            SystemClock.now=24000; s.event("screen","off");
            drain();
            String disk=java.nio.file.Files.readString(cur.toPath());
            String events=K4Events.command("snapshot").get("events");
            System.out.println("late storage: "+disk.replace("\n","|"));
            for (String line : new String[]{"3000\twifi_network\tdisconnected","21000\twifi\toff","22000\tscreen\toff","24000\tscreen\toff"}) {
                assert disk.indexOf(line)>=0 && disk.indexOf(line)==disk.lastIndexOf(line) : "disk: "+line;
                assert events.indexOf(line)>=0 && events.indexOf(line)==events.lastIndexOf(line) : "memory: "+line;
            }
            assert events.indexOf("3000\twifi_network")<events.indexOf("20000\trecorder\tbegin")
                && events.indexOf("20000\trecorder\tbegin")<events.indexOf("21000\twifi") : events;
            System.out.println("PASS storage that opens late keeps the whole boot");
            return;
        }
        SystemClock.now=9000;
        K4Events.init(c);
        drain();
        String events=K4Events.command("snapshot").get("events");
        System.out.println("after restart: "+events.replace("\n","|"));
        assert events.contains("3000\twifi_network\tdisconnected\tunknown\n") : "timeline lost across restart";
        assert events.indexOf("2000\twifi\ton")<events.indexOf("9000\trecorder\tbegin")
            && events.indexOf("9000\trecorder\tbegin")<events.indexOf("9000\tscreen\ton") : events;
        assert !K4Events.command("snapshot").containsKey("events_previous");
        assert K4Events.command("previous").isEmpty();   // same boot: nothing older yet
        System.out.println("PASS restart keeps the timeline");
    }
}
'''


def compile_stubs(work, events_src):
    paths = []
    for name, body in STUBS.items():
        package, cls = name.rsplit('.', 1)
        path = Path(work) / (cls + '.java')
        path.write_text(f'package {package};\n{body}')
        paths.append(path)
    restart = Path(work) / 'Restart.java'
    restart.write_text(RESTART)
    src = Path(__file__).resolve().parents[1] / 'src/ui'
    extra = [src / name for name in ('K4Persist.java', 'K4Moments.java') if (src / name).exists()]
    limits.run(['javac', '--release', '11', '-sourcepath', Path(__file__).resolve().parents[1]/'src/shared', '-implicit:none', '-d', work, *paths, restart, events_src,
                    src / 'K4Baseline.java', *extra], check=True)


def run():
    src = Path(__file__).resolve().parents[1] / 'src/ui'
    events_src = Path(os.environ.get('K4_EVENTS_SRC', src / 'K4Events.java'))
    with tempfile.TemporaryDirectory() as work:
        unit = Path(work) / 'PersistTest.java'
        unit.write_text(UNIT)
        limits.run(['javac', '--release', '11', '-d', work, unit,
                        Path(__file__).with_name('PersistTail.java'), src / 'K4Persist.java'], check=True)
        limits.run(['java', '-ea', '-cp', work, 'com.android.systemui.k4.PersistTail',
                        Path(work) / 'tail'], check=True)
        ring = Path(work) / 'ring'
        limits.run(['java', '-ea', '-cp', work, 'com.android.systemui.k4.PersistTest', ring], check=True)
    with tempfile.TemporaryDirectory() as work:
        compile_stubs(work, events_src)
        files = Path(work) / 'files'
        files.mkdir()
        race = Path(work) / 'race'
        race.mkdir()
        limits.run(['java', '-ea', '-Dk4dir=' + str(race), '-cp', work,
                        'com.android.systemui.k4.Restart', 'race'], check=True, timeout=60)
        for phase in ('before', 'after', 'late'):
            limits.run(['java', '-ea', '-Dk4dir=' + str(files), '-cp', work,
                            'com.android.systemui.k4.Restart', phase], check=True)


if __name__ == '__main__':
    run()
