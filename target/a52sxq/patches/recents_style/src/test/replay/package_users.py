"""Run with the path to the recents_style module. Host-only package dispatch model."""
from pathlib import Path
import tempfile,subprocess,sys
pkg='com/android/systemui/recents/slim'
src=Path(sys.argv[1])/'src'/pkg
s=(src/'SlimPanel.java').read_text()
start=s.index('        IntentFilter pkg =',s.index('private void registerOnce()'))
body=s[start:s.index('\n    }',start)]
with tempfile.TemporaryDirectory() as tmp:
    f=Path(tmp)/'PackageUsers.java'
    f.write_text('''package com.android.systemui.recents.slim;
public class PackageUsers {
    static class Intent { static String ACTION_PACKAGE_CHANGED="changed", ACTION_PACKAGE_REPLACED="replaced",
            ACTION_PACKAGE_REMOVED="removed", ACTION_PACKAGE_ADDED="added"; }
    static class IntentFilter extends java.util.HashSet<String> {
        IntentFilter(String action){add(action);}
        void addAction(String action){add(action);}
        void addDataScheme(String scheme){add(scheme);}
    }
    static class Handler {}
    static String TAG="tag";
    static class Log {static void w(String tag,String message,Throwable t){}}
    interface BroadcastReceiver { void receive(String pkg); }
    public static class Context {
        static final int RECEIVER_EXPORTED=2;
        boolean rejected,all; int calls;
        BroadcastReceiver receiver; IntentFilter filter;
        public void registerReceiverForAllUsers(BroadcastReceiver r,IntentFilter f,String permission,Handler h,int flags){
            if(rejected) throw new SecurityException();
            all=true;
            registerReceiver(r,f,flags);
        }
        public void registerReceiver(BroadcastReceiver r,IntentFilter f,int flags){
            if(++calls!=1 || flags!=RECEIVER_EXPORTED) throw new AssertionError();
            receiver=r;filter=f;
        }
        void dispatch(int user,String action) {
            if(filter.contains("package") && filter.contains(action) && (all || user==0)) receiver.receive("example");
        }
    }
    final Context mApp=new Context();
    final SlimLabelCache<String,String> labels=new SlimLabelCache<>();
    final BroadcastReceiver mPackages=pkg->labels.forget(pkg);
    void register(){
''' + body + '''
    }
    void test(int user,boolean rejected,String action){
        mApp.rejected=rejected;
        register();
        long v=labels.configure("","en-US",420,32);
        String key=SlimLogic.labelKey(user,"example/.Main","example","");
        labels.put(v,key,"before");
        if(labels.get(v,key)==null) throw new AssertionError("cache never populated");
        mApp.dispatch(user,action);
        if(labels.get(labels.configure("","en-US",420,32),key)!=null)
            throw new AssertionError("stale after "+action+" for user "+user);
    }
    public static void main(String[] args) {
        for(String action:new String[]{"changed","replaced","removed","added"}) {
            new PackageUsers().test(0,true,action);
            for(int user:new int[]{0,10,11}) new PackageUsers().test(user,false,action);
        }
        System.out.println("16 package routes passed, including owner fallback");
    }
}
''')
    subprocess.run(['javac','-d',tmp,src/'SlimLogic.java',src/'SlimLabelCache.java',f],check=True)
    sys.exit(subprocess.run(['java','-cp',tmp,pkg.replace('/','.')+'.PackageUsers']).returncode)
