"""Replay the same live tile across foreground users, using tile-bind's actual two rebuild paths."""
from pathlib import Path
import runpy

bind = runpy.run_path(str(Path(__file__).with_name("tile-bind.py")))
template, method, p, c, v = (bind[k] for k in ("template", "method", "p", "c", "v"))
assert "if (released || s == null) return;" in v
assert "updateTileUser(" in method(p,"tileContext")
assert "tileContext()" in method(c,"rebuild") and "tileContext()" in method(p,"rebuildTiles")
assert "cancelTileRetry()" in method(p,"release")
assert "tileUser != hostUser()" in p and "updateTileUser(-1)" in p
assert "row.retireTiles()" in method(p,"retireTiles")
assert "if (released) return;" in v
template = template.replace("class Replay {", """class Replay {
    Replay main=this,host=this;
    void forgetLayout(){} // Layout state and cross-user reset are replayed in tile-provider.py.
    Object tileRetry=new Object();
    int retryDelay=250, delay, count;
    boolean started=true;
    boolean hasCallbacks(Object task){return retry;}
    void postDelayed(Object task,int ms){count++;delay=ms;retry=true;}
    void removeCallbacks(Object task){retry=false;}
    static class Context {int id;}
    Context context;
    static class ShoalEditor {
        static Context layoutContext(Replay host){return host.context;}
        static int userOf(Context c){return c.id;}
    }
    ArrayDeque<Runnable> jobs=new ArrayDeque<>();
    boolean queue;
    void flush(){while(!jobs.isEmpty())jobs.remove().run();}
    void change(int id){
        context=id<0?null:new Context();
        if(context!=null)context.id=id;
        assert tileContext()==context;
    }
""" + method(c,"retireTiles")+method(p,"tileContext")+method(p,"updateTileUser")+method(p,"cancelTileRetry"))
template=template.replace('void retryTiles(){retry=true;}',method(p,"retryTiles")).replace("void onMain(Runnable r){r.run();}", "void onMain(Runnable r){if(queue)jobs.add(r);else r.run();}")
template = template.replace("void retire(){released=true;}", "")
extra = """
        long tapAt;
        Object state,iconKey,icon;
        String labelFit,subFit,sub,cd,sd;
        int fitWidth;
        boolean enabled=true;
        void setEnabled(boolean on){enabled=on;}
        void setContentDescription(String x){cd=x;}
        void setStateDescription(String x){sd=x;}
        void setIcon(Object d){icon=d;}
        void invalidateContent(){}
"""
template=template.replace("Replay panel; QSTile tile;",extra+method(v,"retire")+"Replay panel; QSTile tile;")
template=template.replace("label=s.label;", "{label=sub=labelFit=subFit=cd=sd=s.label;state=icon=iconKey=s;}")
template=template[:template.index("    static boolean exercise")] + """
    static boolean test(boolean small,boolean failed,boolean custom){
        Replay pane=new Replay();pane.collapsed=small;
        QSTile tile=custom?new CustomTile():new QSTileImpl();
        var input=List.of(tile);
        tile.emit("owner-network",false);
        pane.rebuild(input,false);
        var old=pane.tiles.get(0);
        tile.emit("ignored",true);
        assert "owner-network".equals(old.label);
        pane.queue=true;
        tile.emit("queued-owner",false);
        pane.change(10);
        pane.rebuild(input,false);
        pane.flush();
        if(!old.released || old.state!=null || old.icon!=null || old.enabled || old.cd!=null || old.sd!=null ||
           !"".equals(old.label) || !"".equals(old.sub) || old.labelFit!=null || old.subFit!=null){
            System.err.println("RED collapsed="+small+" retained="+old.label+" accessibility="+old.cd);
            return false;
        }
        assert pane.retry && pane.tiles.get(0)==old && pane.count==1 && pane.delay==250;
        pane.retry=false; // callback consumed, tile worker still behind the foreground tracker
        pane.rebuild(input,false);
        assert pane.count==2 && pane.delay==500 && pane.tiles.get(0)==old;
        tile.user=10;
        tile.failRead=true; // stale snapshot must never be sampled for a replacement
        tile.state=failed ? new QSTile.State("broken",true) : null;
        pane.rebuild(input,false);
        var next=pane.tiles.get(0);
        assert tile.failRead && tile.refreshes==1 && next!=old && next.enabled && !next.released && tile.callbacks.size()==1;
        old.onStateChanged(new QSTile.State("late-owner",false));
        pane.flush();
        assert old.state==null && next.state==null;
        tile.emit("new-companion",false);
        pane.flush();
        assert "new-companion".equals(next.sd);
        pane.change(10);
        pane.rebuild(input,false);
        assert pane.tiles.get(0)==next;
        pane.change(-1);
        assert next.state==null && next.released;
        pane.change(10);
        tile.state=null;
        pane.rebuild(input,false);
        tile.emit("owner-network",false);
        pane.flush();
        assert "owner-network".equals(pane.tiles.get(0).label);
        pane.rebuild(List.of(),false);
        assert tile.callbacks.isEmpty() && !tile.listening;
        pane.change(-1);
        assert pane.retry;
        pane.started=false;
        pane.cancelTileRetry();
        pane.retryTiles();
        assert !pane.retry && pane.retryDelay==250;
        return true;
    }
    // A cold panel can receive an old CustomTile before this surface has ever seen its spec.
    static void first(boolean small,int owner,int stale,boolean unknown){
        Replay pane=new Replay();pane.collapsed=small;
        pane.change(owner);
        CustomTile old=new CustomTile();
        old.user=stale;
        old.unknown=unknown;
        old.emit("previous",false);
        pane.rebuild(List.of(old),false);
        var blank=pane.tiles.get(0);
        if("previous".equals(blank.label)||"previous".equals(blank.cd))
            throw new AssertionError("prior custom tile label on first bind, collapsed="+small);
        assert pane.retry && blank.released && !blank.enabled && blank.cd==null && blank.sd==null;
        pane.listen(false);
        pane.listen(true);
        pane.rebuild(List.of(old),false);
        assert blank.styles==0 && pane.tiles.get(0)==blank && old.reads==0 && old.adds==0 && !old.listening;
        CustomTile current=new CustomTile();
        current.user=owner;
        current.emit("current",false);
        pane.rebuild(List.of(current),false);
        var view=pane.tiles.get(0);
        assert !view.released && view.enabled && "current".equals(view.label) && "current".equals(view.cd);
        assert view.styles>0 && current.listening && current.callbacks.size()==1;
        old.emit("late",false);
        assert "current".equals(view.label);
    }
    static void builtin(boolean small,QSTile tile){
        Replay pane=new Replay();pane.collapsed=small;
        pane.change(10);
        tile.emit("WorkMode",false);
        pane.rebuild(List.of(tile),false);
        assert "WorkMode".equals(pane.tiles.get(0).label) && tile.listening;
    }
    public static void main(String[] args){
        for(boolean small:new boolean[]{false,true}){
            first(small,10,0,false);
            first(small,0,10,false);
            first(small,0,150,false);
            first(small,10,10,true);
            builtin(small,new QSTileImpl());
            builtin(small,new QSTile());
        }
        System.err.println("First bind: 12/12 passed");
        int n=0;
        for(boolean small:new boolean[]{false,true})for(boolean fail:new boolean[]{false,true})
            for(boolean custom:new boolean[]{false,true})if(test(small,fail,custom))n++;
        System.err.println("Tile switch: "+n+"/8 passed");
        assert n==8;
    }
}
"""
bind["run"](template)
# The constructor runs before the binding guard. Even the fallback label needs an owner check.
constructor = bind["cut"](v, "    ShoalTileView(Context ", "\n    }")
assert "restyle(" not in constructor and "getTileLabel(" not in constructor
