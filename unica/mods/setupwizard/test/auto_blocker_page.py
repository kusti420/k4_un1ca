#!/usr/bin/env python3
"""The Samsung services page of the setup wizard, built from its smali (9.3.247): every app but Auto Blocker.

Usage: auto_blocker_page.py [--unpatched]
"""
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE / "../../hma/src/test"), str(HERE / "..")]
from smali_vm import VM, Obj, methods  # noqa: E402
from hide_auto_blocker import patch  # noqa: E402

text = (HERE / "AlternativePermissionList.smali").read_text()
code = methods(text if "--unpatched" in sys.argv else patch(text), "Ll6/e;")
PM = "Landroid/content/pm/PackageManager;"


class Iter:
    def __init__(self, items):
        self.items = list(items)


def page(packages):
    found = [Obj("ResolveInfo", activityInfo=p and Obj("ActivityInfo", packageName=p, enabled=True, exported=True, metaData=None)) for p in packages]
    mocks = {
        "Landroid/content/Intent;-><init>": lambda *a: None,
        "Landroid/content/Context;->getPackageManager": lambda c: "pm",
        PM + "->queryIntentActivities": lambda pm, i, f: found,
        "Landroid/content/pm/ResolveInfo$DisplayNameComparator;-><init>": lambda *a: None,
        "Ljava/util/List;->sort": lambda *a: None,
        "Ljava/util/List;->iterator": Iter,
        "Ljava/util/Iterator;->hasNext": lambda i: bool(i.items),
        "Ljava/util/Iterator;->next": lambda i: i.items.pop(0),
        PM + "->getPackageInfo": lambda pm, p, f: Obj("PackageInfo", applicationInfo=p, requestedPermissions=None),
        "Landroid/content/pm/PackageItemInfo;->loadLabel": lambda info, pm: "label of " + info,
        "Landroid/text/TextUtils;->isEmpty": lambda s: not s,
        "Ljava/lang/String;->equals": lambda s, o: s == o,
        "Ljava/util/ArrayList;-><init>": lambda a: None,
        "Ljava/util/ArrayList;->add": lambda a, v: a.append(v) or True,
        "Ljava/lang/Object;-><init>": lambda o: None,
        "Ljava/lang/StringBuilder;-><init>": lambda b, s: b.append(s),
        "Ljava/lang/StringBuilder;->append": lambda b, v: b.append(str(v)) or b,
        "Ljava/lang/StringBuilder;->toString": "".join,
        "Ljava/util/Arrays;->toString": str,
        "Landroid/util/Log;->i": lambda *a: 0,
        "Landroid/util/Log;->w": lambda *a: 0,
        "Landroid/util/Log;->d": lambda *a: 0,
    }
    vm = VM(code, mocks, {})
    key = next(k for k in code if "->g(" in k)
    return [e.b for e in vm.call(key, "activity")]


AB, A, B = "com.samsung.android.rampart", "com.samsung.android.rubin.app", "com.samsung.android.smartsuggestions"
bad = 0
for packages, want in (([AB, A, B], [A, B]), ([A, AB], [A]), ([AB], []), ([A, B], [A, B]), ([None, AB, B], [B]), ([], [])):
    got = page(packages)
    print("ok  " if got == want else "FAIL", packages, "->", got)
    bad += got != want
sys.exit("%d failed" % bad if bad else 0)
