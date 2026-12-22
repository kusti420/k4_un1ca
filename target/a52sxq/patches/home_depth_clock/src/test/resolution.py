"""Render saved HomeClock bounds using the production parser and projection."""
from pathlib import Path
import tempfile
import subprocess

src = Path(__file__).resolve().parents[1] / 'com/samsung/android/wallpaper/live/homeclock'
item = (src / 'HomeClockItem.java').read_text()
node = (src / 'AodClockNode.java').read_text()
parser = item[item.index('String[] p = rect'):item.index('return it;', item.index('String[] p = rect'))]
project = item[item.index('int savedWidth'):item.index('    // End projection')] if 'int savedWidth' in item else 'Rect project(int w,int h){return rect;}'
fixture = """
class Geometry {
 static class Rect {
  int left,top,right,bottom;
  Rect(){}
  Rect(int l,int t,int r,int b){set(l,t,r,b);}
  void set(int l,int t,int r,int b){left=l;top=t;right=r;bottom=b;}
  boolean isEmpty(){return left>=right||top>=bottom;}
 }
 Rect rect = new Rect();
 float scale;
 Integer fontColorType, adaptiveColor;
 """ + project + """
 static Geometry read(String rect) {
  Geometry it=new Geometry();
  """ + parser + """
  return it;
 }
 public static void main(String[] args) {
  int count=0;
  for(int s:new int[]{1080,720,540}) {
   String base=s/10+","+s/2+","+s*7/10+","+s+",1.25,,";
   String record=base+","+s+","+s*20/9;
   Geometry live=read(record);
   for(int w:new int[]{1080,720,540,1080}) {
    int h=w*20/9;
    for(Geometry g:new Geometry[]{live,read(record)}) {
     Rect r=g.project(w,h);
     if(r.left!=w/10||r.top!=w/2||r.right!=w*7/10||r.bottom!=w||g.scale!=1.25f)
       throw new AssertionError(s+" -> "+w+" top="+r.top+" expected="+w/2);
     if(s==1080 && g==live && count<6)
       System.out.println("geometry HomeClock "+w+" "+r.left+" "+r.top+" "+r.right+" "+r.bottom);
     count++;
    }
    for(String suffix:new String[]{"",",0,200",",unknown,200",",100,-1"})
     if(read(base+suffix).project(w,h).top!=s/2)throw new AssertionError("legacy "+suffix);
   }
  }
  System.out.println("HomeClock bounds live/restart "+count+" and legacy controls passed");
 }
}
"""
with tempfile.TemporaryDirectory() as d:
    path = Path(d) / 'Geometry.java'
    path.write_text(fixture)
    subprocess.run(['java', str(path)], check=True)
if node.count('item.project(') != 3 or 'item.rect.' in node:
    raise SystemExit('projection missing from luminance, width or layout')
writer = (Path(__file__).resolve().parents[2] / 'dressroom/src/com/samsung/android/app/dressroom/homeclock/HomeClock.java').read_text()
if 'screen.width() + "," + screen.height()' not in writer:
    raise SystemExit('editor omits source dimensions')
config = node[node.index('private String config()'):node.index('private void inflate()')]
if any(key not in config for key in ('metrics.widthPixels','metrics.heightPixels','metrics.densityDpi')):
    raise SystemExit('retained clock does not refresh on display changes')
