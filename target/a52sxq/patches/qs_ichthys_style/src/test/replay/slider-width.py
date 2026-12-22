"""Model measured text advances in the actual slider row, including optional pills."""
from pathlib import Path
import re
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2]
base = Path("com/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider")
java = (src / base.with_suffix(".java")).read_text()
smali = (src.parent / "smali" / base.with_suffix(".smali")).read_text()
methods = re.findall(r"    private static float (?:pillExtraScale|rowFit)\(.*?\n    }", java, re.S)
if not methods:
    assert "int pw = p.getMeasuredWidth();" in java and "canvas.drawText(t, x, lb, labelPaint)" in java
    methods = ["static float pillExtraScale(float width,float extra,float label){return 1f;}",
               "static float rowFit(float space,float width){return 1f;}"]
program = "class Slider {\n" + "\n".join(methods) + """
    public static void main(String[] args) {
        int cases=0, collisions=0;
        for (int w : new int[]{240,280,320,360,540,720})
        for (float font : new float[]{1f,1.3f,1.5f,2f})
        for (boolean rtl : new boolean[]{true,false})
        for (int mask=0;mask<8;mask++)
        for (int title : new int[]{65,165})
        for (int pct : new int[]{16,32}) {
            int count=Integer.bitCount(mask);
            int room=w-8-count*(36+6);
            int extra=(mask&1)+(mask>>1&1);
            int natural=(int)Math.ceil(5+32*font);
            float label=(title+32)*font+8;
            float scale=pillExtraScale(room,extra*natural,label);
            if (room >= extra*natural+label && scale!=1f) throw new AssertionError();
            int x=w-4;
            for (int i=0;i<3;i++) if ((mask&(1<<i))!=0) {
                int pw=36+(i==2 ? 0 : (int)(natural*scale));
                if (pw<36 || pw>36+natural) throw new AssertionError();
                if (i!=2 && (pw<=41 || rowFit(pw-41,32*font)*32*font>pw-41+.01)) collisions++;
                x-=pw+6;
            }
            float text=(title+pct)*font+8;
            float drawn=rowFit(x-4,text)*text;
            float left=rtl?w-4-drawn:4, right=left+drawn;
            if (drawn<=0 || left<0 || right>w || (rtl ? left<w-x-.01 : right>x+.01)) collisions++;
            if (text<=x-4 && Math.abs(text-drawn)>.01) throw new AssertionError();
            cases++;
        }
        System.out.println("cases="+cases+" collisions="+collisions);
        if (collisions!=0) throw new AssertionError();
    }
}
"""
with tempfile.TemporaryDirectory() as d:
    path = Path(d)/"Slider.java"
    path.write_text(program)
    subprocess.run(["java", path], check=True)
pill = (src.parent / "smali" / (str(base)+"$Pill.smali")).read_text()
assert "->pillExtraScale(" in smali and "->rowFit(" in smali and re.search(r"->(?:-\$\$Nest\$sm)?rowFit\(FF\)F", pill)
assert "rowSpace = Math.max(0, x - dp(ROW_PAD))" in java
assert "rtl ? w - x : x" in java
night = java.split("private boolean onNight(boolean longPress)")[1].split("return true;")[0]
assert "ShoalColorDialogs.eyeComfortSetMode(night, nightTile," in night
assert "ShoalColorDialogs.nightLight(night, nightTile)" in night
assert "putInt(" not in night
print("PASS slider layout and eye comfort delegation. Lock policy tested separately.")
