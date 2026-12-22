"""Exercise the expanded and collapsed binding paths after a transient initial snapshot failure."""
from pathlib import Path
import subprocess as sp
import tempfile
import re

base = Path(__file__).resolve().parents[2] / "com/android/systemui/samsung/quicksetting/shoal"


def file(name):
    return (base / ("Shoal" + name + ".java")).read_text()


def cut(s,a,b):
    i=s.index(a)
    return s[i:s.index(b,i)]
p,c,v=map(file,['PanelView','CollapsedRow','TileView'])
panel=cut(p,'        IdentityHashMap<QSTile, ShoalTileView> old','        // == GRID ==')+cut(p,'        ArrayList<ShoalTileView> next =','        // == GRID ==')
collapsed=cut(c,'        IdentityHashMap<QSTile, ShoalTileView> old','        removeAllViews();')
def listen(s):
    v=s[s.index('    private void setListening(boolean on)'):]
    return cut(v,'        for (int i = 0; i < tiles.size(); i++)','\n        }')+'\n        }'
template = r"""
import java.util.*;
class Replay {
    static class ShoalQs { static String TAG="replay"; }
    static class Log {
        static int failures;
        static void w(String tag,String msg,Throwable t){
            if(!(t instanceof IllegalArgumentException)) throw new AssertionError(t);
            failures++;
        }
    }
    static class QSTile {
        static class State {
            String label;
            boolean fail;
            State(String l,boolean f){label=l;fail=f;}
            State copy(){
                if(fail){fail=false;throw new IllegalArgumentException("transient copy");}
                return new State(label,false);
            }
        }
        State state;
        int user,refreshes,reads;
        boolean unknown;
        int getCurrentTileUser(){return user;}
        void refreshState(){refreshes++;}
        Set<ShoalTileView> callbacks=new LinkedHashSet<>();
        int adds, removes;
        boolean listening, failRead, failApply;
        State getState(){
            reads++;
            if(failRead){failRead=false;throw new IllegalArgumentException("transient read");}
            return state;
        }
        String getTileSpec(){return "sample";}
        void addCallback(ShoalTileView v){adds++; callbacks.add(v); v.onStateChanged(state);}
        void removeCallback(ShoalTileView v){removes++; callbacks.remove(v);}
        void setListening(Object owner,boolean on){listening=on;}
        void emit(String value,boolean fail){
            state=new State(value,fail);
            for(var cb:callbacks)cb.onStateChanged(state);
        }
    }
    static class ShoalTileView { boolean onShade;
        Replay panel; QSTile tile; boolean wide,released; String label;
        int owner;
        boolean replacing;
        ShoalTileView(Object context,Replay owner,QSTile t,boolean w,boolean r){
            panel=owner;tile=t;wide=w;this.owner=panel.tileUser;replacing=r;
        }
        @CAN@
        void retire(){released=true;}
        int styles;
        void restyle(){styles++;}
        @INITIAL@
        void apply(QSTile.State s){
            if(tile.failApply){tile.failApply=false;throw new IllegalArgumentException("transient apply");}
            if(!released && s!=null) label=s.label;
        }
        @CALLBACK@
    }
    static class QSTileImpl extends QSTile {}
    static class CustomTile extends QSTileImpl {int getUser(){if(unknown)throw new IllegalStateException();return user;}}
    int tileUser;
    boolean retry;
    void retryTiles(){retry=true;}
    final Replay panel=this;
    ArrayList<ShoalTileView> tiles=new ArrayList<>();
    boolean listening=true,collapsed;
    Object getContext(){return this;}
    void onMain(Runnable r){r.run();}
    void rebuild(List<QSTile> current,boolean width){
        if(collapsed){
            int[] chosen=current.isEmpty()?new int[]{}:new int[]{0};
            @COLLAPSED@
        }else{
            List<QSTile> unique=current;
            boolean[] isWide={width};
            @PANEL@
        }
    }
    @DROP@
    void listen(boolean on){
        if(listening==on)return;
        listening=on;
        if(collapsed){ @CL@ } else { @PL@ }
    }
    static boolean exercise(boolean small,int mode,boolean opened){
        Log.failures=0;
        Replay owner=new Replay();owner.collapsed=small;owner.listening=opened;
        QSTile tile=new QSTile();
        tile.failRead=mode==3;tile.failApply=mode==4;
        if(mode!=1)tile.emit("first",mode==2);
        var input=List.of(tile);
        owner.rebuild(input,false);
        var view=owner.tiles.get(0);
        assert Log.failures==(mode>=2?1:0);
        if(mode==0) assert "first".equals(view.label);
        boolean active=tile.listening==opened;
        tile.emit("second",false);
        boolean immediate="second".equals(view.label);
        owner.rebuild(input,false);
        assert view==owner.tiles.get(0);
        owner.listen(false);owner.listen(true);
        assert tile.listening;
        tile.emit("fresh",false);
        boolean ok=active&&immediate&&tile.callbacks.size()==1&&tile.callbacks.contains(view)&&tile.adds==1&&"fresh".equals(view.label);
        String name=(small?"collapsed":"expanded")+(opened?" open":" closed");
        if(!ok) System.err.printf("%s %s %s after same-width rebuild and reopen adds=%d listeners=%d label=%s%n",
                ok?"PASS":"RED",name,List.of("ordinary","null initial","copy failure","read failure","apply failure").get(mode),
                tile.adds,tile.callbacks.size(),view.label);
        if(mode<2)assert ok;
        if(ok){
            int prior=Log.failures;
            tile.emit("bad",true);
            assert Log.failures==prior+1 && "fresh".equals(view.label);
            tile.emit("good",false);
            assert "good".equals(view.label);
        }
        if(small)owner.rebuild(List.of(),false);
        owner.rebuild(input,true);
        assert view.released && owner.tiles.get(0)!=view;
        tile.emit("recovered",false);
        assert tile.callbacks.size()==1 && tile.callbacks.contains(owner.tiles.get(0));
        assert "recovered".equals(owner.tiles.get(0).label);
        owner.rebuild(List.of(),false);
        assert tile.callbacks.isEmpty()&&!tile.listening;
        if(ok)assert tile.adds==2 && tile.removes==2;
        return ok;
    }
    public static void main(String[] args){
        int red=0;
        for(boolean small:new boolean[]{false,true}) for(boolean opened:new boolean[]{false,true})
            for(int mode=0;mode<5;mode++) if(!exercise(small,mode,opened))red++;
        System.err.println("Tile binding: "+(20-red)+"/20 passed");
        if(red!=0)System.exit(4);
    }
}
"""
def method(src, name):
    return re.search(r"^    (?:private |public )?[\w.<>]+ " + name + r"\(.*?^    }$", src, re.M | re.S)[0]

for key,value in dict(CAN=method(v,"canReplace"),INITIAL=method(v,"initialState"),PANEL=panel,COLLAPSED=collapsed,PL=listen(p),CL=listen(c),DROP=cut(c,'    private void drop(', '    // --- tiles'),CALLBACK=cut(v,'    public void onStateChanged(', '    /** A tap waiting')).items():
    assert template.count('@'+key+'@')==1 and value.strip()
    template=template.replace('@'+key+'@',value)
def run(template):
    with tempfile.TemporaryDirectory() as d:
        src=Path(d)/'Replay.java'
        src.write_text(template)
        sp.run(['javac','-J-XX:ActiveProcessorCount=1','-J-Xmx128m','--release','17',src],check=True)
        sp.run(['java','-XX:ActiveProcessorCount=1','-Xmx64m','-ea','-cp',d,'Replay'],check=True)

if __name__=="__main__":
    run(template)
