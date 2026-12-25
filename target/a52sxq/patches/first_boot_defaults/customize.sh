# See module.prop.
SERVICES="system/framework/services.jar"
DECODE_APK "system" "$SERVICES" || ABORT "Failed to decode $SERVICES"
LOG "- Applying the ROM defaults once at boot (Reduce transparency and blur on)"
python3 - "$APKTOOL_DIR/system/${SERVICES//system\//}" "$SRC_DIR/target/a52sxq/patches/first_boot_defaults/SecFirstBootDefaults.smali" << 'PYEOF' || ABORT "Failed to apply first_boot_defaults"
import glob, os, re, shutil, sys
root, helper = sys.argv[1], sys.argv[2]
hits = glob.glob(root + "/smali*/com/android/server/am/ActivityManagerService.smali")
assert len(hits) == 1, "ActivityManagerService: %d" % len(hits)
s = open(hits[0]).read()
m = re.search(r"^\.method public final finishBooting\(\)V\n    \.locals (\d+)\n\n    move-object/from16 v1, p0\n\n", s, re.M)
assert m, "finishBooting prologue changed"
assert int(m.group(1)) >= 2, "finishBooting has too few locals"
call = ("    iget-object v0, v1, Lcom/android/server/am/ActivityManagerService;->mContext:Landroid/content/Context;\n\n"
        "    invoke-static {v0}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->apply(Landroid/content/Context;)V\n\n")
if not s[m.end():].startswith(call):
    s = s[:m.end()] + call + s[m.end():]
    open(hits[0], "w").write(s)
    print("  - ActivityManagerService.finishBooting -> SecFirstBootDefaults.apply first")
else:
    print("  - finishBooting already calls SecFirstBootDefaults")
# v2: OverlayManagerService drops the state of overlays whose package is gone while it restores overlays.xml; let the
# helper read which users had the pure black overlay (earlier package name) enabled just before that
hits = glob.glob(root + "/smali*/com/android/server/om/OverlayManagerService.smali")
assert len(hits) == 1, "OverlayManagerService: %d" % len(hits)
s = open(hits[0]).read()
ctor = re.search(r"^\.method public constructor <init>\(Landroid/content/Context;\)V\n.*?^\.end method\n", s, re.M | re.S)
assert ctor, "OverlayManagerService(Context) not found"
body = ctor.group(0)
capture = "    invoke-static {}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->captureLegacyOverlayState()V\n\n"
restore = re.findall(r"^    invoke-virtual \{(v\d+|p0)\}, Lcom/android/server/om/OverlayManagerService;->restoreSettingsLocked\(\)V\n", body, re.M)
assert len(restore) == 1, "OverlayManagerService(Context): %d restoreSettingsLocked calls" % len(restore)
if capture not in body:
    line = "    invoke-virtual {%s}, Lcom/android/server/om/OverlayManagerService;->restoreSettingsLocked()V\n" % restore[0]
    body = body.replace(line, capture + line, 1)
    s = s[:ctor.start()] + body + s[ctor.end():]
    open(hits[0], "w").write(s)
    print("  - OverlayManagerService(Context) -> SecFirstBootDefaults.captureLegacyOverlayState before restoreSettingsLocked")
else:
    print("  - OverlayManagerService already calls SecFirstBootDefaults")
dirs =sorted((d for d in glob.glob(root + "/smali_classes*") if re.fullmatch(r"smali_classes\d+", os.path.basename(d))),
              key=lambda d: int(os.path.basename(d)[len("smali_classes"):]))
dst = os.path.join(dirs[-1] if dirs else root + "/smali", "com/samsung/android/server/util")
# The generated classes (src/build.sh): the defaults helper, plus the KernelSU manager code path repair it starts
names = ["SecFirstBootDefaults.smali", "SecHmaMigration.smali", "SecHmaSwitch.smali", "SecManagerFitRule.smali", "SecManagerPathRule.smali", "SecManagerRepair.smali", "SecManagerRepair$Status.smali",
         "SecUserSettings.smali"]
src = os.path.dirname(helper)
for n in names:
    assert os.path.isfile(os.path.join(src, n)), "%s missing (run src/build.sh)" % n
assert "Lcom/samsung/android/server/util/SecManagerRepair;->start(Landroid/content/Context;)V" in open(helper).read(), \
    "SecFirstBootDefaults.smali is stale: it does not start SecManagerRepair (run src/build.sh)"
assert "Lcom/samsung/android/server/util/SecUserSettings;->start(Landroid/content/Context;)V" in open(helper).read(), \
    "SecFirstBootDefaults.smali is stale: it does not start SecUserSettings (run src/build.sh)"
assert "Lcom/samsung/android/server/util/SecHmaMigration;->moveHmaList" in open(helper).read(), \
    "SecFirstBootDefaults.smali is stale: it does not run SecHmaMigration (run src/build.sh)"
assert "Lcom/samsung/android/server/util/SecHmaSwitch;->start(Landroid/content/Context;)V" in open(helper).read(), \
    "SecFirstBootDefaults.smali is stale: it does not start SecHmaSwitch (run src/build.sh)"
code = open(helper).read()
assert "->applyTransparency(Landroid/content/Context;)Z" in code and "/data/system/setup_defaults_v1.pending" in code, \
    "SecFirstBootDefaults.smali is stale: missing v1 retry (run src/build.sh)"
assert code.count("->record(IILjava/io/File;Z)V") == 2 and all(
    "/data/system/setup_defaults_v%d.pending" % n in code for n in (2, 3)), \
    "SecFirstBootDefaults.smali is stale: missing independent retries (run src/build.sh)"
for n in names:
    for old in glob.glob(root + "/smali*/com/samsung/android/server/util/" + glob.escape(n)):
        os.remove(old)
os.makedirs(dst, exist_ok=True)
for n in names:
    shutil.copyfile(os.path.join(src, n), os.path.join(dst, n))
print("  - %s -> %s" % (", ".join(names), os.path.relpath(dst, root)))
PYEOF
unset SERVICES
