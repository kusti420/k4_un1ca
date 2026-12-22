"""patch.py <decoded services.jar>: hand the earpiece state to BtHeadSar.

AudioDeviceBroker.mhandleCustomMessage stores a changed earpiece state in mCurRCVBackOffState; the same register goes to
BtHeadSar.setEar right after. BrokerThread.run starts BtHeadSar before the broker's first message. Every anchor must
match exactly once, anything else stops the build.
"""
import glob
import os
import re
import shutil
import sys

AUDIO = "Lcom/android/server/audio/"
SAR = "Lcom/samsung/android/server/audio/BtHeadSar;"
STORE = "    iput-boolean v3, p0, %sAudioDeviceBroker;->mCurRCVBackOffState:Z\n\n" % AUDIO
LOG = '    const-string/jumbo p0, "Send receiver_sar state "\n'
SET = "    invoke-static {v3}, %s->setEar(Z)V\n\n" % SAR
LOOP = "    invoke-static {}, Landroid/os/Looper;->loop()V\n"
START = ("    iget-object p0, p0, %sAudioDeviceBroker$BrokerThread;->this$0:%sAudioDeviceBroker;\n\n"
         "    iget-object p0, p0, %sAudioDeviceBroker;->mContext:Landroid/content/Context;\n\n"
         "    invoke-static {p0}, %s->start(Landroid/content/Context;)V\n\n") % (AUDIO, AUDIO, AUDIO, SAR)
OWNER = ("    iget-object p0, p0, %sAudioDeviceBroker$BrokerThread;->this$0:%sAudioDeviceBroker;\n\n"
         "    invoke-virtual {p0}, Ljava/lang/Object;->notify()V\n") % (AUDIO, AUDIO)


def one(root, name):
    hits = glob.glob("%s/smali*/com/android/server/audio/%s.smali" % (root, name))
    assert len(hits) == 1, "%s.smali: %d" % (name, len(hits))
    return hits[0]


def swap(s, old, new, what):
    assert s.count(old) == 1, "%s: %d matches, services.jar changed" % (what, s.count(old))
    return s.replace(old, new)


def main(root, here):
    broker, thread = one(root, "AudioDeviceBroker"), one(root, "AudioDeviceBroker$BrokerThread")
    b, t = open(broker).read(), open(thread).read()
    b = b.replace(SET, "")
    # the only store of the state, followed by the log line of the broadcast
    assert len(re.findall(r"iput-boolean \w+, \w+, \S+->mCurRCVBackOffState:Z", b)) == 1, "mCurRCVBackOffState stores"
    b = swap(b, STORE + LOG, STORE + SET + LOG, "earpiece state store")
    # p0 (this) is reused for the broker inside the lock: keep the thread object for start()
    if START not in t:
        assert OWNER in t, "BrokerThread.run changed"
        t = swap(t, OWNER, OWNER.replace("iget-object p0, p0,", "iget-object v1, p0,").replace("{p0}", "{v1}"), "notify")
        t = swap(t, LOOP, START + LOOP, "Looper.loop")
    helpers = sorted(glob.glob(here + "/BtHeadSar*.smali"))
    names = [os.path.basename(h) for h in helpers]
    assert names == ["BtHeadSar$StateReceiver.smali", "BtHeadSar.smali"], "helper files %s (run src/build.sh)" % names
    dirs = sorted((d for d in glob.glob(root + "/smali_classes*") if re.fullmatch(r"smali_classes\d+", os.path.basename(d))),
                  key=lambda d: int(os.path.basename(d)[len("smali_classes"):]))
    dst = os.path.join(dirs[-1] if dirs else root + "/smali", "com/samsung/android/server/audio")
    for old in glob.glob(root + "/smali*/com/samsung/android/server/audio/BtHeadSar*.smali"):
        os.remove(old)
    os.makedirs(dst, exist_ok=True)
    for h in helpers:
        shutil.copyfile(h, os.path.join(dst, os.path.basename(h)))
    open(broker, "w").write(b)
    open(thread, "w").write(t)
    print("  - AudioDeviceBroker -> BtHeadSar (%s)" % os.path.relpath(dst, root))


if __name__ == "__main__":
    main(sys.argv[1], os.path.dirname(os.path.abspath(__file__)))
