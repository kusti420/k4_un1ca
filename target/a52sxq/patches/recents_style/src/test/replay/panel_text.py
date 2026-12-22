#!/usr/bin/env python3
"""The RAM bar's text (SlimPanel.build) keeps the bar's margins at every font size and in right-to-left layouts, the
Slim recents settings rows do not look disabled, and the visible English texts use American spelling."""
import re
import subprocess
import tempfile
from pathlib import Path

here = Path(__file__).resolve().parent
module = here.parents[2]
panel = (here.parents[1] / 'com/android/systemui/recents/slim/SlimPanel.java').read_text()
start = panel.index('mMemText = new TextView(mCtx);')
block = panel[start:panel.index('bar.addView(mMemText, tl);', start)] + 'bar.addView(mMemText, tl);'
side = re.search(r'bl\.setMargins\(dp\((\d+)\), dp\(\d+\), dp\((\d+)\), 0\);', panel).groups()
assert side[0] == side[1], side

java = '''
class View { static final int TEXT_ALIGNMENT_VIEW_START = 5; }
class TextUtils { enum TruncateAt { END } }
class SlimLogic { static boolean autoColor(int c) { return true; } }
class TextView { int maxLines = Integer.MAX_VALUE, alignment; TextUtils.TruncateAt ellipsize;
    TextView(Object c) {} void setTextColor(int c) {} void setMaxLines(int n) { maxLines = n; }
    void setEllipsize(TextUtils.TruncateAt a) { ellipsize = a; } void setTextAlignment(int a) { alignment = a; } }
class LinearLayout {
    static class LayoutParams { static final int MATCH_PARENT = -1, WRAP_CONTENT = -2;
        int width, start, end, topMargin; LayoutParams(int w, int h) { width = w; }
        void setMarginStart(int m) { start = m; } void setMarginEnd(int m) { end = m; } }
    LayoutParams added; void addView(TextView v, LayoutParams p) { added = p; } }
public class MemText {
    static int dp(float v) { return Math.round(v * 3); }
    public static void main(String[] args) {
        Object mCtx = null; int mMemTextColor = 0; LinearLayout bar = new LinearLayout(); TextView mMemText;
''' + block + '''
        LinearLayout.LayoutParams p = bar.added;
        StringBuilder bad = new StringBuilder();
        if (p.width != -1) bad.append(" width follows the text;");
        if (p.start != dp(SIDE) || p.end != dp(SIDE)) bad.append(" margins " + p.start + "/" + p.end + " px, the bar has " + dp(SIDE) + ";");
        if (mMemText.maxLines == Integer.MAX_VALUE || mMemText.ellipsize != TextUtils.TruncateAt.END) bad.append(" no bounded lines with ellipsis;");
        if (mMemText.alignment != View.TEXT_ALIGNMENT_VIEW_START) bad.append(" does not start at the view's start (RTL);");
        if (bad.length() != 0) { System.err.println("FAIL RAM text:" + bad); System.exit(1); }
        System.out.println("RAM text: inside the bar's margins, start-aligned, ellipsized");
    }
}
'''.replace('SIDE', side[0])
with tempfile.TemporaryDirectory() as tmp:
    Path(tmp, 'MemText.java').write_text(java)
    subprocess.run(['javac', '-nowarn', '-encoding', 'UTF-8', '-d', tmp, str(Path(tmp, 'MemText.java'))], check=True)
    subprocess.run(['java', '-cp', tmp, 'MemText'], check=True)

settings = (module / 'settings.sh').read_text()
rows = [t for t in re.findall(r'<Sec\w*Preference\b.*?/>', settings, re.S) if 'android:title=' in t]
assert rows, 'no rows found in settings.sh'
greyed = [t for t in rows if 'android:selectable="false"' in t]
assert not greyed, 'rows that will look disabled: %s' % greyed

BRITISH = re.compile(r'(?i)colou?r(?<=our)|favourite|behaviour|neighbour|licence|catalogue|\bcentre|\bgrey|cancelled|'
                     r'(organi|recogni|customi|minimi|initiali|synchroni|optimi|authori|analy)s(e|ed|es|ing|ation)\b')
strings = re.search(r'^STRINGS\s*=\s*\((.*?)^\)', settings, re.M | re.S).group(1)
hits = ['settings.sh: ' + t for t in re.findall(r'"((?:[^"\\]|\\.)*)"', strings) if ' ' in t and BRITISH.search(t)]
for src in sorted(list((module / 'src/com').rglob('*.java')) + list((module / 'settings/src/com').rglob('*.java'))):
    for line in src.read_text().splitlines():
        code = line.strip()
        if code.startswith(('//', '*', '/*')) or 'Log.' in code or '.append(' in code:
            continue  # comments, the log and the dump
        hits += [src.name + ': ' + t for t in re.findall(r'"((?:[^"\\]|\\.)*)"', code) if BRITISH.search(t)]
assert not hits, 'British spelling in visible text:\n' + '\n'.join(hits)
print('settings.sh: %d titled rows look enabled; visible English texts use American spelling' % len(rows))
