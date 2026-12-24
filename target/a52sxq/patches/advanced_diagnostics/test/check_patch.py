"""Work on private copies of actual decoded classes. --full reassembles every affected DEX."""
import limits
import argparse
import hashlib
import os
import re
from pathlib import Path
import shutil
import struct
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
import apply as patch

def need(ok,message):
    if not ok: raise AssertionError(message)

def copy(base,dst,full):
    paths=[base/patch.S/'AndroidManifest.xml', base/patch.U/'AndroidManifest.xml',
        base/patch.S/patch.SCREEN,base/patch.S/'res/values/public.xml',patch.one(base/patch.S,'androidx/core/content/FileProvider')]
    paths.extend((base/patch.S).glob("res/xml*/k4_report_paths.xml"))
    paths.extend((base/patch.S).glob("res/values*/k4_diagnostics.xml"))
    paths.extend([base/patch.S/'res/values/bools.xml',base/patch.S/'res/values-night/bools.xml'])
    paths.extend((base/patch.S).glob(patch.THEME_PATH))
    for name in (patch.ROW,patch.ICON,patch.MODERN,patch.GROUP):
        file=patch.one(base/patch.U,name)
        if not full: paths.append(file)
    for f in paths:
        target=dst/f.relative_to(base)
        target.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(f,target)
    for apk in (patch.S,patch.U):
        for d in (base/apk).glob('smali_classes*'):
            target=dst/apk/d.name
            if full and (d.name in ('smali_classes3','smali_classes7','smali_classes8') if apk==patch.U else d.name=='smali_classes4'):
                shutil.copytree(d,target)
            else: target.mkdir(exist_ok=True)

def signature(dst):
    return {f.relative_to(dst):hashlib.sha256(f.read_bytes()).digest()
        for f in dst.rglob('*') if f.is_file()}

def assemble(dst,jar,full):
    for i,folder in enumerate([dst/patch.U,dst/patch.S]):
        for d in sorted(folder.glob('smali_classes*')):
            if not any(d.iterdir()): continue
            dex=dst/f'{i}-{d.name}.dex'
            limits.run(['java','-Xmx3g','-cp',jar,'com.android.tools.smali.smali.Main','a','-j','4','-a','34',
                            '-o',dex,d],check=True,timeout=240)
            raw=dex.read_bytes()
            count=struct.unpack_from('<I',raw,88)[0]
            need(0<count<=65536,'bad method count')
            if full: print(folder.name,d.name,count,'method references')
            if i==0 and d.name=='smali_classes3':
                need(b'Lcom/android/systemui/k4/K4Trace;' in raw,'trace owner')
            if i==1:
                need(b'K4DiagnosticsActivity;' in raw and b'K4Report;' in raw and b'K4ReportProvider;' in raw and b'K4Boot;' in raw,'Settings helpers')
            if i==0 and d.name=='smali_classes8':
                need(b'K4Diagnostics;' in raw and b'K4Trace;' in raw,'SystemUI helpers')

