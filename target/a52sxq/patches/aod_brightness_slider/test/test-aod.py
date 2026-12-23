"""Reassemble .212 Settings controller, exercise generated DEX via JADX/JVM, apply its live resource step twice."""
from pathlib import Path
import tempfile,subprocess,re,sys,xml.etree.ElementTree as ET,shutil
here=Path(__file__).resolve().parent
repo=Path.home()/"agents/claude-handoff/oneui9-205-private"
mod=Path(sys.argv[1])/"target/a52sxq/patches/aod_brightness_slider"
stage=repo/"out/target/a52sxq/apktool/system/priv-app/SecSettings/SecSettings.apk"
jar=repo/"out/tools/bin/apktool.jar"
def run(*a,**kw):
    subprocess.run(a,check=True,**kw)
with tempfile.TemporaryDirectory() as tmp:
    t=Path(tmp)
    decoder=t/"smali_classes1"; decoder.mkdir()
    module=mod/"AodBrightnessPreferenceController.smali"
    have=module.read_text()
    fixed="currentMode()I" in have
    generated=t/"generated.smali"
    run(sys.executable,mod/"gen_controller.py",mod.parent/"hfr/AdaptiveDelayPreferenceController.smali",generated,stdout=subprocess.DEVNULL)
    if fixed:assert generated.read_bytes()==module.read_bytes()
    # Link only the checked dependencies. The customization script only tests their presence.
    for ref in set(re.findall(r"L(?:androidx|com/android/settings|com/android/settingslib|com/samsung)/[^;]+;",have)):
        if ref.endswith("/AodBrightnessPreferenceController;"):continue
        # Ours, not in the staged APK: unica/mods/settings adds it later (post_mods.d/owner_only_check.py).
        if ref=="Lcom/samsung/android/settings/extended/OwnerOnly;":continue
        rel=ref[1:-1]+".smali"
        actual,=stage.glob("smali*/"+rel)
        link=decoder/rel;link.parent.mkdir(parents=True,exist_ok=True);link.symlink_to(actual)
    for f in ("values/arrays.xml","values/strings.xml","values/integers.xml","xml/sec_lockscreen_settings.xml"):
        dest=t/"res"/f;dest.parent.mkdir(parents=True,exist_ok=True);shutil.copy(stage/"res"/f,dest)
    code=(mod/"customize.sh").read_text().split('import glob, os, re, sys\nroot, helper_src, prop = sys.argv[1:4]')[-1].split('\nPYEOF')[0]
    code="import glob, os, re, sys\nroot, helper_src, prop = sys.argv[1:4]"+code
    owned=t/"res/xml/sec_lockscreen_settings.xml"
    before=owned.read_bytes()
    for i in range(2):run(sys.executable,"-c",code,t,module,"persist.sys.aod_brightness",stdout=subprocess.DEVNULL)
    assert owned.read_bytes()==before
    # A fresh tree: the controller sets the dependency, never the XML.
    stub=decoder/"androidx/preference/SecPreference.smali";stub.parent.mkdir(parents=True,exist_ok=True);stub.touch()
    owned.write_text(re.sub(r'\n[ \t]*<SecPreference [^\n]*android:key="sec_ext_aod_brightness"[^\n]*/>',"",owned.read_text()))
    run(sys.executable,"-c",code,t,module,"persist.sys.aod_brightness",stdout=subprocess.DEVNULL)
    android="{http://schemas.android.com/apk/res/android}"
    row,=[e for e in ET.parse(owned).iter() if e.get(android+"key")=="sec_ext_aod_brightness"]
    assert row.get(android+"dependency") is None,"a static dependency crashes the page when the AOD switch is removed"
    (t/"compiled-res").mkdir()
    run(Path.home()/"Android/Sdk/build-tools/36.0.0/aapt2","compile","--legacy",t/"res/values/strings.xml","-o",t/"compiled-res",stderr=subprocess.PIPE)
    arr=ET.parse(t/"res/values/arrays.xml")
    values=[x.text for x in arr.findall(".//*[@name='sec_ext_aod_brightness_values']/item")]
    labels=[x.text for x in arr.findall(".//*[@name='sec_ext_aod_brightness_entries']/item")]
    assert values==["0","5","1","2","3"] and labels==["Automatic","Automatic, brighter","Lowest","Low","Medium"]
    ls=ET.parse(t/"res/values/strings.xml").find(".//*[@name='settings_aod_brightness_legacy_highest']")
    legacy="" if ls is None else ls.text
    if fixed:assert legacy=="Highest (legacy)"
    src=t/"source";src.mkdir();shutil.copy(module,src)
    run("java","-cp",jar,"com.android.tools.smali.smali.Main","a","-o",t/"candidate.dex",src)
    controller=t/"AodBrightnessPreferenceController.java"
    run("jadx","-j","1","--no-res","--single-class","com.samsung.android.settings.lockscreen.controller.AodBrightnessPreferenceController","--single-class-output",controller,t/"candidate.dex",stdout=subprocess.DEVNULL)
    controller.write_text(re.sub(r"^(?:package|import) .*?;\n","",controller.read_text(),flags=re.M))
    # Replay the actual SystemUI hook twice on the staged AOD class. INITIALIZED and
    # FINISH reach resetBrightnessToDefault on this donor, DOZE_AOD does not.
    ui=repo/"out/target/a52sxq/apktool/system_ext/priv-app/SystemUI/SystemUI.apk"
    original,=ui.glob("smali*/com/android/systemui/doze/AODScreenBrightness.smali")
    mapping=original.with_name("AODScreenBrightness$WhenMappings.smali").read_text()
    for i,state in enumerate(("INITIALIZED","FINISH","DOZE_AOD"),1):
        block=mapping.split("->"+state+":")[1].split("aput")[0]
        assert "const/4 v2, 0x"+str(i) in block
    base=original.read_text()
    transition=base.split(".method public final transitionTo(")[1].split(".end method")[0]
    for i in (1,2):
        assert f"const/4 p2, 0x{i}\n\n    if-eq p1, p2, :cond_2" in transition
    assert ":cond_2\n    invoke-virtual {p0}, Lcom/android/systemui/doze/AODScreenBrightness;->resetBrightnessToDefault()V" in transition
    reset="    invoke-static {}, Lcom/android/systemui/doze/AODBrightnessSlider;->reset()V\n\n"
    dest=t/"sys/smali_classes2/com/android/systemui/doze"/original.name
    dest.parent.mkdir(parents=True)
    apply="    invoke-static {p3}, Lcom/android/systemui/doze/AODBrightnessSlider;->apply(I)I\n\n    move-result p3\n\n"
    assert base.count(apply)<=1 and base.count(reset)<=1
    dest.write_text(base.replace(reset,"").replace(apply,""))
    hook=(mod/"customize.sh").read_text().split("Failed to hook AODScreenBrightness\"\n")[1].split("\nPYEOF")[0]
    for i in range(2):
        run(sys.executable,"-c",hook,t/"sys",mod/"AODBrightnessSlider.smali","persist.sys.aod_brightness")
        if i==0: once=dest.read_text()
        else: assert dest.read_text()==once
    run("java","-cp",jar,"com.android.tools.smali.smali.Main","a","-o",t/"sys.dex",t/"sys")
    assert (t/"sys.dex").stat().st_size>0
    boundary=once.split(".method public final resetBrightnessToDefault()V")[1].split(".end method")[0]
    assert once.count(apply)==1
    assert once.count(reset)==boundary.count(reset)<=1
    call="reset();" if reset in boundary else ""
    code=(mod/"src/com/android/systemui/doze/AODBrightnessSlider.java").read_text()
    funcs=code[code.index("    public static int apply"):code.index("    /** LockStar")]
    (t/"Brightness.java").write_text('class Brightness {static int lastReal=-1,DEFAULT_LEVEL=12,manual=-1;static String TAG="test";static int lockStarManualLevel(){return manual;}\n'
            +'static void boundary(){'+call+'}\n'+funcs+'}')
    run("javac","-d",t,here/"Fixture.java",controller,t/"Brightness.java")
    run("java","-cp",t,"Fixture",str(fixed).lower(),",".join(values),"|".join(labels),legacy)
