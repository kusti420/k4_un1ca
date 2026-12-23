"""Compile the real editor catalog methods with deterministic worker and main queues."""
import pathlib, subprocess, sys, tempfile
p=pathlib.Path(sys.argv[1])
s=p.read_text()
v=p.with_name('ShoalEditView.java').read_text()
assert v.index('source.relabel();') < v.index('source.load(',v.index('source.relabel();'))
def extract(sig):
    start=s.index('    void '+sig+'(')
    return s[start:s.index('\n    }',start)+6]
gen='\n'.join(line for line in s.splitlines() if 'private int loadGeneration;' in line)
code='''import java.util.*;
public class CatalogTest {
    static class Tile {
        String spec="example",label;
        boolean current,filledLive;
        Tile(String l){label=l;}
    }
    static class Log {static void w(String tag,String reason,Throwable e){throw new AssertionError(e);}}
    static class ShoalQs {static String TAG="tag";}
    static class ShoalTileStore {static List<String> specs(Object host){return Collections.emptyList();}}
    static class Thread {
        Runnable action;
        Thread(Runnable action,String name){this.action=action;}
        void start(){action.run();}
    }
    static class Main extends LinkedList<Runnable> {void post(Runnable action){add(action);}}
    final Main main=new Main();
    final Object host=new Object();
    final Map<String,Tile> known=new LinkedHashMap<>();
    final Map<String,Integer> customCategory=new HashMap<>();
    final Map<Object,Runnable> collecting=new HashMap<>();
    boolean released;
    String locale="English";
    int calls;
    boolean queryCustom(Map<String,Tile> custom,Map<String,Integer> categories){
        custom.put("example",new Tile(locale));
        return true;
    }
    void loadStock(List<String> specs,Runnable done){}
    void refresh(){calls++;}
''' + gen + extract('load') + extract('relabel') + extract('release') + '''
    void run(boolean oldFirst,boolean close,boolean alreadyApplied){
        Tile live=new Tile("active");
        live.current=true;
        known.put("active",live);
        load(this::refresh);
        if(alreadyApplied) main.removeFirst().run();
        locale="Deutsch";
        relabel();
        load(this::refresh);
        if(close)release();
        while(!main.isEmpty()) (oldFirst?main.removeFirst():main.removeLast()).run();
        if(known.get("active")!=live)throw new AssertionError("current tile lost");
        if(close){
            if(known.containsKey("example"))throw new AssertionError("closed editor changed");
        }else{
            Tile shown=known.get("example");
            if(shown==null||!locale.equals(shown.label))
                throw new AssertionError("stale custom label after locale change: "+(shown==null?"missing":shown.label));
            if(calls!=(alreadyApplied?2:1))throw new AssertionError("obsolete refresh");
        }
    }
    public static void main(String[] args) {
        for(int i=0;i<8;i++)new CatalogTest().run((i&1)==0,(i&2)!=0,(i&4)!=0);
        System.out.println("8 catalog orders and lifetimes passed");
    }
}
'''
with tempfile.TemporaryDirectory(dir='.') as tmp:
    f=pathlib.Path(tmp)/'CatalogTest.java'
    f.write_text(code)
    subprocess.run(['javac','-d',tmp,f],check=True)
    subprocess.run(['java','-cp',tmp,'CatalogTest'],check=True)

# The live host and the temporary stock collector publish through the same Tile.
# Exercise both callback orders through the actual view map and retained paint.
def method(src, sig):
    pos=src.index(sig)
    return src[pos:src.index('\n    }',pos)+6]+'\n'

tile=p.with_name('ShoalEditTileView.java').read_text()
methods=''.join(method(s,k) for k in ('static final class Tile','List<Tile> all()', 'private int categoryOf(',
        'private boolean fill(' if 'private boolean fill(' in s else 'private void fill(', 'void load(', 'private void collect(', 'void relabel()', 'void release()'))
