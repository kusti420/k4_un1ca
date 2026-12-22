"""Replay the actual tray and grid measurements with a weighted remaining tile viewport.

Use the platform's UNSPECIFIED / AT_MOST height contracts. The simulated frame
adds the navigation inset and the body hosts either Available or Options.
No Android gestures, font rendering or device performance are inferred here.
"""
from pathlib import Path
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parents[2]
pkg = Path('com/android/systemui/samsung/quicksetting/shoal')
source = (root / pkg / 'ShoalEditView.java').read_text()


def measure(name):
    offset = source.index('protected void onMeasure(', source.index('class ' + name + ' extends'))
    return source[offset:source.index('\n        }', offset) + 10]


start = source.index('        private void updateAutoScroll(')
zone = source[source.index('float zone =', start):source.index('if (Objects.equals(to,', start)]
java = '''
class Replay {
    static int scale=1, header, rows, nav;
    static boolean laidOut;
    static int px(float n) { return Math.round(n*scale); }
    static class MeasureSpec {
        static final int AT_MOST=1<<30, UNSPECIFIED=0;
        static int getMode(int s) { return s & ~0x3fffffff; }
        static int getSize(int s) { return s & 0x3fffffff; }
        static int makeMeasureSpec(int n,int mode) { return n | mode; }
        static int apply(int n,int spec) {
            return getMode(spec)==0 ? n : Math.min(n,getSize(spec));
        }
    }
    static class View {
        int getVisibility() { return 0; }
        int measured;
        int getMeasuredHeight() { return measured; }
        void forceLayout() {}
    }
    static class ScrollView extends View {
        void onMeasure(int ws,int hs) { measured=MeasureSpec.apply(rows,hs); }
    }
    static class CappedScroll extends ScrollView {
        int max=px(212);
        boolean expanded;
        GRID
    }
    static class Available extends View {
        CappedScroll gridScroll = new CappedScroll();
    }
    static class Body extends View {
        View child;
        View getChildAt(int i) { return child; }
    }
    static class Frame extends View {
        Body body = new Body();
        int getPaddingTop() { return 0; }
        int getPaddingBottom() { return nav; }
        int getMeasuredWidth() { return 600; }
        boolean isLaidOut() { return laidOut; }
        void requestLayout() {}
        void setMeasuredDimension(int w,int h) { measured=h; }
        void onMeasure(int ws,int hs) {
            int height=header;
            if (body.child instanceof Available) {
                CappedScroll grid=((Available)body.child).gridScroll;
                grid.onMeasure(ws,0);
                height+=grid.measured;
            }
            body.child.measured=height;
            measured=MeasureSpec.apply(height+nav,hs);
            body.measured=Math.max(0,measured-nav);
        }
    }
    static class ShoalEditParts { static int SPRING_MS, SPRING, AUTO_SCROLL_ZONE=48; }
    static class ValueAnimator {
        static ValueAnimator ofFloat(float a,float b) { return new ValueAnimator(); }
        void setDuration(int n) {}
        void setInterpolator(int n) {}
        void addUpdateListener(java.util.function.Consumer<ValueAnimator> fn) {}
        float getAnimatedValue() { return 0; }
        void start() {} // inspect first frame of an in-flight resize
        void cancel() {}
    }
    static class Tray extends Frame {
        static final int VISIBLE=0;
        int shownHeight=-1,targetHeight=-1;
        ValueAnimator sizeAnim;
        TRAY
    }
    static class Bounds {
        float top, bottom;
        float height() { return bottom - top; }
        int getHeight() { return (int) height(); }
    }
    static Integer drag(int height, float y) {
        Bounds viewport = new Bounds(), scroll = viewport, content = new Bounds();
        viewport.bottom = height;
        content.bottom = height+100;
        float density = scale;
        ZONE
        return to;
    }
    static int cases;
    static void run(int page,int inset,int controls,int grid) {
        Tray tray=new Tray();
        nav=px(inset); header=px(controls); rows=px(grid);
        tray.body.child=grid==0 ? new View() : new Available();
        int h=px(page), usable=h-nav, reserve=Math.min(px(112),usable/2);
        laidOut=false;
        tray.onMeasure(600,MeasureSpec.makeMeasureSpec(h,MeasureSpec.AT_MOST));
        int normal=nav+header+Math.min(px(212),rows);
        int expected=Math.min(h-reserve,normal);
        if (tray.measured!=expected)
            throw new AssertionError("page="+page+" nav="+inset+" controls="+controls+
                " grid="+grid+" tile viewport="+(h-tray.measured)+" expected="+(h-expected));
        int visible=h-tray.measured;
        if (!Integer.valueOf(0).equals(drag(visible,1)) || drag(visible,visible/2f)!=null ||
                !Integer.valueOf(100).equals(drag(visible,visible-1)))
            throw new AssertionError("overlapping or absent drag zones");
        if (grid>0) {
            Available a=(Available)tray.body.child;
            boolean bodyScroll=a.measured>tray.body.measured;
            boolean innerScroll=rows>a.gridScroll.measured;
            if (bodyScroll && innerScroll || bodyScroll!=(normal>expected) ||
                innerScroll!=(normal<=expected && rows>px(212)))
                throw new AssertionError("unreachable rows or competing vertical scrolls");
        }
        // Rotate to a tall page and back, including a running spring from the previous layout.
        tray.onMeasure(600,MeasureSpec.makeMeasureSpec(px(900),MeasureSpec.AT_MOST));
        if (tray.measured!=normal) throw new AssertionError("stale compact layout");
        laidOut=true;
        tray.onMeasure(600,MeasureSpec.makeMeasureSpec(h,MeasureSpec.AT_MOST));
        if (tray.measured>h-reserve) throw new AssertionError("first resize frame hid tiles");
        laidOut=false;
        tray.onMeasure(600,0);
        if (tray.measured!=normal) throw new AssertionError("unbounded measurement");
        cases++;
    }
    public static void main(String[] args) {
        run(411-96-24,48,120,800);
        for (scale=1;scale<=4;scale++)
            for (int page:new int[]{128,176,212,240,291,315,443,444,445,480,750})
                for (int inset:new int[]{0,24,48}) {
                    for (int header:new int[]{110,120,150})
                        for (int rows:new int[]{68,212,800}) run(page,inset,header,rows);
                    for (int options:new int[]{48,186,244}) run(page,inset,options,0);
                }
        System.out.println(cases+" editor measurements with resize, rotation and unbounded controls");
    }
}
'''
# Exercise the editor's actual pair measurement and placement at natural text widths.
# Before responsive pairs, a weighted spacer could shrink to zero but not absorb a deficit.
if 'class ControlPair extends ViewGroup' in source:
    assert 'add(new ControlPair(c, header, follow, px(8)), LayoutParams.WRAP_CONTENT' in source
    assert 'add(new ControlPair(c, perRow, rowsStepper, 0), LayoutParams.WRAP_CONTENT' in source
    offset = source.index('class ControlPair extends ViewGroup')
    pair = source[offset:source.index('\n    }', offset) + 6]
