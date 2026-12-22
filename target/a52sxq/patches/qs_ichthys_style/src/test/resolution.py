"""Run Shoal's geometry on the host. Pass a git revision to test a historical source."""
from pathlib import Path
import subprocess as sp
import sys
import tempfile

root = Path(__file__).resolve().parents[1]
pkg = 'com.android.systemui.samsung.quicksetting.shoal'
src = root / pkg.replace('.', '/')
def read(name):
    file = src / ('Shoal' + name + '.java')
    if len(sys.argv) == 1:
        return file.read_text()
    return sp.check_output(['git', 'show', sys.argv[1] + ':./' + file.name], cwd=src, text=True)

# Stock combined and separate panels share the normalization injected in DensityUtils.
ratio = root.parents[1] / 'resolution_quickpanel/customize.sh'
code = ratio.read_text() if len(sys.argv) == 1 else sp.check_output(
    ['git', 'show', sys.argv[1] + ':./customize.sh'], cwd=ratio.parent, text=True)
for op in ['getInitialDisplaySize', 'getBaseDisplaySize', 'mul-int/2addr v2, v4',
           'mul-int/2addr v3, v5', 'div-float/2addr v2, v0']:
    if op not in code:
        raise SystemExit('Samsung QS scale adjustment missing ' + op)
for width, dpi in [(1080,450), (720,300), (540,225)]:
    scale = (450*width)/(dpi*1080)
    if abs(round(48*dpi/160*scale) - 135*width/1080) > .5:
        raise SystemExit('Samsung QS tile drift')
print('Samsung QS common scale contract 3/3')
layout = read('Layout')
panel, collapsed, dialog = map(read, ['PanelView', 'Collapsed', 'DetailDialog'])
# 232 uses the formation density and initial scroll limit for the view lifetime.
fresh = ('ShoalLayout.replaceTree(' in panel and 'new ShoalPanelView(' in panel
         and 'ShoalQs.livePanel = next' in panel and 'post(this::refreshDensity)' in panel)
# the big tile's normal height is ShoalFit's since 239 (its lower steps scale the same way: FitTest at three sizes)
wide = (read('Fit'), 'WIDE = 52f') if 'WIDE_HEIGHT = ShoalFit.WIDE;' in panel else (panel, 'WIDE_HEIGHT = 52f')
for text, token in [wide, (panel, 'GAP = 8f'), (panel, 'CELL = 48f'),
                    (read('CollapsedRow'), 'CELL_HEIGHT = 44f')]:
    if token not in text:
        raise SystemExit('Update Shoal geometry input ' + token)
if fresh:
    swap = panel.split('private void refreshDensity()')[1].split('private final ShoalSharedTiles')[0]
    sequence = ['ShoalQs.livePanel != this', 'next.start()', 'root.addView(next',
                'ShoalQs.livePanel = next', 'root.removeView(this)', 'ShoalCollapsed.onPanelChanged()']
    if sorted(sequence, key=swap.index) != sequence or 'release();' in swap.split('next.start()')[0]:
        raise SystemExit('Shoal panel released before successor ready')
row = 'uninstall();' in collapsed.split('static void onPanelChanged()')[1].split('sync();')[0]
measure = dialog.split('ScrollView scroll =')[1].split('protected void onMeasure(int w, int h)')[1].split('}')[0]
detail = 'ShoalLayout.detailHeight(' in measure and 'getDisplayMetrics().heightPixels' in measure
with tempfile.TemporaryDirectory() as d:
    p = Path(d)
    (p / 'ShoalJunctions.java').write_text(read('Junctions'))
    (p / 'ShoalLayout.java').write_text(layout)
    (p / 'Resolution.java').write_text('package ' + pkg + ';\n' + """
class Resolution {
    static int[] draw(float density, float collapsed, int height) {
        return new int[] {
            ShoalLayout.wideBlockHeight(4, Math.round(52*density), Math.round(8*density)),
            Math.round(48*density), Math.round(44*collapsed), height
        };
    }
    public static void main(String[] args) {
        int bad = 0;
        for (int from : new int[]{1080,720,540}) for (int to : new int[]{1080,720,540}) {
            float old = from / 384f, now = to / 384f;
            boolean replace = REPLACE;
            int[] live = draw(replace ? now : old, replace && ROW ? now : old, HEIGHT);
            if (from == 1080) System.out.println("geometry Shoal "+to+" "+live[0]+" "+live[1]+" "+live[2]+" "+live[3]);
            int[] restart = draw(now, now, Math.round(to*2400/1080*.6f));
            int[] nativeSize = draw(450/160f, 450/160f, 1440);
            for (int i=0; i<live.length; i++) {
                // A two-row block rounds both heights and its gap independently.
                if (Math.abs(live[i] - nativeSize[i]*to/1080f) > (i == 0 ? 2f : 1f)) bad++;
            }
            if (!java.util.Arrays.equals(live, restart)) {
                System.out.println(from+"->"+to+" live "+java.util.Arrays.toString(live)
                    +" restart "+java.util.Arrays.toString(restart));
                bad++;
            }
        }
        if (bad != 0) throw new AssertionError(bad+" geometry failures");
        System.out.println("Shoal wide, circle, collapsed scale and detail limit 9/9 live vs restart");
    }
}
""".replace('REPLACE', 'ShoalLayout.replaceTree(old, now)' if fresh else 'false')
        .replace('ROW', str(row).lower())
        .replace('HEIGHT', 'ShoalLayout.detailHeight(to*2400/1080)' if detail else 'Math.round(from*2400/1080*.6f)'))
    sp.run(['javac', '-d', d, 'ShoalJunctions.java', 'ShoalLayout.java', 'Resolution.java'], cwd=d, check=True)
    sys.exit(sp.call(['java', '-cp', d, pkg + '.Resolution']))
