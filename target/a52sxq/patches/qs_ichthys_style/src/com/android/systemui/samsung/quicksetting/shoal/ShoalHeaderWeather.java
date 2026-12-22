package com.android.systemui.samsung.quicksetting.shoal;

import android.app.appsearch.AppSearchBatchResult;
import android.app.appsearch.AppSearchManager;
import android.app.appsearch.AppSearchResult;
import android.app.appsearch.BatchResultCallback;
import android.app.appsearch.GenericDocument;
import android.app.appsearch.GetByDocumentIdRequest;
import android.app.appsearch.GlobalSearchSession;
import android.app.appsearch.observer.DocumentChangeInfo;
import android.app.appsearch.observer.ObserverCallback;
import android.app.appsearch.observer.ObserverSpec;
import android.app.appsearch.observer.SchemaChangeInfo;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.IntentFilter;
import android.database.ContentObserver;
import android.content.Intent;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Log;
import android.util.TypedValue;
import android.view.View;

import java.util.ArrayList;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/**
 * IchthysOS ShoalHeaderWeather.kt as a View: the condition glyph (24 dp, tinted in the header text colour), 6 dp, then
 * the temperature in the mono face (SemiBold 20 sp, line 22 sp) over today's "high° / low°" (11 sp, line 13 sp, muted),
 * or the condition in words when there is no high / low. Tapping it opens the weather app. Shows nothing (GONE) while
 * Settings.Secure ichthys_qs_header_weather is "0", the weather app publishes nothing or anything fails.
 *
 * Source: IchthysOS reads OmniJaws; One UI has none. One UI's Weather app (com.sec.android.daemonapp) publishes its
 * current weather to its partner apps, SystemUI among them, as a platform AppSearch document (database "weather-data",
 * namespace "ContextualWeatherData", id "publish_weather_data_document_id_1": SamsungWeather smali_classes3
 * .../sync/appsearch/session/SearchSession.smali:186, document/WeatherDataDocument.smali:59-61,163,170), visible per
 * package + certificate to every partner (SearchSession.smali ~386-440). Its content providers refuse a non-system uid
 * (CheckCpCallerPermission.smali:127-153), so this reads the AppSearch document through a GlobalSearchSession, and
 * follows changes with an AppSearch observer. Icons: the app's own weather_ic_* drawables by iconNum
 * (appui/resource/IconProvider.smali:77 table, LoadEdgeWeather.smali:698-702 keys it by Condition.iconNum).
 * All AppSearch and resource work runs on a background thread; the view only draws a finished State.
 */
final class ShoalHeaderWeather extends View {
    /** ShoalHeaderWeather.kt:215 Settings.Secure, per user: show the weather in the shade header (unset = on). */
    static final String SETTING_ENABLED = "ichthys_qs_header_weather";
    private static final String WEATHER_PKG = "com.sec.android.daemonapp";
    private static final String DATABASE = "weather-data";
    private static final String NAMESPACE = "ContextualWeatherData";
    private static final String DOCUMENT_ID = "publish_weather_data_document_id_1";
    /** The Weather app's current-location key (ForecastDocument.key). */
    private static final String CURRENT_KEY = "cityId:current";
    /** IconProvider.smali:77: iconNum -> condition (weather_ic_<condition>). */
    private static final String[] ICONS = {
        "sunny", "clear", "partly_cloud", "partly_cloud_night", "cloudy", "fog", "rain", "shower",
        "partly_sunny_with_shower", "thunderstorm", "partly_sunny_with_thunder", "light_snow",
        "partly_sunny_with_flurries", "snow", "rain_and_snow", "ice", "hot", "cold", "wind", "rain_and_thunder",
        "heavy_rain", "sand_storm", "hurricane", "mostly_sunny", "mostly_clear", "mostly_cloudy",
        "mostly_cloudy_night", "heavy_snow", "rain_and_sleet", "hail",
    };

    /** ShoalHeaderWeather.kt:216-217. */
    private static final float ICON = 24f;
    private static final float ICON_GAP = 6f;
    /** ShoalHeaderWeather.kt:133-149. */
    private static final float TEMP_SP = 20f, TEMP_LINE_SP = 22f, DETAIL_SP = 11f, DETAIL_LINE_SP = 13f;

    /** ShoalHeaderWeather.kt:64-70: what the header shows; null fields are left out. */
    static final class State {
        final String temperature;
        final Drawable icon;
        final String detail;
        final String description;

