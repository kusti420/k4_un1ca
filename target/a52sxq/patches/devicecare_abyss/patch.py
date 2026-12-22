"""Inject into Samsung's native list selection and app binder. Fail closed on donor drift."""
from pathlib import Path
import sys

root = Path(sys.argv[1])
graph = "com/samsung/android/sm/battery/ui/graph/AbyssBatteryRow"
entity = "com/samsung/android/sm/battery/entity/AppUsageEntity"
helper = Path("smali") / (graph + ".smali")
source = (Path(__file__).parent / helper).read_text()
files = {}


def read(name):
    target = root / "smali" / (name + ".smali")
    if list(root.glob("smali*/" + name + ".smali")) != [target]:
        sys.exit(f"missing or duplicate {name}.smali")
    if name not in files:
        files[name] = target.read_text()
    return files[name]


def change(name, before, after):
    text = read(name)
    if text.count(after) == 1:
        if before in text.replace(after, ""):
            sys.exit(f"{name}: duplicate anchor")
        return
    if text.count(before) != 1:
        sys.exit(f"{name}: unexpected anchor {before[:80]}")
    files[name] = text.replace(before, after)


if any(p != root / helper for p in root.glob("smali*/" + graph + ".smali")):
    sys.exit("duplicate AbyssBatteryRow")
# Partial builds may start from the exact previous onStart shortcut.
# Migrate only the known sequence and reject an unrecognized old hook.
legacy = f"""    invoke-virtual {{p0}}, Landroidx/fragment/app/k0;->getView()Landroid/view/View;

    move-result-object v0

    invoke-static {{v0}}, L{graph};->update(Landroid/view/View;)V

"""
old = read("uc/w")
if "AbyssBatteryRow;" in old:
    if old.count(legacy) != 1 or old.count("AbyssBatteryRow;") != 1:
        sys.exit("unrecognized old Abyss shortcut")
    files["uc/w"] = old.replace(legacy, "")

# Transient fields only. Neither the session nor the callback enters Samsung's
# parcel, history, graph nor per-UID cache.
anchor = ".field public final g:Luc/u;"
change("uc/v", anchor, anchor + "\n\n.field public abyssCharge:J\n\n.field public abyssRequest:Ljava/lang/Object;\n\n.field public abyssSelection:[I")
anchor = ".field public final a:I"
change(entity, anchor, anchor + "\n\n.field public transient abyssClick:Landroid/view/View$OnClickListener;")

# Both history observers have the same kc/h just before extracting k.
for name, reg, field in (("uc/b0", "p0", "Luc/b0;->i"), ("ai/r", "v0", "Luc/y;->j")):
    anchor = "    iget-object p1, p1, Lkc/h;->k:Lkc/i;"
    if read(name).split(anchor)[-1].count(f"iput-object p1, {reg}, {field}:Lkc/i;") != 1:
        sys.exit(f"{name}: unexpected last-charge receiver")
    change(name, anchor, f"    invoke-static {{{reg}, p1}}, L{graph};->charge(Luc/v;Lkc/h;)V\n\n" + anchor)

# Keep the raw local day and two-hour bin. Calendar.set can normalize a
# skipped hour. The observer overwrites both arguments before the list binds.
anchor = """    monitor-exit v0

    iget-object p0, p0, Luc/v;->g:Luc/u;"""
change("uc/v", anchor, f"""    monitor-exit v0

    invoke-static {{p0}}, L{graph};->resume(Luc/v;)V

    iget-object p0, p0, Luc/v;->g:Luc/u;""")
anchor = ".method public final g(III)V\n    .locals 5"
change("uc/v", anchor, anchor[:-1] + "6\n\n    filled-new-array {p1, p2, p3}, [I\n\n    move-result-object v5")
anchor = "    :cond_3\n    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z"
change("uc/v", anchor, "    :cond_3\n"
       f"    invoke-static {{p0, v0, v1, v5, p1}}, L{graph};->update(Luc/v;Ljava/util/Calendar;I[ILjava/util/ArrayList;)V\n\n"
       + anchor.split("\n")[1])

# The stock listener is assigned unconditionally on each bind, so recycling
# this holder for a regular app restores Samsung's original click behavior.
anchor = "    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V"
change("uc/u", anchor, anchor + f"\n\n    invoke-static {{p1, p2}}, L{graph};->bind(Landroid/view/View;L{entity};)V")

for name, count in (("uc/v", 2), ("uc/u", 1), ("uc/b0", 1), ("ai/r", 1)):
    text = files[name]
    if text.count("AbyssBatteryRow;->") != count:
        sys.exit(f"{name}: unexpected hook count")
    for line in text.splitlines():
        if "AbyssBatteryRow;->" in line and ".method public static " + line.split("->")[1] not in source:
            sys.exit(f"{name}: missing compiled helper method")
for name, text in files.items():
    path = root / "smali" / (name + ".smali")
    if path.read_text() != text:
        path.write_text(text)
(root / helper).parent.mkdir(parents=True, exist_ok=True)
(root / helper).write_text(source)
