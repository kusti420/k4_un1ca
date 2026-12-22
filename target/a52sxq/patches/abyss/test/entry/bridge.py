#!/usr/bin/env python3
"""Replay Samsung graph -> provider -> tapped detail. Optionally pass both module roots for separate checkouts."""
import ast
from pathlib import Path
import subprocess
import sys
import tempfile


def fixture(path, name):
    """Reuse the two host stub dictionaries without running either test runner."""
    value, = (node.value for node in ast.parse(path.read_text()).body
              if isinstance(node, ast.Assign) and getattr(node.targets[0], "id", None) == name)
    return ast.literal_eval(value)


def splice(text, old, new):
    if text.count(old) != 1:
        raise ValueError(f"Expected one host binding: {old}")
    return new.join(text.split(old))


def sandbox(text):
    return splice(text, 'new File("/data/misc/abyss/out")', 'new File(".")')


def activity(source):
    # Compile real Intent reads, ledger load and stale guard. Replace only the UI callbacks.
    start = source.index("long from = getIntent()")
    inputs = source[start:source.index("try {", start)]
    start = source.index("private void load(long from, long until)")
    end = "\n    }\n"
    load = source[start:source.index(end, start) + len(end)]
    return """
package org.ichthys.abyss;
import java.io.File;
import java.util.*;
import android.content.Intent;
public final class Detail {
    Intent intent;
    BatteryPeriod period;
    boolean skipped, design, capped, stale, shown;
    double scale;
    long selected;
    final Detail body = this;
    static class R { static class string { static int zzzz_energy_skipped = 1; } }
    Intent getIntent() { return intent; }
    void runOnUiThread(Runnable r) { r.run(); }
    boolean isFinishing() { return false; }
    boolean isDestroyed() { return false; }
    void removeAllViews() {}
    void header() {}
    void note(int id) { assert id == R.string.zzzz_energy_skipped; stale = true; }
    void show(int index) { assert index == 0; shown = true; }

    public Detail(Intent tap) {
        intent = tap;
        """ + inputs + """
        load(from, until);
    }

    public void verify(double mah, long ms, double percent, boolean partial,
                       boolean normalized, boolean estimated) {
        assert shown && !stale && period.total == mah && period.duration == ms;
        assert (skipped || period.partial || period.unavailable) == partial;
        assert capped == normalized && design == estimated;
        assert Math.round(period.total * scale * 10) == Math.round(percent * 10);
        assert Arrays.stream(period.tenths(scale)).sum() == Math.round(percent * 10);
        assert Arrays.stream(period.tenths(1)).sum() == Math.round(mah * 10);
    }

    public void verifyStale() { assert stale && !shown && period == null; }
    """ + sandbox(load) + "}"


