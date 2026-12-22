import subprocess
import tempfile
from pathlib import Path

src = Path(__file__).resolve().parents[2] / 'com/android/systemui/recents/slim'
panel = (src / 'SlimPanel.java').read_text()
assert 'getLongLiveTaskIdsForUser' in panel, 'Keep open list ignored'
assert '.invoke(service, -1)' in panel
assert panel.count('SlimLogic.keptByClearAll(item.favorite, item.persistentId, locked)') == 3


# Exercise the actual queued callbacks and removeTask fallback with a delayed executor.
# Skip card animations after enqueue. The dismissal starts at the end of its animation.
tasks = (src / 'SlimTasks.java').read_text()
clear = panel[panel.index('    private boolean clearAll('):panel.index('        // Only materialized views')] + 'return true; }'
dismiss = panel[panel.index('    public void dismissed('):panel.index('    private void removeCard(')]
dismiss = dismiss.split('    private void announceClosed(')[0]
remove = tasks[tasks.index('    static boolean remove('):tasks.index('    /** RecentController.startApplication:')]
pinch = panel.index('    private void pinchEnded(')
callback = panel[panel.index('                try {', pinch):panel.index('            }\n        });', pinch)]
def method(source, name):
    start = source.index(name)
    return source[start:source.index('\n    }', start) + 6]

logic = (src / 'SlimLogic.java').read_text()
favorites = ''.join(method(panel, name) for name in (
    'private static String readFavorites(', 'private boolean refreshFavorites(', 'private void applyFavorites(')
    if name in panel)
