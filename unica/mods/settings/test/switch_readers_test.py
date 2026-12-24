#!/usr/bin/env python3
"""switch_readers.py on small made-up trees: it must pass a good switch and name each kind of dead one."""
import os
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from switch_readers import check  # noqa: E402

PUT = """.method public setChecked(Z)Z
    const-string v0, "%s"
    invoke-static {p0, v0, p1}, Landroid/provider/Settings$%s;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
.end method
"""
GET = """    const-string v1, "%s"
    const/4 v2, 0x0
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$%s;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
"""
SET = """.method public setChecked(Z)Z
    const-string v0, "persist.sys.demo"
    invoke-static {v0, p1}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
.end method
"""
LABEL = PUT.replace("    invoke", "    :cond_0\n    invoke")


def run(writer, reader="", rc="", row=""):
    with tempfile.TemporaryDirectory() as d:
        apk = d + "/a/system/priv-app/SecSettings/SecSettings.apk"
        for path, text in ((apk + "/smali/com/samsung/android/settings/extended/Demo.smali", writer),
                           (apk + "/res/xml/demo.xml", row),
                           (d + "/a/system/framework/services.jar/smali/Reader.smali", reader),
                           (d + "/w/system/etc/init/demo.rc", rc)):
            os.makedirs(os.path.dirname(path), exist_ok=True)
            with open(path, "w") as f:
                f.write(text)
        return check(d + "/a", d + "/w")


ROW = '<SecSwitchPreference android:key="demo_row" settings:controller="com.samsung.android.settings.extended.ui.Demo" />'
sw = PUT % ("sec_ext_demo", "System")
cases = [
    ("read from the same table", run(sw, GET % ("sec_ext_demo", "System")), 0, []),
    ("no reader", run(sw), 1, []),
    ("reader of a longer name only", run(sw, GET % ("sec_ext_demo_list", "System")), 1, []),
    ("read from another table", run(sw, GET % ("sec_ext_demo", "Global")), 1, []),
    ("property read by init", run(SET, rc="on property:persist.sys.demo=true\n"), 0, []),
    ("property only in a comment", run(SET, rc="# persist.sys.demo\n"), 1, []),
    ("row key without a reader", run(LABEL % ("text", "System"), row=ROW), 1, ["Demo"]),
    ("name from another branch is reported as unknown", run(sw + LABEL % ("text", "System"),
                                                             GET % ("sec_ext_demo", "System")), 0, ["Demo"]),
    ("table name without a reader", run(LABEL % ("k4_demo", "System")), 1, ["Demo"]),
    ("nothing to look at", run(""), 1, []),
]
bad = 0
for name, (problems, blind, _), want, unknown in cases:
    ok = len(problems) == want and blind == unknown
    bad += not ok
    print(("ok   " if ok else "FAIL ") + name + ("" if ok else ": %s %s" % (problems, blind)))
sys.exit(1 if bad else 0)
