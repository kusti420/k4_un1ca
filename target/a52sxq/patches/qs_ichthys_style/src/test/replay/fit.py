"""The panel's real syncFit / applyFit / dispatchTouchEvent with the real ShoalFit and a stepped animator: when the sizes
change, when they wait, and that they always arrive."""
from pathlib import Path
import re
import subprocess
import tempfile

SHOAL = Path(__file__).resolve().parents[2] / "com/android/systemui/samsung/quicksetting/shoal"
panel = (SHOAL / "ShoalPanelView.java").read_text()
fit = panel[panel.index("    // == FIT =="):panel.index("    // == /FIT ==")]
for a, b in (("android.animation.", ""), ("android.view.animation.", ""), ("android.view.", "")):
    fit = fit.replace(a, b)
fit = re.sub(r"\bprivate (?!static)", "", fit)

probe = """package com.android.systemui.samsung.quicksetting.shoal;
import java.util.*;
class MotionEvent { static final int ACTION_DOWN=0, ACTION_UP=1, ACTION_MOVE=2, ACTION_CANCEL=3; int a; MotionEvent(int a){this.a=a;} int getActionMasked(){return a;} }
class DecelerateInterpolator { DecelerateInterpolator(float f){} }
class ValueAnimator {
    interface L { void onAnimationUpdate(ValueAnimator v); }
    L l; float v; boolean started, cancelled;
    static ValueAnimator ofFloat(float... f){return new ValueAnimator();}
    void setDuration(long d){} void setInterpolator(Object o){} void addUpdateListener(L x){l=x;}
    Object getAnimatedValue(){return v;}
    void start(){started=true;} void cancel(){cancelled=true;}
    void frame(float f){ if(cancelled) return; v=f; l.onAnimationUpdate(this); }
}
class Log { static void i(String a,String b){} }
class ShoalQs { static final String TAG=""; }
class Context {}
class View { static final int GONE=8; int h,w,vis; View(int h){this.h=h;} int getHeight(){return h;} int getWidth(){return w;} int getVisibility(){return vis;}
  int getPaddingTop(){return 0;} int getPaddingBottom(){return 0;} int getPaddingLeft(){return 0;} int getPaddingRight(){return 0;}
  ViewGroup.LayoutParams lp=new LinearLayout.LayoutParams(); ViewGroup.LayoutParams getLayoutParams(){return lp;} void setLayoutParams(ViewGroup.LayoutParams p){} }
class ViewGroup extends View { static class LayoutParams {} static class MarginLayoutParams extends LayoutParams { int topMargin,bottomMargin; } List<View> kids=new ArrayList<>(); ViewGroup(int h){super(h);}
  int getChildCount(){return kids.size();} View getChildAt(int i){return kids.get(i);} int indexOfChild(View v){return kids.indexOf(v);}
  boolean childTakes=true; Runnable during; boolean dispatchTouchEvent(MotionEvent e){if(during!=null)during.run(); return childTakes;} }
class LinearLayout { static class LayoutParams extends ViewGroup.MarginLayoutParams {} }
class ShoalGrid extends View { int wide,cells; ShoalFit f; ShoalGrid(int w,int c){super(0);wide=w;cells=c;} int[] fitPage(int r){return new int[]{wide,cells};} void setFit(ShoalFit x){f=x;} }
class ShoalBrightnessSlider extends View { static final float ROW_HEIGHT=28; int gap,track; ShoalBrightnessSlider(){super(0);} void setFit(int g,int t){gap=g;track=t;} }
class ShoalMediaDock extends View { static final long APPEAR_MS=300; boolean room; int full, text; int textHeight(){return text;} ShoalMediaDock(){super(0);} boolean takesRoom(){return room;} void setFull(int f){full=f;} }
class ShoalTileView { static boolean textFits(Context c,int h){return true;} }
class ShoalColumn extends View { ShoalColumn(int h){super(h);} int side(){return 0;} }
class FitReplay extends ViewGroup {
    int[] chooseBeside(ShoalFit.Room r,int w){return null;} void standBeside(int perRow,boolean inRow,boolean pill){} int stackedHeader(){return header.getHeight();} int pillRow(ShoalFit.Room r){return 0;} boolean dockInRow(ShoalFit.Room r){return false;} static final float CELL=48; void applySideMargins(){}
    static final float HEADER_TO_BRIGHTNESS=10, BRIGHTNESS_TO_TILES=12, DOCK_TOP_GAP=8;
    final float density=1; float content=1; boolean listening=true, shown=true;
    final ShoalColumn column=new ShoalColumn(700); final View header=new View(50), footerActions=new View(56), scroll=new View(0);
    final ViewGroup sheet=new ViewGroup(0), pager=new ViewGroup(0);
    final ShoalBrightnessSlider brightness=new ShoalBrightnessSlider(); final ShoalMediaDock mediaDock=new ShoalMediaDock();
    final ShoalGrid grid=new ShoalGrid(10,150);
    final List<Runnable> posted=new ArrayList<>();
    boolean started=true;
    FitReplay(){super(0); scroll.w=350; pager.kids.add(grid); sheet.kids.add(brightness); sheet.kids.add(pager);}
    Context getContext(){return null;} boolean isShown(){return shown;} float contentAlphaNow(){return content;}
    int px(float f){return Math.round(f);} void post(Runnable r){posted.add(r);} static void guarded(Runnable r){r.run();}
    void run(){List<Runnable> l=new ArrayList<>(posted);posted.clear();for(Runnable r:l)r.run();}
""" + fit + """
    static int checks; static void check(boolean ok,String m){checks++; if(!ok) throw new AssertionError(m);}
    void at(int step,String m){
        ShoalFit f=ShoalFit.of(step,1); LinearLayout.LayoutParams l=(LinearLayout.LayoutParams)brightness.lp;
        boolean below=sheet.indexOfChild(brightness)>sheet.indexOfChild(pager);
        check(brightness.track==f.slider&&brightness.gap==f.labelGap&&mediaDock.full==f.dock&&grid.f.wide==f.wide&&grid.f.rowGap==f.rowGap,m);
        check((below?l.topMargin:l.bottomMargin)==f.tilesGap&&(below?l.bottomMargin:l.topMargin)==10,m+": slider margins");
        check(((ViewGroup.MarginLayoutParams)pager.lp).topMargin==(below?10:0),m+": gap above the tiles");
    }
    // Android: a view that returns false for DOWN is sent nothing more of that gesture, the parent keeps it.
    boolean mine;
    void touch(int a){
        if(a==0) mine=dispatchTouchEvent(new MotionEvent(a)); else if(mine) dispatchTouchEvent(new MotionEvent(a));
    }
    /** Height of the room in which exactly this step is the roomiest that fits with music. */
    void heightFor(int step){
        ShoalFit.Room r=new ShoalFit.Room(); r.sliderShown=r.dockShown=true; r.sliderLabel=28; r.sliderEdge=10; r.tilesTop=sheet.indexOfChild(brightness)>sheet.indexOfChild(pager)?10:0; r.dockGap=8; r.pages=new int[][]{{10,150}};
        column.h=ShoalFit.of(step,1).needed(r)+4+50+56;
    }
    public static void main(String[] a){
        for(boolean below:new boolean[]{false,true}) for(int step=1;step<4;step++){
            FitReplay p=new FitReplay(); if(below) Collections.reverse(p.sheet.kids);
            p.heightFor(step);
            p.footerActions.h=0; p.syncFit(); check(p.fit==null,"chose before the first layout"); p.footerActions.h=56;
            p.syncFit(); p.at(0,"no music: normal sizes"); check(p.fitAnim==null,"the first sizes moved");
            // a song starts with a finger on the panel
            p.touch(0); p.mediaDock.room=true; p.syncFit(); p.touch(2); p.at(0,"moved under the finger"); check(p.fitAnim==null,"moved under the finger");
            p.touch(1); p.run(); check(p.fitAnim!=null,"never came after the finger was up");
            ValueAnimator v=p.fitAnim; v.frame(.5f); check(p.mediaDock.full<=60&&p.grid.f.rowGap<8,"no glide"); p.syncFit(); check(p.fitAnim==v,"the glide started over");
            v.frame(1); p.at(step,"did not arrive");
            // the song ends, and starts again half way
            p.mediaDock.room=false; p.syncFit(); ValueAnimator back=p.fitAnim; back.frame(.5f); p.mediaDock.room=true; p.syncFit();
            check(back.cancelled&&p.fitAnim!=back,"two glides at once"); back.cancelled=false; back.frame(1); check(p.grid.f.rowGap<8,"the old glide still writes"); p.fitAnim.frame(1); p.at(step,"turned round");
            // stopped half way, started again
            p.mediaDock.room=false; p.syncFit(); p.fitAnim.frame(.5f); p.settleFit(); p.at(0,"stopped half way"); p.syncFit(); p.at(0,"half-way sizes stayed"); check(p.fitAnim==null,"moves after a stop");
            // closed: in place before it shows
            p.started=false; p.mediaDock.room=true; p.syncFit(); p.at(0,"released panel"); check(p.fitAnim==null,"moves after release"); p.started=true; p.mediaDock.room=false;
            p.content=0; p.mediaDock.room=true; p.syncFit(); p.at(step,"closed panel"); check(p.fitAnim==null,"moves while closed");
            // the panel took the touch away
            p.touch(0); p.mediaDock.room=false; p.syncFit(); p.at(step,"cancelled touch"); p.touch(3); p.run(); p.at(0,"after a cancelled touch");
            p.touch(0); p.touch(1); check(p.posted.isEmpty(),"a tap asks for a new layout");
        }
        // held only while a child has the gesture: then it comes exactly once, after UP, CANCEL or a parent's takeover
        for(String end:new String[]{"UP","CANCEL","takeover"}){
            String c=end+" on a child: ";
            FitReplay p=new FitReplay(); p.heightFor(2); p.syncFit();
            p.touch(0); p.mediaDock.room=true; p.syncFit(); p.touch(2); p.syncFit(); p.run();
            check(p.fitAnim==null&&p.fitStep==0,c+"fit during the touch");
            if(end.equals("takeover")){ p.touch(2); p.touch(3); p.mine=false; }   // the parent intercepts: CANCEL, then no UP
            p.touch(end.equals("UP")?1:3);
            p.run(); check(p.fitAnim!=null,c+"held fit lost");
            ValueAnimator v=p.fitAnim; p.run(); check(p.fitAnim==v,c+"fitted twice"); v.frame(1); p.at(2,c+"did not arrive");
            p.touch(0); p.mediaDock.room=false; p.syncFit(); check(p.fitAnim==v,c+"the next touch holds nothing");
            p.touch(1); p.run(); check(p.fitAnim!=v,c+"the next held fit lost");
        }
        // empty space: the DOWN is refused, the parent keeps the gesture, no UP or CANCEL follows
        {
            FitReplay p=new FitReplay(); p.heightFor(2); p.syncFit(); p.childTakes=false;
            check(!p.dispatchTouchEvent(new MotionEvent(0)),"empty space: the panel took a DOWN no child wanted");
            check(!p.fingerDown&&p.posted.isEmpty(),"empty space: something stays held");
            p.mediaDock.room=true; p.syncFit(); check(p.fitAnim!=null&&!p.fitWaits,"empty space: a later fit did not run at once");
            p.fitAnim.frame(1); p.at(2,"empty space: did not arrive");
            // a fit that arrives while that DOWN is still being handed out
            FitReplay q=new FitReplay(); q.heightFor(2); q.syncFit(); q.childTakes=false;
            q.during=()->{q.mediaDock.room=true; q.syncFit();};
            q.touch(0); q.run(); check(q.fitAnim!=null&&!q.fingerDown&&!q.fitWaits,"empty space: a fit during the DOWN was lost");
        }
        System.out.println("Fit replay: "+checks+" checks passed");
    }
}
"""
with tempfile.TemporaryDirectory() as t:
    java = Path(t) / "FitReplay.java"
    java.write_text(probe)
    subprocess.run(["javac", "-nowarn", "-d", t, java, SHOAL / "ShoalFit.java", SHOAL / "ShoalLayout.java", SHOAL / "ShoalJunctions.java"], check=True)
    subprocess.run(["java", "-cp", t, "com.android.systemui.samsung.quicksetting.shoal.FitReplay"], check=True)
