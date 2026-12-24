#!/usr/bin/env python3
"""ShortcutService: pass the stored time of the last scan again. Usage: patch.py <decoded services.jar>"""
import glob
import re
import sys

SS = "Lcom/android/server/pm/ShortcutService;"
SU = "Lcom/android/server/pm/ShortcutUser;"
SCAN = "rescanUpdatedPackagesLocked"
hits = glob.glob(sys.argv[1] + "/smali*/com/android/server/pm/ShortcutService.smali")
assert len(hits) == 1, "ShortcutService: %d" % len(hits)
s = open(hits[0]).read()
if SCAN + "(IJ)V" in s:
    print("  - already uses the stored time")
    sys.exit(0)


def method(head):
    m = re.findall(r"^" + re.escape(head) + r"\n.*?^\.end method\n", s, re.M | re.S)
    assert len(m) == 1, "%s: %d" % (head, len(m))
    return m[0]


def sub(text, pattern, new, count=1):
    text, n = re.subn(pattern, new, text)
    assert n == count, "%s: %d" % (pattern, n)
    return text


old = method(".method public final " + SCAN + "(I)V")
check = method(".method public checkPackageChanges(I)V")
call = "    invoke-virtual {p0, p1}, " + SS + "->" + SCAN + "(I)V\n"
# checkPackageChanges() and the two restores
assert check.count(call) == 1 and s.count("->" + SCAN + "(I)V") == 3, "callers of " + SCAN
loc = int(re.search(r"\.locals (\d+)", old)[1])
assert loc + 4 <= 16, "p2 out of reach: %d" % loc

G = r"\n(?:[ \t]*(?:\.line \d+)?\n)*"  # blank lines and line numbers between two instructions
new = old.replace(SCAN + "(I)V", SCAN + "(IJ)V", 1)
new = sub(new, r"(?P<a>iget-wide (?P<t>v\d+), v\d+, Landroid/content/pm/PackageInfo;->lastUpdateTime:J" + G
          + r")    const-wide/16 (?P<z>v\d+), 0x0" + G + r"    cmp-long (?P=t), (?P=t), (?P=z)\n",
          r"\g<a>    cmp-long \g<t>, \g<t>, p2\n")
new = sub(new, r"Landroid/os/Build;->FINGERPRINT:", "Landroid/content/pm/PackagePartitions;->FINGERPRINT:", 2)
# the constant went away: nothing else may have used it
z = re.search(r"const-wide/16 (v\d+), 0x0", old)[1]
assert not re.search(r"\b" + z + r"\b", new), z + " is still used"

full = f""".method public final {SCAN}(I)V
    .locals 2

    const-wide/16 v0, 0x0

    invoke-virtual {{p0, p1, v0, v1}}, {SS}->{SCAN}(IJ)V

    return-void
.end method
"""
changed = f""".method public final rescanChangedPackagesLocked(I)V
    .locals 2

    invoke-virtual {{p0, p1}}, {SS}->getUserShortcutsLocked(I){SU}

    move-result-object v0

    iget-wide v0, v0, {SU}->mLastAppScanTime:J

    invoke-virtual {{p0, p1, v0, v1}}, {SS}->{SCAN}(IJ)V

    return-void
.end method
"""
start = check.replace(call, call.replace(SCAN, "rescanChangedPackagesLocked"), 1)
assert s.count(old) == 1 and s.count(check) == 1 and start != check
s = s.replace(old, new + "\n" + full + "\n" + changed, 1)
s = s.replace(check, start, 1)
open(hits[0], "w").write(s)
print("  - only apps updated since the last scan are read at start")