guard=v[v.index('java.util.Locale l = c.getLocales()'):v.index('            if (released) return;',v.index('java.util.Locale l = c.getLocales()'))]
initial='\n'.join(line for line in v.splitlines() if 'shownFontScale = context.' in line)
bind=v[v.index('tiles = source.all();'):v.index('            columns = ShoalTileStore.quickColumns')]
assert 'v.syncTile();' in v and 'source.relabel();' in v
code='''import java.util.*;
public class Replay {
  static class Drawable {
    String value; Drawable(String s){value=s;}
    ConstantState getConstantState(){return null;}
    Drawable newDrawable(Object r){return this;}
    static class ConstantState {Drawable newDrawable(Object r){return null;}}
    void setTint(int c){}
    Drawable mutate(){return this;}
  }
  static class ShoalTileRules {
    interface Categorized {int category(); String name();}
    static final int UNKNOWN=-1, PROVIDED_BY_APP=6;
    static int stockCategory(String s){return 1;}
  }
  static class ShoalNightGlyph extends Drawable {
    ShoalNightGlyph(boolean lit){super("night "+lit);}
    static boolean is(String spec){return "BlueLightFilter".equals(spec);}
  }
  static class ShoalIcons {
    static void finalFrame(Drawable d){}
    static String oneLine(CharSequence c){return c.toString();}
    static Drawable own(Drawable d,Object r){return d;}
  }
  static class Context {Context getResources(){return this;} Config getConfiguration(){return new Config();}}
  Context context=new Context();
  static class ShoalQs {static String TAG="tag";}
  static class Log {static void w(String t,String m,Throwable e){throw new AssertionError(e);}}
  static class QSTile {
    interface Callback {void call(State state);}
    static class State {
      int state; CharSequence label; Icon icon; java.util.function.Supplier<Icon> iconSupplier;
      State copy(){return this;}
    }
    static class Icon {Drawable d; Drawable getDrawable(Context c){return d;}}
    State s=new State(); int destroyed, reads;
    QSTile(String label){s.label=label;s.icon=new Icon();s.icon.d=new Drawable(label);}
    String getTileSpec(){return key;}
    CharSequence getTileLabel(){reads++;return s.label;}
    State getState(){return s;}
    void destroy(){destroyed++;}
    void addCallback(Callback c){}
    void removeCallback(Callback c){}
    void setListening(Object o,boolean b){}
    void refreshState(){}
    boolean isTileReady(){return true;}
  }
  QSTile live=new QSTile("new");
  Replay host=this,source=this;
  Collection<QSTile> getTiles(){return live==null?Collections.emptyList():Collections.singletonList(live);}
  static class ShoalTileStore {static List<String> specs(Replay host){return Collections.singletonList(key);}}
  static class Thread {Runnable action; Thread(Runnable r,String s){action=r;} void start(){action.run();}}
  static class Queue {
    Runnable finish;
    void post(Runnable r){r.run();}
    void postDelayed(Runnable r,long t){finish=r;}
  }
  Queue main=new Queue(); boolean released; int loadGeneration;
  static long READY_TIMEOUT_MS=1500;
  static String key="wifi";
  Map<String,Tile> known=new LinkedHashMap<>(), bySpec=new HashMap<>();
  Map<String,Integer> customCategory=new HashMap<>();
  Map<QSTile,Runnable> collecting=new LinkedHashMap<>();
  List<Tile> tiles;
  Integer category;
  boolean complete=true;
  boolean queryCustom(Map<String,Tile> out,Map<String,Integer> categories){
    if(category!=null)categories.put(key,category);
    return complete;
  }
  void loadStock(List<String> l,Runnable r){}
  void refresh(){
''' +bind.replace('ShoalEditTiles.Tile','Tile')+'''
  }
  static class Config {
    float fontScale=1f;
    List<Locale> getLocales(){return Collections.singletonList(Locale.getDefault());}
  }
  Locale shownLocale=Locale.getDefault();
  float shownFontScale=-1f;
  Replay(){''' + initial + '''}
  int invalidated;
  void config(float f){Config c=new Config();c.fontScale=f;
''' +guard+'''
    invalidated++;
  }
  static class ShoalEditParts {static class Names {static final float WIDE_SP=14f,TRAY_SP=10.5f;}}
  static class Paint {
    float size;
    void setTextSize(float f){size=f;}
    float getTextSize(){return size;}
    float ascent(){return -size*.8f;}
    float descent(){return size*.2f;}
  }
  static class Pal {int onTileOff;}
  static final int WIDE=1,TRAY=2;
  int kind;
  Paint labelPaint=new Paint();
  Object labelLayout;
  float labelCentre,scale=1f;
  Tile tile;
  Drawable icon,iconSource;
  CharSequence labelSource;
  Pal pal;
  Object getResources(){return null;}
  float sp(float n){return n*scale;}
  void invalidate(){}
  int layouts;
  void requestLayout(){layouts++;}
  float nameSize;
''' +method(tile,'private float textSize()')+method(tile,'private boolean applyTextSize()')+method(tile,'void syncTile()') +methods+'''
  static int failures;
  void check(boolean ok,String msg){if(!ok){System.err.println(msg);failures++;}}
  void show(String name){
    tile=bySpec.get(key);
    syncTile();
    check("new".equals(labelSource)&&"new".equals(icon.value),name+" stale "+labelSource+"/"+icon.value);
  }
  void replace(boolean remove){
    live=new QSTile("old");refresh();showOld();
    Tile first=tile;
    if(remove){live=null;refresh();}
    live=new QSTile("new");refresh();refresh();show("replacement");
    check(first==tile&&live.reads==1,"lost view identity or reloaded unchanged host tile");
  }
  void showOld(){tile=bySpec.get(key);syncTile();check("old".equals(labelSource),"old missing");}
  void race(boolean early){
    QSTile stock=new QSTile("old");
    Tile candidate=new Tile(key);known.put(key,candidate);
    collect(stock,candidate,this::refresh);
    if(!early) refresh();
    main.finish.run();
    show("stock-first-"+early);
    release();main.finish.run();
    check(stock.destroyed==1&&collecting.isEmpty(),"collector leak");
  }
  void incomplete(){
    live=new QSTile("old");refresh();showOld();
    live=new QSTile("new");
    QSTile.State ready=live.s;
    live.s=new QSTile.State();refresh();
    live.s=ready;refresh();show("late live metadata");
  }
  void removed(){
    QSTile stock=new QSTile("old");
    Tile candidate=new Tile(key);known.put(key,candidate);
    collect(stock,candidate,this::refresh);
    refresh();live=null;refresh();main.finish.run();
    show("removed after promotion");
    check(stock.destroyed==1,"removed collector leak");
  }
  void categoryWhileRemoved(){
    key="custom(app/.Tile)";
    category=2;load(this::refresh);relabel();
    live=null;category=3;load(this::refresh);
    check(bySpec.get(key).category==3,"removed tile stale category");
  }
  void metadata(Integer next,boolean success){
    key="custom(app/.Tile)";
    category=2;load(this::refresh);relabel();
    category=next;complete=success;load(this::refresh);
    int val=bySpec.get(key).category;
    check(val==(next==null?(success?6:2):next),"wrong category "+val+" success "+success);
  }
  void font(int type){
    kind=type;
    tile=new Tile(key);
    float size=kind==WIDE?14f:10.5f;
    labelPaint.setTextSize(size);
    syncTile();
    labelLayout=new Object();
    config(1.3f);config(1.3f);
    layouts=0;
    check(invalidated==1,"first font change reload count "+invalidated);
    scale=1.3f;
    syncTile();
    check(labelLayout==null&&labelPaint.size==size*scale,"stale paint "+type+" size "+labelPaint.size);
    check(layouts==1,"text size changed, the box was not asked to size the names again");
    if(kind==WIDE)check(labelCentre==(labelPaint.ascent()+labelPaint.descent())/2f,"stale baseline");
    labelLayout=new Object();syncTile();
    check(labelLayout!=null,"unchanged paint lost layout");
  }
  public static void main(String[] args){
    for(boolean b:new boolean[]{false,true}){
      new Replay().replace(b);new Replay().race(b);new Replay().metadata(null,b);
    }
    new Replay().incomplete();new Replay().removed();new Replay().categoryWhileRemoved();
    new Replay().metadata(3,true);
    new Replay().font(WIDE);new Replay().font(TRAY);
    if(failures!=0)throw new AssertionError(failures+" retained editor failures");
    System.out.println("12 retained editor catalog and paint cases passed");
  }
}
'''
with tempfile.TemporaryDirectory(dir='.') as tmp:
    f=pathlib.Path(tmp)/'Replay.java'
    f.write_text(code)
    subprocess.run(['javac','-d',tmp,f],check=True)
    subprocess.run(['java','-cp',tmp,'Replay'],check=True)
