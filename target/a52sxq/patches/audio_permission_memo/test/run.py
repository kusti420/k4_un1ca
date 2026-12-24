#!/usr/bin/env python3
"""audioserver must be told exactly the same with and without the patch, after every kind of change, at once.

run.py [DECODED_FRAMEWORK_DIR]   (default: the built ROM's apktool dir)
Runs the decoded AudioServerPermissionProvider, ActivityManager.checkComponentPermission, PermissionManagerService and
PermissionService checks, and the real copy-on-write permission state, old and new code side by side on one phone model.
Only the package table, the user list, the shell delegate and Java/Android containers are Python.
UNPATCHED=1 runs the old code twice (must fail: no saving). MUTANT=stale|delegate|keep plants a bug (must fail)."""
import os, pathlib, random, re, subprocess, sys, tempfile
from dvm import VM, Obj, Thrown

HERE = pathlib.Path(__file__).resolve().parent
FW = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else pathlib.Path.home() / \
    "agents/claude-handoff/oneui9-205-private/out/target/a52sxq/apktool/system/framework"
PATCH = next(HERE.parent.glob("smali/system/framework/services.jar/*.patch"))
CS, PA = "Lcom/android/server/", "Lcom/android/server/permission/access/"
PROV, PMS, PSV = CS + "audio/AudioServerPermissionProvider;", CS + "pm/permission/PermissionManagerService;", PA + "permission/PermissionService;"
LAMBDA, POLICY = CS + "audio/AudioService$$ExternalSyntheticLambda37;", PA + "permission/AppIdPermissionPolicy;"
DELEGATE, STATE, SCOPE = CS + "pm/permission/AccessCheckDelegate$AccessCheckDelegateImpl;", PA + "MutableAccessState;", PA + "MutateStateScope;"
MIC = "android.permission.RECORD_AUDIO"
SRC = CS + "permission/", "Landroid/app/ActivityManager;", "Landroid/os/UserHandle;", "Landroid/os/Process;", PROV[:-1], LAMBDA, PMS, "Landroid/util/IntArray;"
FILES = re.findall(r"^--- a/(\S+)", PATCH.read_text(), re.M)


def tree(dst, patched):
    for f in FILES:
        (dst / f).parent.mkdir(parents=True, exist_ok=True); (dst / f).write_text((FW / "services.jar" / f).read_text())
    has = "getPermissionMask" in (dst / FILES[0]).read_text()
    if has != patched:
        subprocess.run(["git", "apply", "--unsafe-paths"] + (["-R"] if has else []) + [str(PATCH)], cwd=dst, check=True)
    return dst


def finder(root):
    dirs = [root] + [FW / j / d for j in ("services.jar", "framework.jar") for d in sorted(os.listdir(FW / j)) if d.startswith("smali")]
    def find(c):
        if not c.startswith(SRC) or "jarjar" in c: return None
        rel = c[1:-1] + ".smali"
        for d in [root / "smali", root / "smali_classes2"] + dirs[1:]:
            if (d / rel).exists():
                t = (d / rel).read_text()
                if os.environ.get("MUTANT") == "stale" and c == PSV: t = t.replace("    if-ne v0, v10, :cond_0\n", "    if-eqz v0, :cond_0\n")
                if os.environ.get("MUTANT") == "delegate" and c == PMS:
                    i = t.find("->getPermissionMask("); i = t.rfind(".method", 0, i); t = t[:i] + t[i:].replace("    if-nez v1, :cond_0\n", "", 1)
                if os.environ.get("MUTANT") == "keep" and c == PROV: t = t.replace("    if-gez p0, :cond_0\n", "    goto :cond_0\n")
                return t
        return None
    return find


