"""Runs the real decoded calcSemWallpaperColors (stock, then with hook.py applied) and counts decodes and analyses.
Usage: colors_once.py DECODED_SERVICES_JAR_DIR"""
import glob, hashlib, os, re, shutil, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE + "/../../hfr/test")
from smali_vm import VM, Obj

SEM = "Lcom/samsung/android/server/wallpaper/SemWallpaperManagerService;"
CB = "Lcom/android/server/wallpaper/WallpaperManagerService$SemCallback;"
CALC = CB + "->calcSemWallpaperColors(II)Landroid/app/SemWallpaperColors;"
K4 = "Lcom/samsung/android/server/wallpaper/K4WallpaperColors;"
SMALI = "smali_classes2/com/android/server/wallpaper/WallpaperManagerService$SemCallback.smali"


class Phone:
    """Everything outside the method: one picture per `which`, settings, display, configuration."""

    def __init__(s, tree):
        s.pictures = {5: b"home picture", 6: b"lock picture"}
        s.settings, s.user, s.config, s.screen = {}, 0, "portrait", (1080, 2400, 2.8125)
        s.decodes, s.analyses, s.recycled, s.wp_type, s.live = 0, [], 0, 0, True
        s.locals, s.vm = {}, VM(s.ext)
        for f in [tree + "/" + SMALI] + glob.glob(tree + "/smali*/com/samsung/android/server/wallpaper/K4WallpaperColors.smali"):
            s.vm.load(open(f).read())
        sem = Obj("SemWallpaperData", mSceneId=None, mWpType=0, mWhich=5, mLandscapeColors=None, mPrimarySemColors="old")
        s.data = Obj("WallpaperData", mSemWallpaperData=sem)
        s.service = Obj("Service", mLock=Obj(), mContext="context", mSemService=Obj(SEM + "x", mLiveWallpaperHelper=Obj("Live")))
        s.callback = Obj(CB, **{"this$0": s.service})
        if K4 + "-><clinit>()V" in s.vm.methods:
            s.vm.call(K4 + "-><clinit>()V", [])

    def ask(s, which=6, rotation=0):
        s.data.mSemWallpaperData.mWpType = s.wp_type
        return s.vm.call(CALC, [s.callback, which, rotation])

    def ext(s, cls, name, proto, a):
        short = cls.split("/")[-1].rstrip(";")
        if short in ("StringBuilder", "Log") or name in ("addLogString", "toString", "getWidth", "getHeight") or \
                (short.startswith("ArrayUtils") and name == "m"):
            return "text"
        if name == "getModeEnsuredWhich":
            return a[1]
        if name == "getCurrentUserId":
            return s.user
        if name == "getSourceWhich":
            return a[1] if proto.startswith("(II)") else a[0]
        if name == "getMode":
            return a[0] & ~3
        if name == "peekWallpaperDataLocked":
            return s.data
        if name == "supportsSamsungLiveWallpaperProvider":
            return int(s.live)
        if name == "getThumbnailFileDescriptor":
            picture = s.pictures.get(a[1])
            return None if picture is None else Obj("Pfd", data=picture)
        if name == "getFileDescriptor":
            return a[0]
        if name == "getWallpaperInfoWithFlags":
            return None
        if name in ("decodeFileDescriptor", "decodeByteArray"):
            data = a[0].data if name == "decodeFileDescriptor" else bytes(a[0][a[1]:a[1] + a[2]])
            s.decodes += 1
            return Obj("Bitmap", data=data) if data else None
        if name == "isRecycled":
            return 0
        if name == "recycle":
            s.recycled += 1
            return None
        if name == "fromBitmap":  # everything the real analysis reads
            r = Obj("Colors", inputs=(a[1].data, a[2], a[3], a[4], s.areas("lock", a[2]), s.areas("home", a[2]), s.config, s.screen))
            s.analyses.append(r)
            return r
        if short == "SemWallpaperColors$Builder":
            return Obj("Colors", inputs="empty") if name == "build" else a[0]
        if short == "ParcelFileDescriptor" and name == "close":
            return None
        return s.java(cls, short, name, a)

    def areas(s, where, user):
        return s.settings.get(("custom_wallpaper_color_areas_" + where, user))

    def java(s, cls, short, name, a):  # what the helper uses
        if short in ("Object", "Exception") and name == "<init>":
            return None
        if short == "ThreadLocal":
            if name == "set":
                s.locals[id(a[0])] = a[1]
            elif name == "remove":
                s.locals.pop(id(a[0]), None)
            return s.locals.get(id(a[0])) if name == "get" else None
        if short == "ArrayList":
            if name == "<init>":
                a[0].l = []
            return {"<init>": lambda: None, "size": lambda: len(a[0].l), "add": lambda: a[0].l.append(a[1]) or 1,
                    "get": lambda: a[0].l[a[1]], "remove": lambda: a[0].l.pop(a[1])}[name]()
        if short == "FileInputStream":
            if name == "<init>":
                a[0].left = a[1].data
                return None
            part, a[0].left = a[0].left[:a[3]], a[0].left[a[3]:]
            a[1][:len(part)] = list(part)
            return len(part) or -1
        if short == "ByteArrayOutputStream":
            if name == "<init>":
                a[0].b = b""
            elif name == "write":
                a[0].b += bytes(a[1][a[2]:a[2] + a[3]])
            return a[0].b if name == "toByteArray" else None
        if short == "MessageDigest":
            return Obj("Digest") if name == "getInstance" else hashlib.sha256(a[1]).digest()
        if name == "getStringForUser":
            return s.settings.get((a[1], a[2]))
        if name in ("getContentResolver", "getSystem", "getResources", "getConfiguration"):
            return s.config if name == "getConfiguration" else name
        if name == "getDisplayMetrics":
            return Obj("DisplayMetrics", widthPixels=s.screen[0], heightPixels=s.screen[1], density=s.screen[2])
        if short == "Configuration":
            if name == "<init>":
                a[0].copy = a[1]
                return None
            return int(a[0].copy == a[1].copy)
        if short == "String":
            return str(a[0]) if name == "valueOf" else int(a[0] == a[1])
        if short == "Arrays":
            return int(a[0] == a[1])
        raise NotImplementedError("%s->%s" % (cls, name))


