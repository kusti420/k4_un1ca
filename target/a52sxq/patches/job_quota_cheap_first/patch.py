#!/usr/bin/env python3
"""QuotaController: look at our own set or bucket before asking PlatformCompat. Usage: patch.py <decoded services.jar>"""
import glob
import re
import sys

Q = "Lcom/android/server/job/controllers/QuotaController;"
J = "Lcom/android/server/job/controllers/JobStatus;"
hits = glob.glob(sys.argv[1] + "/smali*/com/android/server/job/controllers/QuotaController.smali")
assert len(hits) == 1, "QuotaController: %d" % len(hits)
s = open(hits[0]).read()
G = r"\n(?:[ \t]*(?:\.line \d+)?\n)*"  # blank lines and line numbers between two instructions


def method(head):
    m = re.findall(r"^" + re.escape(head) + r"\n.*?^\.end method\n", s, re.M | re.S)
    assert len(m) == 1, "%s: %d" % (head, len(m))
    return m[0]


def sub(text, pattern, new):
    text, n = re.subn(pattern, new, text)
    assert n == 1, "%s: %d" % (pattern, n)
    return text


top = method(".method public final isTopStartedJobLocked(" + J + ")Z")
allowed = method(".method public final getAllowedTimePerPeriodMsLocked(IILjava/lang/String;)J")
if ":k4_ask" in top:
    print("  - already patched")
    sys.exit(0)

# enabled(uid) && set.contains(job)  ->  set.contains(job) && enabled(uid)
contains = (r"    iget-object p0, p0, " + re.escape(Q) + r"->mTopStartedJobs:Landroid/util/ArraySet;" + G
            + r"    invoke-virtual \{p0, p1\}, Landroid/util/ArraySet;->contains\(Ljava/lang/Object;\)Z" + G
            + r"    move-result p0" + G + r"    return p0\n")
new_top = sub(top, contains, "    const/4 p0, 0x1\n\n    return p0\n")
new_top = sub(new_top, r"(    \.locals 4\n)", r"""\1
    iget-object v0, p0, """ + Q + """->mTopStartedJobs:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :k4_ask

    return v0

    :k4_ask
""")
assert "->isChangeEnabledByUid(JI)Z" in new_top

# !overridden() && bucket == EXEMPTED && ...  ->  bucket == EXEMPTED && !overridden() && ...
ask = (r"(    invoke-virtual \{p0\}, " + re.escape(Q) + r"->isCompatOverridedForQuotaConstantAdjustment\(\)Z" + G
       + r"    move-result v2" + G + r"    if-nez v2, (:cond_\w+)\n)")
bucket = r"(" + G[2:] + r"    const/4 v2, 0x6" + G + r"    if-ne p2, v2, (:cond_\w+)\n)"
m = re.findall(ask + bucket, allowed)
assert len(m) == 1 and m[0][1] == m[0][3], "getAllowedTimePerPeriodMsLocked: %d" % len(m)
new_allowed = sub(allowed, ask + bucket, lambda x: x[3].lstrip("\n") + "\n" + x[1])

for old, new in ((top, new_top), (allowed, new_allowed)):
    assert s.count(old) == 1
    s = s.replace(old, new)
open(hits[0], "w").write(s)
print("  - job quota: own list and bucket before the compatibility service")