        State(String temperature, Drawable icon, String detail, String description) {
            this.temperature = temperature;
            this.icon = icon;
            this.detail = detail;
            this.description = description;
        }
    }

    private static Executor sExecutor;

    private static synchronized Executor executor() {
        if (sExecutor == null) sExecutor = Executors.newSingleThreadExecutor();
        return sExecutor;
    }

    private final ShoalPanelView panel;
    private final float density;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Paint tempPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint detailPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private State state;
    private GlobalSearchSession session;        // background thread
    private ObserverCallback observer;          // background thread
    private BroadcastReceiver userReceiver;
    private volatile Binding binding;
    private long request;                       // background thread, newest document wins

    ShoalHeaderWeather(Context context, ShoalPanelView panel) {
        super(context);
        this.panel = panel;
        density = context.getResources().getDisplayMetrics().density;
        tempPaint.setTypeface(ShoalTheme.mono(600));
        detailPaint.setTypeface(ShoalTheme.text(400));
        setClickable(true);
        setFocusable(true);
        setOnClickListener(v -> {
            try {
                Binding b = binding;
                if (b != null && b.current() && enabled(b.context)) {
                    ShoalHeader.openWeather(getContext(), b.context, b.owner);
                }
            } catch (Throwable t) {
                Log.e(ShoalQs.TAG, "weather: tap", t);
            }
        });
        setVisibility(GONE);
    }

