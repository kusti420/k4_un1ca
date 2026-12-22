# Replay production settings binding, task dispatch and quick-switch with failing providers.
from pathlib import Path
import tempfile,subprocess as sp,sys
def src(file):
    root = Path(__file__).resolve().parents[2] / 'com/android/systemui/recents/slim'
    return (root / (file+'.java')).read_text()
s=src('SlimPanel')
def body(start,end):
 assert s.count(start)==1
 a=s.index(start)
 return s[a:s.index(end,a+len(start))]
for token in ['rq.blacklist = mBlacklist;', 'rq.owner = mSettingsUser;', 'rq.settingsContext = mSettingsContext;']:
 assert token in s
assert 'SlimLogic.order(pkgs, firstIsTop, rq.blacklist' in src('SlimTasks')
header='''package com.android.systemui.recents.slim;
import java.util.*;
class Main {
 static class Resolver {
  String fault="";boolean empty; int id,reads,failAt=-1,attempts;
  Set<String> keys = new HashSet<>();
  Resolver(int id){this.id=id;}
  Bundle call(String uri,String method,String key,Bundle args){
    if (!"GET_system".equals(method)||!key.equals(SlimLogic.KEY_BLACKLIST)||!Integer.valueOf(id).equals(args.get("_user"))) throw new Error();
    String value=Settings.System.getString(this,key);
    if(fault.equals("null"))return null;
    Bundle b=new Bundle();
    if(!fault.equals("missing"))b.put("value",fault.equals("wrong")?42:value);
    if(fault.equals("switch"))SlimTasks.user++;
    return b;
  }
  void registerContentObserver(String key,boolean flag,Object o){
   if (++attempts==failAt || failAt==-2) throw new IllegalStateException("registration");
   keys.add(key);
  }
  void unregisterContentObserver(Object o){
    keys.clear();
    if(failAt==-2)throw new IllegalStateException("unregistration");
  }
 }
 static class Bundle extends HashMap<String,Object>{void putInt(String k,int x){put(k,x);}}
 static class Log {static void e(String t,String msg,Throwable e){throw new AssertionError(e);}static void w(String t,String msg,Throwable e){}}
 static final String TAG="";
 static class Context {
  Resolver r;
  Context(int id){r=new Resolver(id);}
  Resolver getContentResolver(){return r;}
 }
 static class SlimTasks {
  static int started;
  static class Item {int id;}
  static class Request {Map<Integer,Integer> states;Set<String> blacklist,favorites;int max,mode,owner,firstExpanded;String iconPack;Context settingsContext;long labelVersion;}
  static class Result {List<Integer> items=new ArrayList<>();}
  static String[] pkgs(int user){return new String[]{"top","hidden."+user,"ok"};}
  static Result load(Context app,Request rq){
    if(rq.owner!=user||rq.settingsContext.r.id!=user)throw new AssertionError("foreign");
    Result result=new Result();
    for(int i:SlimLogic.order(pkgs(user),true,rq.blacklist,new boolean[3],new boolean[3],rq.firstExpanded,rq.max))result.items.add(i);
    return result;
  }
  static Item previous(Context app,Set<String> hidden,int id){
   Item i=new Item(); i.id=SlimLogic.previousIndex(pkgs(id),true,hidden);return i;
  }
  static void start(Context c,Item item,int owner){started=item.id;}
  static void start(Context c,Item item,int owner,java.util.function.BooleanSupplier check){
   if(check.getAsBoolean())started=item.id;
  }

  static int user;
  static Context foreground;
  static int currentUser(){return user;}
  static Context forUser(Context owner,int id){return id<0?null:id==0?owner:foreground;}
 }
 static class Settings {
  static class System {
   static final String CONTENT_URI="system";static String getUriFor(String k){return k;}
   static int getInt(Resolver r,String key,int fallback){return fallback;}
   static String getString(Resolver r,String key){
    if (!key.equals(SlimLogic.KEY_BLACKLIST))return null;
    r.reads++;
    if(r.fault.equals("throw"))throw new IllegalStateException("failure");
    if(r.fault.equals("blank"))return "";
    if(!r.fault.equals("")||r.empty)return null;
    return "hidden."+r.id;
   }
  }
 }
 Object mSettings=new Object();
 Context mApp=new Context(0);
 int mMode,mMaxApps,mRadiusDp,mAnimation;
 boolean mLeft,mMemClear,mPinning;
 Set<String> mBlacklist;
 int mListSettingsVersion=0;
 List<Integer> mLast; long mLastLabelVersion,mRemovalVersion;
 Map<Integer,Integer> mStates=new HashMap<>();Set<Integer> mRemoving=new HashSet<>();
 static class Configuration {int orientation=0,smallestScreenWidthDp=380; static int ORIENTATION_LANDSCAPE=2;}
 Main mCtx=this;
 Main getResources(){return this;}
 Configuration getConfiguration(){return new Configuration();}
 void removeIds(List<Integer> items,Set<Integer> removing){items.removeAll(removing);}
 void hide(boolean b){mShowing=false;}
 Main mSidebar=null;
 void cancelQueued(){}
 boolean mShowing,mRestricted;
 void fail(Throwable t){throw new AssertionError(t);}
 long labelVersion(){return 1;}
 static class Queue{
  boolean delay; Runnable pending;
  void post(Runnable r){r.run();}
  void execute(Runnable r){if(delay)pending=r;else r.run();}
 }
 Queue mMain=new Queue(),mLoader=new Queue(),mActions=new Queue();

 void watchIconTheme(){}
 void profileChanged(){mSettingsStale=true;mFavoritesValue=null;}
 void refreshFavorites(){}
'''
srcbody=body('    private Set<String> hiddenApps()', '    @Override')+body('    private android.content.ContentResolver mResolver;', '    private Context windowContext()')+body('    private void invalidateTaskSettings()', '    private long labelVersion()')
p=header+srcbody.replace('android.content.ContentResolver','Resolver').replace('android.os.Bundle','Bundle')
p+='String message(String restriction){'+body('    private void show(String restriction)', '        mTheme.load(mCtx);').split('registerOnce();')[1]+'return restriction;}'
p+=body('    void previous() {','    private Set<String> hiddenApps()').replace('android.content.ContentResolver','Resolver')
p+=body('    private static final class Pending {','    /** RecentController.preloadRecentApps:').replace('android.os.SystemClock.uptimeMillis()', '0L')
p+='''
 boolean listed(int id){return startLoad().result.items.contains(1);}
 boolean previous(int id){SlimTasks.started=-1;previous();return SlimTasks.started==1;}
 static int fail=0,n=0;
 static void expect(boolean b,String label){n++;if(!b){fail++;if(fail<5)System.out.println("failed "+label);}}
 public static void main(String[] args) {
  for(int id:new int[]{0,10,11,150}){
   for(String mode:new String[]{"","throw","null","missing","wrong","switch"}){
    for(boolean empty:new boolean[]{false,true}){
     Main p=new Main(); SlimTasks.user=id==0?10:0; SlimTasks.foreground=new Context(10);
     p.readSettings();
     if(!p.mBlacklist.contains("hidden."+SlimTasks.user))throw new Error();
     SlimTasks.user=id;SlimTasks.foreground=new Context(id);
     Resolver r=SlimTasks.forUser(p.mApp,id).r;
     r.fault=mode;r.empty=empty;
     for(int round=0;round<4;round++){
      SlimTasks.user=id;p.readSettings();
      expect(p.mResolver==r && (p.mBlacklist==null||!p.mBlacklist.contains("hidden."+(id==0?10:0))),"foreign");
      expect(p.listed(id)==(empty&&mode.isEmpty()),"listed "+id+" "+mode);
      expect(p.previous(id)==(empty&&mode.isEmpty()),"previous "+id+" "+mode);
     }
     SlimTasks.user=id;r.fault="";p.readSettings();
     expect(p.listed(id)==empty && p.previous(id)==empty,"reopen");
     p.mSettingsStale=true;r.empty=!empty;
     p.mPreload=new Pending();p.mLast=new ArrayList<>();p.readSettings();
     expect(p.mPreload==null && p.mLast==null && p.listed(id)!=empty,"stale preload");
    }
   }
   for(String later:new String[]{"unchanged","hidden","null","throw","switch"}){
    Main p=new Main(); SlimTasks.user=id;SlimTasks.foreground=new Context(id);
    Resolver r=SlimTasks.forUser(p.mApp,id).r;
    r.empty=true;p.readSettings();p.mActions.delay=true;
    p.previous(id);
    expect(p.mActions.pending!=null && SlimTasks.started==-1,"waiting");
    if(later.equals("hidden"))r.empty=false;
    else if(!later.equals("unchanged"))r.fault=later;
    p.mActions.pending.run();
    expect(SlimTasks.started==(later.equals("unchanged")?1:-1),"queued "+id+" "+later);
   }
   // No observer coverage: recheck on every bind, including after a missed change.
   Main q=new Main();
   SlimTasks.user=id;SlimTasks.foreground=new Context(id);
   Resolver rr=SlimTasks.forUser(q.mApp,id).r;
   rr.failAt=-2;
   try {
    rr.fault="blank";
    expect(q.message(null)==null && q.listed(id) && q.previous(id),"blank list");
    q.mLast=new ArrayList<>();q.mPreload=new Pending();rr.fault="";
    expect(q.message(null)==null && q.mLast==null && q.mPreload==null && !q.listed(id),"missed change");
    rr.fault="throw";
    expect("Recents settings unavailable. Try again.".equals(q.message(null)),"message");
    expect("locked".equals(q.message("locked")),"lock precedence");
    rr.failAt=-1;rr.fault="";rr.empty=true;
    q.mRestricted=q.mShowing=true;
    expect(!q.previous(id) && !q.mShowing && SlimTasks.started==-1,"dismiss only");
    expect(q.message(null)==null && q.listed(id) && rr.keys.size()==SlimLogic.READ_KEYS.length,"recovered");
    rr.empty=false;
    expect(!q.previous(id) && q.mSettingsStale && q.mLast==null,"quick-switch saw changed value");
    expect(q.message(null)==null && !q.listed(id),"refresh after quick-switch");
    rr.fault="null";
    expect(!q.previous(id) && q.mSettingsStale && q.mLast==null,"quick-switch outage");
    SlimTasks.user=-1;
    expect(q.message(null)!=null && !q.listed(id) && !q.previous(id),"unknown user");
   } catch(IllegalStateException ex){expect(false,"observer service failure");}
   for(int k=0;k<=SlimLogic.READ_KEYS.length;k++){
    Main p=new Main();
    SlimTasks.user=id;SlimTasks.foreground=new Context(id);
    Resolver r=SlimTasks.forUser(p.mApp,id).r;r.failAt=k;
    boolean threw=false;
    try{p.bindSettings();}catch(IllegalStateException ex){threw=true;}
    expect(!threw && (k==0||r.keys.isEmpty()),"partial");
    p.bindSettings();
    expect(r.keys.size()==SlimLogic.READ_KEYS.length,"rebind");
   }
  }
  System.out.println("checks="+n+" failures="+fail);
  if(fail!=0 || n!=928) System.exit(4);
 }
}
'''
with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp).resolve()
  (t/'Main.java').write_text(p)
  (t/'SlimLogic.java').write_text(src('SlimLogic'))
  sp.run(['javac','-J-XX:ActiveProcessorCount=1','-J-Xmx128m','-d',t,t/'Main.java',t/'SlimLogic.java'],check=True)
  code=sp.run(['java','-XX:ActiveProcessorCount=1','-Xmx96m','-cp',t,'com.android.systemui.recents.slim.Main']).returncode
  sys.exit(code)
