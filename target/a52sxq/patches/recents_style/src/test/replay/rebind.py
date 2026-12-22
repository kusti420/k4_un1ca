from pathlib import Path
import tempfile,subprocess
def src(name):
 return (Path(__file__).resolve().parents[2]/'com/android/systemui/recents/slim'/(name+'.java')).read_text()
panel=src('SlimPanel')
def method(k):
 assert panel.count(k)==1,k
 a=panel.index(k)
 return panel[a:panel.index('\n    }',a)+6]
keys=['private boolean clearAll(', 'private void forgetTasks(', 'private void finishRemoval(', 'private static void removeIds(', 'private List<SlimCardView> cards(', 'private void updateEmpty(', 'private boolean refreshFavorites(', 'private static String readFavorites(', 'private void applyFavorites(', 'private static final class Pending {', 'private boolean matchesList(', 'private Pending startLoad(']
keys.extend(['private Set<String> hiddenApps()', 'private static Set<String> hiddenApps('])
if 'private Runnable reconcileRemovals(' in panel:
 keys.extend(['private Runnable reconcileRemovals(', 'private boolean canReconcile(', 'private static final class Swipes {'])
elif 'private Runnable reconcileClearAll(' in panel:
 keys.extend(['private Runnable reconcileClearAll(', 'private boolean canReconcile('])
keys.extend(['public void dismissed(', 'private void removeCard('])
if 'private void announceClosed(' in panel:
 keys.append('private void announceClosed(')
body='\n'.join(method(k) for k in keys)
if 'private Swipes mSwipes;' in panel:
 body+='\nprivate Swipes mSwipes;'
else:
 body+='\nObject mSwipes;'
body=body.replace('android.os.Bundle','Bundle').replace('android.content.ContentResolver','Resolver').replace('android.os.SystemClock.uptimeMillis()', '0L')