def resources(dst):
    sdk=Path(os.environ.get("ANDROID_HOME",Path.home()/"Android/Sdk"))
    tool=sdk/"build-tools/36.0.0/aapt2"
    namespace='xmlns:android="http://schemas.android.com/apk/res/android"'
    xml=dst/"res/xml/screen.xml"
    xml.parent.mkdir(parents=True)
    xml.write_text(f'<PreferenceScreen {namespace}>{patch.INTRO}</PreferenceScreen>')
    shutil.copyfile(dst/patch.S/patch.PATHS,xml.parent/'k4_report_paths.xml')
    public=ET.parse(dst/patch.S/'res/values/public.xml').getroot()
    ids={e.get('name'):e.get('id') for e in public.findall("public[@type='xml']")}
    expected=ids['k4_report_paths']
    values=dst/'res/values'
    values.mkdir()
    shutil.copyfile(dst/patch.S/patch.THEME_PATH,values/'theme.xml')
    night=dst/'res/values-night'
    night.mkdir()
    for folder in (values,night):
        found=ET.parse(dst/patch.S/'res'/folder.name/'bools.xml').getroot()
        (folder/'bools.xml').write_text('<resources>'+''.join(
            ET.tostring(e,encoding='unicode') for e in found
            if e.get('name') in dict(patch.THEME_BOOLS).values())+'</resources>')
    for locale in ('','ar','de','es','ja','ru','tr','fr'):
        folder='values'+('-'+locale if locale else '')
        strings=dst/'res'/folder/'k4_diagnostics.xml'
        strings.parent.mkdir(exist_ok=True)
        shutil.copyfile(dst/patch.S/'res'/folder/strings.name,strings)
    (values/'public.xml').write_text(f'<resources><public type="xml" name="screen" id="{ids["file_paths"]}" />'
                                    f'<public type="xml" name="k4_report_paths" id="{expected}" /></resources>')
    manifest=dst/"AndroidManifest.xml"
    manifest.write_text(f'<manifest {namespace} package="com.android.settings"><application>'
                        +patch.PAGE+patch.PROVIDER+'</application></manifest>')
    limits.run([tool,'compile','--dir',dst/'res','-o',dst/'page.zip'],check=True,timeout=20)
    limits.run([tool,'link','--min-sdk-version','34','-I',sdk/'platforms/android-36/android.jar','--manifest',manifest,
                    '-o',dst/'linked.zip',dst/'page.zip'],check=True,timeout=20)
    dump=limits.run([tool,'dump','resources',dst/'linked.zip'],capture_output=True,text=True,check=True,timeout=20)
    for locale,title,summary in [
        ('','Advanced diagnostics','Record device events and share a diagnostic ZIP'),
        ('ar','التشخيص المتقدم','سجّل أحداث الجهاز وشارك ملف ZIP للتشخيص'),
        ('de','Erweiterte Diagnose','Geräteereignisse aufzeichnen und Diagnose-ZIP teilen'),
        ('es','Diagnóstico avanzado','Registrar eventos del dispositivo y compartir un ZIP de diagnóstico'),
        ('ja','詳細診断','端末のイベントを記録し、診断用のZIPファイルを共有'),
        ('ru','Расширенная диагностика','Запись событий устройства и отправка ZIP-архива с диагностическими данными'),
        ('tr','Gelişmiş tanılama','Cihaz olaylarını kaydedin ve tanılama ZIP dosyasını paylaşın'),
        ('fr','Diagnostic avancé','Enregistrer les événements de l’appareil et partager un ZIP de diagnostic'),
    ]:
        for value in (title,summary):
            need(f'({locale}) "{value}"' in dump.stdout,'missing linked string '+value)
    need(expected+' xml/k4_report_paths' in dump.stdout and ids['file_paths']+' xml/screen' in dump.stdout,
         'linked XML ID changed')
    for name,value in [('res/xml/screen.xml',patch.ACTIVITY),('AndroidManifest.xml',patch.AUTHORITY),('AndroidManifest.xml',patch.REPORT_AUTH),('AndroidManifest.xml',patch.BOOT),('res/xml/k4_report_paths.xml','k4reports/')]:
        linked=limits.run([tool.with_name('aapt'),'dump','xmltree',dst/'linked.zip',name],
                              capture_output=True,text=True,check=True,timeout=20)
        need(value in linked.stdout,'linked XML missing '+value)
    page_theme(tool,dst,dump.stdout)