REPLAY = r'''
package com.samsung.android.sm.battery.ui.graph;
import android.content.*;
import android.os.Bundle;
import android.view.View;
import com.samsung.android.sm.battery.entity.AppUsageEntity;
import com.samsung.android.sm.core.data.PkgUid;
import org.ichthys.abyss.Detail;
import java.nio.file.*;
import java.util.*;
import java.time.*;

public class BridgeTest {
    static final uc.y owner = new uc.y();
    // Pick a test offset where local time is noon to avoid a midnight race.
    static final ZoneOffset zone = ZoneOffset.ofHours(12 - ZonedDateTime.now(ZoneOffset.UTC).getHour());
    static final long day = LocalDate.now(zone).minusDays(1).atStartOfDay(zone).toInstant().toEpochMilli();
    static final long hour = 3600000;
    static final Path ledger = Path.of("energy.jsonl");

    static String row(long start, int duration, int mah) {
        return "{\"version\":1,\"start_ms\":" + start + ",\"duration_ms\":" + duration
                + ",\"measured_source\":\"charge_counter\",\"measured_mah\":" + mah
                + ",\"parts\":{\"screen\":{\"mah\":1},\"wifi\":{\"mah\":" + (mah-1) + "}}}\n";
    }

    static AbyssBatteryRow submit(int type, double share) {
        AppUsageEntity stock = new AppUsageEntity(0);
        stock.b = new PkgUid("stock", 0);
        stock.t = share;
        kc.i stats = new kc.i();
        stats.a = type == 102 ? 0 : 100;
        stats.b = type == 102 ? 0 : 80;
        stats.e = new HashMap<>();
        stats.e.put("stock", stock);
        owner.i.put(5, stats);
        owner.h.put(5, Map.of(8, stats));
        owner.j = stats;
        int calls = owner.c.calls;
        AbyssBatteryRow.update(owner, Calendar.getInstance(TimeZone.getTimeZone(zone)), type,
                new int[]{type, 5, type == 101 ? 8 : 24}, new ArrayList<>(List.of(stock)));
        assert owner.c.calls == calls && owner.abyssRequest != null;
        return (AbyssBatteryRow)owner.abyssRequest;
    }

    static Intent click(AppUsageEntity item) {
        owner.c.started = null;
        View view = new View(owner.c);
        AbyssBatteryRow.bind(view, item);
        view.listener.onClick(view);
        return owner.c.started;
    }

    static Intent check(int type, double stock, long from, long until, double mah, long ms,
                        double percent, double rate, boolean partial, boolean normalized) {
        AbyssBatteryRow task = submit(type, stock);
        int calls = owner.c.calls;
        AppUsageEntity item = task.doInBackground();
        assert owner.c.calls == calls + 1 && item != null;
        Bundle usage = owner.c.usage;
        assert usage.getDouble("percent") == Math.round(mah * (type == 102 ? 1.0/45 : .125) * 10) / 10.0;
        assert usage.getBoolean("partial") == partial;
        assert usage.getDouble("mah") == mah && usage.getLong("duration_ms") == ms;
        task.onPostExecute(item);
        assert item.t == percent && item.v == ms && item.d == mah;
        assert owner.g.v.size() == 2 && owner.g.v.contains(item) && owner.g.t == type;
        assert owner.g.v.get(0).t >= owner.g.v.get(1).t;
        AppUsageEntity original = owner.i.get(5).e.get("stock");
        assert original.t == stock;
        if (normalized) {
            assert !owner.g.v.contains(original);
            assert owner.g.v.stream().mapToLong(r -> Math.round(r.t*10)).sum() == 1000;
        }
        Intent intent = click(item);
        Bundle extras = intent.extras;
        assert extras.getLong("start_ms") == from;
        assert until == 0 ? extras.getLong("end_ms") > day + 24*hour : extras.getLong("end_ms") == until;
        assert extras.getLong("expected_duration_ms") == ms && extras.getDouble("expected_mah") == mah;
        assert Math.abs(extras.getDouble("percent_per_mah") - rate) < 1e-12;
        assert extras.getBoolean("share_capped") == normalized;
        assert extras.getBoolean("design_estimate") == (type == 102);
        new Detail(intent).verify(mah, ms, percent, partial, normalized, type == 102);
        return intent;
    }

    public static void main(String[] args) throws Exception {
        owner.c = new Context();
        owner.g = new uc.u() {};
        owner.a = new androidx.recyclerview.widget.RecyclerView(owner.c) {};
        owner.b = new android.widget.TextView();
        owner.i = new HashMap<>();
        owner.h = new HashMap<>();
        long bin = day + 8*hour;
        kc.h history = new kc.h();
        history.b = bin;
        AbyssBatteryRow.charge(owner, history);
        assert submit(100, 1).doInBackground() == null;
        String rows = row(day-1000, 4000, 8) + row(bin-1000, 5000, 10);
        Files.writeString(ledger, row(day, 1000, 18));
        check(100, 1, day, day+24*hour, 18, 1000, 2.3, .125, false, false);
        Files.writeString(ledger, rows);
        check(100, 1, day, day+24*hour, 16, 8000, 2, .125, false, false);
        check(100, 99.8, day, day+24*hour, 16, 8000, 2, .125*100/101.8, false, true);
        check(100, 198, day, day+24*hour, 16, 8000, 1, .0625, false, true);
        AbyssBatteryRow late = submit(100, 1);
        AppUsageEntity old = late.doInBackground();
        assert old != null;
        check(101, 2, bin, bin+2*hour, 8, 4000, 1, .125, false, false);
        late.onPostExecute(old);
        assert late.isCancelled() && owner.g.t == 101 && click(old) == null;
        check(102, 3, bin, 0, 8, 4000, .2, 1.0/45, false, false);
        Files.writeString(ledger, rows + "{broken\n");
        Intent tap = check(100, 2, day, day+24*hour, 16, 8000, 2, .125, true, false);
        Files.writeString(ledger, row(day, 8000, 17));
        new Detail(tap).verifyStale();
        Files.writeString(ledger, row(day, 8001, 16));
        new Detail(tap).verifyStale();
        System.out.println("Abyss bridge passed: empty, tie rounding, day, two-hour, charge, two normalized, partial, late task/tap, stale mAh and duration");
    }
}
'''


