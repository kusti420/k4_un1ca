# See module.prop. Let the DNS check thread handle its already posted "close all sockets" message before it ends.
DECODE_APK "system" "system/framework/semwifi-service.jar"
python3 - "$APKTOOL_DIR/system/framework/semwifi-service.jar" << 'PYEOF' || ABORT "wifi_dns_pinger_sockets: failed to patch DnsThread"
import glob, re, sys
hits = glob.glob(sys.argv[1] + "/smali*/com/samsung/android/server/wifi/wcm/DnsThread.smali")
assert len(hits) == 1, "DnsThread.smali: %d" % len(hits)
s = open(hits[0]).read()
m = re.search(r"^\.method public run\(\)V\n.*?^\.end method\n", s, re.M | re.S)
assert m, "DnsThread.run() not found"
body = m.group(0)
call = "Landroid/os/HandlerThread;->%s()Z"
finish = body.count("DnsThread$DnsPingerHandler;->finish()V")
old, new = body.count(call % "quit"), body.count(call % "quitSafely")
assert finish > 0, "DnsPingerHandler.finish() is not called in run()"
if (old, new) == (0, finish):
    print("semwifi-service.jar: DnsThread already ends with quitSafely()")
    sys.exit(0)
assert (old, new) == (finish, 0), "finish %d, quit %d, quitSafely %d" % (finish, old, new)
body = body.replace(call % "quit", call % "quitSafely")
open(hits[0], "w").write(s[:m.start()] + body + s[m.end():])
PYEOF
LOG "- Wi-Fi monitor: DNS check sockets are closed when the check ends"
