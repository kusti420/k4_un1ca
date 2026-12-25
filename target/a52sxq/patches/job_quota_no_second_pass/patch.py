#!/usr/bin/env python3
"""QuotaController.UidConstraintUpdater: only an expedited job can be out of expedited quota. Usage: patch.py <decoded services.jar>"""
import glob
import re
import sys

C = "Lcom/android/server/job/controllers/"
hits = glob.glob(sys.argv[1] + "/smali*/com/android/server/job/controllers/QuotaController$UidConstraintUpdater.smali")
assert len(hits) == 1, "UidConstraintUpdater: %d" % len(hits)
s = open(hits[0]).read()
if ":k4_ej_ok" in s:
    print("  - already patched")
    sys.exit(0)
G = r"\n(?:[ \t]*(?:\.line \d+)?\n)*"  # blank lines and line numbers between two instructions
# v1 = job, v5 = "expedited and within the expedited quota"; v5 has no reader after this branch
pattern = (r"(    iget v1, v1, " + re.escape(C) + r"JobStatus;->standbyBucket:I" + G + r"    if-eqz v5, :cond_\w+\n)")
new = """    if-nez v5, :k4_ej_ok

    invoke-virtual {v1}, """ + C + """JobStatus;->isRequestedExpeditedJob()Z

    move-result v5

    if-nez v5, :k4_ej_out

    const/4 v5, 0x1

    goto :k4_ej_ok

    :k4_ej_out
    const/4 v5, 0x0

    :k4_ej_ok
"""
parts = re.split(pattern, s)
assert len(parts) == 3, "branch: %d" % (len(parts) // 2)
assert not re.search(r"\bv5\b", parts[2].split(".end method")[0]), "v5 is read later"
assert s.count("->isWithinEJQuotaLocked(") == 1 and re.search(r"\bv5\b", parts[0]), "v5 is not the expedited answer"
open(hits[0], "w").write(parts[0] + new + parts[1] + parts[2])
print("  - job quota: one pass over an app's jobs per state change")