def story(tree):
    """The same requests on both trees; returns each answer's inputs and the counts."""
    p = Phone(tree)
    log = []

    def ask(what, *a):
        before = len(p.analyses)
        r = p.ask(*a)
        log.append((what, getattr(r, "inputs", r), len(p.analyses) - before))

    ask("first")
    for i in range(4):
        ask("same again")
    ask("home", 5)
    ask("lock after home")
    p.pictures[6] = b"other picture"
    ask("new picture")
    p.pictures[6] = b"lock picture"
    p.settings[("custom_wallpaper_color_areas_lock", 0)] = "0:0:128-0.1:0.5:0.8:0.7"
    ask("new areas")
    p.settings[("custom_wallpaper_color_areas_lock", 0)] = ""
    ask("empty areas")
    p.settings.clear()
    ask("areas gone")
    ask("rotated", 6, 90)
    p.user = 10
    ask("other user")
    p.user = 0
    p.config = "dark"
    ask("other configuration")
    p.config, p.screen = "portrait", (720, 1600, 1.875)
    ask("other display size")
    p.screen = (1080, 2400, 2.8125)
    p.pictures[5] = p.pictures[6] = b"one picture for both"
    ask("both, lock")
    ask("both, home", 5)
    p.pictures[6] = None
    ask("no picture")
    p.pictures[6] = b""
    ask("unreadable picture")
    p.live = False
    ask("no provider")
    p.live = True
    for i in range(12):  # more than the memory holds
        p.pictures[6] = b"p%d" % i
        ask("picture %d" % i)
    p.pictures[6] = b"p0"
    ask("forgotten picture")
    p.pictures[6] = b"p11"
    ask("kept picture")
    assert p.recycled == len(p.analyses), "bitmaps not recycled"
    return log, p


def main():
    src = sys.argv[1]
    with tempfile.TemporaryDirectory() as t:
        os.makedirs(os.path.dirname(t + "/" + SMALI))
        shutil.copy(src + "/" + SMALI, t + "/" + SMALI)
        fresh = K4 not in open(t + "/" + SMALI).read()
        stock = story(t) if fresh else None
        if "--stock" not in sys.argv:
            subprocess.run([sys.executable, HERE + "/../hook.py", t], check=True)
            jar = os.environ.get("APKTOOL_JAR")
            if jar:
                subprocess.run(["java", "-cp", jar, "com.android.tools.smali.smali.Main", "a", "-o", t + "/o.dex"]
                               + glob.glob(t + "/smali*"), check=True)
        log, p = story(t)
    if stock:
        assert [x[:2] for x in log] == [x[:2] for x in stock[0]], "an answer differs from stock"
        print("stock: %d requests, %d decodes, %d analyses" % (len(stock[0]), stock[1].decodes, len(stock[1].analyses)))
    print("now:   %d requests, %d decodes, %d analyses" % (len(log), p.decodes, len(p.analyses)))
    want = {"same again": 0, "lock after home": 0, "areas gone": 0, "kept picture": 0, "no picture": 0,
            "unreadable picture": 0, "no provider": 0}
    bad = ["%s: %d analyses" % (w, n) for w, _, n in log if n != want.get(w, 1)]
    if bad:
        sys.exit("FAIL " + "; ".join(bad))
    print("PASS")


main()
