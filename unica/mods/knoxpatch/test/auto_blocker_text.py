#!/usr/bin/env python3
"""Every language and region in which Auto Blocker has its download mode text gets ours (red on 9.3.248: en-US won)."""
import importlib.util
import sys
from pathlib import Path

spec = importlib.util.spec_from_file_location("abt", Path(__file__).resolve().parents[1] / "auto_blocker_text.py")
abt = importlib.util.module_from_spec(spec)
sys.dont_write_bytecode = True
spec.loader.exec_module(abt)

# the language folders of Rampart.apk on the S26 (17, S948BXXS4BZIG); aapt2's form
APP = [""] + ["-" + c for c in """ca da fa ga ha ja nb de ne bg ig tg th fi hi si vi sk tk uk el nl pl sl tl am en in ko ro yo
ar fr hr or sr b+sr+Latn tr as bs cs it lt hu ru lv sv iw sw en-rCA fr-rCA lo-rLA bn-rBD et-rEE ka-rGE ky-rKG my-rZG km-rKH
en-rPH en-rDI zh-rHK si-rLK mk-rMK ur-rPK sq-rAL hy-rAM my-rMM zh-rCN pa-rIN ta-rIN te-rIN ml-rIN bn-rIN kn-rIN mr-rIN gu-rIN
mn-rMN ne-rNP ckb-rIQ pt-rBR ckb-rIR gl-rES es-rES eu-rES is-rIS en-rUS es-rUS pt-rPT zh-rTW be-rBY ms-rMY az-rAZ kk-rKZ
uz-rUZ""".split()]

out = abt.files("x.apk", "S948", "37", "17", set(APP))
for suffix in APP:
    assert "res/values%s/strings.xml" % suffix in out, "no text for %s: the app's own promise is shown" % (suffix or "default")
for suffix, like in (("-en-rUS", ""), ("-es-rUS", "-es"), ("-es-rES", "-es"), ("-de", "-de"), ("-et-rEE", ""),
                     ("-b+sr+Latn", ""), ("-fr-rCA", ""), ("-ar", "-ar")):
    title, summary = abt.TEXTS[like]
    body = out["res/values%s/strings.xml" % suffix]
    assert body.count('"%s"' % title) == 1 and body.count('"%s"' % summary) == 2, suffix

# the reader of the app's languages: a stand-in aapt2 inside a stand-in apktool.jar
import os, subprocess, tempfile, zipfile
with tempfile.TemporaryDirectory() as tmp:
    jar = os.path.join(tmp, "apktool.jar")
    def read(rows):
        with zipfile.ZipFile(jar, "w") as z:
            z.writestr("prebuilt/linux/aapt2", "#!/bin/sh\ncat <<'X'\n" + rows + "\nX\n")
        return abt.languages("x.apk", jar)
    def rows(names, lines):
        return "\n".join("    resource 0x7f130065 string/%s\n%s" % (n, lines) for n in names)
    names = [abt.TITLE] + abt.SUMMARIES
    good = '      () "a"\n      (en-rUS) "b"\n      (b+sr+Latn) "c"\n    resource 0x7f130066 string/other\n      (xx) "d"'
    assert read(rows(names, good)) == {"", "-en-rUS", "-b+sr+Latn"}
    for bad in (rows(names[:2], good), rows(names, '      (en-rUS) "b"'), rows(names, '      () "a"\n      (en,night) "b"')):
        try:
            read(bad)
        except SystemExit:
            continue
        raise AssertionError("accepted: " + bad)
print("auto_blocker_text: ok, %d languages" % len(APP))