else:
    assert 'steppers.addView(sp2, new LinearLayout.LayoutParams(0, 1, 1f))' in source
    pair = """
    class ControlPair extends ViewGroup {
        final View first,last;
        final int gap;
        ControlPair(Context c, View first, View last, int gap) {
            super(c); this.first=first; this.last=last; this.gap=gap;
        }
        protected void onMeasure(int ws,int hs) {
            setMeasuredDimension(MeasureSpec.getSize(ws),Math.max(first.h,last.h));
        }
        protected void onLayout(boolean changed,int l,int t,int r,int b) {
            int x = Math.max(first.w + gap, r-l-last.w);
            first.layout(0,0,first.w,first.h);
            last.layout(x,0,x+last.w,last.h);
        }
    }
    """
java = java.replace('        run(411-', '        new Fit().check();\n        run(411-')
java += """
class Fit {
    boolean rtl;
    static class Context {}
    static class MeasureSpec {
        static final int EXACTLY=1<<30, AT_MOST=1<<31;
        static int getMode(int s) { return s & ~0x3fffffff; }
        static int getSize(int s) { return s & 0x3fffffff; }
    }
    int px(float n) { return Math.round(n*Replay.scale); }
    class View {
        int w,h,x,y;
        View(int w,int h) { this.w=w; this.h=h; }
        int getMeasuredWidth() { return w; }
        int getMeasuredHeight() { return h; }
        void layout(int l,int t,int r,int b) {
            if (r-l!=w || b-t!=h) throw new AssertionError("control shrank");
            x=l; y=t;
        }
    }
    class ViewGroup {
        static final int LAYOUT_DIRECTION_RTL=1, WRAP_CONTENT=-2;
        class LayoutParams { static final int WRAP_CONTENT=-2; }
        int width,height;
        ViewGroup(Context c) {}
        protected void onMeasure(int ws,int hs) {}
        protected void onLayout(boolean changed,int l,int t,int r,int b) {}
        void addView(View child,int w,int h) {}
        void measureChild(View child,int ws,int hs) {}
        void setMeasuredDimension(int w,int h) { width=w; height=h; }
        int getLayoutDirection() { return rtl ? 1 : 0; }
        int resolveSize(int n,int spec) {
            int mode=MeasureSpec.getMode(spec), size=MeasureSpec.getSize(spec);
            return mode==MeasureSpec.EXACTLY ? size : mode==0 ? n : Math.min(size,n);
        }
    }
    PAIR_CLASS
    void check() {
        // Staged 225 fonts at max scale: Turkish, German, Japanese, Arabic. Also default and Follow.
        for(int[] sizes:new int[][]{{198,183,0},{243,198,0},{154,154,0},{178,175,0},
                                     {154,147,0},{204,197,8},{135,160,8}}) {
            for(int density=1;density<=4;density++) {
                Replay.scale=density;
                int gap=px(sizes[2]);
                View a=new View(px(sizes[0]),px(gap==0?36:24));
                View b=new View(px(sizes[1]),px(gap==0?36:30));
                ControlPair group=new ControlPair(new Context(),a,b,gap);
                int limit=a.w+b.w+gap;
                for(int width:new int[]{px(352),px(720),px(288),limit-1,limit,limit+1,px(328)})
                    for(boolean reverse:new boolean[]{false,true}) {
                        rtl=reverse;
                        group.onMeasure(MeasureSpec.EXACTLY|width,0);
                        group.onLayout(true,0,0,width,group.height);
                        for(View v:new View[]{a,b}) {
                            if(v.x<0 || v.y<0 || v.x+v.w>width || v.y+v.h>group.height)
                                throw new AssertionError("clipped control: width="+width+" end="+(v.x+v.w));
                        }
                        if(group.width!=width || (width<limit ?
                                b.y<a.y+a.h+px(8) || group.height!=a.h+b.h+px(8) :
                                group.height!=Math.max(a.h,b.h) || a.y!=(group.height-a.h)/2 ||
                                b.y!=(group.height-b.h)/2))
                            throw new AssertionError("wrong height or stale stack");
                        if(a.x!=(rtl?width-a.w:0) || b.x!=(rtl?0:width-b.w))
                            throw new AssertionError("wrong reading order");
                    }
            }
        }
        Replay.scale=1;
    }
}
""".replace('PAIR_CLASS',pair)
with tempfile.TemporaryDirectory() as d:
    probe = Path(d) / 'Replay.java'
    probe.write_text(java.replace('        ZONE', zone).replace('TRAY', measure('Tray')).replace('GRID', measure('CappedScroll')))
    subprocess.run(['java', str(probe)], check=True)
assert 'addView(scroll, new LayoutParams(LayoutParams.MATCH_PARENT, 0, 1f))' in source
assert 'body = new ScrollView(c)' in source
assert 'body.scrollTo(0, 0)' in source
generated = root.parent / 'smali' / pkg
assert '->body:Landroid/widget/ScrollView;' in (generated / 'ShoalEditView$Tray.smali').read_text()
assert '->expanded:Z' in (generated / 'ShoalEditView$CappedScroll.smali').read_text()
assert (generated / 'ShoalEditView$CollapsedPage.smali').read_text().count('ShoalEditView$ControlPair;-><init>') == 2
subprocess.run([sys.executable, "-B", str(Path(__file__).with_name("editor-lock.py"))], check=True)
