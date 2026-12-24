#!/usr/bin/env python3
"""onConversationRemoved(): skip the save when the list of deleted channels is empty. Usage: patch.py <decoded services.jar>"""
import glob
import re
import sys

NMS = "Lcom/android/server/notification/NotificationManagerService;"
hits = glob.glob(sys.argv[1] + "/smali*/com/android/server/notification/"
                 "NotificationManagerService$NotificationManagerInternalImpl.smali")
assert len(hits) == 1, "NotificationManagerInternalImpl: %d" % len(hits)
s = open(hits[0]).read()
m = re.findall(r"^\.method public final onConversationRemoved\(Ljava/lang/String;ILjava/util/Set;\)V\n.*?^\.end method\n",
               s, re.M | re.S)
assert len(m) == 1, "onConversationRemoved: %d" % len(m)
old = m[0]
if ":cond_k4_unchanged" in old:
    print("  - already saves only a change")
    sys.exit(0)
GAP = r"\n(?:[ \t]*(?:\.line \d+)?\n)*"  # blank lines and line numbers between two instructions
# the number of deleted channels, the loop over them, then the save as the only thing left to do
tail = re.compile(
    r"invoke-virtual \{v\d+\}, Ljava/util/ArrayList;->size\(\)I" + GAP
    + r"    move-result (?P<n>v\d+)" + GAP + r"    (?P<loop>:goto_\w+)" + GAP
    + r"    if-ge v\d+, (?P=n), (?P<end>:cond_\w+)" + GAP
    + r"(?P<body>.*?)    goto (?P=loop)" + GAP
    + r"    (?P=end)" + GAP
    + r"(?P<save>    move-object v0, v\d+" + GAP
    + r"    invoke-virtual \{v0\}, " + re.escape(NMS) + r"->handleSavePolicyFile\(\)V" + GAP + r")"
    + r"    return-void\n", re.S)
t = list(tail.finditer(old))
assert len(t) == 1 and old.count("->handleSavePolicyFile()V") == 1, "the save after the loop: %d" % len(t)
t = t[0]
n = t["n"]
# the loop must not write the count, and nothing else may jump to the save
for line in t["body"].split("\n"):
    w = line.split()
    assert len(w) < 2 or w[0].startswith(("invoke", "check-cast")) or w[1].rstrip(",") != n, "count overwritten: " + line
    wide = re.match(r"\s*(?:move-result-wide|const-wide\S*|move-wide\S*) v(\d+)", line)
    assert not wide or int(wide[1]) + 1 != int(n[1:]), "count overwritten: " + line
assert len(re.findall(re.escape(t["end"]) + r"\b", old)) == 2, "another jump to the save"
new = (old[:t.start("save")] + "    if-eqz " + n + ", :cond_k4_unchanged\n\n" + t["save"]
       + "    :cond_k4_unchanged\n" + old[t.end("save"):])
assert s.count(old) == 1
open(hits[0], "w").write(s.replace(old, new))
print("  - the policy file is saved only after a channel was deleted")
