#!/usr/bin/env python3
"""SecureElement.apk, UtilExtension.supportEse(): without an eSE in the build, a phone whose NFC SKU does not
start with "hce" has no eSE. Samsung decides that branch at compile time from the COS name, so blanking the
literal alone leaves "true" and the service offers an "eSE1" reader that has no hardware behind it.
Usage: disable_ese_terminal.py UtilExtension.smali"""
import re
import sys

START = ".method public static supportEse(Landroid/content/Context;)Z"
SKU = re.compile(
    r'const-string (?P<a>v\d+), "hce"\s+'
    r'invoke-virtual \{v\d+, (?P=a)\}, Ljava/lang/String;->startsWith\(Ljava/lang/String;\)Z\s+'
    r'move-result (?P=a)\s+const/4 (?P<t>v\d+), 0x1\s+if-eqz (?P=a), (?P<yes>:cond_\w+)\s+'
    r'const-string (?P=a), "ese"\s+'
    r'invoke-virtual \{(?P<s>v\d+), (?P=a)\}, Ljava/lang/String;->contains\(Ljava/lang/CharSequence;\)Z\s+'
    r'move-result (?P=s)\s+if-eqz (?P=s), (?P<no>:cond_\w+)\s+'
    r'(?P=yes)\s+move (?P=s), (?P=t)\s+goto :goto_\w+\s+(?P=no)\s+move (?P=s), v\d+\s')


def patch(text):
    if text.count(START) != 1:
        raise ValueError("supportEse() not found exactly once")
    begin = text.index(START)
    end = text.index(".end method", begin)
    body = text[begin:end]
    found = list(SKU.finditer(body))
    if len(found) != 1 or len(re.findall(re.escape(found[0]["yes"]) + r"\b", body)) != 2:
        raise ValueError("supportEse() SKU branch has another shape")
    m = found[0]
    return text[:begin] + body[:m.start("yes")] + m["no"] + body[m.end("yes"):] + text[end:]


if __name__ == "__main__":
    with open(sys.argv[1]) as f:
        new = patch(f.read())
    with open(sys.argv[1], "w") as f:
        f.write(new)
