"""Host test of the export's failure counts (K4Failures), real source against stubs. Run under fair-run 1 1."""
import os
from pathlib import Path
from limits import run
from tempfile import TemporaryDirectory

PKG = 'com.samsung.android.settings.extended.ui.'
STUBS = {
    'android.os.DropBoxManager': '''
        public static java.util.TreeMap<Long,String> box=new java.util.TreeMap<>();
        public static String failTag="", failure="", offTag="";
        public static int opened, closed, calls;
        public static class Entry implements AutoCloseable {
            private final long t; Entry(long t){this.t=t; opened++;}
            public long getTimeMillis(){return t;}
            public String getText(int n){throw new AssertionError("PRIVATE text read");}
            public java.io.InputStream getInputStream(){throw new AssertionError("PRIVATE text read");}
            public void close(){closed++;}
        }
        public Entry getNextEntry(String tag,long after){
            calls++;
            if(failure.equals("denied")) throw new SecurityException("PRIVATE com.planted.secretapp");
            if(failure.equals("hang")) try{Thread.sleep(60000);}catch(InterruptedException e){}
            if(tag!=null && tag.equals(failTag)) throw new IllegalStateException("PRIVATE holiday");
            for(java.util.Map.Entry<Long,String> e:box.tailMap(after,false).entrySet())
                if(tag==null || tag.equals(e.getValue())) return new Entry(e.getKey());
            return null;
        }
        public boolean isTagEnabled(String tag){return !tag.equals(offTag);}''',
    'android.app.ApplicationExitInfo': '''public static final int REASON_CRASH=4, REASON_CRASH_NATIVE=5,
        REASON_ANR=6, REASON_LOW_MEMORY=3;
        private final int r; private final long t;
        public ApplicationExitInfo(int r,long t){this.r=r;this.t=t;}
        public int getReason(){return r;} public long getTimestamp(){return t;}
        public String getDescription(){throw new AssertionError("PRIVATE description read");}
        public String getProcessName(){return "com.planted.secretapp";}''',
    'android.app.ActivityManager': '''
        public static java.util.Map<String,java.util.List<ApplicationExitInfo>> exits=new java.util.HashMap<>();
        public static String failPackage="";
        public java.util.List<ApplicationExitInfo> getHistoricalProcessExitReasons(String p,int pid,int max){
            if(p.equals(failPackage)) throw new SecurityException("PRIVATE "+p);
            return exits.getOrDefault(p,new java.util.ArrayList<>());
        }''',
    'android.content.Context': '''public static boolean noBox;
        public <T> T getSystemService(Class<T> k){
            if(noBox && k==android.os.DropBoxManager.class) return null;
            try{return k.getDeclaredConstructor().newInstance();}catch(Exception e){throw new RuntimeException(e);}
        }''',
    PKG+'K4State': '''class K4State { static String time(long t){
        return java.time.Instant.ofEpochMilli(t).truncatedTo(java.time.temporal.ChronoUnit.MINUTES).toString();} }''',
}

