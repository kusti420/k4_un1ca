"""Production K4Anr against fake exit records and invented traces. No SDK or phone."""
import limits
import subprocess
import tempfile
from pathlib import Path

SRC = Path(__file__).resolve().parents[1]/'src/settings'
STUBS = {
'android.content.Context': '''public class Context{
 public <T> T getSystemService(Class<T> c){return c.cast(new android.app.ActivityManager());}
 public String getPackageName(){return "com.android.settings";}
}''',
'android.app.ActivityManager': '''public class ActivityManager{
 public static java.util.Map<String,java.util.List<ApplicationExitInfo>> exits=new java.util.HashMap<>();
 public static RuntimeException fail;
 public java.util.List<ApplicationExitInfo> getHistoricalProcessExitReasons(String p,int pid,int n){
  if(fail!=null) throw fail;
  return exits.getOrDefault(p,new java.util.ArrayList<>()); }
}''',
'android.app.ApplicationExitInfo': '''public class ApplicationExitInfo{
 public static final int REASON_ANR=6;
 public int reason=REASON_ANR; public long time=System.currentTimeMillis()-60000; public String process,description="bg anr";
 public java.io.InputStream trace; public Exception fail;
 public ApplicationExitInfo(String p){process=p;}
 public int getReason(){return reason;} public long getTimestamp(){return time;}
 public String getProcessName(){return process;} public String getDescription(){return description;}
 public java.io.InputStream getTraceInputStream() throws java.io.IOException{
  if(fail instanceof java.io.IOException) throw (java.io.IOException)fail;
  if(fail!=null) throw (RuntimeException)fail;
  return trace; }
}''',
}
HARNESS = r'''package com.samsung.android.settings.extended.ui;
import android.app.*; import android.content.Context; import java.io.*; import java.util.*;
import java.util.zip.*;
public class AnrHarness{
  static final String UI="com.android.systemui";
  // Every planted value carries this word, so one check covers all positions.
  static final String[] SECRETS={"hunter","Hunter","private.app","@mail","55512345"};

  static ApplicationExitInfo exit(String trace){
    ApplicationExitInfo e=new ApplicationExitInfo(UI);
    if(trace!=null) e.trace=new ByteArrayInputStream(trace.getBytes(java.nio.charset.StandardCharsets.UTF_8));
    return e; }
  static String run(ApplicationExitInfo... e){
    ActivityManager.exits.put(UI,new ArrayList<>(Arrays.asList(e)));
    String out=K4Anr.report(new Context());
    for(String s:SECRETS) if(out.contains(s)) throw new AssertionError("leaked "+s+"\n"+out);
    if(out.length()>2*K4Anr.MAX_SECTION+1000) throw new AssertionError("size "+out.length());
    for(char ch:out.toCharArray()) if(ch!='\n'&&(ch<32||ch>126)) throw new AssertionError("not ascii");
    return out.substring(0,out.indexOf("[settings]")); }
  static void has(String text,String... wanted){
    for(String w:wanted) if(!text.contains(w)) throw new AssertionError("missing "+w+"\n"+text); }
  static void not(String text,String... wanted){
    for(String w:wanted) if(text.contains(w)) throw new AssertionError("unexpected "+w+"\n"+text); }

  static String thread(String name,int tid,String state,String... lines){
    StringBuilder s=new StringBuilder("\""+name+"\" prio=5 tid="+tid+" "+state+"\n"
      +"  | group=\"main\" sCount=1 obj=0x72a1 self=0xb400\n  | sysTid="+(1000+tid)+" nice=0\n  | held mutexes=\n");
    for(String l:lines) s.append("  ").append(l).append('\n');
    return s.append('\n').toString(); }
  static String dump(String... threads){
    return "\n----- pid 1234 at 2026-01-02 03:04:05 -----\nCmd line: com.android.systemui\nDALVIK THREADS (9):\n"
      +String.join("",threads)+"----- end 1234 -----\n"; }

  public static void main(String[] args)throws Exception{
    String chain=dump(
      thread("main",1,"Blocked","at com.android.systemui.statusbar.Bar.update(Bar.java:12)",
        "- waiting to lock <0x0abc> (a java.lang.Object) held by thread 23",
        "at android.os.Handler.dispatchMessage(Handler.java:99)"),
      thread("RenderThread",9,"Native","at com.android.systemui.Unrelated.spin(Unrelated.java:1)"),
      thread("SystemUIBg-2",23,"Blocked","at com.android.systemui.Holder.get(Holder.java:3)",
        "- waiting to lock <0x0def> (a com.android.systemui.Lock) held by thread 40",
        "- locked <0x0abc> (a java.lang.Object)"),
      thread("binder:1234_2",40,"Native",
        "native: #00 pc 000000000009e1a4  /apex/com.android.runtime/lib64/bionic/libc.so (syscall+36) (BuildId: ab12)",
        "at android.os.BinderProxy.transactNative(Native method)",
        "at android.os.BinderProxy.transact(BinderProxy.java:600)",
        "at android.app.IActivityManager$Stub$Proxy.getContentProvider(IActivityManager.java:5)",
        "- locked <0x0def> (a com.android.systemui.Lock)"));
    String out=run(exit(chain));
    has(out,"status=anr\n","time_utc=20","reason=bg anr\n","trace=read\n","thread=main tid=1 state=Blocked\n",
      "  at com.android.systemui.statusbar.Bar.update(Bar.java:12)\n",
      "  - waiting to lock <0x0abc> (a java.lang.Object) held by thread 23\n",
      "thread=SystemUIBg-2 tid=23 state=Blocked\n","thread=binder:1234_2 tid=40 state=Native\n",
      "binder_call=android.app.IActivityManager$Stub$Proxy.getContentProvider\n",
      "  native: #00 pc 000000000009e1a4 libc.so (syscall+36)\n");
    not(out,"Unrelated","cut=","chain=");
    if(out.indexOf("tid=23")>out.indexOf("tid=40")) throw new AssertionError("chain order");

    out=run(exit(dump(
      thread("main",1,"Blocked","- waiting to lock <0x1> (a java.lang.Object) held by thread 2"),
      thread("binder:1_1",2,"Blocked","- waiting to lock <0x2> (a java.lang.Object) held by thread 1"))));
    has(out,"tid=2 state=Blocked","chain=lock_cycle back_to_tid=1\n");
    has(run(exit(dump(thread("main",1,"Blocked","- waiting to lock <0x1> (a java.lang.Object) held by thread 1")))),
      "chain=lock_cycle back_to_tid=1\n");
    has(run(exit(dump(thread("main",1,"Blocked","- waiting to lock <0x1> (a java.lang.Object) held by thread 77")))),
      "chain=holder_not_in_trace tid=77\n");
    String[] deep=new String[20];
    for(int i=0;i<20;i++) deep[i]=thread(i==0?"main":"Thread-"+i,i+1,"Blocked",
      "- waiting to lock <0x1> (a java.lang.Object) held by thread "+(i+2));
    out=run(exit(dump(deep))); has(out,"tid=8 ","cut=lock_chain\n"); not(out,"tid=9 state");

    // No lock: the main stack alone.
    out=run(exit(dump(thread("main",1,"Native","at android.os.MessageQueue.nativePollOnce(Native method)"),
      thread("binder:1_1",2,"Native","at com.android.systemui.Unrelated.x(Unrelated.java:1)"))));
    has(out,"at android.os.MessageQueue.nativePollOnce(Native method)\n"); not(out,"Unrelated","chain=","binder_call");
    // Shrunk code: ART prints "unavailable" and the code offset instead of a file.
    out=run(exit(dump(thread("main",1,"Native","at android.os.BinderProxy.transactNative(Native method)",
      "at android.app.ActivityThread$H.handleMessage(unavailable:1332)","at com.android.systemui.Bar.draw(unavailable)","at a7.c.invoke(unavailable:27)",
      "at a5.k.run(unavailable:hunter)"))));
    has(out,"at android.app.ActivityThread$H.handleMessage(unavailable:1332)\n","at com.android.systemui.Bar.draw(unavailable)\n  at <other code>\n");
    not(out,"hunter");
    // Native frames only.
    out=run(exit(dump(thread("main",1,"Native",
      "native: #00 pc 00000000000a1b2c  /system/lib64/libhwui.so (android::uirenderer::RenderProxy::syncAndDrawFrame()+120)",
      "native: #01 pc 0000000000000100  /system/framework/arm64/boot.oat (art_jni_trampoline+0)",
      "native: #02 pc 0000000000000200  /data/app/~~hunter==/private.app-1/lib/arm64/libhunter.so (hunter_call+4)",
      "native: #03 pc 0000000000000300  [anon:hunter] (hunter+1)"))));
    has(out,"libhwui.so (android::uirenderer::RenderProxy::syncAndDrawFrame+120)","boot.oat (art_jni_trampoline+0)",
      "#02 pc 0000000000000200 <other library>\n","#03 pc 0000000000000300 <other library>\n");

    // Planted private values in every position that must not appear.
    ApplicationExitInfo p=exit("Subject: hunter@mail.example\nCmd line: private.app.hunter\n"+dump(
      thread("main",1,"Blocked",
        "at private.app.hunter.Main.run(Main.java:1)",
        "at com.android.systemui.A.b(hunter@mail.example)",
        "at com.android.systemui.A.b(Hunter SSID.java:1)",
        "at com.android.systemui.A.c(A.java:1) hunter",
        "hunter window title +55512345",
        "| hunter",
        "- waiting to lock <0x1> (a private.app.hunter.Lock<private.app.hunter.Type>) held by thread 2",
        "- locked <0x2> (a java.lang.Class<private.app.hunter.Type>)",
        "- locked <0x3> (a java.lang.Object) hunter",
        "at android.os.BinderProxy.transact(BinderProxy.java:1)",
        "at private.app.hunter.IService$Stub$Proxy.call(IService.java:1)"),
      "\"hunter@mail.example\" prio=5 tid=2 hunterState\n\n",
      thread("OkHttp hunter.example",3,"Waiting","at java.lang.Object.wait(Native method)")));
    p.description="user request after error: Input dispatching timed out (1a2b private.app.hunter/.Secret \"Hunter's SSID\" "
      +"is not responding. Waited 5001ms for MotionEvent hunter@mail.example +55512345)";
    out=run(p);
    has(out,"reason=user request after error: Input dispatching timed out [removed] is not responding. Waited 5001ms",
      "MotionEvent","at <other code>","(a <other class><<other class>>)","thread=other-thread tid=2 state=unknown",
      "binder_call=<other code>\n");
    has(K4Anr.reason("Broadcast of Intent { act=private.app.hunter.GO pkg=com.android.systemui cmp=private.app.hunter/.R }"),
      "Broadcast of Intent","com.android.systemui","[removed]");
    for(String text:new String[]{"executing service com.android.systemui.hunter/.X","executing service hunter.com.android.systemui/.X",
        "hunter","anr hunter anr","55512345","ContentProvider not responding private.app",K4Anr.reason(null)+"hunter"})
      for(String s:SECRETS) if(K4Anr.reason(text).contains(s)) throw new AssertionError("reason "+text);
    if(!K4Anr.reason("executing service com.android.systemui/.SystemUIService").startsWith("executing service com.android.systemui[removed]"))
      throw new AssertionError(K4Anr.reason("executing service com.android.systemui/.SystemUIService"));

    // The four stated results, and the failures around them.
    has(run(),"status=no_anr_in_24h\n");
    has(run(exit(null)),"status=anr\n","trace=none_kept\n");
    ApplicationExitInfo e=exit(null); e.fail=new IOException("hunter"); has(run(e),"trace=unreadable\n");
    e=exit(null); e.fail=new IllegalStateException("hunter"); has(run(e),"trace=unreadable\n");
    e=exit(null); e.fail=new SecurityException("hunter"); has(run(e),"trace=no_permission\n");
    ActivityManager.fail=new SecurityException("hunter"); has(run(),"status=no_permission\n");
    ActivityManager.fail=new IllegalStateException("hunter"); has(run(),"status=history_unavailable\n");
    ActivityManager.fail=null;
    e=exit(chain); e.time-=86400000L; has(run(e),"status=no_anr_in_24h\n");
    e=exit(chain); e.time+=3600000L; has(run(e),"status=no_anr_in_24h\n");
    e=exit(chain); e.reason=4; has(run(e),"status=no_anr_in_24h\n");
    e=exit(chain); e.process=UI+":edgelighting"; has(run(e),"status=no_anr_in_24h\n");
    ApplicationExitInfo older=exit(chain); older.time-=3600000L; older.description="older";
    has(run(older,exit(null)),"reason=bg anr\n","trace=none_kept\n");
    ActivityManager.exits.put("com.android.settings",new ArrayList<>(Arrays.asList(new ApplicationExitInfo("com.android.settings"))));
    String both=K4Anr.report(new Context());
    has(both.substring(both.indexOf("[settings]")),"status=anr\n","trace=none_kept\n");
    ActivityManager.exits.clear();

    // Malformed, truncated, huge.
    has(run(exit("")),"trace=unreadable\n");
    has(run(exit("\u0000\u0001garbage hunter\n\"\n\"main\n  at x\n")),"trace=unreadable\n");
    ByteArrayOutputStream packed=new ByteArrayOutputStream();
    try(GZIPOutputStream z=new GZIPOutputStream(packed)){z.write(chain.getBytes("US-ASCII"));}
    e=exit(null); e.trace=new GZIPInputStream(new ByteArrayInputStream(packed.toByteArray())); has(run(e),"trace=read\n","tid=40");
    e=exit(null); e.trace=new SequenceInputStream(new ByteArrayInputStream(chain.substring(0,chain.indexOf("\"RenderThread")).getBytes()),
      new InputStream(){ public int read() throws IOException{throw new EOFException("hunter");} });
    has(run(e),"trace=partial_read_error\n","thread=main tid=1","chain=holder_not_in_trace tid=23\n");
    e=exit(null); e.trace=new InputStream(){ public int read() throws IOException{throw new EOFException();} };
    has(run(e),"trace=unreadable\n");
    // Endless input stops at the cap.
    final long[] served={0};
    e=exit(null); e.trace=new SequenceInputStream(new ByteArrayInputStream(dump(thread("main",1,"Runnable")).replace("----- end 1234 -----\n","").getBytes()),
      new InputStream(){ public int read(){served[0]++; return 'x';}
        public int read(byte[] b,int o,int n){Arrays.fill(b,o,o+n,(byte)'x'); served[0]+=n; return n;} });
    has(run(e),"cut=input_over_4194304_bytes\n","thread=main");
    if(served[0]>K4Anr.MAX_INPUT+16384) throw new AssertionError("read "+served[0]);
    StringBuilder longLine=new StringBuilder("at com.android.systemui.A.b(A.java:1)");
    for(int i=0;i<5000;i++) longLine.append(".a");
    has(run(exit(dump(thread("main",1,"Runnable",longLine.toString())))),"cut=long_lines\n");
    String[] frames=new String[200];
    for(int i=0;i<200;i++) frames[i]="at com.android.systemui.Deep.call(Deep.java:"+i+")";
    out=run(exit(dump(thread("main",1,"Runnable",frames))));
    has(out,"Deep.java:47)","cut=frames\n"); not(out,"Deep.java:48)");
    String[] many=new String[700];
    many[0]=thread("main",1,"Blocked","- waiting to lock <0x1> (a java.lang.Object) held by thread 650");
    for(int i=1;i<700;i++) many[i]=thread("Thread-"+(i%900),i+1,"Waiting");
    has(run(exit(dump(many))),"cut=threads_over_500\n","chain=holder_not_in_trace tid=650\n");
    String wide="at com.android.systemui."+new String(new char[800]).replace('\0','w')+".call(W.java:1)";
    String[] big=new String[40]; Arrays.fill(big,wide);
    has(run(exit(dump(thread("main",1,"Runnable",big)))),"cut=size\n");
  }
}
'''
with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    files = [SRC/'K4Anr.java', SRC/'K4Exits.java']
    for name, source in STUBS.items():
        path = root.joinpath(*name.split('.')).with_suffix('.java')
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(f'package {name.rpartition(".")[0]};\n{source}')
        files.append(path)
    (root/'AnrHarness.java').write_text(HARNESS)
    limits.run(['javac', '--release', '11', '-nowarn', '-d', root, *files, root/'AnrHarness.java'], check=True)
    limits.run(['java', '-cp', root, 'com.samsung.android.settings.extended.ui.AnrHarness'], check=True)
print('anr: lock chain, cycle, native only, stated results, private data, caps, broken input')
