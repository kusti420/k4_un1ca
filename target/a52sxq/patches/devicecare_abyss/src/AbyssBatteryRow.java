package com.samsung.android.sm.battery.ui.graph;

import android.content.Context;
import android.content.Intent;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Bundle;
import android.os.Process;
import android.os.SemSystemProperties;
import android.util.Log;
import android.view.View;

import com.samsung.android.sm.battery.entity.AppUsageEntity;
import com.samsung.android.sm.core.data.PkgUid;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Comparator;
import java.util.Map;

/**
 * One request per Samsung graph selection. Device Care renders its original
 * rows immediately. Only the current request can publish a replacement list.
 * Never mutate the shared kc.i map or the UID totals behind the graph.
 */
@SuppressWarnings("deprecation")
public final class AbyssBatteryRow extends AsyncTask<Void, Void, AppUsageEntity>
        implements View.OnClickListener {
    private static final String TAG = "AbyssBatteryRow";
    private static final String PACKAGE = "org.ichthys.abyss";
    private static final int DAY = 100, TWO_HOURS = 101, SINCE_CHARGE = 102;

    private final uc.v owner;
    private final Calendar date;
    private final int type;
    private final Bundle period = new Bundle();
    private final ArrayList<AppUsageEntity> rows;
    private final double stockRate;
    private final ArrayList<AppUsageEntity> summaryPool;
    private final boolean refillSummary;

    public static void charge(uc.v owner, kc.h history) {
        owner.abyssCharge = history.b;
    }

    // Same lookups as uc/y.d and uc/b0.d. Use the actual Samsung start of
    // charge history, including its fallback when no full charge was seen.
    private static kc.i stats(uc.v owner, int type, int day, int hour) {
        if (owner instanceof uc.b0) {
            uc.b0 summary = (uc.b0) owner;
            return type == SINCE_CHARGE ? summary.i : summary.h.get(day);
        }
        uc.y detail = (uc.y) owner;
        if (type == SINCE_CHARGE) return detail.j;
        if (type == DAY) return detail.i.get(day);
        Map<Integer, kc.i> buckets = detail.h.get(day);
        return buckets == null ? null : buckets.get(hour);
    }

    static long[] bounds(long now, ZoneId zone, int type, int day, int hour, long charge) {
        if (type == SINCE_CHARGE) return new long[]{charge, now};
        LocalDate local = java.time.Instant.ofEpochMilli(now).atZone(zone).toLocalDate()
                .plusDays(day - 6);
        LocalDateTime from = local.atTime(type == DAY ? 0 : hour, 0);
        // Use local boundaries, including both occurrences of a repeated hour.
        LocalDateTime until = from.plusHours(type == DAY ? 24 : 2);
        return new long[]{from.atZone(zone).toInstant().toEpochMilli(),
                Math.min(now, until.atZone(zone).toInstant().toEpochMilli())};
    }

    private static boolean abyss(AppUsageEntity item) {
        return item.a == 0 && item.b != null && item.b.b == 0 && PACKAGE.equals(item.b.a);
    }

    private AbyssBatteryRow(uc.v owner, Calendar date, int type, long[] range,
                            kc.i stats, ArrayList<AppUsageEntity> visible) {
        this.owner = owner;
        this.date = date;
        this.type = type;
        rows = new ArrayList<>(visible.size() + 1);
        for (AppUsageEntity item : visible) if (item != null && !abyss(item)) rows.add(item);
        refillSummary = rows.size() < visible.size();
        period.putLong("start_ms", range[0]);
        period.putLong("end_ms", range[1]);

        // A summary is already limited to 3. Only if the combined period
        // overflows do we need to reapply Samsung's visibility filter to all
        // candidates to give both screens exactly the same denominator.
        summaryPool = owner instanceof uc.b0 && stats != null
                ? new ArrayList<>(stats.e.values()) : null;
        // jc/f.b uses discharge tenths and total mAh.
        stockRate = stats != null && stats.a > 0 && stats.b > 0
                ? stats.a / 10.0 / stats.b : 0;
    }

    // Called from uc/v.f at onStart. Restore native rows synchronously
    // even if the repository reuses its last graph or Abyss was disabled.
    public static void resume(uc.v owner) {
        int[] keys = owner.abyssSelection;
        if (keys != null && (owner.abyssRequest != null || enabled())) {
            owner.g(keys[0], keys[1], keys[2]);
        }
    }

    public static void update(uc.v owner, Calendar date, int type, int[] keys,
                              ArrayList<AppUsageEntity> visible) {
        owner.abyssSelection = keys;
        if (owner.abyssRequest != null) {
            AbyssBatteryRow previous = (AbyssBatteryRow) owner.abyssRequest;
            previous.cancel(false);
            owner.abyssRequest = null;
            // uc/v.g hides the adapter without replacing its list when empty.
            if (visible.isEmpty() && owner.g != null && owner.g.v == previous.rows) {
                owner.g.v = new ArrayList<>();
                owner.g.f();
            }
        }
        try {
            if (!enabled()) return;
            int day = keys[1], hour = keys[2];
            long[] range = bounds(System.currentTimeMillis(), date.getTimeZone().toZoneId(),
                    type, day, hour, owner.abyssCharge);
            if (range[0] <= 0 || range[0] >= range[1]) return;
            AbyssBatteryRow task = new AbyssBatteryRow(owner, date, type, range,
                    stats(owner, type, day, hour), visible);
            owner.abyssRequest = task;
            task.executeOnExecutor(THREAD_POOL_EXECUTOR);
        } catch (RuntimeException | LinkageError e) {
            Log.w(TAG, "Cannot select battery usage", e);
        }
    }

    private static boolean enabled() {
        return Process.myUid() == 1000 &&
                "1".equals(SemSystemProperties.get("persist.abyss.enabled"));
    }

    private static Intent destination(Context context) {
        if (!enabled()) return null;
        Intent intent = new Intent().setClassName(PACKAGE, PACKAGE + ".BatteryActivity");
        ResolveInfo result = context.getPackageManager().resolveActivity(intent, 0);
        return result != null && result.activityInfo != null
                && result.activityInfo.applicationInfo != null
                && result.activityInfo.applicationInfo.uid == Process.myUid() ? intent : null;
    }

    @Override protected AppUsageEntity doInBackground(Void... unused) {
        try {
            if (isCancelled() || destination(owner.c) == null) return null;
            boolean estimate = !Double.isFinite(stockRate) || stockRate <= 0;
            // The A52s gauge and the daemon both use 45 mAh per percent.
            double rate = estimate ? 1.0 / 45 : stockRate;
            period.putBoolean("design_estimate", estimate);
            period.putDouble("percent_per_mah", rate);
            Bundle usage = owner.c.getContentResolver().call(
                    Uri.parse("content://org.ichthys.abyss.energy"), "usage", null, period);
            if (usage == null || isCancelled()) return null;
            double mah = usage.getDouble("mah");
            long duration = usage.getLong("duration_ms");
            if (!Double.isFinite(mah) || mah <= 0 || duration <= 0) return null;

            if (!Double.isFinite(rate * mah)) return null;
            period.putDouble("expected_mah", mah);
            period.putLong("expected_duration_ms", duration);
            AppUsageEntity item = new AppUsageEntity(0);
            item.b = new PkgUid(PACKAGE, 0);
            item.c = "Abyss";
            item.d = mah;
            item.t = Math.round(rate * mah * 10) / 10.0;
            item.u = Process.myUid();
            item.v = duration;
            item.abyssClick = this;
            return item;
        } catch (RuntimeException | LinkageError e) {
            Log.w(TAG, "Cannot load battery usage", e);
            return null;
        }
    }

    // A recharged day can exceed one full battery. Keep the native detail
    // payload intact except for the same normalized percentage shown in the list.
    private static AppUsageEntity displayCopy(AppUsageEntity source, int tenths) {
        AppUsageEntity copy = new AppUsageEntity(source.a);
        copy.b = source.b;
        copy.c = source.c;
        copy.d = source.d;
        copy.t = tenths / 10.0;
        copy.u = source.u;
        copy.v = source.v;
        copy.w = source.w;
        copy.x = source.x;
        copy.y = source.y;
        copy.z = source.z;
        copy.A = source.A;
        copy.B = source.B;
        copy.C = source.C;
        copy.D = source.D;
        copy.E = source.E;
        copy.F = source.F;
        return copy;
    }

    private static long tenths(ArrayList<AppUsageEntity> items) {
        long sum = 0;
        for (AppUsageEntity item : items) {
            if (item != null && item.t > 0 && !abyss(item)) sum += Math.round(item.t * 10);
        }
        return sum;
    }

    private void normalize(AppUsageEntity item, Comparator<AppUsageEntity> order) {
        period.putBoolean("share_capped", false);
        long amount = Math.round(item.t * 10);
        if (summaryPool != null && (refillSummary || amount > 1000 - tenths(summaryPool))) {
            rows.clear();
            for (AppUsageEntity stock : summaryPool) {
                if (stock != null && !abyss(stock) && ad.n.a(owner.c, stock)) rows.add(stock);
            }
            rows.sort(order);
        }
        long stock = tenths(rows);
        if (amount <= 1000 - stock) return;

        // SDHMS resets its baseline across Abyss. Capping only the missing
        // interval at the remainder could erase the entire valid session.
        double rate = period.getDouble("percent_per_mah");
        double effective = rate * (100.0 / (stock / 10.0 + item.d * rate));
        period.putDouble("percent_per_mah", effective);
        period.putBoolean("share_capped", true);
        int session = (int) Math.round(effective * item.d * 10);
        item.t = session / 10.0;
        if (stock == 0) return;

        // Allocate the remaining tenths by largest remainder. Break equal
        // remainders in Samsung's order. No independent rounding overshoot.
        int budget = 1000 - session;
        int left = budget;
        long[] remainder = new long[rows.size()];
        int[] shares = new int[rows.size()];
        for (int i = 0; i < rows.size(); i++) {
            long scaled = Math.round(rows.get(i).t * 10) * budget;
            shares[i] = (int) (scaled / stock);
            remainder[i] = scaled % stock;
            left -= shares[i];
        }
        while (left-- > 0) {
            int best = 0;
            for (int i = 1; i < remainder.length; i++) {
                if (remainder[i] > remainder[best]) best = i;
            }
            shares[best]++;
            remainder[best] = -1;
        }
        for (int i = 0; i < rows.size(); i++) rows.set(i, displayCopy(rows.get(i), shares[i]));
    }

    @Override @SuppressWarnings("unchecked")
    protected void onPostExecute(AppUsageEntity item) {
        if (owner.abyssRequest != this || item == null || !enabled()) return;
        try {
            Comparator<AppUsageEntity> order = (Comparator<AppUsageEntity>) new l7.c(14).b;
            normalize(item, order);
            rows.add(item);
            rows.sort(order);
            if (owner instanceof uc.b0 && rows.size() > 3) rows.subList(3, rows.size()).clear();
            owner.g.u = date;
            owner.g.t = type;
            owner.g.v = rows;
            owner.a.setVisibility(View.VISIBLE);
            owner.b.setVisibility(View.GONE);
            owner.g.f();
        } catch (RuntimeException | LinkageError e) {
            Log.w(TAG, "Cannot display battery usage", e);
        }
    }

    public static void bind(View view, AppUsageEntity item) {
        if (item.abyssClick != null) view.setOnClickListener(item.abyssClick);
    }

    @Override public void onClick(View view) {
        try {
            if (owner.abyssRequest != this) return;
            Context context = view.getContext();
            Intent intent = destination(context);
            if (intent != null) context.startActivity(intent.putExtras(period));
        } catch (RuntimeException | LinkageError e) {
            Log.w(TAG, "Cannot open battery usage", e);
        }
    }
}
