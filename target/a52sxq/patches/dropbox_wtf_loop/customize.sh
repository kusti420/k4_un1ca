# See module.prop.
SERVICES="system/framework/services.jar"
DECODE_APK "system" "$SERVICES" || ABORT "Failed to decode $SERVICES"
LOG "- Stopping the WTF loop before DropBox is published"
python3 - "$APKTOOL_DIR/system/${SERVICES//system\//}" << 'PYEOF' || ABORT "Failed to apply dropbox_wtf_loop"
import glob, re, sys
hits = glob.glob(sys.argv[1] + "/smali*/com/android/server/am/ActivityManagerService.smali")
assert len(hits) == 1, "ActivityManagerService: %d" % len(hits)
s = open(hits[0]).read()
heads = list(re.finditer(r"^\.method public final addErrorToDropBox\([^\n]*\)V\n    \.locals (\d+)\n\n", s, re.M))
assert len(heads) == 1, "addErrorToDropBox: %d" % len(heads)
assert int(heads[0].group(1)) >= 1, "addErrorToDropBox has no local register"
guard = ("    const-string v0, \"dropbox\"\n\n"
         "    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;\n\n"
         "    move-result-object v0\n\n"
         "    if-nez v0, :sec_dropbox_published\n\n"
         "    return-void\n\n"
         "    :sec_dropbox_published\n")
end = heads[0].end()
if not s[end:].startswith(guard):
    open(hits[0], "w").write(s[:end] + guard + s[end:])
    print("  - addErrorToDropBox returns while DropBox is not published")
else:
    print("  - addErrorToDropBox already guarded")
PYEOF
