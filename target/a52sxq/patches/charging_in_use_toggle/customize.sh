# See module.prop. Two parts:
#  1. SamsungDeviceHealthManagerService: the SIOP "Charging" limiter (class holding the siop_level path) writes 100
#     instead of its level while Settings.Global k4_full_speed_charging_in_use is 1, and reapplies the last requested
#     level when the setting changes. It listens from its creation and starts with the level found in the kernel file.
#  2. The switch is in Settings > K4_UN1CA > System settings (unica/mods/settings, ChargingInUsePreferenceController).
#     Until 9.3.221 Device Care had a second copy of it.
KEY=k4_full_speed_charging_in_use

SDHMS="system/priv-app/SamsungDeviceHealthManagerService/SamsungDeviceHealthManagerService.apk"
DECODE_APK "system" "$SDHMS" || ABORT "Failed to decode $SDHMS"
LOG "- Letting the SIOP charging limiter follow \"Full-speed charging while in use\""
python3 - "$APKTOOL_DIR/$SDHMS" "$KEY" << 'PYEOF' || ABORT "Failed to patch the SIOP charging limiter"
import glob, os, re, sys
root, key = sys.argv[1], sys.argv[2]
hits = [f for f in glob.glob(root + "/smali*/**/*.smali", recursive=True)
        if 'const-string p1, "/sys/class/power_supply/battery/siop_level"' in open(f, errors="ignore").read()]
assert len(hits) == 1, "siop_level limiter class: %s" % hits
f = hits[0]
s = open(f).read()
cls = re.search(r"^\.class [^\n]*?(L[^\s;]+;)$", s, re.M).group(1)
pkg = cls[1:-1].rsplit("/", 1)[0]
obs = os.path.join(os.path.dirname(f), "K4FullSpeedChargingObserver.smali")
observer = """\
.class public final L%(p)s/K4FullSpeedChargingObserver;
.super Landroid/database/ContentObserver;
.source "K4FullSpeedChargingObserver.java"


.field private final a:%(c)s


.method public constructor <init>(%(c)s)V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    iput-object p1, p0, L%(p)s/K4FullSpeedChargingObserver;->a:%(c)s

    return-void
.end method


.method public onChange(Z)V
    .locals 1

    iget-object v0, p0, L%(p)s/K4FullSpeedChargingObserver;->a:%(c)s

    invoke-virtual {v0}, %(c)s->k4Reapply()V

    return-void
.end method
""" % dict(c=cls, p=pkg)

def publish(path, text):
    import tempfile
    with tempfile.NamedTemporaryFile("w", dir=os.path.dirname(path), delete=False) as tmp:
        try:
            tmp.write(text)
            tmp.close()
            os.chmod(tmp.name, 0o644)
            os.replace(tmp.name, path)
        finally:
            if os.path.exists(tmp.name):
                os.unlink(tmp.name)

def ensure_observer():
    # A previous build can stop between writing the limiter and its companion.
    if os.path.isfile(obs) and open(obs).read() == observer:
        return
    publish(obs, observer)

# Incremental builds may start from the .218 limiter. Strip only that exact
# revision in memory, then use the same generator and atomic publish as a clean build.
import hashlib
if hashlib.sha256(s.encode()).hexdigest() == "4e62f7645e80f075344c91454548201a339310419d4f61c7fb76057826aef6fb":
    s = s.split(".method public k4FullSpeed", 1)[0]
    s = re.sub(r"\.field private k4Ctx:.*?\.field private final d:", ".field private final d:", s, flags=re.S)
    s = re.sub(r"    iput-object p2, p0, Lj5/h1;->k4Ctx:.*?\n\n", "", s)
    s = re.sub(r"    iput p1, p0, Lj5/h1;->k4Req:I.*?    :k4_cap\n", "", s, flags=re.S)

# The limiter owns the state. Its constructor calls k4Start() once: take the level the previous process left in the kernel
# file as the request, listen to the switch, then follow the switch. Settings are readable there: the only creator is
# the handler thread that MainApplication.onCreate() starts, long after the settings provider is published.
start = "    invoke-direct {p0}, %s->k4Start()V\n\n" % cls
write = re.search(r"^\.method public (\w+)\(IZ\)V\n", s, re.M)
assert write, "limiter write method"
write = write.group(1)
utils = re.search(r"invoke-static \{v0, v1\}, (L[^;]+;)->\w+\(Ljava/lang/String;Ljava/lang/String;\)Z", s)
assert utils, "limiter file writer"
utils = utils.group(1)
u = open(os.path.join(os.path.dirname(f), "..", utils[1:-1].split("/", 1)[0], utils[1:-1].split("/", 1)[1] + ".smali")).read()
assert u.count(".method public static f(Ljava/lang/String;)Ljava/lang/String;\n    .locals 2\n\n    if-eqz p0, :cond_0\n\n    :try_start_0\n"
               "    new-instance v0, Ljava/io/FileInputStream;\n") == 1, "file reader"
