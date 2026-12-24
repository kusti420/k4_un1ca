import glob, sys
C = "Lcom/android/server/ssrm/DynamicLoadDetector;"
hits = glob.glob(sys.argv[1] + "/smali*/com/android/server/ssrm/DynamicLoadDetector.smali")
assert len(hits) == 1, "DynamicLoadDetector: %d" % len(hits)
text = open(hits[0]).read()
sig = ".method updateMonitoringState()V\n"
assert text.count(sig) == 1, "updateMonitoringState"
i = text.index(sig)
j = text.index(".end method", i)
m = text[i:j]
start = "    invoke-virtual {p0}, " + C + "->startNativeMonitoring()V\n"
gate = "    iget-boolean v0, p0, " + C + "->isScreenOn:Z\n\n    if-eqz v0, :k4_screen_off\n\n"
if gate in m:
    print("  - already patched")
    sys.exit(0)
assert m.count(start) == 1 and text.count(".field") and text.count(" isScreenOn:Z") == 1, "unexpected monitor code"
m = m.replace(start, gate + start + "\n    :k4_screen_off\n")
open(hits[0], "w").write(text[:i] + m + text[j:])
print("  - load monitor starts only with the screen on")
