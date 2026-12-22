#!/usr/bin/env python3
"""S1 and S2: the information screens scroll, and the button row stacks instead of splitting a label."""
from pathlib import Path
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET

module = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]
A = "{http://schemas.android.com/apk/res/android}"
failed = []

info = ET.parse(module / "res/layout/information_content.xml").getroot()
if info.tag != "ScrollView" or info.get(A + "fillViewport") != "true":
    failed.append("S1: information screens cannot scroll (root is %s)" % info.tag)
page = ET.parse(module / "res/layout/base_activity_template.xml").getroot()
include = next(e for e in page.iter("include") if e.get(A + "id") == "@+id/information_container")
if include.get(A + "layout_marginTop") != "?android:attr/actionBarSize":
    failed.append("S1: scrolled information text runs under the toolbar")
row = next((e for e in page.iter() if e.get(A + "id") == "@+id/button_container"), None)
source = module / "src/com/android/systemupdater/ButtonRow.java"
if row.tag != "com.android.systemupdater.ButtonRow" or not source.exists():
    failed.append("S2: the button row (%s) never stacks" % row.tag)
else:
    # The production onMeasure on doubles, in px at 1dp = 1px. Text width: 0.55 em per character, the average of
    # a sans face; the row is 320dp with 24dp padding and 24dp button padding.
    code = source.read_text()
    body = code[code.index("    @Override\n    protected void onMeasure"):code.index("    private int dimen")]
    fixture = r"""
class Row {
    static final int GONE = 8, VERTICAL = 1, HORIZONTAL = 0;
    static class MeasureSpec { static int getSize(int s) { return s; } }
    static class LayoutParams {
        static final int MATCH_PARENT = -1, WRAP_CONTENT = -2;
        int width, bottomMargin, end; float weight;
        void setMarginEnd(int m) { end = m; }
    }
    static class View {
        final LayoutParams lp = new LayoutParams(); int visibility, min;
        int getVisibility() { return visibility; }
        LayoutParams getLayoutParams() { return lp; }
        void setMinimumWidth(int w) { min = w; }
    }
    static class Paint {
        float size;
        Paint() {}
        Paint(Paint other) { size = other.size; }
        void setTextSize(float s) { size = s; }
        float getTextSize() { return size; }
        float measureText(String s) { return s.length() * size * 0.55f; }
    }
    static class TypedValue { static final int COMPLEX_UNIT_PX = 0; }
    static class Button extends View {
        String text; final Paint paint = new Paint();
        CharSequence getText() { return text; }
        CharSequence getContentDescription() { return text; }
        Paint getPaint() { return paint; }
        int getPaddingLeft() { return 24; }
        int getPaddingRight() { return 24; }
        void setMinWidth(int w) {}
        float getTextSize() { return paint.size; }
        void setTextSize(int unit, float s) { paint.size = s; }
    }
    static class ViewGroup extends View { final Button child = new Button(); View getChildAt(int i) { return child; } }
    static class Base { protected void onMeasure(int w, int h) {} }
    static class Impl extends Base {
        final Button medium = new Button(); final ViewGroup frame = new ViewGroup(); int orientation;
        View getChildAt(int i) { return i == 0 ? medium : frame; }
        int getPaddingLeft() { return 24; }
        int getPaddingRight() { return 24; }
        void setOrientation(int o) { orientation = o; }
        int dimen(String n) { return n.equals("spacing_horizontal_small") ? 10 : 220; }
        float base;
        Impl getResources() { return this; }
        Impl getContext() { return this; }
        String getPackageName() { return ""; }
        int getIdentifier(String n, String t, String p) { return 1; }
        float getDimension(int id) { return base; }
        BODY
    }
    static int failed;
    static void run(String a, String b, float size, boolean stacked, boolean two) {
        Impl row = new Impl();
        row.medium.text = a; row.frame.child.text = b;
        row.base = row.medium.paint.size = row.frame.child.paint.size = size;
        if (!two) row.medium.visibility = GONE;
        row.onMeasure(320, 0);
        row.onMeasure(320, 0); // a second pass decides the same
        // no word wider than its button (320 - 2 * 24 row padding, or half of that less the gap, minus 2 * 24)
        for (Button button : new Button[]{two ? row.medium : row.frame.child, row.frame.child})
            for (String word : button.text.split(" "))
                if (button.paint.measureText(word) > (stacked || !two ? 272 : 131) - 48 + 0.01f) {
                    failed++; System.out.println("S2: split word " + word + " at " + size);
                }
        boolean ok = (row.orientation == VERTICAL) == stacked
                && row.frame.lp.width == (stacked ? -1 : two ? 0 : -2)
                && row.frame.lp.weight == (two && !stacked ? 1 : 0)
                && row.medium.lp.end == (two && !stacked ? 10 : 0);
        if (!ok) { failed++; System.out.println("S2: wrong row for " + b + " at " + size); }
    }
    public static void main(String[] args) {
        run("Later", "Install", 17, false, true);
        run("Not now", "Resume download", 34, true, true);
        run("Pas maintenant", "Reprendre le t\u00e9l\u00e9chargement", 17, true, true);
        run("\u041d\u0435 \u0441\u0435\u0439\u0447\u0430\u0441", "\u0412\u043e\u0437\u043e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0443", 34, true, true);
        run(null, "Check for updates", 34, false, false);
        run("Pas maintenant", "Reprendre le t\u00e9l\u00e9chargement", 34, true, true);
        Impl row = new Impl();
        row.base = row.medium.paint.size = row.frame.child.paint.size = 34;
        row.medium.text = "Later"; row.frame.child.text = "Internationalisation";
        row.onMeasure(320, 0);
        float small = row.frame.child.paint.size;
        row.frame.child.text = "Install";
        row.onMeasure(320, 0);
        if (!(small < 34 && row.frame.child.paint.size == 34)) {
            failed++; System.out.println("S2: text size not fitted and restored: " + small);
        }
        System.exit(failed == 0 ? 0 : 1);
    }
}
""".replace("BODY", body)
    with tempfile.TemporaryDirectory() as d:
        p = Path(d) / "Row.java"
        p.write_text(fixture)
        if subprocess.run(["java", "-XX:ActiveProcessorCount=1", "-Xmx96m", str(p)], timeout=60).returncode:
            failed.append("S2: wrong button layout")
for problem in failed:
    print(problem)
print(f"layout: {len(failed)} problems")
sys.exit(bool(failed))
