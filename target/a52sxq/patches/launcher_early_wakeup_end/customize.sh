# One UI Home: apply the transaction that carries setEarlyWakeupEnd (see module.prop).
#
# Stock onAnimationEnd: [set the layer, apply()] ; transaction.setEarlyWakeupEnd(info) ; return. The last apply() came
# before it, so the end request was never sent. The start request goes out with the first animation frame.
DECODE_APK "system" "system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk"
python3 - "$APKTOOL_DIR/system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk" << 'PYEOF' || ABORT "Failed to send the launcher early wakeup end"
import glob, re, sys

A = sys.argv[1]
TX = "Lcom/android/systemui/shared/launcher/ScTransactionCompat;"
SITE = re.compile(r"^    invoke-virtual \{(\w+), \w+\}, " + re.escape(TX) + r"->setEarlyWakeupEnd\([^\n]*\n", re.M)
START = TX + "->setEarlyWakeupStart("

ends, starts = [], []
for f in glob.glob(A + "/smali*/**/*.smali", recursive=True):
    s = open(f).read()
    if SITE.search(s):
        ends.append((f, s))
    starts += [f] * s.count(START)
# one animation starts it and the same animation ends it; anything else needs a new look
assert len(ends) == 1 and len(starts) == 1, "early wakeup sites: %d end, %d start" % (len(ends), len(starts))
f, s = ends[0]
assert "/LeashUpdater$leashOverLayBlurAnimation$" in f and "/LeashUpdater$leashOverLayBlurAnimation$" in starts[0], f
sites = SITE.findall(s)
assert len(sites) == 1, "%d end calls in %s" % (len(sites), f)
APPLY = "    invoke-virtual {%s}, %s->apply()V\n" % (sites[0], TX)
m = SITE.search(s)
if s[m.end():].lstrip("\n").startswith(APPLY):
    sys.exit(0)
body = s[m.end():s.index(".end method", m.end())]
assert "apply()V" not in body, "the end request is already sent"
open(f, "w").write(s[:m.end()] + "\n" + APPLY + s[m.end():])
PYEOF
