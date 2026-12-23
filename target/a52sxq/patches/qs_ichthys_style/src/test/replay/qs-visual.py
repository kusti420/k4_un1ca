#!/usr/bin/env python3
"""Host test (not shipped): no quick panel control lives where a viewport edge can cut it, and Eye comfort has its own
glyph on every surface and in every mode. Runs the real method bodies against stubs."""
import pathlib, re, subprocess, sys, tempfile

SRC = pathlib.Path(__file__).resolve().parents[2] / 'com/android/systemui/samsung/quicksetting/shoal'
failures = []


def read(name):
    return (SRC / name).read_text()


def block(s, signature):
    i = s.index(signature)
    depth, j = 0, s.index('{', i)
    while True:
        depth += {'{': 1, '}': -1}.get(s[j], 0)
        j += 1
        if depth == 0:
            return s[i:j]


def run(name, code):
    with tempfile.TemporaryDirectory() as tmp:
        f = pathlib.Path(tmp) / (name + '.java')
        f.write_text(code)
        if subprocess.run(['javac', '-d', tmp, str(f)]).returncode or subprocess.run(['java', '-cp', tmp, name]).returncode:
            failures.append(name)


# --- layout: the scrolling content holds the brightness block and the pages, nothing with a button or dots -----------
panel = read('ShoalPanelView.java')
scrolled = set(re.findall(r'\bsheet\.addView\(\s*(\w+)', panel))
if scrolled != {'brightness', 'pager'}:
    failures.append('controls inside the scroll, cut when a page is taller than the room: %s'
                    % sorted(scrolled - {'brightness', 'pager'}))
if len(re.findall(r'\bcolumn\.addView\(footerActions\b', panel)) != 1:
    failures.append('the footer row is not fixed chrome in the column')
if 'createFooter(context, this, inSheet, footerEdit, dots, notesIndicator)' not in panel:
    failures.append('Edit and the dots are not in the footer row: a row of their own costs the tiles their room')
# one owner of the sizes (ShoalFit): only syncFit chooses, only applyFit hands out
if panel.count('ShoalFit.choose(') != 1 or 'ShoalFit.choose(' not in block(panel, 'void syncFit()'):
    failures.append('the fit step is chosen in more than one place')
if len(re.findall(r'(?m)^\s+fit = ', panel)) != 1 or len(re.findall(r'\.setFull\(', panel)) != 1:
    failures.append('the fit sizes are handed out in more than one place')
if len(re.findall(r'\blp\.height = ', read('ShoalMediaDock.java'))) != 1:
    failures.append('the dock height has more than one writer')

if 'private void syncPageControls()' not in panel:
    failures.append('page controls have no single owner')
else:
    run('PageControls', '''
public class PageControls {
  static final int VISIBLE=0, INVISIBLE=4, GONE=8;
  static class ViewGroup { static class LayoutParams { int height=36; } }
  static class View { int v=-1; float alpha=1; ViewGroup.LayoutParams lp=new ViewGroup.LayoutParams();
    void setVisibility(int x){v=x;} void setAlpha(float a){alpha=a;}
    ViewGroup.LayoutParams getLayoutParams(){return lp;} void setLayoutParams(ViewGroup.LayoutParams p){lp=p;} }
  static class Pager { int n; int getChildCount(){return n;} }
  static class Host { float f; float fraction(){return f;} }
  Pager pager=new Pager(); Host notesHost=new Host(); View dots=new View(), footerEdit=new View(),
      notesIndicator=new View(); boolean notes, editorAvailable, editInGrid; float density=1f;
  boolean notesOn(){return notes;}
  int px(float dp){return Math.round(dp);}
''' + block(panel, 'private void syncPageControls()') + '''
  static void check(boolean ok, String what){ if(!ok) throw new AssertionError(what); }
  public static void main(String[] a){
    PageControls p=new PageControls();
    // one object through every order of states, so a stale value from the last one shows
    for (int pass=0; pass<2; pass++) for (int pages: new int[]{1,2,5,1}) for (boolean notes: new boolean[]{false,true})
      for (boolean editor: new boolean[]{true,false}) for (float f: new float[]{0f,.5f,1f})
      for (boolean room: new boolean[]{true,false}) {
        // one page has the Edit cell in its grid only when it adds no row there (layoutPages)
        p.editInGrid=editor&&pages==1&&room;
        p.pager.n=pages; p.notes=notes; p.editorAvailable=editor; p.notesHost.f=notes?f:0f; p.syncPageControls();
        String at="pages="+pages+" notes="+notes+" editor="+editor+" f="+f+" room="+room;
        boolean multi=pages>1, away=notes&&f>=1f;
        check((p.dots.v==VISIBLE)==(multi&&!notes), "dots "+at);
        check((p.notesIndicator.v==VISIBLE)==notes, "indicator "+at);
        check((p.footerEdit.v==VISIBLE)==(editor&&!p.editInGrid&&!away), "edit "+at);
        if (p.footerEdit.v==VISIBLE) check(p.footerEdit.alpha==1f-(notes?f:0f), "edit alpha "+at);
      }
    System.out.println("Page controls: every page count, notes and editor state passed");
  }
}
''')

# --- Eye comfort: one glyph on the pill, the tile and the editor, in every mode -------------------------------------
slider = read('ShoalBrightnessSlider.java')
if 'drawMoon' in slider or 'nightIcon(' in slider:
    failures.append('the pill still has a second Eye comfort picture')
for f in SRC.glob('*.java'):
    if 'iconSupplier.get()' in f.read_text() and 'ShoalNightGlyph.is(' not in f.read_text():
        failures.append(f.name + ' draws tile icons without the Eye comfort glyph')

