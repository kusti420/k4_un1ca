# Sourced by target/a52sxq/post_mods.sh, after unica/patches/camera installed and decoded the r9qxxx SamsungCamera
# 16.0.00.74 (see module.prop). One layout edit, located by exact anchors and recognised when it is already there.
CAMERA_APK="system/priv-app/SamsungCamera/SamsungCamera.apk"
[ -f "$WORK_DIR/system/$CAMERA_APK" ] || ABORT "camera_blur_backdrop: /$CAMERA_APK not found"
DECODE_APK "system" "$CAMERA_APK" || ABORT "camera_blur_backdrop: failed to decode /$CAMERA_APK"
LOG "- SamsungCamera: black SurfaceView background layer behind the window (blur regions over the area around the preview)"
python3 - "$APKTOOL_DIR/system/${CAMERA_APK//system\//}" << 'PYEOF' || ABORT "camera_blur_backdrop: failed to patch SamsungCamera"
import glob, os, re, sys

root = sys.argv[1]

yml = open(os.path.join(root, "apktool.yml")).read()
assert re.search(r"^  versionName: 16\.0\.00\.74$", yml, re.M), "SamsungCamera is not 16.0.00.74: re-check every anchor"

# One main.xml, no per-configuration copies that would be inflated instead
layouts = sorted(glob.glob(root + "/res/layout*/main.xml"))
assert layouts == [root + "/res/layout/main.xml"], "main.xml variants: %s" % layouts
f = layouts[0]
s = open(f, encoding="utf-8").read()

# The window root draws the black around the preview itself, so nothing is behind a blur region there
ROOT = ('<com.sec.android.app.camera.MainLayout android:id="@id/base_layout" android:tag="layout/main_0" '
        'android:background="@color/default_black_color" android:layout_width="match_parent" '
        'android:layout_height="match_parent" android:layoutDirection="ltr"\n'
        '  xmlns:android="http://schemas.android.com/apk/res/android">\n')
# The preview: a SurfaceView below the window that is not SKIP_DRAW (it has a background), resized to the preview at runtime
PREVIEW = ('    <SurfaceView android:id="@id/camera_preview" android:background="@android:color/transparent" '
           'android:layout_width="match_parent" android:layout_height="match_parent" />\n')
# Never drawn into: only its opaque black "Background for ... SurfaceView" colour layer is composed. No id (R/public.xml
# stay as they are); the tag is not a data binding tag ("layout/..." or "binding_...") and names the view in dumps.
BACKDROP = ('    <SurfaceView android:tag="k4_blur_backdrop" android:background="@android:color/transparent" '
            'android:focusable="false" android:clickable="false" android:layout_width="match_parent" '
            'android:layout_height="match_parent" android:importantForAccessibility="no" />\n')

assert s.count(ROOT) == 1, "main.xml: MainLayout root with the black background not found"
assert s.count(PREVIEW) == 1, "main.xml: camera_preview SurfaceView not found"
assert s.count("<SurfaceView ") == 1 + s.count("k4_blur_backdrop"), "main.xml: unexpected SurfaceView count"

# The panels this is for: SemBlurInfo window blur (mode 0) set by AnimationUtil.enablePartialBlur()
anim = glob.glob(root + "/smali*/com/sec/android/app/camera/util/AnimationUtil.smali")
assert len(anim) == 1, "AnimationUtil.smali: %d files" % len(anim)
a = open(anim[0], encoding="utf-8").read()
assert "Landroid/view/View;->semSetBlurInfo(Landroid/view/SemBlurInfo;)V" in a and \
    ".method public static enablePartialBlur(Landroid/content/Context;Landroid/view/View;FII)V" in a, \
    "AnimationUtil: no SemBlurInfo partial blur, is this fix still needed?"

if "k4_blur_backdrop" in s:
    assert s.count(ROOT + BACKDROP + PREVIEW) == 1 and s.count("k4_blur_backdrop") == 1, \
        "main.xml: another camera_blur_backdrop version"
    print("  - main.xml already has the blur backdrop SurfaceView")
else:
    assert s.count(ROOT + PREVIEW) == 1, "main.xml: camera_preview is not the first child of MainLayout"
    s = s.replace(ROOT + PREVIEW, ROOT + BACKDROP + PREVIEW)
    with open(f, "w", encoding="utf-8") as out:
        out.write(s)
    print("  - main.xml: blur backdrop SurfaceView under camera_preview")

# Without window blur (K4_UN1CA "Live blur" off -> SUPPORT_3D_SURFACE_TRANSITION_FLAG false), two of the three
# enablePartialBlur overloads only paint the corners in partial_blur_unsupported_background_color and give the panel no
# background, so the MORE card and the other partial-blur panels are fully see-through over the preview. The (FI)
# overload already uses setBackgroundColor; these two get the same colour as a background rounded like the blur would be.
HELPER = """
.method private static k4NoBlurBackground(Landroid/content/Context;Landroid/view/View;F)V
    .locals 2

    # k4 camera_blur_backdrop: no-blur fallback background
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0603da

    const/4 p0, 0x0

    invoke-virtual {v0, v1, p0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v1

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
"""
COLOR_NAME = 'name="partial_blur_unsupported_background_color" id="0x7f0603da"'
assert COLOR_NAME in open(root + "/res/values/public.xml", encoding="utf-8").read(), "0x7f0603da is not the no-blur colour"
U = "Lcom/sec/android/app/camera/util/AnimationUtil;"
CALL_FII = "    invoke-static {p0, p1, p2}, %s->k4NoBlurBackground(Landroid/content/Context;Landroid/view/View;F)V\n\n    return-void\n\n" % U
CALL_PBI = ("    invoke-static {p2}, Lcom/sec/android/app/camera/util/AnimationUtil$PartialBlurInfo;->b("
            "Lcom/sec/android/app/camera/util/AnimationUtil$PartialBlurInfo;)F\n\n    move-result v0\n\n"
            "    invoke-static {p0, p1, v0}, %s->k4NoBlurBackground(Landroid/content/Context;Landroid/view/View;F)V\n\n"
            "    return-void\n\n" % U)
HEADS = {
    ".method public static enablePartialBlur(Landroid/content/Context;Landroid/view/View;FII)V": CALL_FII,
    ".method public static enablePartialBlur(Landroid/content/Context;Landroid/view/View;"
    "Lcom/sec/android/app/camera/util/AnimationUtil$PartialBlurInfo;)V": CALL_PBI,
}
GATE = "    if-nez v0, :cond_0\n\n"
if "k4NoBlurBackground" in a:
    assert a.count("->k4NoBlurBackground(") == 2 and a.count(".method private static k4NoBlurBackground(") == 1, \
        "AnimationUtil: another camera_blur_backdrop version"
    print("  - AnimationUtil already has the no-blur fallback background")
else:
    for head, call in HEADS.items():
        i = a.index(head); end = a.index(".end method", i); body = a[i:end]
        assert body.count(GATE) == 1 and "semSetRoundedCornerColor" in body, "%s: unexpected body" % head
        j = i + body.index(GATE) + len(GATE)
        a = a[:j] + call + a[j:]
    a = a.rstrip("\n") + "\n" + HELPER
    with open(anim[0], "w", encoding="utf-8") as out:
        out.write(a)
    print("  - AnimationUtil: rounded no-blur fallback background for the partial-blur panels")
PYEOF
unset CAMERA_APK
