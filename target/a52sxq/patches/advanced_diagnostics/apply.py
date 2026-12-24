"""Install diagnostics only after both hosts have been patched. Refuse ambiguous inputs."""
from pathlib import Path
import re
import os
import sys
import hashlib
import xml.etree.ElementTree as ET

ROOT=Path(__file__).resolve().parent
S='system/priv-app/SecSettings/SecSettings.apk'
U='system_ext/priv-app/SystemUI/SystemUI.apk'
BASE='com/android/systemui/statusbar/'
ICON=BASE+'StatusBarIconView'
MODERN=BASE+'pipeline/shared/ui/view/ModernStatusBarView'
ROW=BASE+'phone/K4BatteryAwareLinearLayout'
GROUP=BASE+'phone/StatusIconContainer'
TRACE='Lcom/android/systemui/k4/K4Trace;'
ACTIVITY='com.samsung.android.settings.extended.ui.K4DiagnosticsActivity'
AUTHORITY='com.android.systemui.k4diagnostics'
SCREEN='res/xml/sec_ext_system_settings.xml'
LEGACY_INTRO='''    <SecPreference android:title="Advanced diagnostics" android:key="k4_diagnostics" android:summary="Record device events and share a diagnostic ZIP" android:persistent="false">
        <intent android:action="android.intent.action.MAIN" android:targetPackage="com.android.settings" android:targetClass="'''+ACTIVITY+'''" />
    </SecPreference>'''
PROVIDER=f'        <provider android:name="com.android.systemui.k4.K4Diagnostics" android:authorities="{AUTHORITY}" android:exported="true" android:permission="android.permission.WRITE_SECURE_SETTINGS" />'
LEGACY_PAGE=f'        <activity android:name="{ACTIVITY}" android:exported="false" android:label="Advanced diagnostics" android:theme="@android:style/Theme.DeviceDefault.DayNight" />'
MARK='# k4 diagnostic setters v1'


def need(ok,error):
    if not ok: raise ValueError(error)


def one(root,name):
    matches=list(root.glob('smali*/'+name+'.smali'))
    need(len(matches)==1,f'{name} has {len(matches)} definitions')
    return matches[0]


def insert(text,anchor,value):
    need(text.count(anchor)==1,'expected one '+anchor)
    ready=value+'\n'+anchor
    if ready not in text: text=text.replace(anchor,ready)
    need(text.count(value)==1,'duplicate '+value[:70])
    return text


def hooks(text,name):
    need(' L'+name+';\n' in text.split('.super')[0],name)
    if name==ROW:
        for anchor,action in [
            ('    iget-object v0, p0, L'+ROW+';->k4Receiver:L'+ROW+'$R;', 'attach'),
            ('    invoke-direct {p0}, L'+ROW+';->k4LogIcons()V','layout')]:
            if action=='attach':
                anchor='    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V'
                call='    invoke-static {p0}, '+TRACE+'->attach(Landroid/view/ViewGroup;)V'
                need(text.count(anchor)==1,'attach anchor')
                if anchor+'\n'+call not in text: text=text.replace(anchor,anchor+'\n'+call)
                need(text.count(call)==1,'attach count')
            else:
                text=insert(text,anchor,'    invoke-static {p0}, '+TRACE+'->layout(Landroid/view/ViewGroup;)V')
    if name==GROUP:
        anchor='    invoke-virtual {p0, v10, v6, p2}, Landroid/widget/LinearLayout;->measureChild(Landroid/view/View;II)V'
        call='    invoke-static {v10, v6}, '+TRACE+'->measure(Landroid/view/View;I)V'
        need(text.count(anchor)==1,'measure anchor')
        if anchor+'\n'+call not in text: text=text.replace(anchor,anchor+'\n'+call)
        need(text.count(call)==1,'measure count')
    if name in (ICON,MODERN):
        # Both call sites already have the old and new states in low registers.
        reg,new,field=('v0','v1','mVisibleState') if name==ICON else ('p0','p1','iconVisibleState')
        anchor=f'    iput {new}, {reg}, L{name};->{field}:I'
        text=insert(text,anchor,f'    invoke-static {{{reg}, {new}}}, {TRACE}->state(Landroid/view/View;I)V')
    parent,=re.findall(r'^\.super (L[^;]+;)$',text,re.M)
    expected={ROW:'android/widget/LinearLayout',GROUP:'com/android/keyguard/AlphaOptimizedLinearLayout',
        ICON:BASE+'AnimatedImageView',MODERN:BASE+'BaseStatusBarFrameLayout'}
    need(parent=='L'+expected[name]+';','unexpected parent '+parent)
    additions=MARK+'\n'
    for field,method,arg in [(1,'setVisibility','I'),(2,'setAlpha','F'),(3,'setTranslationX','F')]:
        sig=method+'('+arg+')V'
        cast='int-to-float v1, p1' if arg=='I' else 'move v1, p1'
        additions+=f'''
.method public {sig}
    .locals 2
    invoke-super {{p0, p1}}, {parent}->{sig}
    const/4 v0, 0x{field}
    {cast}
    invoke-static {{p0, v0, v1}}, {TRACE}->write(Landroid/view/View;IF)V
    return-void
.end method
'''
    if MARK not in text: text=text.rstrip()+'\n\n'+additions
    need(text.count(additions)==1,'stale setter instrumentation')
    for sig in ('setVisibility\\(I','setAlpha\\(F','setTranslationX\\(F'):
        need(len(re.findall(r'^\.method .* '+sig+r'\)V$',text,re.M))==1,'setter collision '+name)
    return text


