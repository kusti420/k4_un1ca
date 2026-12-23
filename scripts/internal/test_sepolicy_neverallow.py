#!/usr/bin/env python3
"""sepolicy_neverallow.py on a small policy: our rules, our attribute members, stock violations, empty inputs."""
import os
import pathlib
import shutil
import subprocess
import sys
import tempfile

HERE = pathlib.Path(__file__).resolve().parent
SECILC = os.environ.get("SECILC") or shutil.which("secilc") or os.path.expanduser("~/.local/share/oneui9-tools/secilc")
if not os.access(SECILC, os.X_OK):
    sys.exit("secilc not found (set SECILC)")

STOCK = """(class file (read write))
(classorder (file))
(sid kernel)
(sidorder (kernel))
(sensitivity s0)
(sensitivityorder (s0))
(level low (s0))
(levelrange range ((s0) (s0)))
(user u)
(role r)
(userrole u r)
(userlevel u low)
(userrange u range)
(type kernel)
(type app)
(type updater)
(type vendor)
(type secret)
(type public_file)
(roletype r kernel)
(roletype r app)
(roletype r updater)
(roletype r vendor)
(roletype r secret)
(roletype r public_file)
(sidcontext kernel (u r kernel range))
(typeattribute update_common)
(typeattributeset update_common (updater ))
(typeattribute apps)
(typeattributeset apps (app vendor ))
(allow update_common secret (file (read)))
(allow vendor public_file (file (read)))
(neverallow apps secret (file (read)))
(neverallow apps public_file (file (read)))
"""
fails = 0


def run(rom, reviewed="", stock=STOCK, exact=()):
    with tempfile.TemporaryDirectory() as t:
        t = pathlib.Path(t)
        (t / "fw").mkdir()
        (t / "base").mkdir()
        if stock:
            (t / "fw/plat.cil").write_text(stock)
        (t / "plat.cil").write_text(rom)
        (t / "list").write_text(reviewed)
        tool = [sys.executable, "-I", str(HERE / "sepolicy_neverallow.py")]

        def compile_(src, out):
            with open(str(out) + ".log", "w") as log:
                return subprocess.run([SECILC, "-v", "-v", "-v", "-m", "-M", "true", "-G", "-c", "30", str(src), "-o",
                                       str(out), "-f", os.devnull], stdout=log, stderr=log).returncode
        p = subprocess.run(tool + ["baseline", str(t / "base"), str(t / "fw"), str(t / "plat.cil")],
                           capture_output=True, text=True)
        if p.returncode:
            return p.returncode, p.stdout + p.stderr
        compile_(t / "base/00.cil", t / "base/never")
        if compile_(t / "plat.cil", t / "never") == 0:
            return 0, "no violation"
        p = subprocess.run(tool + ["check", str(t / "never.log"), str(t / "list"), str(t / "fw"),
                                   str(t / "base/never.log"), str(t / "base/never"), *exact], capture_output=True, text=True)
        return p.returncode, p.stdout + p.stderr


def case(name, want, text, *a, **k):
    global fails
    rc, out = run(*a, **k)
    ok = (rc != 0) == want and text in out
    fails += not ok
    print("%s %s" % ("PASS" if ok else "FAIL", name) + ("" if ok else "\nrc=%s\n%s" % (rc, out)))
    return out


MEMBER = STOCK.replace("update_common (updater ", "update_common (app updater ")
CLEAN = STOCK.replace("(allow vendor public_file (file (read)))\n", "")
case("stock as it is: its own violation is only counted", False, "1 stock rules violate (not ours), 0 reviewed exceptions, 0 new", STOCK)
case("a violating rule of ours fails", True, "NEW (allow app secret", STOCK + "(allow app secret (file (read)))\n")
case("a harmless rule of ours passes", False, " 0 new", STOCK + "(allow app kernel (file (read)))\n")
out = case("an app type put into the updater's attribute fails", True, "NEW (allow update_common secret", MEMBER)
key = next((x[4:].split(" (stock rule")[0] for x in out.split("\n") if x.startswith("NEW ")), "none")
case("and passes once reviewed", False, "1 reviewed exceptions, 0 new", MEMBER, key + " ; test\n")
STALE = "(allow app secret (file (write))) ; gone\n"
case("a reviewed rule that is gone only warns", False, "WARNING: reviewed rule no longer violates", STOCK, STALE)
case("and fails when the list must be exact", True, "STALE: reviewed rule no longer violates", STOCK, STALE, exact=["exact"])
case("an exact list that matches passes", False, "1 reviewed exceptions, 0 new", MEMBER, key + " ; test\n", exact=["exact"])
case("a reviewed entry without a reason fails", True, "needs", MEMBER, key + "\n")
case("a membership fails too when stock has no violation at all", True, "NEW (allow update_common secret",
     CLEAN.replace("update_common (updater ", "update_common (app updater "), stock=CLEAN)
case("no stock policy to compare with fails", True, "cannot tell", STOCK, stock="")
print("%s sepolicy_neverallow: %d failed" % ("FAIL" if fails else "PASS", fails))
sys.exit(1 if fails else 0)
