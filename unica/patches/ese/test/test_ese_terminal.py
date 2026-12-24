#!/usr/bin/env python3
"""Follows supportEse() of the One UI 9 source app for each NFC SKU; expected = stock app of a phone without eSE."""
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))

# sku -> eSE hardware, as in the stock SecureElement.apk with an empty COS name
STOCK = {"": 0, "unknown": 0, "hce": 0, "hcesim": 0, "hceese": 1, "hcesimese": 1}


def has_ese(smali, sku):
    lines = [x.strip() for x in smali.splitlines() if x.strip()]
    i = next(n for n, x in enumerate(lines) if x.endswith(', "hce"'))
    labels = {x: n for n, x in enumerate(lines) if x.startswith(":")}
    reg = {re.search(r"invoke-virtual \{(v\d+),", lines[i + 1])[1]: sku, "v1": 0}
    result = None
    while "getPackageManager" not in lines[i]:
        x = lines[i]
        i += 1
        if m := re.fullmatch(r'const-string (\w+), "(.*)"', x):
            reg[m[1]] = m[2]
        elif m := re.fullmatch(r"const/4 (\w+), (\w+)", x):
            reg[m[1]] = int(m[2], 16)
        elif m := re.match(r"invoke-virtual \{(\w+), (\w+)\}, Ljava/lang/String;->(startsWith|contains)", x):
            a, b = reg[m[1]], reg[m[2]]
            result = int(a.startswith(b) if m[3] == "startsWith" else b in a)
        elif m := re.fullmatch(r"move-result (\w+)", x):
            reg[m[1]] = result
        elif m := re.fullmatch(r"if-eqz (\w+), (:\w+)", x):
            i = labels[m[2]] if not reg[m[1]] else i
        elif m := re.fullmatch(r"goto (:\w+)", x):
            i = labels[m[1]]
        elif m := re.fullmatch(r"move (\w+), (\w+)", x):
            reg[m[1]] = reg[m[2]]
            last = m[1]
        elif not x.startswith(":"):
            raise AssertionError("not understood: " + x)
    return reg[last]


def main():
    old = (HERE / "supportEse.smali").read_text()
    if "--without-fix" in sys.argv:
        new = old
    else:
        from disable_ese_terminal import patch
        new = patch(old)
        try:
            patch(old.replace('"hce"', '"hcx"'))
        except ValueError:
            pass
        else:
            raise AssertionError("another shape was accepted")
        build = (HERE.parent / "customize.sh").read_text()
        assert build.count('python3 "$MODPATH/disable_ese_terminal.py" "$UTILEXT" || ABORT') == 1, "build does not run it"
    got = {sku: has_ese(new, sku) for sku in STOCK}
    assert got == STOCK, f"eSE offered without hardware: {got}"
    print("PASS: eSE reader follows the hardware for", len(STOCK), "SKUs")


main()