BOOT=ACTIVITY.rsplit('.',1)[0]+'.K4Boot'
REPORT=ACTIVITY.rsplit('.',1)[0]+'.K4ReportProvider'
REPORT_AUTH='com.android.settings.k4reports'
PATHS='res/xml/k4_report_paths.xml'
PATH_XML='<paths><cache-path name="k4reports" path="k4reports/" /></paths>\n'
RECEIVER=f'''        <receiver android:name="{BOOT}" android:enabled="false" android:exported="false" android:directBootAware="false">
            <intent-filter><action android:name="android.intent.action.BOOT_COMPLETED" /></intent-filter>
        </receiver>'''
FILES=f'''        <provider android:name="{REPORT}" android:authorities="{REPORT_AUTH}" android:exported="false" android:grantUriPermissions="true">
            <meta-data android:name="android.support.FILE_PROVIDER_PATHS" android:resource="@xml/k4_report_paths" />
            <meta-data android:name="com.samsung.android.exempt.GRANT_URI_PERMISSION" android:value="true" />
        </provider>'''
# Exported for SystemUI only; call() checks the caller's UID. A SIM can be lost before the first unlock.
RADIO=ACTIVITY.rsplit('.',1)[0]+'.K4RadioProvider'
RADIO_AUTH='com.android.settings.k4radio'
# Up to 9.3.241 the page ended here. A partial build applies on top of such a tree.
FILES_241=FILES
FILES+=f'''
        <provider android:name="{RADIO}" android:authorities="{RADIO_AUTH}" android:exported="true" android:directBootAware="true" />'''
LEGACY_PAGE+='\n'+RECEIVER+'\n'+FILES


ENTRY_STRINGS={
    '': ('Advanced diagnostics', 'Record device events and share a diagnostic ZIP'),
    '-ar': ('التشخيص المتقدم', 'سجّل أحداث الجهاز وشارك ملف ZIP للتشخيص'),
    '-de': ('Erweiterte Diagnose', 'Geräteereignisse aufzeichnen und Diagnose-ZIP teilen'),
    '-es': ('Diagnóstico avanzado', 'Registrar eventos del dispositivo y compartir un ZIP de diagnóstico'),
    '-ja': ('詳細診断', '端末のイベントを記録し、診断用のZIPファイルを共有'),
    '-ru': ('Расширенная диагностика', 'Запись событий устройства и отправка ZIP-архива с диагностическими данными'),
    '-tr': ('Gelişmiş tanılama', 'Cihaz olaylarını kaydedin ve tanılama ZIP dosyasını paylaşın'),
    '-fr': ('Diagnostic avancé', 'Enregistrer les événements de l’appareil et partager un ZIP de diagnostic'),
}

def localize_entry(snippet,include_summary=False):
    title,summary=ENTRY_STRINGS['']
    need(snippet.count(title)==1,'diagnostics title anchor')
    snippet=snippet.replace(title,'@string/k4_diagnostics_title')
    if include_summary:
        need(snippet.count(summary)==1,'diagnostics summary anchor')
        snippet=snippet.replace(summary,'@string/k4_diagnostics_summary')
    return snippet


INTRO=localize_entry(LEGACY_INTRO,include_summary=True)
PAGE=localize_entry(LEGACY_PAGE)
# DeviceDefault's light theme asks for no dark system bar icons. Settings' own themes do, through these two
# bools (false in values-night), so the page follows them and a theme change needs no code.
THEME_PATH='res/values/k4_diagnostics_theme.xml'
THEME_BOOLS=(('windowLightStatusBar','sec_use_light_status_bar'),('windowLightNavigationBar','sec_use_light_navi_bar'))
THEME_XML=('<resources>\n    <style name="Theme.K4Diagnostics" parent="@android:style/Theme.DeviceDefault.DayNight">\n'
    +''.join(f'        <item name="android:{item}">@bool/{name}</item>\n' for item,name in THEME_BOOLS)
    +'    </style>\n</resources>\n')