tail = """
.method private k4Start()V
    .locals 4

    iget-object v0, p0, %(c)s->d:Ljava/lang/String;

    invoke-static {v0}, %(u)s->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :listen

    :try_start_k4
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_k4
    .catch Ljava/lang/NumberFormatException; {:try_start_k4 .. :try_end_k4} :unreadable

    if-ltz v0, :listen

    const/16 v1, 0x64

    if-ge v0, v1, :listen

    iput v0, p0, %(c)s->k4Req:I

    goto :listen

    :unreadable
    move-exception v0

    :listen
    iget-object v0, p0, %(c)s->k4Ctx:Landroid/content/Context;

    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    new-instance v1, L%(p)s/K4FullSpeedChargingObserver;

    invoke-direct {v1, p0}, L%(p)s/K4FullSpeedChargingObserver;-><init>(%(c)s)V

    iput-object v1, p0, %(c)s->k4Obs:Landroid/database/ContentObserver;

    const-string v2, "%(k)s"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    invoke-virtual {p0}, %(c)s->k4FullSpeed()Z

    move-result v0

    if-eqz v0, :done

    iget v0, p0, %(c)s->k4Req:I

    if-ltz v0, :done

    invoke-virtual {p0}, %(c)s->k4Reapply()V

    :done
    return-void
.end method

.method public k4FullSpeed()Z
    .locals 3

    iget-object v0, p0, %(c)s->k4Ctx:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "%(k)s"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    :done
    return v1
.end method

.method public k4Reapply()V
    .locals 2

    iget-boolean v0, p0, %(c)s->h:Z

    if-eqz v0, :active

    return-void

    :active
    iget v0, p0, %(c)s->k4Req:I

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, %(c)s->%(w)s(IZ)V

    return-void
.end method
""" % dict(c=cls, p=pkg, k=key, w=write, u=utils)

def add_start(s):
    # last statement of the constructor, after Samsung's own initial values
    head, body = s.split(".method public constructor <init>(", 1)
    body, rest = body.split(".end method", 1)
    if body.count("    return-void\n") != 1:
        sys.exit("unexpected limiter constructor")
    return head + ".method public constructor <init>(" + body.replace("    return-void\n", start + "    return-void\n") + ".end method" + rest

# Up to 9.3.247 the listener was registered by the first write. Same rule as above: only that exact revision.
if hashlib.sha256(s.encode()).hexdigest() == "29d8f74edab947cf31addf4627fd2c86ded9ecbe489a43ae1827b9a334e09583":
    s = add_start(s.split("\n.method public k4FullSpeed", 1)[0] + tail)
    publish(f, s)
    print("  - limiter of 9.3.247 updated: listens from its creation")

if "k4_full_speed" in s:
    if s.count(start) != 1 or tail not in s:
        sys.exit("Stale charging limiter. Decode SDHMS again from the original APK.")
    if ":k4_request" not in s or ":k4_effective" not in s:
        sys.exit("Stale charging limiter. Decode SDHMS again from the original APK.")
    if not re.search(r"^\.method public k4Reapply\(\)V\n", s, re.M) or not s.rstrip().endswith("return-void\n.end method"):
        sys.exit("Incomplete charging callback. Decode SDHMS again from the original APK.")
    ensure_observer()
    print("  - already patched"); sys.exit(0)
# constructor (Outer, Context): keep the context before p2 is reused
ctor = re.search(r"^\.method public constructor <init>\(L[^;]+;Landroid/content/Context;\)V\n    \.locals 0\n", s, re.M)
assert ctor, "limiter constructor"
s = s.replace(ctor.group(0), ctor.group(0) + "\n    iput-object p2, p0, %s->k4Ctx:Landroid/content/Context;\n" % cls, 1)
# the write method: k(IZ) clamps the level to 0..100, skips unchanged values and writes siop_level
m = re.search(r"^\.method public (\w+)\(IZ\)V\n    \.locals 3\n\n    const/16 v0, 0x64\n", s, re.M)
assert m, "limiter write method"
# Preserve the requested limit, not the effective override, across suspend/resume.
save = "    iget v0, p0, %s->e:I\n\n    iput v0, p0, %s->f:I" % (cls, cls)
assert s.count(save) == 1, "unexpected charging pause"
s = s.replace(save, save.replace("->e:I", "->k4Req:I"))
s = s.replace("    iput p1, p0, %s->e:I" % cls,
              "    iput p1, p0, %s->k4Req:I\n\n    iput p1, p0, %s->e:I" % (cls, cls), 1)
