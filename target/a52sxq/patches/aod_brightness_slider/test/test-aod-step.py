"""Every AOD level SystemUI can send gives the same nits in the panel's normal and low-power mode (panel's own tables).
usage: test-aod-step.py [TREE]"""
import re, subprocess, sys, tempfile
from pathlib import Path
here = Path(__file__).resolve().parent
tree = Path(sys.argv[1]) if len(sys.argv) > 1 else here.parents[4]     # its own checkout
mod = tree / "target/a52sxq/patches/aod_brightness_slider"
text = (here / "panel-tables.dtsi").read_text()
def table(name):
    v = [int(x, 16) for x in re.search("samsung," + name + r" = <([^>]*)>", text).group(1).split()]
    assert v and len(v) % 5 == 0
    return [v[i:i + 5] for i in range(0, len(v), 5)]
low, normal = table("aod_candela_map_table_revA"), table("candela_map_table_revA")
def nit(rows, level):
    hit = [r for r in rows if r[1] <= level <= r[2]]
    assert len(hit) == 1, level
    return hit[0][4]
code = (mod / "src/com/android/systemui/doze/AODBrightnessSlider.java").read_text()
funcs = code[code.index("    public static int apply"):code.index("    /** LockStar")]
# Automatic: the four levels of our overlay's lux table; AODService's forced level 65; the whole 0-255 range; -1 = none.
main = """
class SystemProperties { static int mode; static int getInt(String k, int d) { return mode; } }
class Log { static void i(String a, String b) {} }
public class Step {
  static int lastReal = -1, DEFAULT_LEVEL = 12, manual = -1; static String TAG = "";
  static int lockStarManualLevel() { return manual; }
""" + funcs + """
  public static void main(String[] a) {
    for (int m = 0; m <= 5; m++) {
      SystemProperties.mode = m;
      for (int b = 0; b <= 255; b++) { reset(); System.out.println(m + " asked " + b + " " + apply(b)); System.out.println(m + " last " + b + " " + apply(-1)); }
      reset(); System.out.println(m + " none -1 " + apply(-1));
      for (int l = 0; l <= 100; l++) { manual = l; reset(); System.out.println(m + " lockstar " + l + " " + apply(-1)); }
      manual = -1;
    }
  }
}
"""
with tempfile.TemporaryDirectory() as t:
    (Path(t) / "Step.java").write_text(main)
    rows = subprocess.run(["java", str(Path(t) / "Step.java")], check=True, capture_output=True, text=True).stdout.split("\n")
rows = [r.split() for r in rows if r]
assert len(rows) == 6 * (512 + 1 + 101), len(rows)
names = {0: "Automatic", 1: "Lowest", 2: "Low", 3: "Medium", 4: "Highest (legacy)", 5: "Automatic, brighter"}
starts = {r[1] for r in low}
bad = 0
for m, kind, asked, sent in rows:
    asked, sent = int(asked), int(sent)
    n, l = nit(normal, sent), nit(low, sent)
    # The tables are whole nits: level 55 is 59 against 60.
    wrong = sent not in starts or abs(n - l) > 1
    bad += wrong
    if (kind == "asked" and asked in (6, 20, 43, 65, 80)) or kind == "none":
        print("%-20s asked %3d sent %3d  normal %3d nit  low-power %2d nit%s" % (names[int(m)], asked, sent, n, l, "  WRONG" if wrong else ""))
print("%d of %d levels wrong" % (bad, len(rows)))
sys.exit(1 if bad else 0)