def page_theme(tool,dst,resources):
    """The page's theme asks for dark system bar icons by day and light ones at night."""
    tree=limits.run([tool,'dump','xmltree','--file','AndroidManifest.xml',dst/'linked.zip'],
                    capture_output=True,text=True,check=True,timeout=20).stdout
    activity=tree[tree.index('"'+patch.ACTIVITY+'"')-600:tree.index('"'+patch.ACTIVITY+'"')+200]
    used=set(re.findall(r':theme\(0x01010000\)=@(0x[0-9a-f]+)',activity))
    bools={}
    for ident,name,body in re.findall(r'resource (0x7f\w+) bool/(\w+)\n((?: +\(.*\n)+)',resources):
        bools[name]=(ident,dict(re.findall(r'\((.*?)\) (\w+)',body)))
    style=re.search(r'resource (0x7f\w+) style/Theme\.K4Diagnostics\n((?: .*\n)+?)(?= *(?:resource|type) |\Z)',resources)
    need(style and used=={style[1]},'diagnostics page does not use its own theme: '+str(used))
    need('parent=android:style/Theme.DeviceDefault.DayNight' in style[2] or '0x010302e3' in style[2],'page theme parent')
    for attr,(_,name) in zip(('0x010104e0','0x0101056c'),patch.THEME_BOOLS):
        ident,values=bools[name]
        need(re.search(attr+r'\)?=@(bool/'+name+'|'+ident+')',style[2]),'page theme lacks '+name)
        need(values=={'':'true','night':'false'},name+' values '+str(values))


