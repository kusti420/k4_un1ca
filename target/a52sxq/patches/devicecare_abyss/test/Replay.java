package com.samsung.android.sm.battery.ui.graph;

import android.content.Context;
import android.os.Bundle;
import android.os.SemSystemProperties;
import android.view.View;

import com.samsung.android.sm.battery.entity.AppUsageEntity;
import com.samsung.android.sm.core.data.PkgUid;

import java.time.Instant;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;

public final class Replay {
    private static AppUsageEntity app(String name, double share) {
        AppUsageEntity item = new AppUsageEntity(0);
        item.b = new PkgUid(name, 0);
        item.t = share;
        return item;
    }

    private static kc.i stats(int tenths, double mah, List<AppUsageEntity> apps) {
        kc.i stats = new kc.i();
        stats.a = tenths;
        stats.b = mah;
        stats.e = new HashMap<>();
        for (AppUsageEntity item : apps) stats.e.put(item.b.a, item);
        return stats;
    }

    private static void setup(uc.v owner) {
        owner.c = new Context();
        owner.g = new uc.u() {};
        owner.a = new androidx.recyclerview.widget.RecyclerView(owner.c) {};
        owner.b = new android.widget.TextView();
        owner.c.usage = new Bundle();
        owner.c.usage.putLong("duration_ms", 30000);
        owner.c.usage.putDouble("mah", 45);
    }

    private static AbyssBatteryRow submit(uc.v owner, int type, List<AppUsageEntity> visible) {
        int calls = owner.c.calls;
        AbyssBatteryRow.update(owner, Calendar.getInstance(), type, new int[]{type, 5, type == 101 ? 8 : 24},
                new ArrayList<>(visible));
        assert calls == owner.c.calls; // provider is deferred
        return (AbyssBatteryRow) owner.abyssRequest;
    }

    private static AppUsageEntity deliver(AbyssBatteryRow task) {
        AppUsageEntity item = task.doInBackground();
        task.onPostExecute(item);
        return item;
    }

    private static Bundle tap(uc.v owner, AppUsageEntity item) {
        View view = new View(owner.c);
        owner.c.started = null;
        AbyssBatteryRow.bind(view, item);
        view.listener.onClick(view);
        Bundle extras = owner.c.started.extras;
        assert extras.getDouble("expected_mah") == item.d;
        assert extras.getLong("expected_duration_ms") == item.v;
        View.OnClickListener stock = v -> {};
        view.setOnClickListener(stock);
        AbyssBatteryRow.bind(view, app("regular", 1));
        assert view.listener == stock;
        return extras;
    }