# Only the list/animation surface, provider and task service are doubles.
# Run the panel callbacks on separately drained queues to cover each delivery order.
fixture = """import java.util.*;
import java.util.concurrent.Executor;
class Test {
 static class Queue extends ArrayDeque<Runnable> implements Executor {
   public void execute(Runnable r){add(r);} void post(Runnable r){add(r);}
   void postDelayed(Runnable r,int ms){} void removeCallbacks(Runnable r){}
   void drain(){while(!isEmpty()) remove().run();}
 }
 Queue mLoader=new Queue(), mMain=new Queue(), anim=new Queue(), mActions=new Queue();
 static class Log {static void w(Object... x){} static void e(Object...x){} static void d(Object...x){}}
 static class Settings {static class System {static String CONTENT_URI="system";}}
 static class Bundle extends HashMap<String,Object>{void putInt(String k,int i){put(k,i);}}
 class Resolver {String value="p9",hidden=""; boolean offline,blocked;
 Bundle call(Object uri,String op,String key,Bundle args){boolean filter=key.equals(SlimLogic.KEY_BLACKLIST);
 if(filter?blocked:offline)return null;
 Bundle b=new Bundle();b.put("value",filter?hidden:value);return b;}}
 Resolver mResolver=new Resolver();
 static class SlimThumbs{static void remove(int i){}}
 static class SlimTasks{
   static int user=10; static int currentUser(){return user;}
   static class Request{Map states; Set blacklist,favorites; int max,mode,owner,firstExpanded; String iconPack;Object settingsContext;long labelVersion;}
   static class Item{String identifier,pkg,label="Work";int persistentId,owner=10;boolean favorite;
    Item(int i){identifier=pkg="p"+i;persistentId=i;}}
   static class Result{List<Item> items=new ArrayList<>();}
   static Result load(Test t,Request rq){
     Result r=new Result();
     t.loads++;
     if(!t.failLoad && rq.owner==user) for(int id:t.service) {
      if(rq.blacklist.contains("p"+id))continue;
      Item i=new Item(id);i.favorite=rq.favorites.contains(i.identifier);r.items.add(i);
     }return r;
   }
   static Test t;
   static boolean remove(int id,String pkg,int owner){
     return user==owner&&remove(id,pkg,owner,null);
   }
   static boolean remove(int id,String pkg,int owner,java.util.function.IntPredicate retry){
     if(id==8&&t.mode.equals("refuse"))return false;
     if(t.mode.contains("deny"+id))return false;
     assert t.service.remove(id);
     if(id==7){
       if(t.mode.equals("keep"))t.locks=List.of(8);
       if(t.mode.equals("star")){t.mResolver.value="p8|p9";t.mMain.post(()->t.refreshFavorites());}
       if(t.mode.equals("error"))t.mResolver.offline=true;
     }
     return true;
   }
 }
 String mode;
 Set<Integer> service=new TreeSet<>(List.of(7,8,9)),mRemoving=new HashSet<>();
 List<?> locks=List.of(); List<?> keepOpenTasks(){return locks;}
 static class Configuration{static int ORIENTATION_LANDSCAPE=2; int orientation,smallestScreenWidthDp;}
 Test mCtx=this,mApp=this; Test getResources(){return this;}Configuration getConfiguration(){return new Configuration();}
 static class Animator{}
 static class AnimatorListenerAdapter{public void onAnimationEnd(Animator a){}}
 static class View{static int VISIBLE=0,GONE=8;int visibility;void setVisibility(int i){visibility=i;}}
 class SlimCardView extends View{
   SlimTasks.Item item; SlimCardView(SlimTasks.Item i){item=i;}void setFavorite(boolean b){item.favorite=b;}
   SlimCardView animate(){return this;} SlimCardView alpha(float f){return this;}SlimCardView setDuration(int i){return this;}
   AnimatorListenerAdapter listener;
   SlimCardView setListener(AnimatorListenerAdapter l){listener=l;return this;}
   void start(){anim.add(()->listener.onAnimationEnd(new Animator()));}
 }
 static class SlimText{static String get(Object c,String s){return s;}}
 boolean locked;
 boolean guardCard(SlimCardView c){if(locked)c.item.label="Hidden";return !locked;}
 List<String> spoken=new ArrayList<>();
 class Layout extends ArrayList<View>{
   void announceForAccessibility(String s){spoken.add(s);}
   View getChildAt(int i){return get(i);}int getChildCount(){return size();}void removeView(View v){remove(v);}}
 Layout mList=new Layout();
 View mEmpty=new View(),mScroll=new View();
 int mSettingsUser=10,mGeneration=1,mMode,mMaxApps=15,mBuilt,binds,loads;
 long mListSettingsVersion,mRemovalVersion,mLastLabelVersion,labels;
 Map<String,Integer> mStates=new HashMap<>();
 int[] mOwnColors;List<SlimTasks.Item> mLast,mItems;
 Set<String> mBlacklist=new HashSet<>();Object mSettingsContext;
 boolean mShowing=true,mAdded=true,mRestricted,mSettingsStale,failLoad;
 Pending mPreload; Runnable mLate;
 String mIconPack,mFavoritesValue; static String TAG="tag";
 long labelVersion(){return labels;}
 void addWindow(){mAdded=true;}
 void profileChanged(){hide(false);}
 void hide(boolean b){mGeneration++;mShowing=mAdded=false;mList=null;}
 void updateMemoryLater(){}void fail(Throwable t){throw new AssertionError(t);}
 void populate(List<SlimTasks.Item> items,int generation,boolean reset){
   assert !reset;
   populate(items,generation);
 }
 void populate(List<SlimTasks.Item> items,int generation){
   assert generation==mGeneration;binds++;mList.clear();mItems=new ArrayList<>(items);mSwipes=null;
   for(SlimTasks.Item i:mItems)mList.add(0,new SlimCardView(i));
   mBuilt=mItems.size();updateEmpty();
 }
 BODY
 Set<Integer> visible(){Set<Integer>s=new TreeSet<>();for(SlimCardView c:cards())assert s.add(c.item.persistentId);return s;}
 void setup(String m){
   SlimTasks.t=this;SlimTasks.user=10; mode=m;
   mLast=new ArrayList<>();for(int i:service)mLast.add(new SlimTasks.Item(i));
   populate(mLast,mGeneration);refreshFavorites();
 }
 void drain(){for(int i=0;i<5;i++){mMain.drain();mLoader.drain();}assert mMain.isEmpty()&&mLoader.isEmpty();}
 public static void main(String[] args){
  int errors=0;
  for(String scenario:List.of("refuse","ok","switch","hide","locked","stale","missing","partial","generation","last",
                           "lastRefused","switchRefused","rebind","rebindRefused")){
   Test t=new Test();
   boolean refused=List.of("refuse","stale","missing","partial").contains(scenario)||scenario.endsWith("Refused");
   boolean last=scenario.startsWith("last");
   t.service.remove(7);
   if(last)t.service.remove(9);
   t.setup(refused?"refuse":"ok");
   SlimCardView card=t.cards().stream().filter(c->c.item.persistentId==8).findFirst().get();
   t.dismissed(card);
   assert t.mLast.size()==t.service.size()-1&&t.mRemoving.equals(Set.of(8));
   assert last?(!t.mShowing&&t.mList==null):(t.mShowing&&t.visible().equals(Set.of(9)));
   boolean premature=!t.spoken.isEmpty();
   t.mActions.drain();
   assert t.mRemoving.isEmpty();
   premature|=!t.spoken.isEmpty();
   switch(scenario){
    case "switch":case "switchRefused":SlimTasks.user++;break;
    case "rebind":case "rebindRefused":t.populate(t.mLast,t.mGeneration);break;
    case "hide":t.hide(false);break;
    case "generation":t.mGeneration++;break;
    case "locked":t.locked=true;break;
    case "missing":t.service.remove(8);break;
    case "partial":t.service.remove(9);break;
    case "stale":t.service.add(11);break;
   }
   t.drain();
   boolean restore=scenario.equals("refuse")||scenario.equals("stale");
   Set<Integer> expected=restore?Set.of(8,9):Set.of(9);
   List<String> speech=scenario.equals("ok")?List.of("Work closed"):
       scenario.equals("locked")?List.of("Hidden closed"):List.of();
   if(premature||!t.spoken.equals(speech)||(t.mShowing&&!t.visible().equals(expected))
      ||t.loads!=(refused&&!scenario.endsWith("Refused")?1:0)||t.mLast.size()!=(last?0:expected.size())){
    System.err.println("swipe "+scenario+" early="+premature+" speech="+t.spoken+" loads="+t.loads+" cache="+t.mLast.size());
    errors++;
   }
  }
  // Swipe again before dispatch, after dispatch, or while the fresh result is in flight.
  for(String mode:List.of("deny7deny8","deny7","deny8","ok"))for(int phase=0;phase<5;phase++){
   Test t=new Test();t.setup(mode);
   for(int id:new int[]{7,8}){
    t.dismissed(t.cards().stream().filter(c->c.item.persistentId==id).findFirst().get());
    if(id==7){
     if(phase>=1)t.mActions.drain();
     if(phase>=2)t.mMain.drain();
     if(phase>=3)t.mLoader.drain();
     if(phase>=4)t.drain();
    }
   }
   t.mActions.drain();
   Set<Integer> wanted=new TreeSet<>(t.service);
   t.service.addAll(List.of(7,8,11)); // stale success plus unrelated backfill
   t.drain();
   if(!t.visible().equals(wanted)||t.mLast.size()!=wanted.size()||!t.mRemoving.isEmpty()
      ||t.spoken.size()!=3-wanted.size()||(phase<2&&t.loads>1)){
    System.err.println("pair "+mode+" phase="+phase+" expected="+wanted+" visible="+t.visible()
        +" speech="+t.spoken+" loads="+t.loads);
    errors++;
   }
  }
  if(errors!=0)throw new AssertionError(errors+" swipe failures");
  System.out.println("20 rapid swipes with mixed outcomes passed");
  System.out.println("Swipe: 14 worker, session, profile and fresh-list scenarios passed");
  int gaps=0,stale=0,sidebar=0;
  assert !SlimLogic.closesPanel(SlimLogic.KEY_FAVORITES);
  for(String m:List.of("star","keep","refuse","error","stable"))for(int order=0;order<3;order++){
   Test t=new Test(); t.setup(m);
   assert t.clearAll("test");assert t.mItems.size()==1&&t.mLast.size()==1&&t.mRemoving.size()==2;
   if(order==0)t.anim.drain();
   t.mActions.drain();
   if(order==1)t.anim.drain();
   t.drain(); t.anim.drain();
   assert t.mShowing&&t.mRemoving.isEmpty()&&t.mScroll.visibility==0;
   assert t.service.equals(m.equals("stable")?Set.of(9):Set.of(8,9));
   if(!t.visible().equals(t.service))gaps++;
   if(t.mGeneration!=1)sidebar++;
   if(order==0)System.out.println(m+" service="+t.service+" visible="+t.visible()+" generation="+t.mGeneration);
   if(t.mItems.size()!=t.service.size()||t.mLast.size()!=t.service.size())gaps++;
   if(m.equals("stable"))assert t.binds==1&&t.loads==0;
   else assert t.loads<=1;
   if(t.visible().contains(8)){
    if(m.equals("star"))assert t.mItems.get(0).favorite;
}

  }
  for(String event:List.of("hide","replace","switch","generation","restricted","labels","settings","removal","failedLoad","changedFilter","filterError","filterUnknown","newerList","stars"))
  for(int phase=0;phase<3;phase++){
   if(phase==0&&List.of("labels","stars").contains(event))continue;
   Test t=new Test();t.setup("keep");t.clearAll("test");t.mActions.drain();t.anim.drain();
   if(phase>0)t.mMain.drain();
   if(phase==2)t.mLoader.drain();
   switch(event){
    case "hide": t.hide(false);break;
    case "replace": t.mList=t.new Layout();t.mGeneration++;break;
    case "switch": SlimTasks.user=11;break;
    case "generation": t.mGeneration++;break;
    case "restricted": t.mRestricted=true;break;
    case "labels":t.labels++;break;
    case "settings":t.mListSettingsVersion++;break;
    case "removal":t.mRemovalVersion++;break;
    case "changedFilter":t.mResolver.hidden="p8";break;
    case "filterError":t.mResolver.blocked=true;break;
    case "filterUnknown":t.mBlacklist=null;break;
    case "newerList":t.mItems=new ArrayList<>(t.mItems);break;
    case "stars":t.applyFavorites("p9|p10");break;
    case "failedLoad":if(phase==2)continue;t.failLoad=true;break;
   }
   t.drain(); assert t.loads<=1; if(t.binds!=1){System.err.println("stale "+event+" phase="+phase);stale++;}
  }
  for(String m:List.of("keep","stable")){
   Test t=new Test();t.setup(m);t.mResolver.value=null;t.clearAll("test");t.mActions.drain();t.anim.drain();t.drain();
   assert !t.mShowing&&t.mList==null&&t.binds==1;
  }
  System.out.println("gaps="+gaps+" stale="+stale+" sidebarGenerationDrops="+sidebar);
  assert gaps+stale+sidebar==0;
  // A stale task service and newly backfilled apps must not undo the clear.
  Test t=new Test();t.setup("keep");t.clearAll("test");t.mActions.drain();
  t.service.addAll(List.of(7,10));t.drain();t.anim.drain();
  assert t.visible().equals(Set.of(8,9));
  assert t.loads==1;
  // A filtered-out task and a partial load must not erase the existing survivor.
  for(boolean partial:new boolean[]{false,true}){
    t=new Test();t.setup("keep");t.clearAll("test");t.mActions.drain();
    t.service.remove(partial?9:8);t.drain();t.anim.drain();
    assert t.visible().equals(Set.of(9))&&t.binds==1;
  }
 }
}
"""
with tempfile.TemporaryDirectory() as tmp:
 t=Path(tmp)
 (t/'Test.java').write_text(fixture.replace('BODY',body))
 (t/'SlimLogic.java').write_text(src('SlimLogic').split('\n',1)[1])
 subprocess.run(['javac','Test.java','SlimLogic.java'],cwd=t,check=True)
 subprocess.run(['java','-ea','Test'],cwd=t,check=True)

# Ensure the generated SystemUI classes actually invoke the guarded callback.
generated = Path(__file__).resolve().parents[3] / 'smali/com/android/systemui/recents/slim'
code = (generated / 'SlimPanel.smali').read_text()
assert '->reconcileRemovals(ILjava/util/Set;J)Ljava/lang/Runnable;' in code
refresh, = [f.read_text() for f in generated.glob('SlimPanel$*Refresh.smali')]
assert refresh.count('mcanReconcile(') == 2 and refresh.count('mstartLoad(') == 1
assert refresh.index('mmatchesList(') < refresh.index('mhiddenApps(') < refresh.index('mpopulate(')
assert 'mload(' not in refresh

# Only the action worker can turn a swipe into a successful announcement.
swipe, = [s for path in generated.glob('SlimPanel$*.smali')
          if 'SlimTasks;->remove(ILjava/lang/String;I)Z' in (s := path.read_text())]
assert swipe.index('mcanReconcile(') < swipe.index('mannounceClosed(')
assert swipe.index('SlimTasks;->remove(') < swipe.index('mfinishRemoval(') < swipe.index('Handler;->post(')