probe = """
import java.util.*;
import java.util.concurrent.Executor;
class RemovalProbe {
    static int user, calls, retries, switchAfter;
    static boolean refused;
    static int last;
    static Runnable afterFirst=()->{};
    static String TAG="";
    static class Log {
        static void d(String tag,String s){}
        static void w(Object... x) {}
        static void w(String tag,String s,Throwable t){}
    }
    static class SlimTasks {
        static class Item {
            int persistentId, owner, userId=11;
            String pkg="work", identifier="test";
            boolean favorite;
            Item(int id){persistentId=id; owner=user;}
        }
        static int currentUser(){return user;}
        static void lookUp(){}
        static Object taskService(){return null;}
        static class Method {
            boolean invoke(Object service,int id){
                last=id;
                if(++calls==switchAfter)user=10;
                if(calls==1)afterFirst.run();
                if(refused)throw new IllegalStateException();
                return true;
            }
        }
        static Method sRemoveTask=new Method();
        static class ActivityManagerWrapper {
            static void removeTask(int id){retries++;}
        }
        REMOVE
    }
    static class SlimLogic {
        static String KEY_FAVORITES="favorites";
        LOGIC
    }
    static class SlimThumbs { static void remove(int id){} }
    static class SlimCardView {
        SlimTasks.Item item=new SlimTasks.Item(17);
        void setFavorite(boolean f){item.favorite=f;}
    }
    List<SlimCardView> cards(){return Collections.emptyList();}
    List<SlimTasks.Item> mLast;
    String mFavoritesValue;
    boolean mSettingsStale;
    static class Bundle extends HashMap<String,Object>{
        void putInt(String k,int v){put(k,v);}
    }
    static class Settings { static class System {static String CONTENT_URI="system";} }
    static class Resolver {
        int reads;
        String stored, mode="normal";
        Bundle call(String uri,String op,String key,Bundle args){
            if(!"GET_system".equals(op)||!"favorites".equals(key)||!Integer.valueOf(user).equals(args.get("_user")))
                throw new AssertionError("incorrect owner or key");
            reads++;
            if(mode.equals("offline"))return null;
            if(mode.equals("error"))throw new SecurityException();
            Bundle result=new Bundle();
            if(!mode.equals("missing"))result.put("value",mode.equals("invalid") ? 1 : stored);
            return result;
        }
    }
    Resolver mResolver=new Resolver();
    FAVORITE_METHODS
    Object mList=new Object();
    Map<String,Object> mStates=new HashMap<>();
    ArrayDeque<Runnable> jobs=new ArrayDeque<>();
    Executor mActions=jobs::add;
    int mSettingsUser=user, edits, pending, lockRead;
    List<SlimTasks.Item> mItems=Arrays.asList(new SlimTasks.Item(17),new SlimTasks.Item(18));
    List<?> keepOpenTasks(){
        lockRead++;
        if(lockLost)return null;
        return protect ? Arrays.asList(protectedId) : Collections.emptyList();
    }
    boolean protect, lockLost;
    int protectedId=18;
    void profileChanged(){}
    void updateEmpty(){}
    int mGeneration;
    long mRemovalVersion, mListSettingsVersion;
    static class Swipes { int pending; Set<Integer> refused=new HashSet<>(); }
    Swipes mSwipes;
    RemovalProbe mMain=this;
    void post(Runnable r){jobs.add(r);}
    void removeCard(SlimCardView c,boolean... confirmed){}
    void announceClosed(SlimCardView c){}
    boolean canReconcile(int owner,int generation,List<SlimTasks.Item> survivors){return owner==user;}
    void forgetTasks(Set<Integer> ids){edits++;pending+=ids.size();}
    void finishRemoval(Set<Integer> ids){pending-=ids.size();}
    Runnable reconcileClearAll(int owner,Set<Integer> remaining){return ()->{};} // parent replay
    Runnable reconcileRemovals(int owner,Set<Integer> remaining,long version){return ()->{};}
    static class View {
        static int GONE=8;
        void setVisibility(int v){}
        void setAlpha(float a){}
    }
    View mContent=new View();
    void fail(Throwable t){throw new AssertionError(t);}
    Runnable pinch(){
        final View content=mContent, warning=null, list=null;
        return () -> { CALLBACK };
    }
    CLEAR
    DISMISS
    public static void main(String[] args){
        int errors=0;
        refused=true; // reflective call throws, wrapper receives the request but supplies no result
        if(SlimTasks.remove(17,"work",0)||retries!=1)
            throw new AssertionError("wrapper dispatch is not confirmation");
        refused=false;
        // Stable owner, stale at enqueue, switch while queued, unknown user,
        // switch before retry, stable retry, switch mid-batch, secondary owner,
        // newly protected task, and a swipe finishing after a user rebind.
        for(boolean all:new boolean[]{false,true})for(int mode=0;mode<10;mode++){
            user=mode==7?10:0;
            RemovalProbe p=new RemovalProbe();
            SlimCardView card=new SlimCardView();
            calls=retries=0;

            refused=mode==4||mode==5;
            switchAfter=mode==4||mode==6?1:0;
            if(mode==1)user=10;
            if(mode==9){
                if(all)continue;
                user=p.mSettingsUser=10;
            }
            if(all)p.clearAll("test"); else p.dismissed(card);
            p.protect=mode==8;
            if(mode==1)user=0;
            if(mode==2)user=p.mSettingsUser=10;
            if(mode==3)user=-1;
            while(!p.jobs.isEmpty())p.jobs.remove().run();
            int expected=mode==1||mode==2||mode==3||mode==9 ? 0 :
                    all && mode!=4 && mode!=6 && mode!=8 ? 2 : 1;
            if((mode==4&&all&&p.mResolver.reads!=2)||calls!=expected||retries!=(mode==5?expected:0)||p.pending!=0||
                    p.edits!=(mode==1||mode==9?0:1)){
                System.err.println("all="+all+" mode="+mode+" calls="+calls+
                        " retries="+retries+" edits="+p.edits+" pending="+p.pending);
                errors++;
            }
        }
        for(int mode=0;mode<3;mode++){
            user=switchAfter=calls=0;
            refused=false;
            RemovalProbe p=new RemovalProbe();
            Runnable end=p.pinch();
            if(mode!=0)p.mContent=new View();
            if(mode==2)user=p.mSettingsUser=10;
            end.run();
            while(!p.jobs.isEmpty())p.jobs.remove().run();
            if(calls!=(mode==0?2:0)||p.edits!=(mode==0?1:0)){
                System.err.println("pinch mode="+mode+" calls="+calls+" edits="+p.edits);
                errors++;
            }
        }
        for(String mode : new String[]{"saved","unset","removed","addedLate","error","offline","missing","invalid","lostLate"}){
            user=switchAfter=calls=0;
            refused=false;
            RemovalProbe p=new RemovalProbe();
            p.mItems.get(1).identifier="other";
            boolean unknown=Arrays.asList("error","offline","missing","invalid").contains(mode);
            p.mResolver.mode=mode;
            if(mode.equals("saved")||unknown)p.mResolver.stored="test";
            if(mode.equals("removed")||mode.equals("unset"))p.applyFavorites("test");
            if(mode.equals("removed"))p.mResolver.stored="";
            boolean ran=p.clearAll("test");
            int selected=p.pending;
            if(mode.equals("addedLate"))p.mResolver.stored="test";
            if(mode.equals("lostLate"))p.mResolver.mode="offline";
            while(!p.jobs.isEmpty())p.jobs.remove().run();
            int expected=unknown?0:mode.equals("saved")?1:2;
            int sent=mode.equals("lostLate")?0:mode.equals("addedLate")?1:expected;
            if(ran==unknown||selected!=expected||calls!=sent||p.pending!=0||(sent==1&&last!=18)){
                System.err.println(mode+" selected="+selected+" calls="+calls+" pending="+p.pending);
                errors++;
            }
        }
        // A task removal is a synchronous Binder call. Change the next task's
        // protections, or the failed task's protections before a fallback retry.
        for(boolean retry:new boolean[]{false,true})
        for(String mode:new String[]{"stable","favorite","keep","lostSettings","lostLocks"}){
            user=switchAfter=calls=retries=0;
            refused=retry;
            RemovalProbe p=new RemovalProbe();
            if(retry)p.mItems=p.mItems.subList(0,1);
            else p.mItems.get(1).identifier="other";
            afterFirst=()->{
                if(mode.equals("favorite"))p.mResolver.stored=retry?"test":"other";
                if(mode.equals("keep")){
                    p.protectedId=retry?17:18;
                    p.protect=true;
                }
                if(mode.equals("lostSettings"))p.mResolver.mode="offline";
                if(mode.equals("lostLocks"))p.lockLost=true;
            };
            p.clearAll("test");
            while(!p.jobs.isEmpty())p.jobs.remove().run();
            boolean stable=mode.equals("stable");
            if(calls!=(stable&&!retry?2:1)||last!=(stable&&!retry?18:17)
                    ||retries!=(stable&&retry?1:0)||p.pending!=0){
                System.err.println(mode+" fallback="+retry+" calls="+calls+" last="+last+" retries="+retries);
                errors++;
            }
        }
        afterFirst=()->{};
        refused=false;
        calls=retries=0;
        RemovalProbe batch=new RemovalProbe();
        batch.mItems=new ArrayList<>();
        for(int i=0;i<15;i++)batch.mItems.add(new SlimTasks.Item(100+i));
        batch.clearAll("test");
        if(batch.lockRead!=1||batch.mResolver.reads!=1)throw new AssertionError("extra UI work");
        while(!batch.jobs.isEmpty())batch.jobs.remove().run();
        System.out.println("15 tasks: locks="+batch.lockRead+" favorites="+batch.mResolver.reads+" removals="+calls);
        if(batch.lockRead!=16||batch.mResolver.reads!=16||calls!=15||retries!=0||batch.pending!=0)errors++;
        if(errors!=0)throw new AssertionError(errors+" invalid removals");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp, "RemovalProbe.java")
    probe = probe.replace('FAVORITE_METHODS', favorites).replace('LOGIC',
            method(logic, 'static Set<String> favorites(') + method(logic, 'static boolean keptByClearAll('))
    probe = probe.replace('android.os.Bundle', 'Bundle').replace('android.content.ContentResolver', 'Resolver')
    clear = clear.replace('android.content.ContentResolver', 'Resolver')
    path.write_text(probe.replace('REMOVE', remove).replace('CLEAR', clear).replace('DISMISS', dismiss)
                    .replace('CALLBACK', callback))
    subprocess.run(['java', str(path)], cwd=tmp, check=True)

generated = Path(__file__).resolve().parents[3] / 'smali/com/android/systemui/recents/slim'
code = (generated / 'SlimTasks.smali').read_text()
signature = 'remove(ILjava/lang/String;ILjava/util/function/IntPredicate;)Z'
dispatch = signature.replace(';)Z', ';Z)Z')
assert 'SlimTasks;->' + dispatch in code.split('.method static ' + signature, 1)[1].split('.end method', 1)[0]
body = code.split('.method private static ' + dispatch, 1)[1].split('.end method', 1)[0]
before, after = body.split('Method;->invoke(', 1)
assert 'SlimTasks;->currentUser()I' in before
check = 'IntPredicate;->test(I)Z'
assert after.index('SlimTasks;->currentUser()I') < after.index(check)
assert after.index(check) < after.rindex('SlimTasks;->currentUser()I') < after.index('ActivityManagerWrapper;->removeTask(')
assert 'SlimTasks$Item;->owner:I' in code, 'card owner missing from generated tasks'
panel_code = (generated / 'SlimPanel.smali').read_text()
for method_name in ('clearAll', 'favorite', 'readSettings', 'hasClearable', 'hasProtectedTask'):
    section, = [m for m in panel_code.split('.method ') if (' ' + method_name + '(') in m.splitlines()[0]]
    assert '->refreshFavorites()Z' in section, 'missing favorite check in ' + method_name
worker, = [s for path in generated.glob('SlimPanel$*.smali')
           if 'SlimPanel;->-$$Nest$smreadFavorites(' in (s := path.read_text())]
assert 'smkeepOpenTasks(' in worker
assert worker.index('Iterator;->next(') < worker.index(check) < worker.index('SlimTasks;->' + signature)
assert any('SlimPanel;->-$$Nest$mrefreshFavorites(' in path.read_text()
           for path in generated.glob('SlimPanel$*.smali')), 'stale favorite observer'
print('Keep open and favorites checked for pinch, animation, Close all and queued removals')
