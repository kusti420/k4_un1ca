#!/usr/bin/env python3
"""Fails on a neverallow violation that is ours and not on the reviewed list.

usage: sepolicy_neverallow.py baseline <out dir> <stock firmware dir> <policy cil>...
       sepolicy_neverallow.py check <secilc -vvv log> <reviewed list> <stock firmware dir> <baseline log> <baseline policy> [exact]

exact: an entry of the reviewed list that no longer violates fails too.

Ours is an allow rule that no stock firmware CIL has, and also a stock rule that violates only because we put a type
into an attribute. For the second kind "baseline" writes the policy without the types that no stock firmware has in
that attribute; secilc's log of it shows what stock violates by itself (Samsung's A14 vendor policy against the A17
system neverallows), which is only counted.

Limit: secilc names the rule and the neverallow, not the types. A type added to an attribute goes unseen where stock
types already make the same rule break the same neverallow.
"""
import hashlib
import os
import re
import sys

SET = re.compile(r"\(typeattributeset (\S+) \(([^()]*)\)\)$")


def stock_lines(fw, head):
    """(file name, line) of every stock CIL line that starts with head."""
    for root, _, files in os.walk(fw):
        for name in files:
            if name.endswith(".cil"):
                with open(os.path.join(root, name), errors="replace") as f:
                    for x in f:
                        x = x.strip()
                        if x.startswith(head):
                            yield name, x


def baseline(out, fw, *cils):
    lines, types = set(), {}
    for name, x in stock_lines(fw, "(typeattributeset "):
        lines.add((name, x))
        m = SET.match(x)
        if m:
            types.setdefault((name, m[1]), set()).update(m[2].split())
    if not lines:
        sys.exit("no stock firmware CIL under %s: cannot tell our types from stock ones" % fw)
    for i, path in enumerate(cils):
        name, res = os.path.basename(path), []
        with open(path, errors="replace") as f:
            for line in f.read().split("\n"):
                x = line.strip()
                if x.startswith("(typeattributeset ") and (name, x) not in lines:
                    m = SET.match(x)
                    keep = [t for t in m[2].split() if t in types.get((name, m[1]), ())] if m else []
                    line = "(typeattributeset %s (%s))" % (m[1], " ".join(keep)) if keep else ""
                res.append(line)
        with open(os.path.join(out, "%02d.cil" % i), "w") as f:
            f.write("\n".join(res))
    return 0


def violations(log):
    """{(rule, neverallow)} of a secilc -vvv log."""
    with open(log, errors="replace") as f:
        text = f.read()
    blocks = text.split("neverallow check failed at ")[1:]
    if not blocks:
        sys.exit("secilc failed without a neverallow report (%s):\n%s" % (log, text[-2000:]))
    cache, res = {}, set()
    for block in blocks:
        never = block.split("\n")[1].strip()
        hits = re.findall(r"allowx? at (\S+?):(\d+)", block)
        if not hits:
            sys.exit("unreadable neverallow report: " + block[:300])
        for path, num in hits:
            if path not in cache:
                with open(path, errors="replace") as f:
                    cache[path] = f.read().split("\n")
            res.add((cache[path][int(num) - 1].strip(), never))
    return res


def check(log, reviewed, fw, base_log, base_policy, exact=""):
    stock = {x for _, x in stock_lines(fw, "(allow")}
    if not stock:
        sys.exit("no stock firmware CIL under %s: cannot tell our rules from stock ones" % fw)
    listed = set()
    with open(reviewed) as f:
        for n, line in enumerate(f, 1):
            line = line.strip()
            if not line or line.startswith("#"):
                continue
            rule, sep, reason = line.partition(" ; ")
            if not sep or not reason.strip():
                sys.exit("%s:%d: a reviewed rule needs ' ; <reason>'" % (reviewed, n))
            listed.add(rule)
    # secilc writes a policy only when nothing violates
    base = set() if os.path.exists(base_policy) else violations(base_log)
    bad, used, samsung = {}, set(), set()
    for rule, never in sorted(violations(log)):
        if rule not in stock:
            key = rule
        elif (rule, never) in base:
            samsung.add(rule)
            continue
        else:
            # base_typeattr numbers change with every platform policy build
            name = re.sub(r"\bbase_typeattr_\d+", "base_typeattr", never)
            key = "%s @%s" % (rule, hashlib.sha256(name.encode()).hexdigest()[:12])
        if key in listed:
            used.add(key)
        else:
            bad.setdefault(key, never)
    stale = sorted(listed - used)
    for key in stale:
        print(("STALE" if exact else "WARNING") + ": reviewed rule no longer violates, drop it from the list: " + key)
    print("neverallow: %d stock rules violate (not ours), %d reviewed exceptions, %d new" % (len(samsung), len(used), len(bad)))
    for key, never in bad.items():
        why = " (stock rule, violates because of a type we added to an attribute)" if " @" in key else ""
        print("NEW " + key + why + "\n    breaks " + never[:200])
    return 1 if bad or (exact and stale) else 0


if __name__ == "__main__":
    sys.exit({"baseline": baseline, "check": check}[sys.argv[1]](*sys.argv[2:]))