class Phone:
    def __init__(s):
        s.users, s.pkgs, s.delegate, s.dead, s.queries, s.system = [0], {}, None, set(), 0, {1041: {MIC}, 1047: {MIC, "android.permission.CAPTURE_AUDIO_OUTPUT"}}
        s.pms = Obj(PMS); s.psv = Obj(PSV); s.svc = Obj(PA + "AccessCheckingService;"); s.umi, s.pmi = Obj("UMI"), Obj("PMI")
        s.pms.f.update(mLock=Obj("L"), mCheckPermissionDelegate=None, mPermissionManagerServiceImpl=s.psv)
        s.psv.f.update(userManagerInternal=s.umi, packageManagerInternal=s.pmi, service=s.svc, systemConfig=Obj("SYSCONFIG"))

    def package(s, uid):
        s.queries += 1
        app, user = uid % 100000, uid // 100000
        for n, p in s.pkgs.items():
            if app in (p["app"], p.get("pcc")) and user in p["users"]: return n
        return None

    def ext(s, vm, cls, name, sig, a):
        o = a[0] if a else None
        if name == "<sget>": return [] if ":[" in sig else 0
        c = cls.split("/")[-1].rstrip(";")
        if o is s.umi and name == "exists": return int(a[1] in s.users)
        if o is s.pmi:
            if name == "getPackage": n = s.package(a[1]); return n and Obj2("PKG", n)
            if name == "getPackageStateInternal": s.queries += 1; return Obj2("PS", a[1]) if a[1] in s.pkgs else None
        k = getattr(o, "cls", None)
        if k == "PKG": return o.v
        if k == "PS":
            if name == "getAppId": return s.pkgs[o.v]["app"]
            if name.startswith("getUserState"): return Obj2("US", (o.v, a[1]))
        if k == "US" and name == "isInstantApp": return int(s.pkgs[o.v[0]].get("instant", 0))
        if name == "getPermissionManager": return s.pms
        if name == "isDualAppId": return int(95 <= a[0] <= 99)
        if name == "getSystemPermissions": return Obj2("SP", s.system)
        if k == "SP": return o.v.get(a[1]) and Obj2("SET", o.v[a[1]])
        if k == "SET": return int(a[1] in o.v)
        if k == "USERS": return list(s.users)
        if k == "DEST":
            if s.dead and vm in s.dead: raise Thrown(Obj("Landroid/os/RemoteException;"))
            o.f["log"].append((a[1], tuple(a[2]))); return None
        if c in ("SparseArray", "ArrayMap", "SparseIntArray", "HashMap"):
            if name == "<init>": o.f["d"] = dict(a[1].f["d"]) if len(a) > 1 and isinstance(a[1], Obj) else {}; return None
            return table(o.f["d"], c.startswith("Sparse"), name, a)
        if c in ("Map", "Set", "Collection", "Iterator"):
            d = o.f.get("d") if isinstance(o, Obj) else o
            if name in ("keySet", "values"): return Obj2("SEQ", list(getattr(d, name.replace("keySet", "keys"))()))
            if name == "iterator": return Obj2("IT", iter(o.v + [StopIteration])) if not hasattr(o, "it") else o
            if name == "hasNext":
                if not o.f: o.f["n"] = next(o.v)
                return int(o.f["n"] is not StopIteration)
            if name == "next":
                r = o.f.pop("n") if o.f else next(o.v)
                return r
            return table(d, False, name, a)
        if c in ("Integer", "Number") and name != "equals": return a[0]
        if c == "ArraySet" and name == "add": return 1
        if c == "Arrays":
            if name == "asList": return o
            if name == "sort": o.sort(); return None
            if name == "equals": return int(a[0] == a[1])
            if name == "copyOf": return (a[0] + [0] * a[1])[:a[1]]
        if c == "ArrayUtils" or c == "EmptyArray": return [0] * a[0] if a else []
        if c == "System" and name == "arraycopy": a[2][a[3]:a[3] + a[4]] = a[0][a[1]:a[1] + a[4]]; return None
        if c in ("Objects", "StatsEvent", "StatsEvent$Builder", "StatsLog"): return o if a else Obj("STATS")
        if c == "VarHandle": return None
        if c == "Math": return max(a) if name == "max" else min(a)
        if c in ("Object", "String", "Integer") and name == "equals": return int(a[0] == a[1])
        if c == "Intrinsics": return int(a[0] == a[1]) if name == "areEqual" else None
        if name == "<init>" or c == "Trace" or c == "Object": return None
        if k == DELEGATE:  # shell override first, then the normal check (which the caller hands over)
            if (a[1], a[2]) in s.delegate: return s.delegate[a[1], a[2]]
            return vm.invoke("invoke-virtual", PSV, "checkUidPermission(ILjava/lang/String;Ljava/lang/String;)I", [s.psv, a[1], a[2], a[3]])
        if c == "IndexedListSet" or k == "NOLIST": return 0
        raise NotImplementedError("%s->%s %s" % (cls, sig, k))


