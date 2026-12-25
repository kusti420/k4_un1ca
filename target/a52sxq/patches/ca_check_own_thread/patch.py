#!/usr/bin/env python3
"""SystemUI's CA certificate check: get KeyChain's connection on android.bg, not on the main thread.
Usage: patch.py <decoded SystemUI.apk> <decoded framework.jar>"""
import glob
import re
import sys

KC = "Landroid/security/KeyChain;"
RET = "Landroid/security/KeyChain$KeyChainConnection;"
OLD = KC + "->bindAsUser(Landroid/content/Context;Landroid/os/UserHandle;)" + RET
NEW = KC + "->bindAsUser(Landroid/content/Context;Landroid/os/Handler;Landroid/os/UserHandle;)" + RET
BG = "Lcom/android/internal/os/BackgroundThread;"
ui, fw = sys.argv[1:3]


def one(root, path):
    hits = glob.glob(root + "/smali*/" + path)
    assert len(hits) == 1, "%s: %d" % (path, len(hits))
    return open(hits[0]).read()


# both must exist in this framework, or SystemUI would crash
keychain = one(fw, "android/security/KeyChain.smali")
assert re.search(r"^\.method public static .*\b" + re.escape(NEW.split("->")[1]) + "$", keychain, re.M), "KeyChain: no bindAsUser with a Handler"
assert re.search(r"^\.method public static .*\bgetHandler\(\)Landroid/os/Handler;$",
                 one(fw, "com/android/internal/os/BackgroundThread.smali"), re.M), "BackgroundThread.getHandler"

files = glob.glob(ui + "/smali*/com/android/systemui/statusbar/policy/SecurityControllerImpl*.smali")
hits = [f for f in files if OLD in open(f).read() or NEW in open(f).read()]
assert len(hits) == 1, "certificate check: %d" % len(hits)
s = open(hits[0]).read()
if NEW in s:
    assert OLD not in s and s.count(BG + "->getHandler()") == 1, "half patched"
    print("  - already on android.bg")
    sys.exit(0)

call = re.findall(r"^    invoke-static \{(v\d+), (v\d+)\}, " + re.escape(OLD) + r"\n", s, re.M)
assert len(call) == 1, "bindAsUser calls: %d" % len(call)
ctx, user = call[0]
line = "    invoke-static {%s, %s}, %s\n" % (ctx, user, OLD)
before, after = s.split(line)
body = before[before.rindex(".method "):]
assert body.startswith(".method public final run()V\n"), "not the background job"
rest = after[:after.index(".end method")]
# a register that nothing has set yet and that is set again before it is read
free = None
for n in range(16):
    v = "v%d" % n
    if n >= int(re.search(r"\.locals (\d+)", body)[1]) or re.search(r"\b" + v + r"\b", body):
        continue
    use = re.search(r"^[^\n]*\b" + v + r"\b[^\n]*$", rest, re.M)
    if use and re.match(r"\s*new-instance " + v + ", ", use[0]):
        free = v
        break
assert free, "no free register"
s = before + """    invoke-static {}, %s->getHandler()Landroid/os/Handler;

    move-result-object %s

    invoke-static {%s, %s, %s}, %s
""" % (BG, free, ctx, free, user, NEW) + after
open(hits[0], "w").write(s)
print("  - KeyChain's connection arrives on android.bg")
