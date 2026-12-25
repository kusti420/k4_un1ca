"""AppListCacheIndexingManager: take unchanged app names from the last run (see module.prop)."""
import glob, os, shutil, sys

apk, here = sys.argv[1], os.path.dirname(os.path.abspath(__file__))
PKG = "com/samsung/android/settings/applications/cachedb/"
K4 = "L" + PKG + "K4AppLabels;"
OWNER = "L" + PKG + "AppListCacheIndexingManager"
found = glob.glob(apk + "/smali*/" + PKG + "AppListCacheIndexingManager$1.smali")
assert len(found) == 1, "AppListCacheIndexingManager$1: %d" % len(found)
s = open(found[0]).read()


def swap(s, old, new):
    assert s.count(old) == 1, "%d times: %s" % (s.count(old), old.strip().splitlines()[0])
    return s.replace(old, new)


if K4 not in s:
    # begin: right after the manager's context was read for getPackageManager()
    ctx = ("    iget-object v4, v4, %s;->mContext:Landroid/content/Context;\n\n"
           "    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()" % OWNER)
    a, b = ctx.split("\n\n")
    s = swap(s, ctx, a + "\n\n    invoke-static {v4}, %s->begin(Landroid/content/Context;)V\n\n" % K4 + b)
    s = swap(s, "    invoke-virtual {v5, v4}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)"
                "Ljava/lang/CharSequence;\n",
             "    invoke-static {v5, v4}, %s->label(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageManager;)"
             "Ljava/lang/CharSequence;\n" % K4)
    # end: after the loop, where the cancelled run never comes; the register is overwritten by the next instruction
    done = '    const-string v4, "loadAppListFromPackageManager : build count = "\n'
    s = swap(s, done, "    invoke-static {}, %s->end()V\n\n" % K4 + done)
    open(found[0], "w").write(s)
assert (s.count(K4 + "->begin("), s.count(K4 + "->label("), s.count(K4 + "->end(")) == (1, 1, 1)

have = glob.glob(apk + "/smali*/" + PKG + "K4AppLabels.smali")
if have:
    dest = os.path.dirname(have[0])
else:
    last = max((d for d in glob.glob(apk + "/smali*") if os.path.isdir(d)),
               key=lambda d: int(d.rsplit("smali_classes", 1)[1]) if "smali_classes" in d else 1)
    dest = os.path.join(last, PKG)
    os.makedirs(dest, exist_ok=True)
shutil.copy(os.path.join(here, "smali", PKG, "K4AppLabels.smali"), dest)