class Obj2(Obj):
    def __init__(s, cls, v): super().__init__(cls); s.v = v


def table(d, sparse, name, a):
    keys = sorted(d) if sparse else list(d)
    if name == "get": return d.get(a[1], 0 if a[0].cls.endswith("IntArray;") else None)
    if name in ("put", "append"): old = d.get(a[1]); d[a[1]] = a[2]; return old
    if name in ("remove", "delete"): return d.pop(a[1], None)
    if name == "size": return len(d)
    if name in ("containsKey", "contains"): return int(a[1] in d)
    if name == "isEmpty": return int(not d)
    if name == "indexOfKey": return keys.index(a[1]) if a[1] in d else -1
    if name == "keyAt": return keys[a[1]]
    if name == "valueAt": return d[keys[a[1]]]
    if name == "setValueAt": old = d[keys[a[1]]]; d[keys[a[1]]] = a[2]; return old
    if name == "removeAt": return d.pop(keys[a[1]])
    if name == "clone": o = Obj(a[0].cls); o.f["d"] = dict(d); return o
    raise NotImplementedError("table." + name)


class Side:
    def __init__(s, phone, root):
        s.p, s.vm = phone, VM(finder(root), phone.ext)
        s.dest = Obj("DEST"); s.dest.f["log"] = []
        s.names = s.vm.field(PROV + "->MONITORED_PERMS:[Ljava/lang/String;")
        s.o = Obj(PROV); s.map = Obj("Ljava/util/HashMap;"); s.map.f["d"] = {}
        users = Obj(CS + "audio/AudioService$$ExternalSyntheticLambda38;"); users = Obj("USERS")
        s.o.f.update(mLock=Obj("L"), mPermMap=[[] for _ in range(18)], mHdsUid=-1, mDest=s.dest, mPackageMap=s.map, mPermissionPredicate=Obj(LAMBDA), mUserIdSupplier=users)

    def sync_packages(s):  # what onModifyPackageState leaves: an app id goes with its last package
        for app, d in list(s.map.f["d"].items()):
            for n in [n for n in d.f["d"] if n not in s.p.pkgs or s.p.pkgs[n]["app"] != app]: del d.f["d"][n]
            if not d.f["d"]: del s.map.f["d"][app]
        for n, p in s.p.pkgs.items():
            d = s.map.f["d"].setdefault(p["app"], Obj("Ljava/util/HashMap;")); d.f.setdefault("d", {})
            if n not in d.f["d"]:
                d.f["d"][n] = Obj("STATE"); d.f["d"][n].f["pccId"] = p.get("pcc", -1)

    def update(s):
        s.sync_packages(); s.dest.f["log"] = []; s.p.queries = 0
        n = lambda: s.vm.count.get(PSV + "->isPermissionGranted(" + PA + "GetStateScope;" + CS + "pm/pkg/PackageState;ILjava/lang/String;Ljava/lang/String;)Z", 0)
        before = n(); s.vm.invoke("invoke-virtual", PROV, "onPermissionStateChanged()V", [s.o])
        return s.dest.f["log"], [list(x) for x in s.o.f["mPermMap"]], n() - before, s.p.queries

    def holds(s, uid, perm): return uid in s.o.f["mPermMap"][s.names.index(perm)]


