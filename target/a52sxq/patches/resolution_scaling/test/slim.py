"""Host dimensions only. Pass target/a52sxq/patches. No signed plugin or window rendering."""
import re
import subprocess
import sys
import tempfile
from pathlib import Path

root = Path(sys.argv[1]).resolve()
slim = root / 'recents_style/src/com/android/systemui/recents/slim'
panel = (slim/'SlimPanel.java').read_text()
for expression in ('if (newConfig.densityDpi == mDensityDpi) return;', 'if (mRoot == Root.this) hide(false);',
                   'mWidth = SlimLogic.panelWidthPx(mCtx.getResources().getDisplayMetrics().density, mScale, mScreenWidth);',
                   'SlimLogic.contentWidthPx(mWidth, mEdge) - dp(5) * 2 - dp(4) * 2', 'mEdge = dp(SlimLogic.EDGE_DP)'):
    if expression not in panel:
        raise ValueError('review Slim density lifecycle: '+expression)
def read(module):
    return (root/module/'customize.sh').read_text()
home = read('resolution_launcher_edge')
lock = (root/'lockscreen_shortcut_corners/src/com/android/systemui/statusbar/phone/LockShortcutPosition.java').read_text()
fp = read('fingerprint')
if any(s not in home for s in ('%sdp</dimen>', 's = s.replace(old, new)')):
    raise ValueError('Home edge conversion missing')
dims = {}
for key in ('window_width_on_trigger','touch_minimum_width'):
    val, = re.findall(r'\("'+key+r'", "[\d.]+", "([\d.]+)"\)', home)
    dims[key] = float(val)
for key in ('bottom','side'):
    val, = re.findall(r'\b'+key.upper()+r'_DP\s*=\s*([\d.]+)f\b',lock)
    dims['lock_'+key] = float(val)
if not re.search(r'density:F\s+const/high16 v12, 0x42100000[^\n]*\s+mul-float/2addr v11, v12\s+float-to-int v11, v11',fp):
    raise ValueError('review fingerprint Now Bar offset')
java = """package com.android.systemui.recents.slim;
class Bounds {
 public static void main(String[] args) {
  for(int s=SlimLogic.MIN_SCALE;s<=SlimLogic.MAX_SCALE;s++) {
   for(int w:new int[]{1080,720,540,720,1080}) {
    float d=w*450f/1080/160;
    int p=SlimLogic.panelWidthPx(d,s,w);
    int thumb=Math.max(1,SlimLogic.contentWidthPx(p,Math.round(SlimLogic.EDGE_DP*d))-2*Math.round(5*d)-2*Math.round(4*d));
    System.out.println(s+" "+w+" "+p+" "+SlimLogic.sidebarWidthPx(d,s/100f)+" "+thumb+" "+SlimLogic.cardHeightPx(d,true,thumb));
   }
  }
 }
}"""
with tempfile.TemporaryDirectory() as work:
    src = Path(work)/'Bounds.java'
    src.write_text(java)
    subprocess.run(['javac','-J-XX:ActiveProcessorCount=1','-d',work,str(slim/'SlimLogic.java'),str(src)],check=True)
    lines = subprocess.check_output(['java','-XX:ActiveProcessorCount=1','-cp',work,'com.android.systemui.recents.slim.Bounds'],text=True).splitlines()
if len(lines)!=455:
    raise ValueError('incomplete scale matrix')
peak = {}
for line in lines:
    scale,w,*values = map(int,line.split())
    d = 450*w/1080/160
    bounds = dict(zip(('panel','sidebar','thumbnail','card'),values,strict=True))
    bounds.update({k:int(v*d+.5) for k,v in dims.items()})
    bounds['nowbar_extra'] = int(36*d)
    if scale==100:
        print("geometry Slim",w,*bounds.values())
    if w==1080:
        ref = bounds
    for k,v in bounds.items():
        delta = abs(v-ref[k]*w/1080)
        peak[k] = max(peak.get(k,0),round(delta,3))
        # Rounding compounds at the individual dp padding operations.
        if delta > {'sidebar':2,'thumbnail':5,'card':5}.get(k,1):
            raise ValueError((k,scale,w,v,ref[k],delta))
print('Slim 455 host geometries, Home edge, lock shortcuts and Now Bar extra only. Peak destination px error',peak)
