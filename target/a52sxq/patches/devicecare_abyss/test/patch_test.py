"""Small donor fixture. Use DC_DONOR for an actual, decoded Samsung APK."""
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory
import os

entity = "com/samsung/android/sm/battery/entity/AppUsageEntity"
hook = "    iget-object p1, p1, Lkc/h;->k:Lkc/i;\n"
fixture = {
    "uc/w": ".class public final Luc/w;",
    "uc/v": """.field public final g:Luc/u;
.method public final f()V
    monitor-exit v0

    iget-object p0, p0, Luc/v;->g:Luc/u;
.end method
.method public final g(III)V
    .locals 5
    :cond_3
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z
.end method""",
    "uc/u": "    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V",
    entity: ".field public final a:I",
    "ai/r": hook + "    iput-object p1, v0, Luc/y;->j:Lkc/i;",
    "uc/b0": hook + "    iput-object p1, p0, Luc/b0;->i:Lkc/i;",
}
if "DC_DONOR" in os.environ:
    root = Path(os.environ["DC_DONOR"]) / "smali"
    fixture = {name: (root / (name + ".smali")).read_text() for name in fixture}
    bind = fixture["uc/u"].split(".method public w(")[1].split(".end method")[0]
    for token in ("Lje/y;->b", "Lje/x;->a", "Luc/u;->y(D)", "->setOnClickListener"):
        assert token in bind, token
    comparator = (root / "com/google/android/material/button/d.smali").read_text()
    assert comparator.index("AppUsageEntity;->t:D") < comparator.index("AppUsageEntity;->v:J")


def patch(tmp, original, valid):
    for name, text in original.items():
        path = tmp / "smali" / (name + ".smali")
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text)
    result = run(["python3", "patch.py", str(tmp)], capture_output=True, text=True)
    assert (result.returncode == 0) == valid, result.stderr
    return {f: f.read_text() for f in tmp.rglob("*.smali")}


with TemporaryDirectory() as work:
    tmp = Path(work)
    first = patch(tmp, fixture, True)
    assert patch(tmp, {}, True) == first
    body = "\n".join(first.values())
    assert body.count("AbyssBatteryRow;->update(Luc/v;") == 1
    assert body.count("AbyssBatteryRow;->resume(") == 1
    assert "filled-new-array {p1, p2, p3}, [I" in body
    assert body.count("AbyssBatteryRow;->charge(") == 2
    assert body.count("AbyssBatteryRow;->bind(") == 1
    assert "AbyssBatteryRow;->update(Landroid/view/View;)" not in body
    assert body.index("->setOnClickListener", body.index("invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener")) < body.index("AbyssBatteryRow;->bind(")
    assert "Landroid/widget/Button;" not in next(s for f, s in first.items() if f.name == "AbyssBatteryRow.smali")
    for literal in ("persist.abyss.enabled", "org.ichthys.abyss.BatteryActivity",
                    "content://org.ichthys.abyss.energy", "expected_duration_ms", "expected_mah",
                    "share_capped", "design_estimate", "percent_per_mah"):
        assert '"' + literal + '"' in body, literal
    for name, old, new in (("uc/v", ".locals 5", ".locals 9"),
                           ("uc/u", "setOnClickListener", "setOnLongClickListener"),
                           ("ai/r", "Luc/y;->j:", "Luc/y;->x:")):
        changed = fixture.copy()
        changed[name] = changed[name].replace(old, new)
        assert changed != fixture
        patch(tmp, changed, False)
