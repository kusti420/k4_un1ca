#!/usr/bin/env python3
"""A file our uid system code shares by URI must be readable by the receiver (#11010, a 0 B file).

UriGrantsManagerService refuses URI grants from uid system unless the provider carries One UI's
meta-data exemption. So every provider we declare that hands out grants needs it, stays unexported,
and every place in our code that shares a file names one of those providers. Read from the sources,
including manifest text that a patch injects; providers inside prebuilt APKs are not seen.
"""
import re
import sys
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[2]
EXEMPT = "com.samsung.android.exempt.GRANT_URI_PERMISSION"
# class that shares a file -> authority of the provider it shares through (both hosts are uid system)
SHARES = {
    "NetLogActivity": "org.ichthys.abyss.netlog",
    "K4DiagnosticsActivity": "com.android.settings.k4reports",
}
# <provider .../> or <provider ...>...</provider>; attribute values may not contain '<' or '>'
PROVIDER = re.compile(r"<provider\b[^<>]*?(?:/>|>.*?</provider>)", re.S)
SENDS = re.compile(r"EXTRA_STREAM|android\.intent\.extra\.STREAM|getUriForFile")


def attr(tag, name):
    m = re.search(r'\bandroid:%s="([^"]*)"' % name, tag)
    return m.group(1) if m else None


def sources():
    out = subprocess.run(["git", "-C", str(ROOT), "ls-files", "-z", "target", "unica", "platform"],
                         capture_output=True, text=True, check=True).stdout
    for f in filter(None, out.split("\0")):
        p = ROOT / f
        if "/test/" in f or p.suffix not in (".xml", ".py", ".sh", ".patch", ".smalipatch", ".java", ".smali"):
            continue
        text = p.read_text(errors="replace")
        if p.suffix in (".patch", ".smalipatch"):
            text = "\n".join(l[1:] for l in text.splitlines() if l.startswith("+") and not l.startswith("+++"))
        yield f, p, text


def main():
    bad, providers, shares = [], {}, {}
    for f, p, text in sources():
        text = re.sub(r"<!--.*?-->", "", text, flags=re.S)
        for block in PROVIDER.findall(text):
            head = block[:block.index(">") + 1]
            if attr(head, "grantUriPermissions") != "true":
                continue
            authority = attr(head, "authorities") or "?"
            constant = re.fullmatch(r"\{(\w+)\}", authority)
            if constant:  # an f-string in a patch script
                value = re.search(r"(?m)^%s\s*=\s*'([^']*)'" % constant.group(1), text)
                authority = value.group(1) if value else authority
            metas = [m for m in re.findall(r"<meta-data\b[^<>]*>", block) if attr(m, "name") == EXEMPT]
            if len(metas) != 1 or attr(metas[0], "value") != "true":
                bad.append(f"{f}: provider {authority} grants URIs without {EXEMPT}=true")
            if attr(head, "exported") != "false":
                bad.append(f"{f}: provider {authority} with the exemption must be exported=false")
            providers[authority] = f
        if p.suffix in (".java", ".smali", ".patch", ".smalipatch", ".sh") and SENDS.search(text):
            shares.setdefault(p.stem.split("$")[0], f)
    for name, f in sorted(shares.items()):
        if name not in SHARES:
            bad.append(f"{f}: shares a file by URI; add its class and provider authority to SHARES in this test")
    for name, authority in SHARES.items():
        if name not in shares:
            bad.append(f"SHARES names {name}, which no longer shares a file (or was not scanned)")
        if authority not in providers:
            bad.append(f"{name}: no provider declaration found for {authority}")
    for line in bad:
        print("FAIL " + line)
    if not bad:
        print(f"uri share: {len(providers)} granting providers, {len(shares)} sharing classes, all exempted and unexported")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
