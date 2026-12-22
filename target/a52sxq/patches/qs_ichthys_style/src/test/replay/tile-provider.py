"""Replay editor output through both QS surfaces with transient provider and observer faults."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2] / "com/android/systemui/samsung/quicksetting/shoal"


def source(name):
    return (src / (name + ".java")).read_text()


def region(body, start, end):
    a = body.index(start)
    return body[a:body.index(end, a)]


row = source("ShoalCollapsedRow")
panel = source("ShoalPanelView")
store = source("ShoalTileStore")
grid = source("ShoalGridKeys")
java = """package com.android.systemui.samsung.quicksetting.shoal;
import java.util.*;
class ShoalMotion { static float contentAlpha(float a,float b){throw new AssertionError();} }
class Trial {
    static final String QUICK_ONLY_KEY=ShoalTileRules.KEY_QUICK_ONLY, QUICK_KEY=ShoalTileRules.KEY_QUICK;
    static class Log {static void w(String tag,String message,Throwable e){}}
    static class ShoalQs {static String TAG="";}
    static class QSTile {
        String spec;
        QSTile(String spec){this.spec=spec;}
        String getTileSpec(){return spec;}
    }
    static class ContentObserver {ContentObserver(Handler h){} public void onChange(boolean self){}}
    static class Handler {Handler(Object o){}}
    static class Looper {static Object getMainLooper(){return null;}}
    static class Bundle extends HashMap<String,Object> {
        void putInt(String k,int v){put(k,v);}
    }
    static class Cursor implements AutoCloseable {
        String value;
        Cursor(String s){value=s;}
        boolean moveToFirst(){return value!=null;}
        String getString(int n){return value;}
        public void close(){}
    }
    static class ContentResolver {
        int user, attempts, failureIndex;
        String fault;
        boolean silent;
        Map<String,String> values=new HashMap<>();
        Map<ContentObserver,Set<String>> watching=new HashMap<>();
        int count(){return watching.values().stream().mapToInt(Set::size).sum();}
        void unregisterContentObserver(ContentObserver o){watching.remove(o);}
        void registerContentObserver(String k,boolean deep,ContentObserver obs){
            if(++attempts==failureIndex)throw new IllegalStateException();
            watching.computeIfAbsent(obs,x->new HashSet<>()).add(k);
        }
        Cursor query(String k,String[] cols,Object a,Object b,Object c){
            assert user==0;
            return k.equals(fault)?null:new Cursor(values.get(k));
        }
        Bundle call(String uri,String method,String k,Bundle args){
            assert (int)args.get("_user")==user && method.equals("GET_"+uri);
            if(k.equals(fault)){
                if(silent)return null;
                throw new IllegalStateException();
            }
            Bundle b=new Bundle();
            b.put("value",values.get(k));
            return b;
        }
    }
    static class Context {
        ContentResolver cr;
        ContentResolver getContentResolver(){return cr;}
    }
    static class Settings {
        static class Secure {
            static String CONTENT_URI="secure";
            static String getUriFor(String k){return k;}
            static int getInt(ContentResolver c,String k,int fallback){return 7;}
            static String getString(ContentResolver c,String k){
                if(k.equals(c.fault)){
                    if(c.silent)return null;
                    throw new IllegalStateException();
                }
                return c.values.get(k);
            }
        }
        static class System extends Secure {
            static String CONTENT_URI="system";
            static int getInt(ContentResolver c,String k,int fallback){return 1;}
        }
    }
    static class ShoalTileStore {
""" + region(store, '    static List<String> expandedSpecs(', '    /** The big tiles, in order') + """
    }
    static """ + grid[grid.index("final class ShoalGridKeys"):].replace("com.android.systemui.plugins.qs.", "") + """
    Trial panel=this;
    ContentResolver layoutResolver,gridResolver;
    ContentObserver observer=new ContentObserver(null),gridKeysObserver;
    int columns,rows,tileUser,layoutUserId=-1;
    String lastPicks;
    boolean retry;
    boolean started=true;
    int delay,posts;
    Trial main=this;
    Object tileRetry=new Object();
    int retryDelay=250;
    boolean hasCallbacks(Object task){return retry;}
    void postDelayed(Object task,int ms){assert !retry; posts++; delay=ms; retry=true;}
    void removeCallbacks(Object task){retry=false;}
    ContentResolver active;
    List<String> host;
    void onTilesChanged(){expanded(active,host);}
    static class ShoalQsRow {
        Trial owner;
        void onTilesChanged(){owner.collapsed(owner.active,owner.host);}
    }
    ShoalQsRow small=new ShoalQsRow();
    class TileBoundary implements Runnable {
""" + region(panel,'        @Override public void run() {\n            if (!started) return;\n            guarded(ShoalPanelView.this::bindUser);\n            onTilesChanged();',
             '    private int hostUser()').replace('guarded(ShoalPanelView.this::bindUser);', '/* settings rebind: user-settings.py */').replace('ShoalCollapsedRow row = ShoalCollapsed.rowForMotion();',
             'ShoalQsRow row = small;').replace("ShoalQs.livePanel == ShoalPanelView.this", "small.owner == Trial.this") + region(
             panel,'    private void cancelTileRetry()', '    private void retireTiles()') + """
    void dequeue(){
        assert retry;
        retry=false;
        new TileBoundary().run();
    }
    void onMain(Runnable r){r.run();}
    void rebuildTiles(){}
""" + region(panel,'    private void bindGrid(', '    private boolean watchingTileUser;').replace(
    "android.content.ContentResolver", "ContentResolver") + region(row,'    private void bindLayout(', '    void retireTiles()') + """
    List<String> collapsed(ContentResolver cr,List<String> specs){
""" + region(row,'        bindLayout(cr);', '        IdentityHashMap<QSTile') + """
        List<String> out=new ArrayList<>();
        for(int i:chosen)out.add(specs.get(i));
        return out;
    }
    List<String> expanded(ContentResolver cr,List<String> hostSpecs){
        Context layoutUser=new Context();
        layoutUser.cr=cr;
        ArrayList<QSTile> now=new ArrayList<>();
        for(String s:hostSpecs)now.add(new QSTile(s));
""" + region(panel,'        IdentityHashMap<QSTile, Boolean> kept = new IdentityHashMap<>();\n        // == GRID ==',
             '        boolean[] isWide') + """
        assert !arrangement.isEmpty();
        return ShoalGridKeys.specs(unique);
    }
    static int errors,checks;
    static void check(boolean ok,String where){
        checks++;
        if(!ok){errors++; System.err.println("failed "+where);}
    }
    public static void main(String[] args) {
        List<String> base=List.of("Bluetooth","Flashlight","RotationLock","Dnd","Location","SoundMode","PowerSaving","Hotspot");
        for(String target:List.of("Wifi","MobileData")){
            List<String> allowed=new ArrayList<>(base); allowed.add(target);
            var saved=ShoalEditLayout.decode(base,null,null,null,null)
                    .withCollapsed(List.of(target,"Bluetooth")).encode(allowed);
            assert saved.tiles.size()==9 && saved.quickOnly.equals(target);
            // Exercise a different resolver for the same foreground user during an extended outage.
            for(int user:List.of(0,10))for(String key:List.of(QUICK_KEY,QUICK_ONLY_KEY,ShoalGridKeys.BIG)){
                Trial v=new Trial();
                v.small.owner=v;
                v.host=saved.tiles;
                ContentResolver first=new ContentResolver(), replacement=new ContentResolver();
                v.tileUser=first.user=replacement.user=user;
                first.values.put(QUICK_KEY,saved.quick);
                first.values.put(QUICK_ONLY_KEY,saved.quickOnly);
                assert v.expanded(first,v.host).equals(base);
                assert v.collapsed(first,v.host).get(0).equals(target) && first.count()==7;
                v.active=replacement;
                replacement.values.putAll(first.values);
                replacement.fault=key;
                replacement.silent=true;
                v.new TileBoundary().run();
                assert first.count()==0 && replacement.count()==7;
                for(int i=0;i<100;i++){
                    int posts=v.posts;
                    assert v.retry && v.delay==Math.min(30000,250 << Math.min(i,7));
                    assert v.collapsed(replacement,v.host).get(0).equals(target);
                    assert v.posts==posts;
                    v.dequeue();
                    assert v.posts==posts+1 && replacement.attempts==7;
                }
                replacement.fault=null;
                replacement.values.put(QUICK_KEY,"Location");
                v.dequeue();
                assert !v.retry && v.lastPicks.equals("Location");
                replacement.fault=key;
                v.new TileBoundary().run();
                check(v.retry && v.delay==250,"new outage delay="+v.delay+" user="+user+" key="+key);
                v.started=false;
                v.cancelTileRetry();
                assert !v.retry && v.retryDelay==250;
            }
            for(int user:List.of(0,10))for(boolean silent:List.of(false,true)){
                for(String key:List.of(QUICK_KEY,ShoalCollapsedTiles.KEY_COLUMNS,ShoalCollapsedTiles.KEY_ROWS,
                        QUICK_ONLY_KEY,ShoalGridKeys.BIG,ShoalGridKeys.JUNCTIONS)){
                    Trial v=new Trial();
                    ContentResolver cr=new ContentResolver();
                    v.tileUser=cr.user=user;
                    cr.values.put(QUICK_KEY,saved.quick);
                    cr.values.put(QUICK_ONLY_KEY,saved.quickOnly);
                    cr.silent=silent;
                    String tag=target+" user="+user+" silent="+silent+" key="+key;
                    assert v.expanded(cr,saved.tiles).equals(base) && !v.retry;
                    cr.fault=key;
                    boolean small=List.of(QUICK_KEY,ShoalCollapsedTiles.KEY_COLUMNS,ShoalCollapsedTiles.KEY_ROWS).contains(key);
                    if(small)v.collapsed(cr,saved.tiles);else v.expanded(cr,saved.tiles);
                    check(v.retry,"first retry "+tag);
                    v.retry=false;
                    cr.fault=null;
                    assert v.expanded(cr,saved.tiles).equals(base);
                    assert v.collapsed(cr,saved.tiles).get(0).equals(target) && !v.retry;
                    cr.fault=key;
                    if(small){
                        check(v.collapsed(cr,saved.tiles).get(0).equals(target),"preserve "+tag);
                        check(!v.collapsed(cr,base).contains(target),"removed host "+tag);
                    }else v.expanded(cr,saved.tiles);
                    check(v.retry,"rebind retry "+tag);
                    v.retry=false;
                    cr.fault=null;
                    cr.values.put(QUICK_KEY,"Location");
                    assert v.collapsed(cr,saved.tiles).get(0).equals("Location") && !v.retry;
                    v.tileUser=cr.user=10-user;
                    cr.fault=QUICK_KEY;
                    check(!v.collapsed(cr,saved.tiles).get(0).equals("Location"),"user cache "+tag);
                    cr.fault=null;
                    cr.values.clear();
                    v.retry=false;
                    assert v.collapsed(cr,saved.tiles).get(0).equals("Bluetooth") && !v.retry;
                }
            }
        }
        for(int n:List.of(3,4))for(int failure=1;failure<=n;failure++){
            Trial v=new Trial();
            ContentResolver same=new ContentResolver();
            same.failureIndex=failure;
            if(n==3)v.bindLayout(same);else v.bindGrid(same);
            check(v.retry && same.count()==0,"partial "+failure+"/"+n);
            v.retry=false;
            if(n==3)v.bindLayout(same);else v.bindGrid(same);
            check(!v.retry && same.count()==n,"rebind "+failure+"/"+n);
            int attempts=same.attempts;
            if(n==3)v.bindLayout(same);else v.bindGrid(same);
            assert same.attempts==attempts;
            if(n==3)v.bindLayout(null);else v.bindGrid(null);
            assert same.count()==0;
        }
        System.out.println("QS provider checks="+checks+" errors="+errors);
        if(errors!=0)System.exit(1);
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    t = Path(tmp)
    (t / "Trial.java").write_text(java)
    deps = ["ShoalTileRules", "ShoalEditLayout", "ShoalCollapsedTiles", "ShoalLayout", "ShoalJunctions"]
    subprocess.run(["javac", "--release", "11", "-d", t, t / "Trial.java",
                    *(src / (name + ".java") for name in deps)], check=True)
    subprocess.run(["java", "-ea", "-cp", t, "com.android.systemui.samsung.quicksetting.shoal.Trial"], check=True)
