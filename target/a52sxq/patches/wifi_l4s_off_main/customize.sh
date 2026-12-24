# See module.prop.
JAR="system/framework/semwifi-service.jar"
DECODE_APK "system" "$JAR" || ABORT "Failed to decode $JAR"
LOG "- Moving the Wi-Fi L4S handler off the system_server main thread"
python3 - "$APKTOOL_DIR/system/${JAR//system\//}" << 'PYEOF' || ABORT "Failed to apply wifi_l4s_off_main"
import glob, re, sys
hits = glob.glob(sys.argv[1] + "/smali*/com/samsung/android/server/wifi/SemL4sController.smali")
if not hits:
    print("  - no SemL4sController in this firmware, nothing to move")
    sys.exit(0)
assert len(hits) == 1, "SemL4sController: %d" % len(hits)
s = open(hits[0]).read()
HANDLER = "Lcom/samsung/android/server/wifi/SemL4sController$3;"
body = ("    new-instance v0, " + HANDLER + "\n\n"
        "    invoke-direct {v0, p0, p1}, " + HANDLER + "-><init>"
        "(Lcom/samsung/android/server/wifi/SemL4sController;Landroid/os/Looper;)V\n\n"
        "    return-object v0\n")
own = ("    new-instance v0, Landroid/os/HandlerThread;\n\n"
       "    const-string v1, \"SemL4sController\"\n\n"
       "    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V\n\n"
       "    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V\n\n"
       "    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;\n\n"
       "    move-result-object p1\n\n")
m = list(re.finditer(r"^(\.method public final makeMainHandler\(Landroid/os/Looper;\)Landroid/os/Handler;\n)"
                     r"    \.locals (\d+)\n\n(.*?)^\.end method$", s, re.M | re.S))
assert len(m) == 1, "makeMainHandler: %d" % len(m)
got = re.sub(r"(?m)^    \.line \d+\n", "", m[0][3])
if got == own + body:
    print("  - already on its own thread")
    sys.exit(0)
assert got == body, "makeMainHandler changed:\n" + got
# One call, from the constructor: a second caller would start a second thread.
assert s.count("->makeMainHandler(Landroid/os/Looper;)") == 1, "makeMainHandler callers"
s = s[:m[0].start()] + m[0][1] + "    .locals 2\n\n" + own + body + ".end method" + s[m[0].end():]
open(hits[0], "w").write(s)
print("  - SemL4sController handler has its own thread")
PYEOF