def run(out,full):
    base=out/'target/a52sxq/apktool'
    with tempfile.TemporaryDirectory() as folder:
        dst=Path(folder)
        copy(base,dst,full)
        patch.apply(dst)
        screen=(dst/patch.S/patch.SCREEN).read_text()
        need('android:title="@string/k4_diagnostics_title"' in screen and
             'android:summary="@string/k4_diagnostics_summary"' in screen,'untranslated row')
        need('android:label="@string/k4_diagnostics_title"' in
             (dst/patch.S/'AndroidManifest.xml').read_text(),'untranslated activity')
        first=signature(dst)
        ar=dst/patch.S/'res/values-ar/k4_diagnostics.xml'
        original=ar.read_text()
        ar.write_text('<resources/>')
        try:
            patch.apply(dst)
        except ValueError as error:
            need('diagnostics strings collision' in str(error),'wrong resource guard')
        else: raise AssertionError('overwrote unexpected resource file')
        ar.write_text(original)
        patch.apply(dst)
        need(signature(dst)==first,'second pass changed files')
        with tempfile.TemporaryDirectory() as repeat:
            replica=Path(repeat)
            copy(dst,replica,False)
            report=replica/patch.S/patch.PATHS
            need(report.exists(),'missing report paths after recopy')
            for resource in (patch.PATHS,'res/values/public.xml'):
                need((replica/patch.S/resource).read_bytes()==(dst/patch.S/resource).read_bytes(),'resource changed on recopy')
            report.unlink()
            try:
                patch.apply(replica)
            except ValueError as error:
                need(str(error)=='report path resource collision','wrong missing XML error')
            else:
                raise AssertionError('missing report XML escaped')
        catalog,=dst.rglob('K4Catalog.smali')
        boot_smali,=dst.rglob('K4Boot.smali')
        previous=os.environ.get('K4_DIAGNOSTICS_LAB','0'),os.environ.get('K4_DIAGNOSTICS_OWNER','0')
        try:
            # Owner products default capture and the boot receiver on; user products stay opt-in.
            for lab,owner,flag,on in [('1','0','true',True),('0','1','false',True),('0','0','false',False),('0','1','false',True),('0','0','false',False)]:
                os.environ['K4_DIAGNOSTICS_LAB']=lab
                os.environ['K4_DIAGNOSTICS_OWNER']=owner
                patch.apply(dst)
                need(f'const-string v0, "{flag}"' in catalog.read_text(),'wrong lab flag')
                for smali in (catalog,boot_smali):
                    need(smali.read_text().count('"owner_default_off"')==int(not on),'wrong owner flag')
                text=(dst/patch.S/'AndroidManifest.xml').read_text()
                need(text.count('android:name="'+patch.BOOT+'" android:enabled="'+('true' if on else 'false')+'"')==1,'wrong receiver default')
            os.environ['K4_DIAGNOSTICS_OWNER']='2'
            try: patch.apply(dst)
            except ValueError: pass
            else: raise AssertionError('invalid owner mode escaped')
        finally:
            os.environ['K4_DIAGNOSTICS_LAB'],os.environ['K4_DIAGNOSTICS_OWNER']=previous
            patch.apply(dst)
        public=dst/patch.S/'res/values/public.xml'
        saved=public.read_text()
        public.write_text(saved.replace('name="sesl_background_color_dark"','name="renamed_background"',1))
        try: patch.apply(dst)
        except ValueError as error: need('sesl_background_color_dark' in str(error),'wrong missing colour report')
        else: raise AssertionError('missing Settings colour escaped')
        finally: public.write_text(saved)
        manifest=dst/patch.S/'AndroidManifest.xml'
        inventory=dst/'generated-fixture'
        inventory.mkdir()
        (inventory/'generated').mkdir()
        for part in ('settings','ui'):
            shutil.copytree(patch.ROOT/'generated'/part,inventory/'generated'/part)
        shutil.copyfile(patch.ROOT/'generated/sha256.txt',inventory/'generated/sha256.txt')
        shutil.copyfile(patch.ROOT/'K4ReportProvider.smali',inventory/'K4ReportProvider.smali')
        helper=next((inventory/'generated').rglob('*.smali'))
        saved=patch.ROOT
        try:
            patch.ROOT=inventory
            patch.inventory()
            helper.rename(helper.with_suffix('.lost'))
            try:
                patch.inventory()
            except ValueError: pass
            else: raise AssertionError('missing generated helper escaped')
        finally:
            patch.ROOT=saved
            shutil.rmtree(inventory)
        cases=[(dst/patch.S/patch.SCREEN,patch.INTRO),
                         (manifest,patch.RECEIVER),
                         (manifest,patch.FILES),
                         (manifest,'android.permission.RECEIVE_BOOT_COMPLETED'),
                         (manifest,'android.permission.POST_NOTIFICATIONS'),
                         (manifest,'com.samsung.android.exempt.GRANT_URI_PERMISSION'),
                         (dst/patch.S/patch.PATHS,'path="k4reports/"'),
                         (patch.one(dst/patch.S,'androidx/core/content/FileProvider'),'.method public constructor <init>()V'),
                         (dst/patch.S/'res/values/public.xml','name="k4_report_paths"'),
                         (dst/patch.U/'AndroidManifest.xml',patch.PROVIDER),
                         (dst/patch.S/'AndroidManifest.xml',patch.PAGE),
                         (patch.one(dst/patch.U,patch.ICON),'    iput v1, v0, L'+patch.ICON+';->mVisibleState:I'),
                         (patch.one(dst/patch.U,patch.MODERN),'    iput p1, p0, L'+patch.MODERN+';->iconVisibleState:I'),
                         (patch.one(dst/patch.U,patch.GROUP),'setAlpha(F)V'),
                         (patch.one(dst/patch.U,patch.ROW),'->k4LogIcons()V')]
        for path,what in cases:
            original=path.read_text()
            need(what in original,what)
            duplicate=what in (patch.INTRO,patch.PROVIDER,patch.PAGE,patch.RECEIVER,patch.FILES)
            path.write_text(original.replace(what,what+what if duplicate else what.replace("k4_report_paths","other") if what.startswith("name=") else "removed"))
            try:
                patch.apply(dst)
            except ValueError: pass
            else: raise AssertionError('mutation escaped '+str(path))
            path.write_text(original)
        need(signature(dst)==first,'partial edits')
        resources(dst)
        assemble(dst,out/'tools/bin/apktool.jar',full)
    print(f'K4 instrumentation: {len(cases)+1} mutations caught, idempotent, DEX assembled')

if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('out',type=Path)
    p.add_argument('--full',action='store_true')
    a=p.parse_args()
    run(a.out,a.full)