STUBS = '''
  static class Drawable { Drawable mutate(){return this;} int getIntrinsicWidth(){return 1;} int getIntrinsicHeight(){return 1;}
    int getAlpha(){return 255;} boolean isVisible(){return true;} }
  static class ShoalNightGlyph extends Drawable { final boolean lit; ShoalNightGlyph(boolean l){lit=l;}
    static boolean is(String s){return "BlueLightFilter".equals(s);} }
  static class QSTile { static class Icon { Drawable d=new Drawable(); Drawable getDrawable(Object c){return d;} }
    static class State { int state; Icon icon; java.util.function.Supplier<Icon> iconSupplier; String label="x"; }
    String spec="BlueLightFilter"; String getTileSpec(){return spec;} CharSequence getTileLabel(){return "x";} }
  static class ShoalIcons { static Drawable own(Drawable d,Object r){return d;} static String oneLine(CharSequence c){return ""+c;}
    static void finalFrame(Drawable d){} }
  static class Log { static void w(String t,String m,Throwable e){throw new AssertionError(e);} static void w(String t,String m){} static void i(String t,String m){} }
  static class ShoalQs { static String TAG=""; }
  static void check(boolean ok, String what){ if(!ok) throw new AssertionError(what); }
'''

run('Pill', '''
public class Pill {
  static final int GONE=8, VISIBLE=0;
''' + STUBS + '''
  static class ShoalSteps { static final int MODE_OFF=0, MODE_ON=1, MODE_SCHEDULED=2; static String nightPillText(int m){return null;} }
  static class ShoalColorDialogs { static boolean eyeComfortAvailable(Object c){return true;} }
  static class ShoalBrightnessLabels { static String text(String s){return s;} }
  static class Night { Drawable icon; boolean active, iconLit; String text; void setVisibility(int v){} int getVisibility(){return 0;} void requestLayout(){} void invalidate(){}
    void setContentDescription(CharSequence c){} void setStateDescription(CharSequence c){} void setSelected(boolean b){} }
  static class User { Object context; }
  static String string(Object c,String n,String f){return f;}
  Object getContext(){return this;}
  Night night=new Night(); User user=new User(); QSTile nightTile; int nightMode; boolean nightTinted;
  void updatePills(){} void requestLayout(){}
''' + block(slider, 'private void applyNight()') + '''
  public static void main(String[] a){
    for (QSTile tile: new QSTile[]{null,new QSTile()}) { Pill p=new Pill(); p.nightTile=tile;
      for (int mode=0; mode<4; mode++) for (boolean on: new boolean[]{false,true,false}) {
        p.nightMode=mode; p.nightTinted=on; p.applyNight();
        check(p.night.icon instanceof ShoalNightGlyph && ((ShoalNightGlyph)p.night.icon).lit==on,
            "pill mode="+mode+" lit="+on+" tile="+(tile!=null));
      } }
    System.out.println("Eye comfort pill: all modes passed");
  }
}
''')

tile = read('ShoalTileView.java')
apply = tile[tile.index('        QSTile.Icon ic = null;', tile.index('void apply(QSTile.State s)')):]
apply = apply[:apply.index('        restyle(animate);')]
run('TileIcon', '''
public class TileIcon {
  static final int STATE_ACTIVE=2;
''' + STUBS + '''
  QSTile tile=new QSTile(); Drawable icon; Object iconKey; boolean nullIconLogged, iconLogPending;
  void setIcon(Drawable d){icon=d;} void startIcon(Drawable d,boolean a){} String diagnosticSpec(){return tile.spec;}
  static boolean isCustomSpec(String s){return false;} Object getContext(){return this;} Object getResources(){return this;}
  void apply(QSTile.State s){ boolean animate=false;
''' + apply + '''  }
  public static void main(String[] a){
    TileIcon t=new TileIcon(); QSTile.Icon samsung=new QSTile.Icon();     // the same Icon object in every state
    for (int state: new int[]{2,1,2,0,1}) for (boolean present: new boolean[]{true,false}) {
      QSTile.State s=new QSTile.State(); s.state=state; s.icon=present?samsung:null; t.apply(s);
      check(t.icon instanceof ShoalNightGlyph && ((ShoalNightGlyph)t.icon).lit==(state==2), "tile state="+state);
    }
    TileIcon o=new TileIcon(); o.tile.spec="Wifi"; QSTile.State s=new QSTile.State(); s.icon=samsung; o.apply(s);
    check(o.icon==samsung.d, "other tiles keep their own icon");
    System.out.println("Eye comfort tile: all states passed");
  }
}
''')

edit = read('ShoalEditTiles.java')
run('EditorIcon', '''
public class EditorIcon {
''' + STUBS + '''
  static class Tile { String spec="BlueLightFilter"; String label; Drawable icon; }
  static class Context { Object getResources(){return this;} }
  Context context=new Context();
''' + block(edit, 'private boolean fill(') + '''
  public static void main(String[] a){
    for (int state=0; state<3; state++) {
      Tile t=new Tile(); QSTile.State s=new QSTile.State(); s.state=state; s.icon=new QSTile.Icon();
      check(new EditorIcon().fill(t,new QSTile(),s) && t.icon instanceof ShoalNightGlyph
          && ((ShoalNightGlyph)t.icon).lit==(state==2), "editor state="+state);
    }
    System.out.println("Eye comfort editor: all states passed");
  }
}
''')

if failures:
    sys.exit('QS visual FAIL:\n  ' + '\n  '.join(failures))
print('QS visual: passed')
