import glob, sys
C = "Lcom/android/server/job/controllers/ConnectivityController;"
N = "Landroid/net/NetworkCapabilities;"
B = "Landroid/net/NetworkCapabilities$Builder;"
HELPER = "k4OnlySignalChanged(" + C + N + N + ")Z"


def one(name):
    hits = glob.glob(sys.argv[1] + "/smali*/com/android/server/job/controllers/" + name)
    assert len(hits) == 1, "%s: %d" % (name, len(hits))
    return hits[0], open(hits[0]).read()


def plain(dst, src):
    """dst = src without signal strength, WifiInfo and owner (a job's request matches none of them)."""
    return """
    new-instance {d}, {B}

    invoke-direct {{{d}, {s}}}, {B}-><init>({N})V

    invoke-virtual {{{d}, v1}}, {B}->setSignalStrength(I){B}

    const/4 v0, 0x0

    invoke-virtual {{{d}, v0}}, {B}->setTransportInfo(Landroid/net/TransportInfo;){B}

    const/4 v0, -0x1

    invoke-virtual {{{d}, v0}}, {B}->setOwnerUid(I){B}

    invoke-virtual {{{d}}}, {B}->build(){N}

    move-result-object {d}
""".format(d=dst, s=src, B=B, N=N)


def need(cap, branch):
    return """
    const/16 v0, 0x%x

    invoke-virtual {p2, v0}, %s->%s(I)Z

    move-result v0

    %s v0, :no
""" % (cap, N, "hasTransport" if cap == 0 else "hasCapability", branch)


HELPER_BODY = ("\n.method public static " + HELPER + "\n    .locals 5\n\n    if-eqz p1, :no\n"
               # NOT_METERED, NOT_CONGESTED, and not cellular: elsewhere time or signal can change the answer.
               + need(0xb, "if-eqz") + need(0x14, "if-eqz") + need(0, "if-nez") + """
    const/high16 v1, -0x80000000
""" + plain("v2", "p1") + plain("v3", "p2") + """
    invoke-virtual {v2, v3}, """ + N + """->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :no

    iget-object p0, p0, """ + C + """->mTrackedJobs:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result p1

    :next_uid
    add-int/lit8 p1, p1, -0x1

    if-ltz p1, :yes

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/util/ArraySet;

    invoke-virtual {p2}, Landroid/util/ArraySet;->size()I

    move-result v2

    :next_job
    add-int/lit8 v2, v2, -0x1

    if-ltz v2, :next_uid

    invoke-virtual {p2, v2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/job/controllers/JobStatus;

    iget-object v3, v3, Lcom/android/server/job/controllers/JobStatus;->job:Landroid/app/job/JobInfo;

    invoke-virtual {v3}, Landroid/app/job/JobInfo;->getRequiredNetwork()Landroid/net/NetworkRequest;

    move-result-object v3

    if-eqz v3, :next_job

    iget-object v3, v3, Landroid/net/NetworkRequest;->networkCapabilities:""" + N + """

    invoke-virtual {v3}, """ + N + """->getSignalStrength()I

    move-result v3

    if-eq v3, v1, :next_job

    :no
    const/4 v0, 0x0

    return v0

    :yes
    const/4 v0, 0x1

    return v0
.end method
""")

cp, ct = one("ConnectivityController.smali")
bp, bt = one("ConnectivityController$2.smali")
if HELPER in ct and HELPER in bt:
    print("  - already patched")
    sys.exit(0)
assert HELPER not in ct and HELPER not in bt, "half patched"
sig = ".method public onCapabilitiesChanged(Landroid/net/Network;" + N + ")V\n"
assert bt.count(sig) == 1, "onCapabilitiesChanged"
i = bt.index(sig)
j = bt.index(".end method", i)
m = bt[i:j]


def swap(old, new):
    global m
    assert m.count(old) == 1, "%d x %s" % (m.count(old), old)
    m = m.replace(old, new)


T = "Lcom/android/server/job/controllers/ConnectivityController$2;->this$0:" + C
swap("    .locals 4\n", "    .locals 5\n")
put = "    invoke-virtual {v2, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;\n"
swap(put, put + "\n    const/4 v4, 0x0\n")
old = ("    iget-object v2, v1, Lcom/android/server/job/controllers/ConnectivityController$CachedNetworkMetadata;->"
       "networkCapabilities:" + N + "\n")
swap(old, old + "\n    iget-object v4, p0, " + T + "\n\n    invoke-static {v4, v2, p2}, " + C + "->" + HELPER
     + "\n\n    move-result v4\n")
walk = "    invoke-virtual {p2, p1, v1}, " + C + "->updateTrackedJobsLocked(Landroid/net/Network;I)V\n"
swap(walk, "    if-nez v4, :k4_signal_only\n\n" + walk + "\n    :k4_signal_only\n")
open(bp, "w").write(bt[:i] + m + bt[j:])
open(cp, "w").write(ct.rstrip("\n") + "\n" + HELPER_BODY)
print("  - signal-only changes no longer walk all jobs")