# Up to 9.3.244 the page used the framework theme. A partial build applies on top of such a tree.
ACTIVITY_244=PAGE.split('\n')[0]
FRAMEWORK_THEME='@android:style/Theme.DeviceDefault.DayNight'
need(PAGE.count(FRAMEWORK_THEME)==1,'diagnostics page theme changed')
PAGE=PAGE.replace(FRAMEWORK_THEME,'@style/Theme.K4Diagnostics')


def entry_strings(settings,changes):
    for suffix,(title,summary) in ENTRY_STRINGS.items():
        path=settings/('res/values'+suffix)/'k4_diagnostics.xml'
        xml=f'''<resources>
    <string name="k4_diagnostics_title">{title}</string>
    <string name="k4_diagnostics_summary">{summary}</string>
</resources>
'''
        need(not path.exists() or path.read_text()==xml,'diagnostics strings collision '+str(path))
        changes[path]=xml


def inventory():
    root=ROOT/'generated'
    actual={str(f.relative_to(root)):hashlib.sha256(f.read_bytes()).hexdigest()
            for f in root.rglob('*.smali')}
    expected={}
    for line in (root/'sha256.txt').read_text().splitlines():
        digest,sep,path=line.partition('  ')
        need(sep and path.startswith(('ui/','settings/')) and path not in expected,'invalid inventory '+line)
        expected[path]=digest
    need(actual==expected,'generated inventory mismatch: '+str(sorted(set(actual.items())^set(expected.items()))[:4]))
    # A declared class that is not installed stops its whole app: "Unable to get provider".
    for kind,name in re.findall(r'<(activity|receiver|provider|service) android:name="([^"]+)"',PROVIDER+LEGACY_PAGE):
        part='ui' if name.startswith('com.android.systemui.') else 'settings'
        smali='/'.join(name.split('.'))+'.smali'
        need(part+'/'+smali in actual or (name==REPORT and (ROOT/'K4ReportProvider.smali').is_file()),
             f'declared {kind} {name} has no class')
    return len(actual)


# Settings' own colours, looked up by name by K4Page. A missing one would crash the page.
PAGE_COLORS=['sec_widget_round_and_bgcolor']+[f'sesl_{name}_{mode}' for name in
    ('background_color','primary_text_color','secondary_text_color','primary_color','primary_dark_color',
     'list_divider_color') for mode in ('light','dark')]


def settings_contract(settings,manifest,changes):
    attr='{http://schemas.android.com/apk/res/android}'
    doc=ET.fromstring(manifest)
    need(doc.get(attr+'sharedUserId')=='android.uid.system','Settings shared UID')
    for perm in ('WRITE_SECURE_SETTINGS','RECEIVE_BOOT_COMPLETED','POST_NOTIFICATIONS'):
        entries=[p for p in doc.findall('uses-permission') if p.get(attr+'name')=='android.permission.'+perm]
        need(len(entries)==1 and attr+'maxSdkVersion' not in entries,'Settings permission '+perm)
    need(manifest.count(RADIO_AUTH+'"')==1,'radio authority collision')
    for name in (BOOT,REPORT,RADIO):
        need(manifest.count(name)==1,'Settings component '+name)
    need(manifest.count(REPORT_AUTH)==1,'report authority collision')
    parent=one(settings,'androidx/core/content/FileProvider').read_text()
    need(re.search(r'^\.class public Landroidx/core/content/FileProvider;$',parent,re.M)
         and '.method public constructor <init>()V' in parent,'incompatible AndroidX FileProvider')
    path=settings/PATHS
    need(not path.exists() or path.read_text()==PATH_XML,'report paths changed')
    need(all(p==path for p in settings.glob('res/xml*/k4_report_paths.xml')),'alternate report paths')
    changes[path]=PATH_XML
    theme=settings/THEME_PATH
    need(not theme.exists() or theme.read_text()==THEME_XML,'diagnostics theme collision')
    changes[theme]=THEME_XML
    # apktool pins existing IDs via public.xml. Allocate after the last XML entry.
    public=settings/'res/values/public.xml'
    colors={e.get('name') for e in ET.fromstring(changes.get(public) or public.read_text()).findall("public[@type='color']")}
    need(not set(PAGE_COLORS)-colors,'Settings colours missing: '+', '.join(sorted(set(PAGE_COLORS)-colors)))
    bools={e.get('name') for e in ET.fromstring(changes.get(public) or public.read_text()).findall("public[@type='bool']")}
    missing={name for _,name in THEME_BOOLS}-bools
    need(not missing,'Settings bools missing: '+', '.join(sorted(missing)))
    text=public.read_text()
    entries=ET.fromstring(text).findall("public[@type='xml']")
    ids=[int(e.attrib['id'],16) for e in entries]
    need(ids and len(ids)==len(set(ids)) and len({i>>16 for i in ids})==1,'invalid XML resource IDs')
    if not any(e.get('name')=='k4_report_paths' for e in entries):
        need(not path.exists(),"orphan report paths")
        need(max(ids)&65535!=65535,'no XML resource IDs left')
        row=f'    <public type="xml" name="k4_report_paths" id="0x{max(ids)+1:08x}" />'
        changes[public]=insert(text,'</resources>',row)
    else:
        need(path.exists() and sum(e.get('name')=='k4_report_paths' for e in entries)==1,'report path resource collision')


