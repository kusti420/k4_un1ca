#!/usr/bin/env python3
"""May DOMAIN open /dev/kmsg this way? Usage: kmsg_policy.py DOMAIN write|append

Tests that replace /dev/kmsg with a file cannot see an SELinux denial, so the open mode is checked against the policy:
the repo's *.cil files, plus the built policy of a work dir (BASE_WORK_DIR) when there is one, for stock rules and
attributes. Without a built policy a stock domain gets only what the repo grants by name."""
import os
import re
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[5]


def policy_text():
    base = Path(os.environ.get("BASE_WORK_DIR") or Path.home() / "git/MonsterROM/out/target/a52sxq/work_dir")
    built = []
    if (base / "system/system/etc/selinux/plat_sepolicy.cil").is_file():
        for pattern in ("system/system/etc/selinux/*.cil", "system/system/etc/selinux/mapping/*.cil",
                        "system/system/system_ext/etc/selinux/*.cil", "product/etc/selinux/*.cil",
                        "vendor/etc/selinux/*.cil"):
            built += sorted(base.glob(pattern))
    repo = [f for top in ("target", "unica") for f in (REPO / top).rglob("*.cil")]
    return "\n".join(f.read_text(errors="replace") for f in built + repo), bool(built)


def granted(text, domain):
    sets = {}
    for name, expr in re.findall(r"^\(typeattributeset (\S+) \((.*)\)\)\s*$", text, re.M):
        sets.setdefault(name, []).append(expr.replace("(", " ").replace(")", " ").split())

    def member(kind, name, seen=()):
        if kind == name:
            return True
        if name in seen:
            return False
        for words in sets.get(name, []):
            cut = words.index("not") if "not" in words else len(words)
            keep = [w for w in words[:cut] if w not in ("and", "all", "or")]
            inside = "all" in words or any(member(kind, w, seen + (name,)) for w in keep)
            if inside and not any(member(kind, w, seen + (name,)) for w in words[cut + 1:]):
                return True
        return False

    got = set()
    for source, target, perms in re.findall(r"\(allow (\S+) (\S+) \(chr_file \(([^)]*)\)\)\)", text):
        if member(domain, source) and member("kmsg_device", domain if target == "self" else target):
            got |= set(perms.split())
    return got


def main():
    domain, mode = sys.argv[1:]
    assert mode in ("write", "append"), mode
    text, built = policy_text()
    got = granted(text, domain)
    source = "built policy + repo cils" if built else "repo cils only, no built policy"
    print(f"kmsg_policy: {domain} on kmsg_device: {sorted(got)} ({source})")
    if not {"open", mode} <= got:
        sys.exit(f"kmsg_policy: {domain} may not open /dev/kmsg for {mode}: every line is lost")


if __name__ == "__main__":
    main()
