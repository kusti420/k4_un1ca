#!/usr/bin/env python3
"""merge_values.py MODULE_XML DECODED_XML: put our resource lines before </resources>, byte for byte.

This went through a shell and a sed command before, which dropped the backslash of \\' (9.3.240: the build stopped at a
French text). With --check FILE... it reports texts aapt2 refuses because of an unescaped apostrophe.
"""
import re
import sys


def refused(path):
    text = open(path, encoding="utf-8").read()
    for m in re.finditer(r"<(string|item)\b[^>]*>(.*?)</\1>", text, re.S):
        body = re.sub(r"<[^>]+>", "", m[2]).replace("&apos;", "'").replace("&quot;", '"')
        body = re.sub(r'"[^"]*"', "", re.sub(r"\\.", "", body, flags=re.S), flags=re.S)
        if "'" in body:
            yield text[:m.start()].count("\n") + 1, m[0]


def check(paths):
    hits = [(p, line, s) for p in paths for line, s in refused(p)]
    for p, line, s in hits:
        print(f"{p}:{line}: unescaped apostrophe: {s[:120]}")
    return len(hits)


def merge(src, dest):
    ours = [l for l in open(src, encoding="utf-8").read().splitlines() if "?xml" not in l and "resources>" not in l]
    text = open(dest, encoding="utf-8").read()
    if text.count("</resources>") != 1:
        sys.exit(f"{dest}: expected one </resources>")
    head, tail = text.split("</resources>")
    open(dest, "w", encoding="utf-8").write(head + "".join(l + "\n" for l in ours) + "</resources>" + tail)


if sys.argv[1] == "--check":
    sys.exit(1 if check(sys.argv[2:]) else 0)
merge(sys.argv[1], sys.argv[2])
if check([sys.argv[2]]):
    sys.exit(1)
