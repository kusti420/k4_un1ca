# See module.prop. One call in SystemUI's plugin manager goes through K4FaceWidgetObservers (src/, smali/), and the shell's
# OneHandedController also unregisters its fourth observer. Anchored on the stock instructions; stops on a mismatch.
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk"
python3 - "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk" "$SRC_DIR/target/a52sxq/patches/sysui_user_switch_observers/smali" << 'PYEOF' || ABORT "Failed to patch the observers of a user switch"
import glob, os, re, shutil, sys
A, SRC = sys.argv[1:3]
PKG = "com/android/systemui/facewidget/plugin/"
def one(name):
    hits = glob.glob(glob.escape(A) + "/smali*/" + glob.escape(name) + ".smali")
    assert len(hits) == 1, (name, hits)
    return hits[0]
def edit(name, old, new):
    p = one(name); s = open(p).read()
    if new in s:
        assert s.count(new) == 1, name
        print("  - %s: already patched" % name.rsplit("/", 1)[1]); return
    assert s.count(old) == 1, (name, s.count(old))
    open(p, "w").write(s.replace(old, new))
    print("  - %s: patched" % name.rsplit("/", 1)[1])

# the helper goes into the last dex: the first ones are near the 64K reference limit
last = max(glob.glob(glob.escape(A) + "/smali_classes*"), key=lambda d: int(d.rsplit("classes", 1)[1]))
dst = last + "/" + PKG + "K4FaceWidgetObservers.smali"
os.makedirs(os.path.dirname(dst), exist_ok=True)
shutil.copyfile(SRC + "/" + PKG + "K4FaceWidgetObservers.smali", dst)

V = "Lcom/android/systemui/plugins/keyguardstatusview/PluginKeyguardStatusView;"
CB = "Lcom/android/systemui/plugins/keyguardstatusview/PluginKeyguardStatusView$Callback;"
M6 = PKG + "PluginFaceWidgetManager$6"
s = open(one(M6)).read()
# p1 is still the plugin the checking proxy in v8 was made from
assert len(re.findall(r"invoke-direct \{v8, v9, p1, v7\}, Lcom/android/systemui/plugins/annotations/VersionCheckingProxy;-><init>", s)) == 1, "proxy"
edit(M6, "    invoke-interface {v8, p0}, " + V + "->setPluginFaceWidgetCallback(" + CB + ")V\n",
     "    invoke-static {v8, p0, p1}, L" + PKG + "K4FaceWidgetObservers;->connect(" + V + CB + "Ljava/lang/Object;)V\n")

O = "Lcom/android/wm/shell/onehanded/OneHandedController;"
p = one("com/android/wm/shell/onehanded/OneHandedController"); s = open(p).read()
m = re.search(r"^\.method public final onUserChanged\(ILandroid/content/Context;\)V\n.*?^\.end method\n", s, re.M | re.S)
assert m, "onUserChanged"
body = m.group(0); seen = body.count("->unregisterContentObserver(")
if "->mActivatedObserver:" in body:
    assert seen == 4, seen
    print("  - OneHandedController: already patched")
else:
    set_user = "    iput p1, p0, " + O + "->mUserId:I\n"
    assert seen == 3 and body.count(set_user) == 1 and re.search(r"^    \.(locals 1|registers 4)$", body, re.M), "onUserChanged shape"
    new = body.replace(set_user, """    iget-object p2, p0, %(O)s->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    if-eqz p2, :k4_activated

    iget-object v0, p0, %(O)s->mActivatedObserver:Lcom/android/wm/shell/onehanded/OneHandedController$5;

    invoke-virtual {p2, v0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    :k4_activated
%(set)s""" % {"O": O, "set": set_user})
    open(p, "w").write(s[:m.start()] + new + s[m.end():])
    print("  - OneHandedController: patched")
PYEOF
