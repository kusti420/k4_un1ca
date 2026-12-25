"""apply.py SERVICES_JAR_DIR TELEPHONY_JAR_DIR (decoded smali): adds org.ichthys.cause to services.jar and the calls. Safe to repeat.
Nothing of it may go to a boot class path jar as a class: every app could find it there with Class.forName."""
import glob, hashlib, os, pathlib, re, sys
HERE = pathlib.Path(__file__).resolve().parent; C = "Lorg/ichthys/cause/"
sv, tel = sys.argv[1:3]
src = hashlib.sha256(b"".join(open(f, "rb").read() for f in sorted(glob.glob(str(HERE / "src/org/ichthys/cause/*.java"))))).hexdigest()
assert src == (HERE / "smali/SOURCE.sha256").read_text().strip(), "stale smali, run src/build.sh"


def one(root, pattern, text=None):
    hits = [f for f in glob.glob(root + "/smali*/" + pattern) if text is None or text in open(f).read()]
    assert len(hits) == 1, "%s: %d files" % (pattern, len(hits)); return hits[0]


def method(s, head):
    m = list(re.finditer(r"^\.method [^\n]*" + head + r"[^\n]*\n.*?^\.end method", s, re.M | re.S))
    assert len(m) == 1, "%s: %d methods" % (head, len(m)); return m[0]


def hook(path, head, edit, call):
    s = open(path).read(); m = method(s, head); b = m[0]
    if call in b:
        assert b.count(call) == 1, "%s: called %d times" % (head, b.count(call)); print("  - already there: " + head); return
    n = edit(b); assert n.count(call) == 1, head
    open(path, "w").write(s[:m.start()] + n + s[m.end():]); print("  - " + head.replace("\\", ""))


def before(anchor, new):
    def f(b): assert b.count(anchor) == 1, "anchor %r: %d" % (anchor, b.count(anchor)); return b.replace(anchor, new + anchor)
    return f


def top(new):
    def f(b): m = re.match(r"[^\n]*\n    \.locals \d+\n", b); assert m, "no .locals line"; return b[:m.end()] + "\n" + new + b[m.end():]
    return f


last = max(glob.glob(sv + "/smali_classes*"), key=lambda d: int(re.search(r"(\d+)$", d)[1]))
for old in glob.glob(sv + "/smali*/org/ichthys/cause/*.smali"): os.remove(old)
dst = os.path.join(last, "org/ichthys/cause"); os.makedirs(dst, exist_ok=True)
files = glob.glob(str(HERE / "smali/*.smali")); assert len(files) == 9, "%d smali files" % len(files)
for f in files:
    if not f.endswith("/RilCause.smali"): open(os.path.join(dst, os.path.basename(f)), "w").write(open(f).read())

# 1. crash, ANR, watchdog: the thread that writes the DropBox entry, just before it stores it
f = one(sv, "com/android/server/am/ActivityManagerService$*.smali", '"max_error_bytes_for_"'); me = re.search(r"^\.class [^\n]*(L[^\n;]+;)", open(f).read())[1]
call = C + "Dump;->entry(Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/io/File;)V"
hook(f, r"run\(\)V", before("    iget-object v0, p0, %s->val$dbox:Landroid/os/DropBoxManager;\n" % me,
     "    iget-object v0, p0, %s->val$dropboxTag:Ljava/lang/String;\n\n    iget-object v1, p0, %s->val$sb:Ljava/lang/StringBuilder;\n\n"
     "    iget-object v2, p0, %s->val$dataFile:Ljava/io/File;\n\n    invoke-static {v0, v1, v2}, %s\n\n" % (me, me, me, call)), call)
# 2. native crash: the handler thread that files a finished tombstone
call = C + "Dump;->tombstone(Ljava/io/File;)V"
hook(one(sv, "com/android/server/os/NativeTombstoneManager.smali"), r"handleTombstone\(Ljava/io/File;\)V", top("    invoke-static/range {p1 .. p1}, " + call + "\n"), call)
# 3. low memory kill of something on the screen: p1 the record, p3 the reason about to be stored
call = C + "Cause;->exit(Landroid/app/ApplicationExitInfo;Ljava/lang/Integer;)V"
hook(one(sv, "com/android/server/am/AppExitInfoTracker.smali"), r"updateExistingExitInfoRecordLocked\(", top("    invoke-static {p1, p3}, " + call + "\n"), call)
# 4. RilMonitor: the unanswered request, and a radio service that never answers
rm = one(tel, "com/android/internal/telephony/RilMonitor.smali"); R = "Lcom/android/internal/telephony/RilMonitor;"; call = R + "->logCause(Ljava/lang/String;)V"
s = open(rm).read()
if "logCause" not in s:
    src = (HERE / "smali/RilCause.smali").read_text().replace(C + "RilCause;", R); fields = re.findall(r"^\.field private static (mCause\w+:\S+)$", src, re.M); assert len(fields) == 2, fields
    body = method(src, r"logCause\(Ljava/lang/String;\)V")[0]; first = re.search(r"^\.field ", s, re.M).start(); assert "mCause" not in s and "org/ichthys" not in body
    body = body.replace(".method private static ", ".method private static blacklist ", 1)
    s = s[:first] + "".join(".field private static blacklist %s\n\n" % x for x in fields) + s[first:].rstrip("\n") + "\n\n" + body + "\n"; open(rm, "w").write(s); print("  - RilMonitor.logCause")
hook(rm, r"isOverLimitOfWaitingTime\(", before("    const/4 v0, 0x1\n", "    invoke-static {p1}, " + call + "\n\n"), call)
hook(rm, r"restartProcess\(Ljava/lang/String;\)V", top("    invoke-static/range {p1 .. p1}, " + call + "\n"), call)
