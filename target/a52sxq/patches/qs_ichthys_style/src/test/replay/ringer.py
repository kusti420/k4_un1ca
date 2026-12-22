"""Run the Shoal ringer's real input methods with a small host View contract.

Android owns focus, hover and key dispatch for real child views. Exercise the
geometry, actions, selection and lifecycle supplied by Shoal, not TalkBack.
"""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2]
pkg = Path("com/android/systemui/samsung/quicksetting/shoal")
java = (src / pkg / "ShoalHeader.java").read_text()
pill = java.split("private final class RingerPill extends ", 1)[1]
base = pill.split()[0]


def section(start, end):
    assert pill.count(start) == 1, start
    return start + pill.split(start)[1].split(end)[0]


# Keep the real constructor, index lookup, input and selection code. Replace
# Android drawing, audio writes and animation with the selected mode as a sink.
body = section("RingerPill(Context context)", "void restyle()")
body += section("private int index()", "/** Moves")
body += section("private void show(int m)", "if (thumbPos") + "}\n"
if base == "View":
    body += "float downX; boolean hiddenByNotes;\n"
    body += section("public boolean onTouchEvent(", "// ShoalRingerPill.kt:138")
    body += "Segments provider = new Segments(); class Segments { void sendChecked(int id) {}\n"
    body += section("public boolean performAction(", "void sendChecked(") + "}\n"
    entry = """
        RingerPill p = new RingerPill(new Context());
        p.width = 300;
        boolean accessible = true;
        for (int i = 0; i < 3; i++) {
            boolean focus = p.provider.performAction(i, 64, null);
            boolean clear = p.provider.performAction(i, 128, null);
            boolean click = p.provider.performAction(i, 16, null);
            accessible &= focus && clear && click && p.mode == i;
            System.out.println("id=" + i + " focus=" + focus + " clear=" + clear + " click=" + click);
        }
        p.onTouchEvent(new MotionEvent(150));
        p.performClick();
        System.out.println("tap=" + p.mode);
        p.performClick();
        if (!accessible || p.mode == 1) throw new AssertionError(
                "accessible=" + accessible + ", non-touch click after tap on 1 selected " + p.mode);
    """
else:
    assert base == "ViewGroup"
    assert "ringer.setEnabled(!hidden)" in java
    # Leave hover routing and keyboard/accessibility focus to Android.
    for override in ("getAccessibilityNodeProvider(", "dispatchHoverEvent(", "dispatchKeyEvent(", "onTouchEvent("):
        assert override not in pill, override
    body += section("private void select(int i)", "protected void onDraw(").rsplit("@Override", 1)[0]
    entry = """
        int count = 0;
        for (boolean rtl : new boolean[]{false, true}) for (int w : new int[]{102, 153, 300, 306}) {
            RingerPill p = new RingerPill(new Context());
            p.rtl = rtl;
            p.measure(w, 24);
            p.layout(0, 0, w, 24);
            check(!p.clickable && !p.focusable && p.children.size() == 3);
            p.show(2); // external change
            check(p.getChildAt(2).isSelected());
            p.show(0);
            check(!p.getChildAt(2).isSelected() && p.getChildAt(0).isSelected());
            for (int slot = 0; slot < 3; slot++) {
                int id = rtl ? 2 - slot : slot;
                View v = p.getChildAt(id);
                check(v.left == slot*w/3 && v.right == (slot+1)*w/3 && v.height == 24);
                check(v.measuredWidth == w/3 && v.measuredHeight == 24);
                check(v.focusable && v.clickable && v.enabled && v.label.equals(p.labels[id]));
                // Activate another segment first, then this child without a MotionEvent.
                p.getChildAt((id+2)%3).performClick();
                check(p.mode == (id+2)%3);
                check(v.performClick() && p.mode == id);
                check(!p.performClick() && p.mode == id);
                for (int j = 0; j < 3; j++) {
                    // A generic View selection flag cannot change the actual ringer.
                    p.getChildAt(j).setSelected(j != id);
                    AccessibilityNodeInfo n = new AccessibilityNodeInfo();
                    p.getChildAt(j).onInitializeAccessibilityNodeInfo(n);
                    AccessibilityEvent event = new AccessibilityEvent();
                    p.getChildAt(j).onInitializeAccessibilityEvent(event);
                    check(event.checked == n.checked && event.name.equals(n.name));
                    check(n.actions == 0 && n.selected == n.checked);
                    check(n.checkable && n.checked == (j == id) && n.name.equals("android.widget.RadioButton"));
                }
                p.setEnabled(false);
                View other = p.getChildAt((id+1)%3);
                check(!other.focusable && !other.clickable && !other.performClick() && p.mode == id);
                p.setEnabled(true);
                check(other.focusable && other.clickable && other.performClick() && p.mode == (id+1)%3);
                count++;
            }
        }
        System.out.println("PASS " + count + " native targets, LTR/RTL, tap then non-touch, hidden/reshown, checked state");
    """