    public static void main(String[] args) {
        ZoneId zone = ZoneId.of("Europe/Tallinn");
        for (String date : List.of("2026-03-30", "2026-10-26")) {
            long now = Instant.parse(date + "T12:00:00Z").toEpochMilli();
            long[] day = AbyssBatteryRow.bounds(now, zone, 100, 5, 24, 0);
            long[] bin = AbyssBatteryRow.bounds(now, zone, 101, 5, 2, 0);
            int shift = date.contains("03-30") ? -1 : 1;
            assert day[1] - day[0] == (24 + shift) * 3600000;
            assert bin[1] - bin[0] == (2 + shift) * 3600000;
            assert bin[0] == day[0] + 7200000;
            assert AbyssBatteryRow.bounds(now, zone, 100, 6, 24, 0)[1] == now;
        }
        uc.y owner = new uc.y();
        setup(owner);
        AppUsageEntity system = app("android", 3);
        system.u = 1000;
        AppUsageEntity pkg = app("org.ichthys.abyss", 0.1);
        List<AppUsageEntity> visible = List.of(system, app("other", 0.4), pkg);
        owner.i = new HashMap<>();
        owner.i.put(5, stats(100, 225, visible));
        owner.h = new HashMap<>();
        owner.h.put(5, java.util.Map.of(8, stats(20, 45, visible)));
        owner.j = stats(0, 0, List.of());
        kc.h history = new kc.h();
        history.b = 1712345678123L;
        AbyssBatteryRow.charge(owner, history);
        AppUsageEntity row = deliver(submit(owner, 100, visible));
        assert row.t == 2 && row.v == 30000 && row.b.b == 0;
        assert owner.g.v.equals(List.of(system, row, visible.get(1)));
        assert owner.i.get(5).e.size() == 3 && owner.i.get(5).e.containsValue(pkg);
        assert owner.a.visibility == View.VISIBLE && owner.b.visibility == View.GONE;
        Bundle period = tap(owner, row);
        assert !period.getBoolean("share_capped") && !period.getBoolean("design_estimate");
        assert period.getDouble("percent_per_mah") == 10.0 / 225;
        AbyssBatteryRow previous = submit(owner, 101, visible);
        AppUsageEntity late = previous.doInBackground();
        AbyssBatteryRow charge = submit(owner, 102, List.of());
        assert previous.isCancelled();
        row = deliver(charge);
        previous.onPostExecute(late);
        assert owner.g.t == 102 && owner.g.v.equals(List.of(row)) && row.t == 1;
        period = tap(owner, row);
        assert period.getLong("start_ms") == history.b && period.getBoolean("design_estimate");
        List<AppUsageEntity> capped = List.of(app("one", 79.9), app("two", 19.9));
        owner.i.put(5, stats(1000, 2250, capped));
        row = deliver(submit(owner, 100, capped));
        assert row.t == 2.0 && tap(owner, row).getBoolean("share_capped");
        assert owner.g.v.stream().mapToLong(r -> Math.round(r.t * 10)).sum() == 1000;
        assert capped.get(0).t == 79.9 && capped.get(1).t == 19.9;
        AppUsageEntity full = app("full", 100);
        full.u = 10098;
        full.F = new com.samsung.android.sm.battery.entity.AnomalyInfo();
        owner.i.put(5, stats(1000, 2250, List.of(full)));
        row = deliver(submit(owner, 100, List.of(full)));
        assert row.t == 2 && tap(owner, row).getDouble("percent_per_mah") > 0;
        AppUsageEntity copy = owner.g.v.get(0);
        assert copy != full && copy.t == 98 && full.t == 100;
        assert copy.u == full.u && copy.F == full.F && copy.abyssClick == null;
        row = deliver(submit(owner, 100, java.util.Arrays.asList(null, full)));
        assert owner.g.v.size() == 2 && row.t == 2;
        java.util.Random random = new java.util.Random(231);
        for (int count = 0; count < 500; count++) {
            ArrayList<AppUsageEntity> apps = new ArrayList<>();
            for (int n = 0; n < 20; n++) apps.add(app("p" + n, random.nextInt(300) / 10.0));
            owner.i.put(5, stats(1000, 2250, apps));
            owner.c.usage.putDouble("mah", random.nextDouble() * 4500 + 1);
            row = deliver(submit(owner, 100, apps));
            long total = owner.g.v.stream().mapToLong(r -> Math.round(r.t * 10)).sum();
            assert total <= 1000;
            assert !tap(owner, row).getBoolean("share_capped") || total == 1000;
            for (int index = 1; index < owner.g.v.size(); index++) {
                assert owner.g.v.get(index - 1).t >= owner.g.v.get(index).t;
            }
        }
        for (double invalid : new double[]{0, -1, Double.NaN, Double.POSITIVE_INFINITY}) {
            owner.c.usage.putDouble("mah", invalid);
            assert deliver(submit(owner, 100, visible)) == null;
        }
        owner.c.usage.putDouble("mah", 45);
        deliver(submit(owner, 100, List.of(full)));
        owner.c.usage = null;
        assert deliver(submit(owner, 100, List.of())) == null && owner.g.v.isEmpty();
        owner.c.target.uid = 1001;
        assert deliver(submit(owner, 100, visible)) == null;
        owner.c.target = null;
        assert deliver(submit(owner, 100, visible)) == null;
        int[] selections = {0};
        uc.v lifecycle = new uc.v() {
            @Override public void g(int type, int day, int hour) {
                assert type == 103 && day == 6 && hour == 24;
                selections[0]++;
            }
        };
        AbyssBatteryRow.resume(lifecycle);
        assert selections[0] == 0;
        lifecycle.abyssSelection = new int[]{103, 6, 24};
        AbyssBatteryRow.resume(lifecycle);
        assert selections[0] == 1;
        SemSystemProperties.value = "0";
        lifecycle.abyssRequest = owner.abyssRequest;
        AbyssBatteryRow.resume(lifecycle);
        assert selections[0] == 2;
        assert submit(owner, 100, visible) == null;
        SemSystemProperties.value = "1";
        android.os.Process.uid = 1001000;
        assert submit(owner, 100, visible) == null;
        android.os.Process.uid = 1000;
        uc.b0 summary = new uc.b0();
        setup(summary);
        summary.h = new HashMap<>();
        List<AppUsageEntity> apps = List.of(system, app("b", 1.5), app("c", 1));
        summary.h.put(5, stats(100, 225, apps));
        row = deliver(submit(summary, 100, apps));
        assert summary.g.v.equals(List.of(system, row, apps.get(1)));
        summary.c.usage.putDouble("mah", 0.1);
        deliver(submit(summary, 100, apps));
        assert summary.g.v.equals(apps);
        List<AppUsageEntity> expanded = List.of(app("a", 39), app("b", 35),
                app("c", 30), app("d", 20));
        summary.h.put(5, stats(1000, 2250, expanded));
        summary.c.usage.putDouble("mah", 900);
        row = deliver(submit(summary, 100, expanded.subList(0, 3)));
        assert summary.g.v.size() == 3 && summary.g.v.get(0) == row;
        assert row.t == 24.4 && summary.g.v.get(1).t == 23.8;
    }
}
