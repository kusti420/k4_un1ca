"""Run mode measurement and track gestures in a host fixture. No Android rendering."""
import re
import subprocess
import tempfile
from pathlib import Path

src = Path(__file__).resolve().parents[2] / "com/android/systemui/samsung/quicksetting/shoal"
kit = (src / "ShoalDialogKit.java").read_text()
dialogs = (src / "ShoalColorDialogs.java").read_text()
modes = kit.split("class Segmented extends LinearLayout")[1].split("// --- pill slider")[0]
caps = kit.split("LinearLayout caps =")[1].split("addView(caps, clp);")[0]
assert 'cell.setSingleLine' not in modes and 'cell.setEllipsize' not in modes, 'mode labels truncated'
assert 'setSingleLine' not in caps and caps.count('new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f)') == 2
assert 'name.setMaxLines' not in kit
assert 'Layout.getDesiredWidth(cell.getText(), paint)' in modes and 'ShoalTheme.text(600)' in modes
assert 'cell.setMinHeight(Math.round(dp(c, 48f)))' in modes and 'cell.setOnClickListener' in modes and 'info.setChecked(index == selected)' in modes
assert re.search(r'col.addView\(modes, [^;]*MATCH_PARENT,\s*ViewGroup.LayoutParams.WRAP_CONTENT\)\)', dialogs)
assert dialogs.count('d.setView(scroll(col));') == 2 and 'scroll.addView(col' in dialogs
assert dialogs.count('d.setButton(DialogInterface.BUTTON_POSITIVE') == 2
scroll = dialogs.split('private static ScrollView scroll(LinearLayout col) {')[1].split('\n    }')[0]
measure = modes.split('protected void onMeasure(')[1].split('\n        }')[0]
touch = kit.split('public boolean onTouchEvent(MotionEvent e) {')[1].split('\n            }')[0]
probe = """
class Base {
    static final int HORIZONTAL=0, VERTICAL=1;
    int orientation;
    void setOrientation(int o) { orientation=o; }
    int getOrientation() { return orientation; }
    int getPaddingLeft(){return 0;}
    int getPaddingRight(){return 0;}
    void onMeasure(int w,int h){}
    static class MeasureSpec {
        static final int UNSPECIFIED=0;
        static int getMode(int spec){return spec>0?1:0;}
        static int getSize(int spec){return spec;}
    }
    static class LayoutParams {
        static final int MATCH_PARENT=-1, WRAP_CONTENT=-2;
        int width=0, height=-1;
        float weight=1;
    }
    static class TextView {
        LayoutParams params=new LayoutParams();
        Object getLayoutParams(){return params;}
    }
}
class Probe extends Base {
    static class ViewGroup extends Base {}
    static class LinearLayout {
        Object getContext(){return this;}
    }
    static class ScrollView extends Base {
        LinearLayout child;
        ScrollView(Object context){}
        static class LayoutParams extends Base.LayoutParams {
            LayoutParams(int w,int h){width=w;height=h;}
        }
        void addView(LinearLayout view,LayoutParams params){
            if(params.width!=-1||params.height!=-2||child!=null)throw new AssertionError("scroll params");
            child=view;
        }
    }
    static ScrollView scroll(LinearLayout col){""" + scroll + """
    }
    int widest;
    TextView[] cells={new TextView(),new TextView(),new TextView()};
    protected void onMeasure(""" + measure + """
    }
    void checkLayout(int width, boolean stack) {
        onMeasure(width,0);
        if(orientation!=(stack?VERTICAL:HORIZONTAL)) throw new AssertionError(width+" "+widest);
        for(TextView cell: cells) {
            LayoutParams p=cell.params;
            if(p.width!=(stack?-1:0)||p.weight!=(stack?0f:1f)||p.height!=(stack?-2:-1))
                throw new AssertionError("bad params");
        }
    }
    static class MotionEvent {
        static final int ACTION_DOWN=0,ACTION_MOVE=1,ACTION_UP=2,ACTION_CANCEL=3;
        int a,x,y;
        float getX(){return x;} float getY(){return y;} int getActionMasked(){return a;}
    }
    boolean enabledSlider=true, dragging, moved, scrolling, disallow;
    float downX,downY; int slop=6,value,starts,ends,writes;
    Probe listener=this;
    void started(){starts++;} void finished(int v){ends++;}
    int valueAtX(float x){return (int)x;} void update(int v,Probe p){writes++;value=v;}
    Probe getParent(){return this;}
    void requestDisallowInterceptTouchEvent(boolean b){disallow=b;}
    boolean onTouchEvent(MotionEvent e){""" + touch + """
    }
    void send(int a,int x,int y){
        MotionEvent e=new MotionEvent();e.a=a;e.x=x;e.y=y;
        if(!onTouchEvent(e)) throw new AssertionError("unhandled");
    }
    public static void main(String[] args) {
        Probe p=new Probe();
        // 2.0 font scale, staged fonts, round up the widest 13sp label + 12dp padding.
        for(int w:new int[]{72,84,60,79,157,198}) {
            p.widest=w;
            for(int dialog:new int[]{384,320,280,400,640,240,384})
                p.checkLayout(dialog-48,dialog-48<3*w);
            p.checkLayout(3*w-1,true);p.checkLayout(3*w,false);
        }
        LinearLayout body = new LinearLayout();
        if(scroll(body).child!=body) throw new AssertionError("body missing");
        // Viewport heights represent space below the title and above the positive button.
        // Lower bounds include mode rows, gaps, track, link and body padding, excluding text rows.
        for(int[] viewport:new int[][]{{320,480},{384,640},{400,160},{340,120}}) {
            for(int widest:new int[]{60,84,157,198}) {
                p.widest=widest;
                int inner=viewport[0]-48;
                p.onMeasure(inner,0);
                int rows=p.orientation==VERTICAL?3:1;
                if(inner/ (rows==3?1:3)<widest) throw new AssertionError("clipped mode");
                int height=rows*48+20+56+10+8+48+20;
                if(viewport[1]<=160&&height<=viewport[1])throw new AssertionError("missing overflow control");
            }
        }
        p.send(0,0,0);p.send(1,10,40);
        if(p.disallow) throw new AssertionError("parent cannot scroll");
        p.send(1,70,42);p.send(2,70,42);
        p.send(0,0,0);p.send(1,0,20);p.send(3,0,20);
        p.send(0,0,0);p.send(2,0,30);
        if(p.writes+p.starts+p.ends!=0) throw new AssertionError("vertical swipe wrote settings");
        p.send(0,0,0);p.send(2,10,0);
        p.send(0,0,0);p.send(1,30,3);p.send(1,45,80);p.send(2,45,80);
        if(!p.disallow||p.starts!=2||p.ends!=2||p.writes!=3||p.value!=45)throw new AssertionError("drag/tap");
        p.send(0,0,0);p.send(1,50,5);p.send(3,50,5);
        if(p.dragging||p.starts!=3||p.ends!=3)throw new AssertionError("cancel");
        System.err.println("PASS mode rotation and bounds, scroll wiring, vertical swipe, tap, drag, cancel");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp)/"Probe.java"
    path.write_text(probe)
    subprocess.run(["javac", "-d", tmp, path], check=True)
    subprocess.run(["java", "-cp", tmp, "Probe"], check=True)
