# See module.prop. HomeStatusBarViewBinderImpl.adjustVisibility hides the status bar content (clock, notification icons,
# system icons) with view.animate().alpha(0).setDuration(160) when the shade starts to cover it. On a pull that is 12-19
# frames in which the StatusBar window is redrawn next to the NotificationShade window; each of those frames the main
# thread sits ~3 ms in postAndWait for the RenderThread, which is still drawing the shade frame (sched + view trace,
# 9.3.138). While the shade is being dragged (NotificationPanelViewController.onTrackingStarted .. onTrackingStopped)
# the content is hidden at once instead; every other hide (heads-up, full screen app, expand by command) and every show
# keep their animation.
SYSTEMUI="priv-app/SystemUI/SystemUI.apk"
DECODE_APK "system_ext" "$SYSTEMUI" || ABORT "statusbar_shade_drag: failed to decode $SYSTEMUI"
python3 - "$APKTOOL_DIR/system_ext/$SYSTEMUI" << 'PYEOF' || ABORT "statusbar_shade_drag: smali patch failed"
import glob, os, re, sys
root = sys.argv[1]
MARK = "# statusbar_shade_drag"
HS = "Lcom/android/systemui/shade/ShadeDragState;"
NPVC = "Lcom/android/systemui/shade/NotificationPanelViewController;"

def one(path):
    hits = glob.glob(root + "/smali*/" + path)
    assert len(hits) == 1, (path, hits)
    return hits[0]

def method(s, sig):
    """(start, end) of the body of the method whose .method line ends with sig"""
    m = re.search(r"^\.method [^\n]*" + re.escape(sig) + r"\n", s, re.M)
    assert m, sig
    return m.end(), s.index("\n.end method", m.end())

# the flag class: classes3.dex (shade and status bar code) is short of method ids, not of field ids; the class goes into
# the dex that holds kotlinx.coroutines (roomy)
dexroot = one("kotlinx/coroutines/flow/ReadonlyStateFlow.smali").split("/kotlinx/coroutines/")[0]
os.makedirs(dexroot + "/com/android/systemui/shade", exist_ok=True)
open(dexroot + "/com/android/systemui/shade/ShadeDragState.smali", "w").write(""".class public final %(HS)s
.super Ljava/lang/Object;
.source "ShadeDragState.java"


# static fields
# true between NotificationPanelViewController.onTrackingStarted and onTrackingStopped (main thread only)
.field public static tracking:Z
""" % dict(HS=HS))
print("  - flag class ShadeDragState")

# 1. the shade's tracking state
p = one("com/android/systemui/shade/NotificationPanelViewController.smali")
s = open(p).read()
for sig, val, first in (("onTrackingStarted()V", "0x1", "    invoke-virtual {p0}, %s->endClosing()V\n\n    iget-object v0, p0, " % NPVC),
                        ("onTrackingStopped(Z)V", "0x0", "    iget-object v0, p0, ")):
    a, b = method(s, sig)
    body = s[a:b]
    if HS in body:
        continue
    m = re.match(r"    \.locals (\d+)\n\n", body)
    # v0 is free at entry: the method's own first use of it is a write
    assert m and int(m.group(1)) >= 1 and body[m.end():].startswith(first), "NotificationPanelViewController.%s changed" % sig
    ins = "    %s\n    const/4 v0, %s\n\n    sput-boolean v0, %s->tracking:Z\n\n" % (MARK, val, HS)
    s = s[:a + m.end()] + ins + s[a + m.end():]
    open(p, "w").write(s)
print("  - NotificationPanelViewController: tracking flag")

# 2. the hide
p = one("com/android/systemui/statusbar/pipeline/shared/ui/binder/HomeStatusBarViewBinderImpl.smali")
s = open(p).read()
a, b = method(s, "adjustVisibility(Landroid/view/View;Lcom/android/systemui/statusbar/pipeline/shared/ui/model/VisibilityModel;)V")
body = s[a:b]
if HS not in body:
    anchor = ("    :cond_8\n    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;\n\n    move-result-object p1\n\n"
              "    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;\n\n    move-result-object p1\n\n"
              "    const-wide/16 v1, 0xa0\n")
    # the no-animation branch of the same method: alpha 0 (v2), then the wanted visibility (v0)
    end = ("    :cond_9\n    :goto_1\n    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V\n\n"
           "    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V\n\n    return-void")
    assert (body.count(anchor) == 1 and body.endswith(end) and "    const/4 v2, 0x0\n\n    if-eqz p1, :cond_9\n" in body
            and "    iget v0, p1, Lcom/android/systemui/statusbar/pipeline/shared/ui/model/VisibilityModel;->visibility:I\n" in body), \
        "HomeStatusBarViewBinderImpl.adjustVisibility changed"
    new = ("    :cond_8\n    %s: the 160 ms fade redraws the status bar window on every frame of a shade pull, and the main\n"
           "    # thread waits ~3 ms per frame for the RenderThread (busy with the shade frame) to take it\n"
           "    sget-boolean p1, %s->tracking:Z\n\n    if-nez p1, :goto_1\n\n" % (MARK, HS))
    body = body.replace(anchor, new + anchor[len("    :cond_8\n"):])
    s = s[:a] + body + s[b:]
    open(p, "w").write(s)
print("  - status bar content: hidden without the fade while the shade is dragged")
PYEOF
LOG "- Status bar content hides without the 160 ms fade while the shade is being dragged"
unset SYSTEMUI