program = """
class RingerTest {
    static void check(boolean ok) { if (!ok) throw new AssertionError(); }
    static class Context {}
    static class MotionEvent {
        static final int ACTION_DOWN = 0;
        float x;
        MotionEvent(float x) {this.x=x;}
        int getActionMasked() {return ACTION_DOWN;}
        float getX() {return x;}
    }
    static class AccessibilityEvent extends AccessibilityNodeInfo {}
    static class AccessibilityNodeInfo {
        static final int ACTION_CLICK=16;
        static class AccessibilityAction {static final int ACTION_SELECT=4, ACTION_CLEAR_SELECTION=8;}
        boolean checked, checkable, selected;
        int actions=12;
        void removeAction(int action){actions &= ~action;}
        void setSelected(boolean value){selected=value;}
        String name;
        void setClassName(String n){name=n;}
        void setCheckable(boolean b){checkable=b;}
        void setChecked(boolean b){checked=b;}
        void setCollectionInfo(CollectionInfo i){}
        void setCollectionItemInfo(CollectionItemInfo i){}
        static class CollectionInfo {
            static final int SELECTION_MODE_SINGLE=1;
            CollectionInfo(int a,int b,boolean c,int d){}
        }
        static class CollectionItemInfo {
            CollectionItemInfo(int a,int b,int c,int d,boolean e,boolean f){}
        }
    }
    static class View {
        static final int LAYOUT_DIRECTION_RTL=1, HOST_VIEW_ID=-1;
        static class MeasureSpec {
            static final int EXACTLY=1;
            static int makeMeasureSpec(int n,int mode){return n;}
        }
        boolean clickable,focusable,enabled=true,rtl,selected;
        int left,right,width,height,measuredWidth,measuredHeight;
        String label;
        View(Context c){}
        void setClickable(boolean b){clickable=b;}
        void setFocusable(boolean b){focusable=b;}
        void setEnabled(boolean b){enabled=b;}
        boolean isEnabled(){return enabled;}
        void setSelected(boolean b){selected=b;}
        boolean isSelected(){return selected;}
        void setContentDescription(String s){label=s;}
        void setWillNotDraw(boolean b){}
        static final int IMPORTANT_FOR_ACCESSIBILITY_YES=1;
        void setImportantForAccessibility(int v){}
        void onInitializeAccessibilityEvent(AccessibilityEvent e){}
        int getWidth(){return width;}
        int getLayoutDirection(){return rtl?1:0;}
        boolean onTouchEvent(MotionEvent e){return clickable;}
        boolean performClick(){return false;}
        boolean performAccessibilityAction(int a,Object args){return false;}
        void performHapticFeedback(int n){}
        void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo n){}
        void measure(int w,int h){onMeasure(w,h);}
        void onMeasure(int w,int h){measuredWidth=w; measuredHeight=h;}
        int getMeasuredWidth(){return measuredWidth;}
        int getMeasuredHeight(){return measuredHeight;}
        void layout(int l,int t,int r,int b){left=l; right=r; width=r-l; height=b-t; onLayout(true,l,t,r,b);}
        void onLayout(boolean c,int l,int t,int r,int b){}
    }
    static class ViewGroup extends View {
        java.util.List<View> children = new java.util.ArrayList<>();
        ViewGroup(Context c){super(c);}
        void addView(View v){children.add(v);}
        View getChildAt(int i){return children.get(i);}
        int getChildCount(){return children.size();}
    }
    static class HapticFeedbackConstants {static final int SEGMENT_TICK=1;}
    static class Paint {static class Style {static final int STROKE=1;} void setStyle(int s){}}
    Object icon(Context c,String name,int n){return null;}
    String string(Context c,String name,String value){return value;}
    void guarded(String name,Runnable r){r.run();}
    class RingerPill extends """ + base + """ {
        int mode=-1;
        int[] modes={0,1,2};
        String[] labels=new String[3];
        Object[] glyphs=new Object[3];
        Paint outline=new Paint();
        void setMode(int m){show(m);}
""" + body.replace("android.os.Bundle","Object").replace("android.view.accessibility.","") + """
    }
    void run(){
""" + entry + """
    }
    public static void main(String[] args){new RingerTest().run();}
}
"""
with tempfile.TemporaryDirectory() as work:
    source = Path(work) / "RingerTest.java"
    source.write_text(program)
    subprocess.run(["java", str(source)], check=True)