class World:
    def __init__(s, tmp):
        s.p = Phone(); patched = not os.environ.get("UNPATCHED")
        s.old, s.new = Side(s.p, tree(tmp / "old", False)), Side(s.p, tree(tmp / "new", patched))
        vm = s.vm = s.old.vm; new = lambda c, *a: (o := Obj(c), vm.invoke("invoke-direct", c, "<init>()V", [o]))[0]
        ref = lambda x: (r := Obj(PA + "immutable/MutableReference;"), r.f.update(immutable=x, mutable=x))[0]
        s.us, s.imm = new, PA + "immutable/Immutable;"
        system = Obj(PA + "MutableSystemState;"); perms = new(PA + "immutable/MutableIndexedMap;"); system.f["permissionsReference"] = ref(perms); system.f["permissions"] = perms
        s.users = new(PA + "immutable/MutableIntReferenceMap;"); st = Obj(STATE)
        st.f.update(externalStateReference=ref(Obj("X")), systemStateReference=ref(system), userStatesReference=ref(s.users))
        s.p.svc.f["state"] = st; s.put_user(s.users, 0)
        s.policy = Obj(POLICY); lst = Obj(PA + "immutable/MutableIndexedListSet;"); lst.f["list"] = Obj("NOLIST"); s.policy.f["onPermissionFlagsChangedListeners"] = lst
        s.runs = s.old_checks = s.new_checks = s.old_q = s.new_q = s.sent = 0

    def put_user(s, users, u): s.vm.invoke("invoke-virtual", users.cls, "put(I%s)V" % s.imm, [users, u, s.us(PA + "MutableUserState;")])

    def mutate(s, f):  # AccessCheckingService.mutateState: copy, change the copy, publish it
        old = s.p.svc.f["state"]; st = s.vm.invoke("invoke-virtual", old.cls, "toMutable()" + STATE, [old])
        scope = Obj(SCOPE); s.vm.invoke("invoke-direct", SCOPE, "<init>(%sAccessState;%s)V" % (PA, STATE), [scope, old, st])
        f(scope); s.p.svc.f["state"] = st

    def flags(s, app, user, perm, value):
        s.mutate(lambda sc: s.vm.invoke("invoke-virtual", POLICY, "updatePermissionFlags(%sIILjava/lang/String;II)Z" % SCOPE, [s.policy, sc, app, user, perm, -1, value]))

    def add_user(s, u):
        def f(sc):
            m = sc.f["newState"].f["userStatesReference"]; users = s.vm.invoke("invoke-virtual", m.cls, "mutate()" + s.imm, [m]); s.put_user(users, u)
        s.mutate(f); s.p.users.append(u)

    def check(s, what):
        o, n = s.old.update(), s.new.update()
        assert o[0] == n[0], "%s: audioserver told %s, was %s" % (what, n[0], o[0])
        assert o[1] == n[1], "%s: table differs" % what
        cached = {u for k in ("mUidSources", "mUidMasks") if s.new.o.f.get(k) for u in s.new.o.f[k].f["d"]}
        live = {u * 100000 + a for u in s.p.users for a in s.new.map.f["d"]}
        if s.new.o.f["mDest"]: assert cached <= live, "%s: uids kept that are never asked again: %s" % (what, sorted(cached - live))
        s.runs += 1; s.old_checks += o[2]; s.new_checks += n[2]; s.old_q += o[3]; s.new_q += n[3]; s.sent += len(o[0])
        return n