    private float sp(float v) {
        return TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, v, getResources().getDisplayMetrics());
    }

    private float dp(float v) {
        return v * density;
    }

    static Intent launchIntent(Context c) {
        Intent i = null;
        try {
            i = c.getPackageManager().getLaunchIntentForPackage(WEATHER_PKG);
        } catch (Throwable ignored) {
            i = null;
        }
        if (i == null) {
            // AppLauncherActivity is disabled; MainActivity is exported (SamsungWeather AndroidManifest.xml:92, :409)
            i = new Intent(Intent.ACTION_MAIN).setClassName(WEATHER_PKG, WEATHER_PKG + ".app.MainActivity");
        }
        return i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
    }

    // --- following the weather (main thread) ------------------------------------------------------------------------

    // A user ID can be reused. A binding also distinguishes two opens by the same user.
    private final class Binding extends ContentObserver {
        final ShoalNotesStore.Owner owner;
        final Context context;

        Binding(ShoalNotesStore.Owner owner, Context context) {
            super(main);
            this.owner = owner;
            this.context = context;
        }

        boolean current() {
            return binding == this && owner.equals(ShoalNotesStore.currentUser(getContext()));
        }

        @Override public void onChange(boolean self) {
            if (binding == this) rebind();
        }
    }

    /** While the header is shown, follow both the foreground user and their weather switch. */
    void setWatching(boolean on) {
        if (on == (userReceiver != null)) return;
        if (on) {
            userReceiver = new BroadcastReceiver() {
                @Override public void onReceive(Context c, Intent i) {
                    if (userReceiver == this) rebind();
                }
            };
            try {
                getContext().registerReceiver(userReceiver, new IntentFilter("android.intent.action.USER_SWITCHED"),
                        Context.RECEIVER_NOT_EXPORTED);
            } catch (Throwable t) {
                userReceiver = null;
                Log.w(ShoalQs.TAG, "weather: user receiver", t);
                return;
            }
        } else {
            BroadcastReceiver old = userReceiver;
            userReceiver = null;
            try {
                getContext().unregisterReceiver(old);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "weather: unregister user receiver", t);
            }
        }
        rebind();
    }

    private void rebind() {
        Binding old = binding;
        binding = null;
        apply(null);
        if (old != null) {
            executor().execute(this::stop);
            try {
                old.context.getContentResolver().unregisterContentObserver(old);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "weather: unregister setting", t);
            }
        }
        if (userReceiver == null) return;
        ShoalNotesStore.Owner owner = ShoalNotesStore.currentUser(getContext());
        Context c = ShoalNotesStore.userContext(getContext(), owner);
        if (c == null) return;
        Binding b = new Binding(owner, c);
        binding = b;
        try {
            c.getContentResolver().registerContentObserver(Settings.Secure.getUriFor(SETTING_ENABLED), false, b);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "weather: observe setting", t);
        }
        if (enabled(c)) executor().execute(() -> start(b));
    }

    private boolean enabled(Context context) {
        try {
            String v = Settings.Secure.getString(context.getContentResolver(), SETTING_ENABLED);
            return v == null || !"0".equals(v.trim());
        } catch (Throwable t) {
            return false;
        }
    }

    /** Background thread. */
    private void start(Binding b) {
        if (binding != b) return;
        try {
            AppSearchManager am = b.context.getSystemService(AppSearchManager.class);
            if (am == null) {
                publish(b, null);
                return;
            }
            am.createGlobalSearchSession(executor(), (AppSearchResult<GlobalSearchSession> r) -> {
                if (!r.isSuccess() || r.getResultValue() == null) {
                    Log.i(ShoalQs.TAG, "weather: no search session: " + r.getErrorMessage());
                    publish(b, null);
                    return;
                }
                if (binding != b || session != null) {
                    // closed (or opened twice) while the session was being created: do not keep this one live
                    try {
                        r.getResultValue().close();
                    } catch (Throwable t) {
                        Log.w(ShoalQs.TAG, "weather: close late session", t);
                    }
                    return;
                }
                session = r.getResultValue();
                try {
                    observer = new ObserverCallback() {
                        @Override
                        public void onSchemaChanged(SchemaChangeInfo info) {
                            refresh(b);
                        }

                        @Override
                        public void onDocumentChanged(DocumentChangeInfo info) {
                            refresh(b);
                        }
                    };
                    session.registerObserverCallback(WEATHER_PKG, new ObserverSpec.Builder().build(), executor(),
                            observer);
                } catch (Throwable t) {
                    observer = null;
                    Log.i(ShoalQs.TAG, "weather: no observer (read on open only)", t);
                }
                refresh(b);
            });
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "weather: start", t);
            publish(b, null);
        }
    }

    /** Background thread. */
    private void stop() {
        GlobalSearchSession s = session;
        session = null;
        try {
            if (s != null && observer != null) s.unregisterObserverCallback(WEATHER_PKG, observer);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "weather: unregister", t);
        }
        observer = null;
        try {
            if (s != null) s.close();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "weather: close", t);
        }
    }

    /** Background thread: the published document -> a State (ShoalHeaderWeather.kt:186-212 readWeather). */
    private void refresh(Binding b) {
        GlobalSearchSession s = session;
        if (binding != b || s == null) return;
        long id = ++request;
        try {
            GetByDocumentIdRequest req = new GetByDocumentIdRequest.Builder(NAMESPACE).addIds(DOCUMENT_ID).build();
            s.getByDocumentId(WEATHER_PKG, DATABASE, req, executor(),
                    new BatchResultCallback<String, GenericDocument>() {
                        @Override
                        public void onResult(AppSearchBatchResult<String, GenericDocument> result) {
                            if (binding != b || id != request) return;
                            GenericDocument doc = result.getSuccesses().get(DOCUMENT_ID);
                            publish(b, doc != null ? read(b.context, doc) : null);
                        }

                        @Override
                        public void onSystemError(Throwable t) {
                            if (binding != b || id != request) return;
                            Log.w(ShoalQs.TAG, "weather: read", t);
                            publish(b, null);
                        }
                    });
        } catch (Throwable t) {
            // the app can be mid-update or gone: show nothing rather than stale data
            Log.w(ShoalQs.TAG, "weather: read", t);
            publish(b, null);
        }
    }

    /** Background thread. WeatherData{weathers[{forecast{...}}], settings{favoriteKey}}. */
    private State read(Context context, GenericDocument data) {
        try {
            GenericDocument[] weathers = data.getPropertyDocumentArray("weathers");
            if (weathers == null || weathers.length == 0) return null;
            GenericDocument settings = data.getPropertyDocument("settings");
            String favourite = settings != null ? settings.getPropertyString("favoriteKey") : null;
            GenericDocument forecast = null, fav = null, first = null;
            for (GenericDocument w : weathers) {
                GenericDocument f = w != null ? w.getPropertyDocument("forecast") : null;
                if (f == null) continue;
                if (first == null) first = f;
                String key = f.getPropertyString("key");
                if (CURRENT_KEY.equals(key)) forecast = f;
                if (favourite != null && favourite.equals(key)) fav = f;
            }
            if (forecast == null) forecast = fav != null ? fav : first;
            if (forecast == null) return null;
            String current = number(forecast, "currentTemp");
            if (current == null) return null;
            String temperature = current + "°";
            String high = number(forecast, "highTemp"), low = number(forecast, "lowTemp");
            String condition = forecast.getPropertyString("weatherText");
            String detail = high != null && low != null ? high + "° / " + low + "°"
                    : (!TextUtils.isEmpty(condition) ? condition : null);
            String city = forecast.getPropertyString("name");
            if (TextUtils.isEmpty(city)) city = forecast.getPropertyString("location");
            ArrayList<String> parts = new ArrayList<>();
            for (String p : new String[] {city, condition, temperature}) if (!TextUtils.isEmpty(p)) parts.add(p);
            return new State(temperature, icon(context, (int) forecast.getPropertyLong("iconNum")), detail,
                    TextUtils.join(", ", parts));
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "weather: document", t);
            return null;
        }
    }

    private static String number(GenericDocument d, String property) {
        double[] v = d.getPropertyDoubleArray(property);
        return v != null && v.length > 0 && !Double.isNaN(v[0]) ? Long.toString(Math.round(v[0])) : null;
    }

    /** Background thread: the Weather app's own glyph for iconNum, from its resources. */
    private Drawable icon(Context context, int iconNum) {
        if (iconNum < 0 || iconNum >= ICONS.length) return null;
        try {
            Context wx = context.createPackageContext(WEATHER_PKG, 0);
            Resources r = wx.getResources();
            int id = r.getIdentifier("weather_ic_" + ICONS[iconNum], "drawable", WEATHER_PKG);
            Drawable d = id != 0 ? r.getDrawable(id, wx.getTheme()) : null;
            return d != null ? d.mutate() : null;
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "weather: icon " + iconNum, t);
            return null;
        }
    }

    private void publish(Binding b, State s) {
        main.post(() -> {
            if (binding == b) apply(b.current() && enabled(b.context) ? s : null);
        });
    }

    // --- view (main thread) -----------------------------------------------------------------------------------------

    private void apply(State s) {
        state = s;
        boolean show = state != null;
        setContentDescription(show ? state.description : null);
        if (getVisibility() != (show ? VISIBLE : GONE)) setVisibility(show ? VISIBLE : GONE);
        requestLayout();
        invalidate();
    }

    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        State s = state;
        if (s == null) {
            setMeasuredDimension(0, 0);
            return;
        }
        tempPaint.setTextSize(sp(TEMP_SP));
        detailPaint.setTextSize(sp(DETAIL_SP));
        float textW = Math.max(tempPaint.measureText(s.temperature),
                s.detail != null ? detailPaint.measureText(s.detail) : 0f);
        float w = (s.icon != null ? dp(ICON) + dp(ICON_GAP) : 0f) + textW;
        float h = Math.max(s.icon != null ? dp(ICON) : 0f, sp(TEMP_LINE_SP) + (s.detail != null ? sp(DETAIL_LINE_SP) : 0f));
        setMeasuredDimension(resolveSize((int) Math.ceil(w), widthSpec), resolveSize((int) Math.ceil(h), heightSpec));
    }

    @Override
    protected void onDraw(Canvas canvas) {
        State s = state;
        if (s == null) return;
        try {
            ShoalTheme t = panel.theme;
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            int w = getWidth(), h = getHeight();
            float iconW = s.icon != null ? dp(ICON) + dp(ICON_GAP) : 0f;
            if (s.icon != null) {
                int is = Math.round(dp(ICON));
                int l = rtl ? w - is : 0, top = (h - is) / 2;
                s.icon.setBounds(l, top, l + is, top + is);
                s.icon.setTint(t.headerText);
                s.icon.draw(canvas);
            }
            float block = sp(TEMP_LINE_SP) + (s.detail != null ? sp(DETAIL_LINE_SP) : 0f);
            float top = (h - block) / 2f;
            tempPaint.setColor(t.headerText);
            detailPaint.setColor(t.headerMuted);
            float tx = rtl ? w - iconW - tempPaint.measureText(s.temperature) : iconW;
            canvas.drawText(s.temperature, tx, baseline(top, sp(TEMP_LINE_SP), tempPaint), tempPaint);
            if (s.detail != null) {
                float dx = rtl ? w - iconW - detailPaint.measureText(s.detail) : iconW;
                canvas.drawText(s.detail, dx, baseline(top + sp(TEMP_LINE_SP), sp(DETAIL_LINE_SP), detailPaint),
                        detailPaint);
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "weather: draw", t);
        }
    }

    /** The baseline that centres the font's ascent..descent in a line of {@code line} px starting at {@code top}. */
    private static float baseline(float top, float line, Paint p) {
        Paint.FontMetrics f = p.getFontMetrics();
        return top + line / 2f - (f.ascent + f.descent) / 2f;
    }
}
