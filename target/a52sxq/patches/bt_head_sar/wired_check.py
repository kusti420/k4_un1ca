"""wired_check.py <decoded services.jar> check|remove: the hooks of BtHeadSar read from the smali, without using patch.py."""
import glob
import re
import sys

root, what = sys.argv[1:]
SAR = "Lcom/samsung/android/server/audio/BtHeadSar;"
base = root + "/smali/com/android/server/audio/AudioDeviceBroker"


def code(path):
    return [l.strip() for l in open(path) if l.strip() and not l.strip().startswith((".line", "#"))]


if what == "remove":  # a built tree already holds them
    for p in (base + ".smali", base + "$BrokerThread.smali"):
        s = open(p).read()
        s = re.sub(r"    invoke-static \{v3\}, %s->setEar\(Z\)V\n\n" % re.escape(SAR), "", s)
        s = re.sub(r"    iget-object p0, p0, \S+->this\$0:\S+\n\n    iget-object p0, p0, \S+->mContext:\S+\n\n"
                   r"    invoke-static \{p0\}, %s->start\(\S+\)V\n\n" % re.escape(SAR), "", s)
        # patch.py keeps the thread object in p0 and takes v1 for the lock: back to Samsung's register as well
        s = re.sub(r"iget-object v1, p0, (\S+->this\$0:\S+\n\n    invoke-virtual )\{v1\}(, Ljava/lang/Object;->notify\(\)V)",
                   r"iget-object p0, p0, \1{p0}\2", s)
        open(p, "w").write(s)
    sys.exit()

b, t = code(base + ".smali"), code(base + "$BrokerThread.smali")
stores = [i for i, l in enumerate(b) if l.startswith("iput-boolean") and l.endswith("->mCurRCVBackOffState:Z")]
assert len(stores) == 1, "stores of the earpiece state: %d" % len(stores)
i = stores[0]
reg = re.match(r"iput-boolean (\w+),", b[i]).group(1)
assert b[i + 1] == "invoke-static {%s}, %s->setEar(Z)V" % (reg, SAR), "the earpiece state is not handed to Bluetooth"
# only a changed state gets to the store
jump = [k for k in range(i) if re.match(r"if-ne v0, %s, " % reg, b[k]) and "mCurRCVBackOffState" in b[k - 1]]
assert len(jump) == 1 and b[jump[0] + 1].startswith("goto "), "the store is no longer behind the change test"
assert sum("BtHeadSar;->setEar" in l for l in b) == 1
run = t[t.index(".method public final run()V"):]
start = [k for k, l in enumerate(run) if "BtHeadSar;->start(Landroid/content/Context;)V" in l]
loop = run.index("invoke-static {}, Landroid/os/Looper;->loop()V")
assert len(start) == 1 and start[0] == loop - 1, "BtHeadSar is not started before the broker's first message"
assert "mContext:" in run[start[0] - 1]
assert len(glob.glob(root + "/smali*/com/samsung/android/server/audio/BtHeadSar.smali")) == 1
print("ok   AudioDeviceBroker is wired to BtHeadSar")