def main(tmp):
    w = World(tmp); p = w.p; names = w.new.names; rnd = random.Random(7)
    def delegate(d): p.delegate = d; p.pms.f["mCheckPermissionDelegate"] = d and Obj(DELEGATE)
    p.pkgs["android"] = dict(app=1000, users={0})
    for i in range(12): p.pkgs["app%d" % i] = dict(app=10100 + i, users={0}); w.flags(10100 + i, 0, "android.permission.INTERNET", 1); w.flags(10100 + i, 0, names[2], 1)
    p.pkgs["pair"] = dict(app=10100, users={0})
    w.check("start"); mic = lambda uid: (w.old.holds(uid, MIC), w.new.holds(uid, MIC))
    # named cases
    for r in range(3):
        w.flags(10103, 0, MIC, 16); w.check("granted"); assert mic(10103) == (True, True), "grant missing"
        w.flags(10103, 0, MIC, 0); n = w.check("revoked"); assert mic(10103) == (False, False), "revoked microphone still held"
        assert any(k == 0 and 10103 not in u for k, u in n[0]), "revocation not sent in the same run"
    n = w.check("nothing changed"); assert not n[0]
    quiet = n
    w.flags(10104, 0, MIC, 16); w.check("granted"); w.flags(10104, 0, MIC, 16 | 1 << 18); w.check("restricted by policy"); assert mic(10104) == (False, False)
    w.flags(10104, 0, MIC, 16 | 1 << 24); w.check("bit 24"); assert mic(10104) == (False, False)
    p.pkgs["fresh"] = dict(app=10200, users={0}); w.flags(10200, 0, MIC, 1); w.check("installed"); assert mic(10200) == (True, True)
    del p.pkgs["fresh"]; w.check("removed"); assert mic(10200) == (False, False)
    p.pkgs["reused"] = dict(app=10200, users={0}); w.check("uid used again"); w.flags(10200, 0, MIC, 0); w.check("uid used again, no microphone"); assert mic(10200) == (False, False)
    w.add_user(10); w.check("second user"); p.pkgs["app3"]["users"].add(10); w.flags(10103, 10, MIC, 16); w.check("second user, installed"); assert mic(1010103) == (True, True) and mic(10103) == (False, False)
    w.flags(10103, 10, MIC, 0); w.check("second user, revoked"); assert mic(1010103) == (False, False)
    w.flags(10103, 10, MIC, 16); w.check("second user, granted"); p.users.remove(10); w.check("second user removed"); assert mic(1010103) == (False, False); p.users.append(10)
    p.pkgs["app7"]["instant"] = 1; w.flags(10107, 0, MIC, 16); w.check("instant app"); assert mic(10107) == (False, False)
    p.pkgs["app7"]["instant"] = 0; w.check("instant app installed fully"); assert mic(10107) == (True, True)
    p.pkgs["pccapp"] = dict(app=10300, users={0}, pcc=30300); w.flags(10300, 0, MIC, 1); w.check("private compute app")
    w.flags(10300, 0, MIC, 0); w.check("private compute app, revoked"); assert mic(10300) == (False, False)
    w.add_user(95); p.pkgs["app5"]["users"].add(95); w.flags(10105, 95, MIC, 16); w.check("dual app"); assert mic(9510105) == (True, True)
    w.flags(10105, 95, MIC, 0); w.check("dual app, revoked"); assert mic(9510105) == (False, False)
    delegate({(10105, MIC): 0}); w.check("shell override grants"); assert mic(10105) == (True, True)
    w.flags(10106, 0, MIC, 16); w.check("grant below a shell override"); delegate({(10106, MIC): -1}); w.check("shell override denies"); assert mic(10106) == (False, False)
    delegate(None); w.check("shell override gone"); assert mic(10105) == (False, False) and mic(10106) == (True, True)
    for side in (w.old, w.new): p.dead.add(side.vm)
    w.flags(10106, 0, MIC, 0); w.check("audioserver died"); assert not w.old.o.f["mDest"] and not w.new.o.f["mDest"] and w.old.o.f["mIsUpdateDeferred"] == w.new.o.f["mIsUpdateDeferred"] == 1
    assert not w.new.o.f.get("mRunMasks"), "a run was left open"
    p.dead.clear()
    for side in (w.old, w.new): side.o.f["mDest"] = side.dest
    w.check("audioserver back"); assert mic(10106) == (False, False)
    # random mix
    for i in range(120):
        app = 10100 + rnd.randrange(12); user = rnd.choice(p.users); k = rnd.randrange(12); pk = p.pkgs["app%d" % (app - 10100)]
        if k < 5: w.flags(app, user, rnd.choice([MIC, MIC] + list(names)), rnd.choice([0, 1, 2, 4, 16, 1024, 16 | 1 << 18, 1 << 24 | 16]))
        elif k == 5: pk["users"] ^= {user}
        elif k == 6: pk["instant"] = 1 - pk.get("instant", 0)
        elif k == 7: delegate(rnd.choice([None, None, {(app + 100000 * user, MIC): rnd.choice([0, -1])}]))
        elif k == 8: p.users.remove(10) if 10 in p.users else p.users.append(10)
        w.check("random %d kind %d" % (i, k))
    print("%d runs, %d lists sent, all equal. Permission evaluations %d -> %d, package lookups %d -> %d" % (w.runs, w.sent, w.old_checks, w.new_checks, w.old_q, w.new_q))
    delegate(None); del p.pkgs["pccapp"]
    for i in range(12):
        p.pkgs["app%d" % i]["instant"] = 0
        for u in p.users: w.flags(10100 + i, u, "android.permission.INTERNET", 1)
    w.check("settle"); o, n = w.old.update(), w.new.update()
    print("one run without a change: evaluations %d -> %d, package lookups %d -> %d" % (o[2], n[2], o[3], n[3]))
    assert o[2] > 100 and n[2] == 0 and n[3] * 4 < o[3], "no saving"


with tempfile.TemporaryDirectory() as t: main(pathlib.Path(t))
print("ok")
