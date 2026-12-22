"""Execute ShoalHeader width calculations on the host without an Android runtime."""
from pathlib import Path
import re
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2]
header = Path("com/android/systemui/samsung/quicksetting/shoal/ShoalHeader")
java = (src / header.with_suffix(".java")).read_text()
smali = (src.parent / "smali" / header.with_suffix(".smali")).read_text()
def constant(name):
    return re.search(r"float " + name + r" = ([0-9.]+)f;", java)[1]

# Baseline draws both labels at natural width and hands the entire row to weather.
methods = re.findall(r"    private static float (?:weatherWidth|fitWidth)\(.*?\n    }", java, re.S)
if not methods:
    assert "weather.measure(MeasureSpec.makeMeasureSpec(inner, MeasureSpec.AT_MOST)" in java
    methods = ["static float weatherWidth(float avail,float clock,float weather){return weather;}",
               "static float fitWidth(float avail,float text){return 1f;}"]
program = "class Width {\n" + "\n".join(methods) + """
    public static void main(String[] args) {
        int cases = 0, collisions = 0, pill = 0;
        for (int w : new int[]{240,320,360,540,720})
        for (float font : new float[]{1f,1.3f,1.5f,2f})
        for (boolean rtl : new boolean[]{true,false})
        for (boolean collapsed : new boolean[]{true,false})
        for (float weather : new float[]{0f,92f*font,185f*font})
        for (float date : new float[]{98f*font,206f*font}) {
            float left = 14, right = w-18, inner = right-left, clock=119f*font;
            float available=inner-(weather>0 ? 12 : 0);
            float ww=weatherWidth(available, clock, weather);
            float space=available-ww;
            if (ww<0 || ww>weather || (weather>0 && ww==0)) throw new AssertionError();
            for (float text : new float[]{clock,clock+9,date}) {
                float width=text*fitWidth(space,text);
                float start=rtl ? right-width : left, end=start+width;
                if (start<left-.01 || end>right+.01 || width<=0 ||
                    weather>0 && (rtl ? start<left+12+ww-.01 : end>right-12-ww+.01)) collisions++;
                if (text<=space && Math.abs(width-text)>.01) throw new AssertionError();
            }
            if (!collapsed && (DROP<HEIGHT || w<3*SEGMENT)) pill++;
            cases++;
        }
        System.out.println("cases="+cases+" label collisions="+collisions+" pill overlaps="+pill);
        if (collisions+pill!=0) throw new AssertionError();
    }
}
"""
for key in ("DROP", "HEIGHT", "SEGMENT"):
    program = program.replace(key, constant("PILL_" + key) + "f")
with tempfile.TemporaryDirectory() as d:
    path = Path(d) / "Width.java"
    path.write_text(program)
    subprocess.run(["java", path], check=True)
for marker in ("->weatherWidth(", "->fitWidth(", "->setPivotX(", "->setScaleX(", "->scale("):
    assert marker in smali, marker
assert "Math.min(clockW + secondsW, textWidth)" in java
assert "weather.getVisibility() == GONE" in java
print("PASS portrait/landscape, RTL/LTR, large fonts, long date, weather and pill bounds")
