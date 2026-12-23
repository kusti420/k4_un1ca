"""K4 pages for a second user or guest: no header without a row, no blank page. Runs the shipped EmptyGroups smali.

    empty_groups.py [settings module dir]
"""
import sys
from pathlib import Path

ROOT = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).parent.parent).resolve()
sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parent / "../../hma/src/test"))
from smali_vm import VM, Obj, methods  # noqa: E402

CLS = "Lcom/samsung/android/settings/extended/EmptyGroups;"
GROUP = "Landroidx/preference/PreferenceGroup;"
FRAGMENT = "Lcom/android/settings/dashboard/DashboardFragment;"
K4 = "com.samsung.android.settings.extended."

smali = ROOT / "SecSettings.apk/smali_classes3/com/samsung/android/settings/extended/EmptyGroups.smali"
assert smali.is_file(), "EmptyGroups.smali is missing: empty headers and pages stay for a second user"
call = "invoke-static {p0}, %s->apply(%s)V" % (CLS, FRAGMENT)
assert (ROOT / "customize.sh").read_text().count(call) == 1, "DashboardFragment.onResume does not call EmptyGroups"
CODE = methods(smali.read_text(), CLS)


def row(shown=True):
    return Obj("row", shown=shown, title="row", kids=None)


def group(*kids, title="Header", shown=True):
    return Obj("group", shown=shown, title=title, kids=list(kids))


def gap():
    return group(title=None)


def run(screen, owner=False, name=K4 + "ui.UISettingsFragment", context="context"):
    """(groups hidden by the call, was the page closed)."""
    hidden, closed = [], []

    def hide(p, value):
        assert not value and p.kids, "only a group with rows may be hidden"
        p.shown = False
        hidden.append(p.title)

    mocks = {
        "Ljava/lang/Object;->getClass()Ljava/lang/Class;": lambda f: f,
        "Ljava/lang/Class;->getName()Ljava/lang/String;": lambda f: name,
        "Ljava/lang/String;->startsWith(Ljava/lang/String;)Z": lambda s, p: s.startswith(p),
        "Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;": lambda f: context,
        "Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z": lambda c: owner,
        "Landroidx/preference/PreferenceFragmentCompat;->getPreferenceScreen()Landroidx/preference/PreferenceScreen;":
            lambda f: screen,
        GROUP + "->getPreferenceCount()I": lambda g: len(g.kids),
        GROUP + "->getPreference(I)Landroidx/preference/Preference;": lambda g, i: g.kids[i],
        "Landroidx/preference/Preference;->isVisible()Z": lambda p: p.shown,
        "Landroidx/preference/Preference;->setVisible(Z)V": hide,
        "Landroidx/preference/Preference;->getTitle()Ljava/lang/CharSequence;": lambda p: p.title,
        "Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z": lambda s: not s,
        "instance-of " + GROUP: lambda p: p.kids is not None,
        "Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;": lambda f: "activity",
        "Landroid/app/Activity;->finish()V": lambda a: closed.append(a),
    }
    mocks = {k.split("(")[0]: v for k, v in mocks.items()}
    VM(CODE, mocks).invoke(CLS + "->apply(%s)V" % FRAGMENT, [Obj("fragment")])
    return hidden, bool(closed)


def check(what, got, want):
    assert got == want, "%s: got %r, want %r" % (what, got, want)


# the UI settings page a second user saw on 9.3.240: one row, then two headers with every row hidden
def ui():
    return group(row(False), row(), group(row(False), row(False), title="Home screen clock"),
                 group(row(False), row(False), title="Experimental"), title=None)


# the Spoof settings page they saw: nothing but a gap
def spoof():
    return group(row(False), row(False), gap(), row(False), row(False), title="Spoof settings")


check("UI page", run(ui()), (["Home screen clock", "Experimental"], False))
check("Spoof page", run(spoof()), ([], True))
check("System page: only the last row is theirs",
      run(group(group(row(False), title="Kernel"), group(row(False), row(False), title="Graphics"), gap(), row())),
      (["Kernel", "Graphics"], False))
check("every group empty", run(group(group(row(False), title="A"), gap())), (["A"], True))
check("nested groups", run(group(group(group(row(False), title="inner"), title="outer"), row())),
      (["inner", "outer"], False))
check("a group with a row stays", run(group(group(row(False), row(), title="A"))), ([], False))
check("a group already hidden is left alone", run(group(group(row(False), title="A", shown=False), row())), ([], False))
# unknown state: stock behaviour
check("a titled group with no children yet", run(group(group(title="Apps"))), ([], False))
check("a page with no preferences at all", run(group()), ([], False))
check("no screen", run(None), ([], False))
check("no context", run(ui(), context=None), ([], False))
# the owner and every page outside the K4 ones are untouched
for page in (ui(), spoof()):
    check("owner", run(page, owner=True), ([], False))
    check("stock page", run(page, name="com.android.settings.wifi.WifiSettings"), ([], False))
print("Empty groups: second user UI, spoof and system pages, nested and unknown cases; owner and stock pages untouched")