MAIN = r'''
package com.samsung.android.settings.extended.ui;

import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.content.Context;
import android.os.DropBoxManager;

public class Check {
    static final long NOW=1800000000000L, H=3600000L, D=24*H;
    static void check(String text,String... lines){
        for(String line:lines) if(!("\n"+text).contains("\n"+line+"\n")) throw new AssertionError(line+" not in\n"+text);
    }
    static String at(long t){return K4State.time(t);}
    static String run(){
        String text=K4Failures.summary(new Context(),NOW);
        for(String line:text.split("\n")) if(!line.matches("[a-z0-9_]+=[a-zA-Z0-9._,:@+=-]+")) throw new AssertionError(line);
        for(String word:new String[]{"PRIVATE","holiday","secretapp","com."})
            if(text.contains(word)) throw new AssertionError(word+" in\n"+text);
        if(DropBoxManager.opened!=DropBoxManager.closed) throw new AssertionError("entry left open");
        return text;
    }
    static void add(long t,String tag){DropBoxManager.box.put(t,tag);}
    static ApplicationExitInfo exit(int r,long t){return new ApplicationExitInfo(r,t);}
    static final String NONE="24h:0,7d:0,ahead:0,newest:none";

    public static void main(String[] a){
        // Empty box: not known, never zero.
        String text=run();
        check(text,"fail_time="+at(NOW),"fail_box=empty","fail_box_since=unknown",
            "fail_server_crash=unknown","fail_other_app_anr=unknown","fail_exit_phone=no_records");

        // The limits of both windows, and a stamp ahead of a clock that went back.
        add(NOW-30*D,"SYSTEM_BOOT");
        add(NOW-7*D-1,"system_app_crash"); add(NOW-7*D,"system_app_crash");
        add(NOW-D-1,"system_app_crash"); add(NOW-D,"system_app_crash"); add(NOW,"system_app_crash");
        add(NOW+5*H,"system_server_watchdog");
        add(NOW-8*D,"data_app_anr");
        add(NOW-H,"com.planted.secretapp");
        text=run();
        check(text,"fail_box=read","fail_box_since="+at(NOW-30*D),
            "fail_system_app_crash=24h:2,7d:4,ahead:0,newest:"+at(NOW),
            "fail_server_watchdog=24h:0,7d:0,ahead:1,newest:"+at(NOW+5*H),
            "fail_other_app_anr=24h:0,7d:0,ahead:0,newest:"+at(NOW-8*D),
            "fail_server_crash="+NONE,"fail_tombstone="+NONE,"fail_server_restart="+NONE);

        // One failing tag, one switched off: the others still count.
        DropBoxManager.failTag="system_app_crash"; DropBoxManager.offTag="data_app_crash";
        text=run();
        check(text,"fail_system_app_crash=unavailable","fail_other_app_crash=off","fail_server_crash="+NONE);
        DropBoxManager.failTag=""; DropBoxManager.offTag="";

        // Trimmed: the box starts an hour ago and says so.
        DropBoxManager.box.clear(); add(NOW-H,"clockpackage");
        check(run(),"fail_box_since="+at(NOW-H),"fail_server_crash="+NONE);

        // A thousand entries, all of one class; only that class and the oldest are fetched.
        DropBoxManager.box.clear();
        for(int i=0;i<1000;i++) add(NOW-1000+i,"data_app_crash");
        DropBoxManager.calls=0; long begin=System.nanoTime();
        check(run(),"fail_other_app_crash=24h:1000,7d:1000,ahead:0,newest:"+at(NOW-1));
        if(DropBoxManager.calls>1000+15+1) throw new AssertionError("calls "+DropBoxManager.calls);
        if(System.nanoTime()-begin>5000000000L) throw new AssertionError("slow");

        // More than the walk allows: the newest are not reached, so no number at all.
        for(int i=0;i<1500;i++) add(NOW-5000+i,"data_app_crash");
        DropBoxManager.calls=0;
        check(run(),"fail_other_app_crash=unavailable","fail_other_app_anr=unavailable");
        if(DropBoxManager.calls>K4Failures.ENTRIES+20) throw new AssertionError("calls "+DropBoxManager.calls);
        DropBoxManager.box.clear(); add(NOW-D,"SYSTEM_BOOT");

        for(String failure:new String[]{"denied","nobox","hang"}) {
            DropBoxManager.failure=failure; Context.noBox=failure.equals("nobox");
            K4Failures.waitMillis=failure.equals("hang")?200:10000;
            begin=System.nanoTime();
            text=K4Failures.summary(new Context(),NOW);
            if(System.nanoTime()-begin>5000000000L || text.contains("24h:") || text.contains("PRIVATE"))
                throw new AssertionError(failure+text);
            check(text,"fail_box=unavailable");
        }
        check(text,"fail_exits=unavailable");
        DropBoxManager.failure=""; Context.noBox=false; K4Failures.waitMillis=10000;

        // Exits: only crash, native and ANR; history starts at the oldest record of any kind.
        ActivityManager.exits.put("com.android.phone",java.util.Arrays.asList(
            exit(4,NOW-H), exit(5,NOW-2*D), exit(6,NOW-8*D), exit(3,NOW-9*D)));
        ActivityManager.exits.put("com.android.bluetooth",java.util.Arrays.asList(exit(10,NOW-2*H)));
        ActivityManager.exits.put("com.android.nfc",java.util.Arrays.asList(exit(4,NOW-6*D), exit(1,NOW-20*D)));
        ActivityManager.exits.put("com.samsung.android.nfc",java.util.Arrays.asList(exit(1,NOW-2*D)));
        ActivityManager.failPackage="com.sec.imsservice";
        check(run(),"fail_exit_phone=24h:1,7d:2,ahead:0,newest:"+at(NOW-H)+",since:"+at(NOW-9*D),
            "fail_exit_bluetooth="+NONE+",since:"+at(NOW-2*H),
            "fail_exit_nfc=24h:0,7d:1,ahead:0,newest:"+at(NOW-6*D)+",since:"+at(NOW-2*D),
            "fail_exit_ims=unavailable","fail_exit_permission=no_records","fail_exit_wifi_app=no_records");
    }
}
'''


def main():
    root = Path(__file__).resolve().parents[1]
    src = Path(os.environ.get('K4_SRC', root/'src'))
    with TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        sources = []
        for name, body in {**STUBS, PKG+'Check': MAIN}.items():
            package, cls = name.rsplit('.', 1)
            path = tmp/'java'/Path(*package.split('.'))/(cls+'.java')
            path.parent.mkdir(parents=True, exist_ok=True)
            if name == PKG+'Check':
                path.write_text(body)
            elif name == PKG+'K4State':
                path.write_text(f'package {package};\n{body}\n')
            else:
                path.write_text(f'package {package};\npublic class {cls} {{\n{body}\n}}\n')
            sources.append(str(path))
        sources.append(str(src/'settings/K4Failures.java'))
        run(['javac', '--release', '11', '-d', str(tmp/'out'), *sources], check=True)
        run(['java', '-cp', str(tmp/'out'), PKG+'Check'], check=True)
    print('K4Failures: counts, limits and privacy pass')


if __name__ == '__main__':
    main()
