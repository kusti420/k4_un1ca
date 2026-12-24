#!/usr/bin/env python3
"""Who receives a copy of every touch from Samsung's input service, read from a dumpstate or
`dumpsys SemInputDeviceManagerService`. Exit 1 if a diagnostics collector (package .taas.) does.
usage: touch_listeners.py DUMP   |   --selftest"""
import sys

def listeners(lines):
    """None: the dispatcher is not in this dump."""
    out, state = None, 0
    for l in lines:
        s = l.strip()
        if s == "dumping SemInputMotionEventDispatcher": out, state = [], 1
        elif state and (s.startswith(("dumping ", "DUMP OF SERVICE")) or s == "end"): break
        elif state and s == "- registered listeners": state = 2
        elif state == 2 and s: out.append(s)
    return out

def judge(lines):
    found = listeners(lines)
    if found is None: return 2, "NOT CHECKED: no SemInputMotionEventDispatcher in the dump"
    bad = [x for x in found if ".taas." in x]
    if bad: return 1, "every touch is copied to diagnostics: " + ", ".join(bad)
    return 0, "ok, listeners: " + (", ".join(found) or "none")

def selftest():
    head = ["dumping SemInputMotionEventDispatcher", "- Looper (x)", "- registered listeners"]
    tail = ["", "dumping SemInputMotionHelper", "  a.taas.B@1"]
    assert judge(head + ["  com.samsung.android.hardware.secinputdev.taas.ExternalApi$5@d964234"] + tail)[0] == 1
    assert judge(head + ["  com.samsung.Other@1"] + tail)[0] == 0
    assert judge(head + tail)[0] == 0
    assert judge(tail)[0] == 2
    print("ok")

if __name__ == "__main__":
    if sys.argv[1:] == ["--selftest"]: selftest(); sys.exit()
    if len(sys.argv) != 2: sys.exit(__doc__)
    code, text = judge(open(sys.argv[1], errors="replace"))
    print(text); sys.exit(code)
