#!/usr/bin/env python3
# Checks that every android.* / com.android.* class, method and field the app's smali uses exists in the One UI
# framework of the ROM: the app is compiled against AOSP framework jars (build.sh), and a hidden member that Samsung
# renamed or dropped would only show up as NoSuchMethodError on the phone.
#
# Looked up in: the decoded framework.jar of the work dir (out/target/a52sxq/apktool/system/framework/framework.jar,
# else baksmali of work_dir/system/system/framework/framework.jar) and framework-{wifi,bluetooth,connectivity,
# connectivity-t,telephony}.jar (+ /system/framework/framework-telecom.jar) from the APEX payloads scripts/internal/verify_dex.py extracted (out/dex_verify/apex).
# A class found in none of them is accepted only if the public SDK android.jar has it (core library, other modules).
#
# Usage: check_oneui.py <app smali dir>   (exit 1 + one line per missing member; exit 0 with a warning if the
#        One UI side is not available, e.g. no work dir yet)
import glob, os, re, subprocess, sys, zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.environ.get("SRC_DIR") or os.path.abspath(os.path.join(HERE, "../../../../.."))
TARGET = os.path.join(SRC, "out/target/a52sxq")
CACHE = os.environ.get("ABYSS_CHECK_CACHE", "/mnt/B1/OneUi9/scratch/abyss_port/app/check_cache")
APKTOOL = os.path.join(SRC, "out/tools/bin/apktool.jar")
OWN = ("Lorg/ichthys/abyss/", "Lcom/android/internal/ichthys/config/")
APEX_JARS = (("com.android.wifi", "framework-wifi.jar"), ("com.android.bt", "framework-bluetooth.jar"),
             ("com.google.android.tethering", "framework-connectivity.jar"),
             ("com.google.android.tethering", "framework-connectivity-t.jar"),
             ("com.android.telephonycore", "framework-telephony.jar"))


OBJECT = ("<init>", "equals", "hashCode", "toString", "getClass", "clone", "finalize", "notify", "notifyAll", "wait")


def baksmali(jar):
    st = os.stat(jar)
    out = os.path.join(CACHE, "%s-%d-%d" % (os.path.basename(jar), st.st_size, int(st.st_mtime)))
    if not os.path.exists(out + "/.done"):
        os.makedirs(out, exist_ok=True)
        with zipfile.ZipFile(jar) as z:
            for n in z.namelist():
                if re.fullmatch(r"classes\d*\.dex", n):
                    dex = os.path.join(out, n)
                    open(dex, "wb").write(z.read(n))
                    subprocess.check_call(["java", "-cp", APKTOOL, "com.android.tools.smali.baksmali.Main", "d",
                                           "-o", os.path.join(out, n[:-4]), dex])
                    os.remove(dex)
        open(out + "/.done", "w").close()
    return glob.glob(out + "/classes*")


def roots():
    r, used = [], []
    dec = os.path.join(TARGET, "apktool/system/framework/framework.jar")
    raw = os.path.join(TARGET, "work_dir/system/system/framework/framework.jar")
    if os.path.isdir(dec):
        r += glob.glob(dec + "/smali*")
        used.append(dec)
    elif os.path.isfile(raw):
        r += baksmali(raw)
        used.append(raw)
    else:
        return None, "no One UI framework.jar (work dir missing)"
    telecom = os.path.join(TARGET, "work_dir/system/system/framework/framework-telecom.jar")
    if os.path.isfile(telecom):
        r += baksmali(telecom)
        used.append(telecom)
    for apex, jar in APEX_JARS:
        hits = sorted(glob.glob(os.path.join(SRC, "out/dex_verify/apex", apex + "*", "javalib", jar)), key=os.path.getmtime)
        if not hits:
            return None, "no %s from %s in out/dex_verify/apex" % (jar, apex)
        r += baksmali(hits[-1])
        used.append(hits[-1])
    return r, used


def main():
    app = sys.argv[1]
    rts, used = roots()
    if rts is None:
        print("check_oneui.py: SKIPPED, " + used, file=sys.stderr)
        return 0
    sdk = sorted(glob.glob(os.path.expanduser(os.environ.get("ANDROID_HOME", "~/Android/Sdk")) + "/platforms/android-*/android.jar"))
    public = set(zipfile.ZipFile(sdk[-1]).namelist()) if sdk else set()
    cache = {}

    def load(desc):
        if desc not in cache:
            cache[desc] = None
            for r in rts:
                p = os.path.join(r, desc[1:-1] + ".smali")
                if os.path.isfile(p):
                    cache[desc] = open(p).read()
                    break
        return cache[desc]

    def has(desc, kind, member, seen):
        """True / False / None (a super type is outside the indexed jars: cannot tell)."""
        if desc in seen:
            return False
        seen.add(desc)
        s = load(desc)
        if s is None:
            if desc == "Ljava/lang/Object;":
                return member.split("(")[0] in OBJECT and kind == "method"
            return None
        if re.search(r"^\.%s (?:[^\n]* )?%s(?: = .*)?$" % (kind, re.escape(member)), s, re.M):
            return True
        unknown = False
        for sup in re.findall(r"^\.(?:super|implements) (L[^;]+;)$", s, re.M):
            h = has(sup, kind, member, seen)
            if h:
                return True
            unknown = unknown or h is None
        return None if unknown else False

    refs = set()
    for f in glob.glob(app + "/**/*.smali", recursive=True):
        t = open(f).read()
        for owner, member in re.findall(r"(L(?:android|com/android)/[^;\s]+;)->([^\s]+)", t):
            if not owner.startswith(OWN):
                refs.add((owner, member))
        for owner in re.findall(r"L(?:android|com/android)/[^;\s]+;", t):
            if not owner.startswith(OWN):
                refs.add((owner, None))
    bad, hidden, unknown = [], 0, 0
    for owner, member in sorted(refs, key=lambda x: (x[0], x[1] or "")):
        if load(owner) is None:
            if owner[1:-1] + ".class" not in public:
                bad.append("%s: class not in the One UI framework" % owner)
            continue
        if member is None:
            continue
        kind = "field" if ":" in member else "method"
        h = has(owner, kind, member, set())
        if h is False:
            bad.append("%s->%s: not in the One UI framework" % (owner, member))
        elif h is None:
            unknown += 1
        hidden += 1
    for b in bad:
        print("MISSING " + b)
    print("check_oneui.py: %d framework members checked against One UI (%d inherited from core classes, not checked), %d missing"
          % (hidden, unknown, len(bad)))
    for u in used:
        print("  " + os.path.relpath(u, SRC))
    return 1 if bad else 0


sys.exit(main())