hook = (m.group(0).replace("    const/16 v0, 0x64\n", "") +
        "    if-nez p2, :k4_effective\n\n"
        "    iget-boolean v0, p0, %(c)s->h:Z\n\n"
        "    if-eqz v0, :k4_request\n\n"
        "    iput p1, p0, %(c)s->f:I\n\n"
        "    return-void\n\n"
        "    :k4_request\n"
        "    iput p1, p0, %(c)s->k4Req:I\n\n"
        "    :k4_effective\n"
        "    invoke-virtual {p0}, %(c)s->k4FullSpeed()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :k4_cap\n\n"
        "    const/16 p1, 0x64\n\n"
        "    :k4_cap\n"
        "    const/16 v0, 0x64\n") % dict(c=cls)
assert s.count(m.group(0)) == 1 and s.count("# instance fields\n") == 1, "limiter write method or fields"
s = s.replace(m.group(0), hook, 1)
s = s.replace("# instance fields\n", "# instance fields\n.field private k4Ctx:Landroid/content/Context;\n\n"
              ".field private k4Obs:Landroid/database/ContentObserver;\n\n.field private k4Req:I\n\n", 1)
s = add_start(s + tail)
publish(f, s)
ensure_observer()
print("  - %s.%s(IZ): 100 while %s=1; observer %s" % (cls, write, key, os.path.basename(obs)))
PYEOF

# Reconnect must replay the saved request, even when the effective level is 100.
python3 - "$APKTOOL_DIR/$SDHMS" << 'PYEOF' || ABORT "Failed to patch charging reconnect"
from pathlib import Path
import os, re, sys, tempfile
root = Path(sys.argv[1])
def one(name):
    p, = root.glob("smali*/" + name + ".smali")
    return p
def publish(p, text):
    with tempfile.NamedTemporaryFile("w", dir=p.parent, delete=False) as tmp:
        try:
            tmp.write(text)
            tmp.close()
            os.chmod(tmp.name, 0o644)
            os.replace(tmp.name, p)
        finally:
            Path(tmp.name).unlink(missing_ok=True)
base, event = one("j5/n2"), one("b4/n")
limiter = one("j5/h1").read_text()
assert ".super Lj5/n2;" in limiter and ".method public k4Reapply()V" in limiter
lookup = one("b4/o").read_text()
assert re.search(r'const-string p2, "Charging"\s+invoke-virtual \{p1, p2\}, Lj5/o3;->b0\(Ljava/lang/String;\)Lj5/n2;\s+move-result-object p2\s+iput-object p2, p0, Lb4/o;->d:Lj5/n2;', lookup)
default = """
.method public k4Reapply()V
    .locals 1

    invoke-virtual {p0}, Lj5/n2;->d()I
    move-result v0
    invoke-virtual {p0, v0}, Lj5/n2;->j(I)V
    return-void
.end method
"""
b, e = base.read_text(), event.read_text()
assert ".class public abstract Lj5/n2;" in b
if "k4Reapply" in b and default not in b:
    sys.exit("Unexpected limiter replay implementation")
before = """    invoke-static {p1}, Lb4/o;->a(Lb4/o;)Lj5/n2;

    move-result-object p1

"""
call = """    iget-object p0, p0, Lb4/n;->a:Lb4/o;

    invoke-static {p0}, Lb4/o;->a(Lb4/o;)Lj5/n2;

    move-result-object p0

    invoke-virtual {p0}, Lj5/n2;->d()I

    move-result p0

    invoke-virtual {p1, p0}, Lj5/n2;->j(I)V"""
replay = "    invoke-virtual {p1}, Lj5/n2;->k4Reapply()V"
if e.count(before + call) + e.count(before + replay) != 1:
    sys.exit("Unexpected charging connection listener")
# A failed write must not become the cached effective level.
# Reuse the existing force-write flag on the next request.
writer = '    invoke-static {v0, v1}, Ln5/j0;->l(Ljava/lang/String;Ljava/lang/String;)Z'
checked = writer + '\n    move-result v0\n    if-nez v0, :k4_written\n    const/4 v0, 0x1\n    iput-boolean v0, p0, Lj5/h1;->g:Z\n    return-void\n    :k4_written'
if limiter.count(writer) != 1 or (":k4_written" in limiter and checked not in limiter):
    sys.exit("Unexpected SIOP write path")
if checked not in limiter:
    publish(one("j5/h1"), limiter.replace(writer, checked))
if default not in b:
    publish(base, b.rstrip() + "\n" + default)
if before + call in e:
    publish(event, e.replace(before + call, before + replay))
PYEOF

unset KEY SDHMS
