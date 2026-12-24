"""patch.py jar DECODED_SERVICES_JAR HELPER_SMALI | patch.py xml VRAMDISKD_XML APP_PROCESS32. See module.prop."""
import glob, os, re, shutil, sys

HELPER = "Lcom/samsung/android/server/util/SecPinInUse;->inUse(Ljava/lang/String;)Z"


def jar(root, helper):
    hits = glob.glob(root + "/smali*/com/android/server/am/VramdiskMlockManager.smali")
    assert len(hits) == 1, "VramdiskMlockManager: %d" % len(hits)
    s = open(hits[0]).read()
    m = re.search(r"^\.method public final mlockAllFiles\(Z\)V\n.*?^\.end method\n", s, re.M | re.S)
    assert m, "mlockAllFiles(Z)V not found"
    body = m.group(0)
    if HELPER not in body:
        # the file exists; v2 = its path, v3 is overwritten next, :cond_2 = next file
        pin = re.compile(r"(    :cond_3\n(?:    \.line \d+\n|\n)*)(    const/4 v3, 0x0\n(?:    \.line \d+\n|\n)*"
                         r"    const-wide/32 v4, 0x7fffffff\n(?:    \.line \d+\n|\n)*"
                         r"    invoke-static \{v2, v4, v5, v3\}, Lcom/android/server/pinner/PinnerService;->pinFileInternal\()")
        new, n = pin.subn(lambda k: k.group(1) + "    invoke-static {v2}, " + HELPER + "\n\n    move-result v3\n\n"
                          "    if-eqz v3, :cond_2\n\n" + k.group(2), body)
        assert n == 1, "pin call: %d" % n
        assert re.search(r":cond_2\n(?:    \.line \d+\n|\n)*    :goto_0\n(?:    \.line \d+\n|\n)*"
                         r"    invoke-interface \{v1\}, Ljava/util/Iterator;->hasNext", body), ":cond_2 is not the loop head"
        open(hits[0], "w").write(s[:m.start()] + new + s[m.end():])
    d = os.path.join(hits[0][:hits[0].index("/com/android/")], "com/samsung/android/server/util")
    os.makedirs(d, exist_ok=True)
    shutil.copyfile(helper, d + "/SecPinInUse.smali")


def xml(path, app32):
    s = open(path).read()
    assert "<boot_file>/system/framework/services.jar</boot_file>" in s, "not the pin list"
    line = "<boot_file>/system/lib/libhwui.so</boot_file>\n"
    if os.path.lexists(app32):
        return
    assert s.count(line) <= 1, "libhwui.so listed twice"
    open(path, "w").write(s.replace(line, ""))
    assert "lib/libhwui.so" not in open(path).read(), "32-bit libhwui.so still listed"


{"jar": jar, "xml": xml}[sys.argv[1]](*sys.argv[2:])
