"""Generate a focused decoded-APK patch from the checked-in helper and existing activity patch."""
from pathlib import Path
import tempfile,subprocess as sp,difflib
here=Path(__file__).resolve().parent
import os
patch=next(here.parent.glob('0001-*.patch'))
repo=Path(os.environ.get('OUT_DIR',here.parents[4]/'out'))
tool=repo/'tools/bin/apktool.jar'
def run(*a,**kw):sp.run(a,check=True,**kw)
def build():
    with tempfile.TemporaryDirectory() as tmp:
        t=Path(tmp);out=t/'classes';out.mkdir();dex=t/'dex';dex.mkdir()
        stub=t/'EyeComfortRoutineActivity.java'
        stub.write_text('package com.samsung.android.settings.display.bixbyroutines; public class EyeComfortRoutineActivity extends android.app.Activity {EyeComfortPreview routinePreview; public boolean isNightModeAvailable; public float mBlueLightFilterSwitch,mBlueLightFilterAdaptive,mBlueLightFilterScheduled,mBlueLightFilterType,mBlueLightFilterOpacity,mEyeComfortEnhance; public void setEyeComfortState(boolean on){} }')
        sdk=Path.home()/'Android/Sdk';android=sdk/'platforms/android-36/android.jar'
        run('javac','--release','8','-g:none','-cp',android,'-d',out,stub,here/'EyeComfortPreview.java')
        run(sdk/'build-tools/36.0.0/d8','--min-api','29','--lib',android,'--output',dex,next(out.rglob('EyeComfortPreview.class')))
        run('java','-cp',tool,'com.android.tools.smali.baksmali.Main','d','-o',t/'sm',dex/'classes.dex')
        sm=next((t/'sm').rglob('EyeComfortPreview.smali')).read_text()
    header, marker, old = patch.read_text().partition('--- /dev/null\n')
    if not marker or old.count('@@ -')!=1 or not old.startswith('+++ b/smali_classes3/com/samsung/android/settings/display/bixbyroutines/EyeComfortPreview.smali\n'):
        raise ValueError('unexpected helper patch')
    dest=old.splitlines()[0][6:]
    result=''.join(difflib.unified_diff([],sm.splitlines(True),'/dev/null','b/'+dest))
    patch.write_text(header+result)
if __name__=='__main__':build()
