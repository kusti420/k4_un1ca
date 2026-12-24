import glob, os, re, shutil, subprocess, sys, tempfile
patch, services = sys.argv[1:3]
REL = "com/android/server/notification/NotificationManagerService$NotificationManagerInternalImpl.smali"
src = glob.glob(services + "/smali*/" + REL)
if len(src) != 1:
    sys.exit("NOT TESTED: no decoded services.jar in " + services)

def run(text, deleted):
    """From the count of deleted channels to the return: (cancelled notifications, saves)."""
    body = re.search(r"^\.method public final onConversationRemoved\(.*?^\.end method", text, re.M | re.S)[0]
    code = [l.strip() for l in body.split("\n") if l.strip() and not l.strip().startswith(".line")]
    pc = max(i for i, l in enumerate(code) if l.endswith("Ljava/util/ArrayList;->size()I"))
    label = {l: i for i, l in enumerate(code) if l.startswith(":")}
    reg = {l.split()[1].rstrip(","): 0 for l in code if l.startswith("const/4") and l.endswith(" 0x0")}
    cancelled = saves = result = 0
    for _ in range(1000):
        l = code[pc]; w = l.replace(",", "").split(); pc += 1
        if l.endswith("->size()I"): result = deleted
        elif w[0] == "move-result": reg[w[1]] = result
        elif w[0] == "if-ge": pc = label[w[3]] if reg[w[1]] >= reg[w[2]] else pc
        elif w[0] == "if-eqz": pc = label[w[2]] if reg[w[1]] == 0 else pc
        elif w[0] == "goto": pc = label[w[1]]
        elif w[0] == "add-int/lit8": reg[w[1]] = reg[w[2]] + int(w[3], 16)
        elif "->cancelAllNotificationsInt(" in l: cancelled += 1
        elif "->handleSavePolicyFile()" in l: saves += 1
        elif w[0] == "return-void": return cancelled, saves
        elif w[0].startswith((":", "invoke", "move", "const", "check-cast", "sget")): pass
        else: raise AssertionError("not understood: " + l)
    raise AssertionError("no return")

def apply(root): return subprocess.run([sys.executable, patch, root], capture_output=True, text=True)

with tempfile.TemporaryDirectory() as tmp:
    f = os.path.join(tmp, "smali_classes2", REL)
    os.makedirs(os.path.dirname(f))
    shutil.copy(src[0], f)
    stock = open(f).read()
    if ":cond_k4_unchanged" not in stock:
        assert [run(stock, n) for n in (0, 1, 3)] == [(0, 1), (1, 1), (3, 1)], "stock no longer saves without a change"
    r = apply(tmp); assert r.returncode == 0, r.stderr
    done = open(f).read()
    got = [run(done, n) for n in (0, 1, 3)]
    assert got == [(0, 0), (1, 1), (3, 1)], got
    assert apply(tmp).returncode == 0 and open(f).read() == done, "second run changes the file"
    if stock != done:
        open(f, "w").write(stock.replace("->handleSavePolicyFile()V", "->handleSavePolicyFileX()V"))
        assert apply(tmp).returncode != 0, "a changed method must stop the build"
print("notification_policy_save: 0 deleted channels no save, 1 and 3 one save")
