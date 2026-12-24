"""patch.py DECODED_FRAMEWORK_JAR DIR_WITH_THE_HELPER_CLASSES. See module.prop."""
import glob, os, re, shutil, sys

CALL = "Landroid/util/apk/ParallelChunkDigests;->compute([I[Landroid/util/apk/DataSource;)[[B"
root, helper = sys.argv[1:]
hits = glob.glob(root + "/smali*/android/util/apk/ApkSigningBlockUtils.smali")
assert len(hits) == 1, "ApkSigningBlockUtils: %d" % len(hits)
s = open(hits[0]).read()
# what the helper relies on: names and signatures of this base
for need in ("getContentDigestAlgorithmJcaDigestAlgorithm(I)Ljava/lang/String;", "getContentDigestAlgorithmOutputSizeBytes(I)I",
             "setUnsignedInt32LittleEndian(I[BI)V"):
    assert re.search(r"^\.method .*static .*" + re.escape(need) + "$", s, re.M), need + " missing"
m = re.search(r"^\.method private static [\w ]*computeContentDigestsPer1MbChunk\(\[I\[Landroid/util/apk/DataSource;\)\[\[B\n"
              r"    \.locals \d+\n(?:    \.annotation .*?\.end annotation\n|\n)*", s, re.M | re.S)
assert m, "computeContentDigestsPer1MbChunk not found"
if CALL not in s:
    s = (s[:m.end()] + "    invoke-static/range {p0 .. p1}, " + CALL + "\n\n    move-result-object v0\n\n"
         "    if-eqz v0, :stock_digests\n\n    return-object v0\n\n    :stock_digests\n" + s[m.end():])
    # the helper must reach the private size method
    old = "private static blacklist getContentDigestAlgorithmOutputSizeBytes(I)I"
    assert s.count(old) == 1, "size method: %d" % s.count(old)
    s = s.replace(old, old.replace("private ", ""))
    open(hits[0], "w").write(s)
assert s.count(CALL) == 1, "call: %d" % s.count(CALL)
d = sorted(glob.glob(root + "/smali_classes*"), key=lambda p: int(p.rsplit("classes", 1)[1]))[-1] + "/android/util/apk"
os.makedirs(d, exist_ok=True)
for c in ("ParallelChunkDigests.smali", "ParallelChunkDigests$Job.smali"):
    shutil.copyfile(os.path.join(helper, c), os.path.join(d, c))
    assert len(glob.glob(root + "/smali*/android/util/apk/" + c)) == 1, c + " twice"