def modes():
    lab=os.environ.get('K4_DIAGNOSTICS_LAB','0')
    owner=os.environ.get('K4_DIAGNOSTICS_OWNER','0')
    need(lab in ('0','1') and owner in ('0','1'),'invalid lab or owner mode')
    # Owner products default capture and the boot receiver on. User products stay opt-in.
    return lab=='1', lab=='1' or owner=='1'


def apply(root):
    count=inventory()
    lab,owner=modes()
    page=PAGE
    if owner:
        need(page.count(RECEIVER.split('\n')[0])==1,'receiver declaration changed')
        page=page.replace(RECEIVER.split('\n')[0],RECEIVER.split('\n')[0].replace('android:enabled="false"','android:enabled="true"'))
    settings,ui=root/S,root/U
    changes={}
    for folder,snippet,identity in [(settings,page,ACTIVITY),(ui,PROVIDER,AUTHORITY)]:
        path=folder/'AndroidManifest.xml'
        text=path.read_text()
        if folder==settings:
            if FILES not in text: text=text.replace(FILES_241,FILES)
            text=text.replace(LEGACY_PAGE,page)
            other=PAGE if owner else PAGE.replace('<receiver android:name="'+BOOT+'" android:enabled="false"','<receiver android:name="'+BOOT+'" android:enabled="true"')
            text=text.replace(other,page)
            text=text.replace(ACTIVITY_244,page.split('\n')[0])
        need(text.count(identity)==int(snippet in text),'duplicate or changed '+identity)
        changes[path]=insert(text,'    </application>',snippet)
    manifest=changes[settings/'AndroidManifest.xml']
    settings_contract(settings,manifest,changes)
    entry_strings(settings,changes)
    path=settings/SCREEN
    text=path.read_text().replace(LEGACY_INTRO,INTRO)
    need(text.count('android:key="k4_diagnostics"')==int(INTRO in text),'existing diagnostics row')
    changes[path]=insert(text,'</PreferenceScreen>',INTRO)
    for path,text in changes.items(): ET.fromstring(text)
    for name in (ROW,GROUP,ICON,MODERN):
        path=one(ui,name)
        changes[path]=hooks(path.read_text(),name)
    for part,host,key,main in [('ui',ui,'com/android/systemui/k4','K4Diagnostics'),
            ('settings',settings,'com/samsung/android/settings/extended/ui','K4DiagnosticsActivity')]:
        src=ROOT/'generated'/part
        files=list(src.rglob('*.smali'))
        need((src/key/(main+'.smali')).is_file(),part+' generated inventory')
        dex=max((x for x in host.glob('smali_classes*') if re.fullmatch('smali_classes[0-9]+',x.name)),
                key=lambda x:int(x.name[13:]))
        sources={s.relative_to(src):s for s in files}
        if host==settings:
            rel=Path('/'.join(REPORT.split('.'))+'.smali')
            need(rel not in sources,'report provider class collision')
            sources[rel]=ROOT/'K4ReportProvider.smali'
        for rel,source in sources.items():
            dest=dex/rel
            matches=list(host.glob('smali*/'+str(rel)))
            need(not matches or matches==[dest],'duplicate '+str(rel))
            text=source.read_text()
            if source.name=='K4Catalog.smali':
                marker='const-string v0, "false"'
                need(text.count(marker)==1,'invalid lab mode or catalog')
                if lab: text=text.replace(marker,'const-string v0, "true"')
            if source.name in ('K4Catalog.smali','K4Boot.smali'):
                need(text.count('"owner_default_off"')==1,'owner marker missing in '+source.name)
                if owner: text=text.replace('"owner_default_off"','"true"')
            changes[dest]=text
    for path,text in changes.items():
        path.parent.mkdir(parents=True,exist_ok=True)
        if not path.exists() or path.read_text()!=text: path.write_text(text)
    print(f'K4 diagnostics: one Settings page, one SystemUI provider, four instrumented classes, {count+1} helper classes')


if __name__=='__main__': apply(Path(sys.argv[1]))