def main(abyss, care):
    stubs = fixture(abyss / "test/entry/provider.py", "STUBS")
    fakes = fixture(care / "test/host.py", "fakes")
    fakes["android.content.Context"] = splice(fakes["android.content.Context"], "return usage;",
        "return usage = new org.ichthys.abyss.BatteryProvider().call(method, arg, extras);")
    fakes["android.os.Bundle"] += """
        public long getLong(String k, long d) { return (long)values.getOrDefault(k, d); }
        public double getDouble(String k, double d) { return (double)values.getOrDefault(k, d); }
        public boolean getBoolean(String k, boolean d) { return (boolean)values.getOrDefault(k, d); }
    """
    fakes["android.content.Intent"] += """
        public long getLongExtra(String k, long d) { return extras.getLong(k,d); }
        public double getDoubleExtra(String k, double d) { return extras.getDouble(k,d); }
        public boolean getBooleanExtra(String k, boolean d) { return extras.getBoolean(k,d); }
    """
    for key, body in fakes.items():
        name = key.rsplit(".", 1)[1]
        stubs[key.split("<")[0]] = f'@SuppressWarnings("unchecked") public class {name} {{ {body} }}'
    src = abyss / "app/src/org/ichthys/abyss"
    with tempfile.TemporaryDirectory(prefix="abyss-bridge-") as work:
        root = Path(work)
        for key, body in stubs.items():
            package, name = key.rsplit(".", 1)
            (root / f"{name}.java").write_text(f"package {package};\n{body}\n")
        (root / "BatteryProvider.java").write_text(sandbox((src / "BatteryProvider.java").read_text()))
        (root / "Detail.java").write_text(activity((src / "BatteryActivity.java").read_text()))
        (root / "BridgeTest.java").write_text(REPLAY)
        files = [p for p in (care / "src/stubs").rglob("*.java") if p.parent.name != "l7"]
        files.extend(src / f"{name}.java" for name in ("ModJson", "BatterySession", "BatteryPeriod"))
        files.append(care / "src/AbyssBatteryRow.java")
        subprocess.run(["javac", "-J-XX:ActiveProcessorCount=1", "-J-Xmx256m", "--release", "11",
                        "-d", ".", *files, *sorted(root.glob("*.java"))], cwd=root, check=True)
        subprocess.run(["java", "-XX:ActiveProcessorCount=1", "-Xmx128m", "-ea", "-cp", ".",
                        "com.samsung.android.sm.battery.ui.graph.BridgeTest"], cwd=root, check=True)


if __name__ == "__main__":
    if len(sys.argv) == 1:
        module = Path(__file__).resolve().parents[2]
        main(module, module.parent / "devicecare_abyss")
    elif len(sys.argv) == 3:
        main(Path(sys.argv[1]).resolve(), Path(sys.argv[2]).resolve())
    else:
        sys.exit("usage: bridge.py [ABYSS_ROOT DEVICECARE_ABYSS_ROOT]")
