package com.android.systemupdater;

import android.Manifest;
import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.Insets;
import android.icu.text.MeasureFormat;
import android.icu.util.Measure;
import android.icu.util.MeasureUnit;
import android.net.ConnectivityManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.format.Formatter;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.View;
import android.view.WindowInsets;
import android.view.animation.PathInterpolator;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toolbar;

import java.nio.charset.StandardCharsets;
import java.text.DateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * Settings > K4_UN1CA Settings > Software update.
 *
 * The screens follow Samsung's FotaAgent (com.wssyncmldm) on One UI 9; see PLAN.md in the scratch dir for the mapping:
 *  - information screens (checking, up to date, couldn't check): information_content, with the entry animation of
 *    UpdateCheckActivity and the result fade of NoUpdatableVersionActivity
 *  - detail screens (update available / paused / failed, downloading, verifying, ready to install): hero image,
 *    main_content_minor, What's new + Update information + Caution, progress_bar_content and the buttons at the bottom
 *    (DownloadConfirmActivity, DownloadProgressActivity, InstallConfirmActivity)
 *  - "Getting ready to restart" dialog before the reboot into recovery (PleaseWaitDialog$NonABPleaseWaitDialog).
 * Only the presentation changed: which state is shown when, and what each button does, is the same as before.
 *
 * Resources are looked up by name (the code is built with javac against android.jar, without aapt R classes);
 * src/build.sh checks every name used here against res/.
 */
public class MainActivity extends Activity {
    private enum Info { CHECKING, LATEST, ERROR }

    private final Handler main = new Handler(Looper.getMainLooper());
    private Toolbar toolbar;
    private ScrollView scroll;
    private ImageView hero, blob;
    private View infoContainer, gradation, progressContainer, highFrame, bottom;
    private TextView title, body, infoOneUi, infoBody, infoDetail, remain, percent;
    private LinearLayout subContainer;
    private ProgressBar bar, busy;
    private Button medium, high;

    private Ota.Meta meta;
    private Ota.Meta seenOffer = DownloadService.state.offer;
    // A cached offer can be downloaded, but only a successful response confirms latest.
    private Ota.Meta confirmed;
    private boolean checking;
    private String oneUi;
    private boolean infoAnimated;
    private AnimatorSet entryAnim;
    private Info lastInfo;
    private String subKey;
    private int progressMode; // 0 invalid, 1 downloading, 2 verifying
    // download speed estimate for "Time left" (UI only)
    private long sampleAt, sampleDone;
    private double speed;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        if (!Ota.systemUser()) {
            finish();
            return;
        }
        getWindow().setDecorFitsSystemWindows(false);
        setContentView(res("layout", "base_activity_template"));
        toolbar = v("tool_bar");
        scroll = v("scroll_view");
        hero = v("toolbar_image_view");
        blob = v("imageview_oneui");
        infoContainer = v("information_container");
        gradation = v("gradation_view");
        progressContainer = v("progress_container");
        highFrame = v("bt_highEmphasis_frame");
        bottom = v("progress_button_layout");
        title = v("tv_main_title");
        body = v("tv_main_body");
        infoOneUi = v("tv_information_oneui");
        infoBody = v("tv_information_body");
        infoDetail = v("tv_information_detail");
        remain = v("tv_remain_time");
        percent = v("tv_percent");
        subContainer = v("sub_container");
        bar = v("progress_bar");
        busy = v("progress_circle");
        medium = v("bt_mediumEmphasis");
        high = v("bt_highEmphasis");
        bar.setMax(1000);

        setTitle(str("STR_SWUPDATE_TITLE"));
        TypedArray a = obtainStyledAttributes(new int[]{android.R.attr.homeAsUpIndicator});
        toolbar.setNavigationIcon(a.getDrawable(0));
        a.recycle();
        toolbar.setNavigationOnClickListener(x -> finish());
        toolbar.getMenu().add(Menu.NONE, 1, Menu.NONE, str("STR_SOFTWARE_INFO"));
        toolbar.setOnMenuItemClickListener(item -> { showSoftwareInformation(); return true; });

        View root = v("included_window_inset");
        int gradH = getResources().getDimensionPixelSize(res("dimen", "gradation_height"));
        root.setOnApplyWindowInsetsListener((view, insets) -> {
            Insets sys = insets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
            toolbar.setPadding(sys.left, sys.top, sys.right, 0);
            gradation.getLayoutParams().height = gradH + sys.top;
            gradation.requestLayout();
            infoContainer.setPadding(sys.left, sys.top, sys.right, 0);
            scroll.setPadding(sys.left, 0, sys.right, 0);
            bottom.setPadding(sys.left, 0, sys.right, sys.bottom);
            return WindowInsets.CONSUMED;
        });
        scroll.setOnScrollChangeListener((view, x, y, ox, oy) -> updateToolbar());
        pickHero();

        oneUi = oneUiVersion();
        infoOneUi.setText(str("STR_SWUPDATE_TITLE_ONEUI", oneUi));

        if (checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED)
            requestPermissions(new String[]{Manifest.permission.POST_NOTIFICATIONS}, 1);
        CheckJobService.schedule(this);
        meta = Ota.cached(this);
        check();
    }

    @Override
    protected void onResume() {
        super.onResume();
        DownloadService.refreshChannel(this);
        progressMode = 0;
        DownloadService.listener = new Runnable() { public void run() { if (DownloadService.listener == this) render(); } };
        render();
    }

    @Override
    protected void onPause() {
        super.onPause();
        DownloadService.detachUi();
    }

    @Override
    public void onConfigurationChanged(Configuration c) {
        super.onConfigurationChanged(c);
        progressMode = 0;
        pickHero();
        render();
    }

    /** Why the last check on this screen failed; null after a good one. */
    private Ota.Reason checkFailed;

    private void check() {
        DownloadService.State state = DownloadService.state;
        if (state.running) return;
        Ota.Meta before = state.offer;
        checking = true;
        confirmed = null;
        render();
        new Thread(() -> {
            DownloadService.catchUp(this);
            Ota.Meta result = null;
            Ota.Reason why = null;
            try {
                result = Ota.query(new Ota.Transfer());
            } catch (Exception e) {
                why = Ota.checkFailure(e);
            }
            Ota.Meta checked = result;
            Ota.Reason failure = why;
            runOnUiThread(() -> {
                checking = false;
                checkFailed = failure;
                // A download can supersede an earlier check even while this screen is paused.
                if (!state.running && before == state.offer) {
                    if (checked != null) {
                        checked.publish(this);
                        DownloadService.dropOutdatedPart(this);
                        meta = confirmed = checked;
                    }
                }
                render();
            });
        }, "ota-check-ui").start();
    }

    /** Same decision tree as before the redesign; only the presentation of each branch changed. */
    private void render() {
        DownloadService.State s = DownloadService.state;
        if (seenOffer != s.offer) meta = confirmed = seenOffer = s.offer;
        if (s.running) {
            confirmed = null;
            renderProgress(s);
        } else if (checking && meta == null) {
            renderInfo(Info.CHECKING);
        } else if (meta != null && meta.offerable()) {
            if (Ota.readyFor(this, meta)) renderReady();
            else renderAvailable(s);
        } else {
            renderInfo(checking ? Info.CHECKING
                    : meta != null && meta == confirmed ? Info.LATEST : Info.ERROR);
        }
    }

    // ---- information screens (FotaAgent UpdateCheckActivity / CheckingForUpdateActivity / NoUpdatableVersionActivity)

    private void renderInfo(Info which) {
        showInfoMode(true);
        resetSpeed();
        progressContainer.setVisibility(View.GONE);
        infoBody.setText(which == Info.ERROR && checkFailed != null ? checkFailed.text(this)
                : str(which == Info.CHECKING ? "ota_checking_title"
                : which == Info.ERROR ? "STR_DM_CONNECT_FAIL" : "STR_FOTA_LATEST_VERSION"));
        StringBuilder d = new StringBuilder(str("STR_CURRENT_VERSION", Ota.currentVersion()));
        long checked = Ota.prefs(this).getLong("checked", 0);
        if (checked > 0) d.append('\n').append(str("ota_last_checked", formatDate(checked)));
        String result = Ota.prefs(this).getString("result", null);
        if (result != null && result.startsWith("fail:"))
            d.append("\n\n").append(DownloadService.failureText(this, result.substring(5)));
        infoDetail.setText(d);
        buttons(null, null, str("STR_BTN_CHECK_FOR_UPDATES"), this::check, which != Info.CHECKING, which == Info.CHECKING);

        if (!infoAnimated) {
            infoAnimated = true;
            startAnimations();
        } else if (lastInfo == Info.CHECKING && which != Info.CHECKING) {
            startResultAnimation();
        }
        lastInfo = which;
    }

    /** UpdateCheckActivity.startAnimations: blob grows and fades in, "One UI x", text and button fade in. */
    private void startAnimations() {
        PathInterpolator in = new PathInterpolator(0.25f, 0f, 0.25f, 1f);
        AnimatorSet set = entryAnim = new AnimatorSet();
        set.playTogether(
                anim(infoOneUi, "alpha", 1000, in),
                anim(blob, "alpha", 1000, in),
                anim(blob, "scaleX", 1500, in),
                anim(blob, "scaleY", 1500, in),
                anim(infoBody, "alpha", 1000, in),
                anim(infoDetail, "alpha", 1000, in),
                anim(highFrame, "alpha", 1000, in));
        set.start();
    }

    /** NoUpdatableVersionActivity.startAnimation: the result text fades in (667 ms, body 133 ms later). */
    private void startResultAnimation() {
        // a fast check can finish while the entry fade still runs: stop it so two animators don't fight over alpha
        if (entryAnim != null) entryAnim.end();
        infoBody.setAlpha(0f);
        infoDetail.setAlpha(0f);
        PathInterpolator in = new PathInterpolator(0.7f, 0f, 0.83f, 0.83f);
        Animator b = anim(infoBody, "alpha", 667, in);
        Animator d = anim(infoDetail, "alpha", 667, in);
        b.setStartDelay(133);
        d.setStartDelay(133);
        AnimatorSet set = new AnimatorSet();
        set.playTogether(b, d);
        set.start();
    }

    private static Animator anim(View view, String prop, long ms, PathInterpolator in) {
        ObjectAnimator o = ObjectAnimator.ofFloat(view, prop, 0f, 1f);
        o.setDuration(ms);
        o.setInterpolator(in);
        return o;
    }

    // ---- detail screens (FotaAgent DownloadConfirmActivity / DownloadProgressActivity / InstallConfirmActivity)

    private void renderProgress(DownloadService.State s) {
        showInfoMode(false);
        boolean verify = "verify".equals(s.phase);
        int mode = verify ? 2 : 1;
        if (progressMode != mode) {
            title.setText(str(verify ? "STR_VERIFYING_UPDATE_NOTI_AB" : "STR_DOWNLOADING_UPDATE"));
        }
        setBody(s.total > 0 && !verify ? sizes(s.done, s.total) : null);
        if (meta != null) subContent("progress", false);
        progressContainer.setVisibility(View.VISIBLE);
        bar.setIndeterminate(s.total == 0);
        if (s.total > 0) bar.setProgress((int) (s.done * 1000 / s.total));
        percent.setText(s.total > 0 ? str("STR_COMMON_PERCENT", (int) (s.done * 100 / s.total)) : "");
        if (verify) {
            resetSpeed();
            remain.setText(str("STR_VERIFICATION_PROGRESSBAR_AB"));
        } else {
            String left = timeLeft(s.done, s.total);
            remain.setText(left != null ? str("STR_DOWNLOAD_TIME_LEFT", left) : "");
        }
        if (progressMode != mode) {
            buttons(str("STR_BTN_PAUSE"), () -> DownloadService.stop(this), null, null, !verify, false);
            // the medium button carries Pause; enabled state follows the old "Pause" button (off while verifying)
            medium.setEnabled(!verify);
            medium.setAlpha(verify ? 0.4f : 1f);
            progressMode = mode;
        }
    }

    private void renderAvailable(DownloadService.State s) {
        showInfoMode(false);
        resetSpeed();
        long part = Ota.reusableBytes(this, meta);
        boolean recheck = Ota.recheckable(this, meta);
        boolean paused = !recheck && part > 0 && part < meta.size;
        Ota.Reason why = s.error;
        boolean failed = why != null && why.failed;
        title.setText(str(failed ? "STR_FOTA_DOWNLOAD_FAIL_TITLE"
                : paused ? "STR_DOWNLOAD_PAUSED" : "STR_FOTA_DOWNLOAD_CONFIRM_TITLE_PHONE"));
        String warn = why != null ? why.text(this) : null;
        if (recheck) warn = (warn == null ? "" : warn + "\n\n") + str("ota_recheck_body");
        else if (warn == null && getSystemService(ConnectivityManager.class).isActiveNetworkMetered())
            warn = str("STR_FOTA_DOWNLOAD_CONFIRM_MOBILE_WARNING_AND_WIFI_RECOMMENDATION");
        setBody(offerBody(warn));
        subContent("available", false);
        if (paused) {
            progressContainer.setVisibility(View.VISIBLE);
            bar.setIndeterminate(false);
            bar.setProgress((int) (part * 1000 / meta.size));
            remain.setText(sizes(part, meta.size));
            percent.setText(str("STR_COMMON_PERCENT", (int) (part * 100 / meta.size)));
        } else {
            progressContainer.setVisibility(View.GONE);
        }
        buttons(str("STR_BTN_LATER"), this::finish,
                str(recheck ? "ota_recheck_button" : part > 0 ? "STR_BTN_RESUME_DOWNLOAD" : "STR_BTN_DOWNLOAD"), this::confirmDownload, true, false);
    }

    private void renderReady() {
        showInfoMode(false);
        resetSpeed();
        title.setText(str("STR_FOTA_INSTALL_CONFIRM_TITLE"));
        setBody(offerBody(str("STR_FOTA_INSTALL_RESTART_PHONE")));
        subContent("ready", true);
        progressContainer.setVisibility(View.GONE);
        buttons(str("STR_BTN_LATER"), this::finish, str("STR_BTN_INSTALL"), this::confirmInstall, true, false);
    }

    /** An offer screen says first that installing this very build failed last time (Ota.cleanup records that). */
    private CharSequence offerBody(CharSequence text) {
        if (!("fail:" + meta.version).equals(Ota.prefs(this).getString("result", null))) return text;
        String sha = Ota.prefs(this).getString("result_sha", null);
        if (sha != null && !sha.equals(meta.sha256)) return text; // the version was published again
        String failed = DownloadService.failureText(this, meta.version);
        return text == null ? failed : failed + "\n\n" + text;
    }

    /** What's new, Update information and Caution; rebuilt only when the screen or the offered build changes. */
    private void subContent(String screen, boolean install) {
        String key = screen + "|" + meta.identity();
        if (key.equals(subKey)) return;
        subKey = key;
        subContainer.removeAllViews();
        LayoutInflater li = getLayoutInflater();
        if (!meta.changelog.isEmpty()) {
            View w = li.inflate(res("layout", "whats_new_content"), subContainer, false);
            ((TextView) w.findViewById(res("id", "tv_whats_new_body"))).setText(meta.changelog);
            subContainer.addView(w);
        }
        StringBuilder info = new StringBuilder()
                .append(str("STR_UPDATE_VERSION", meta.version)).append('\n')
                .append(str("STR_UPDATE_SIZE_MB", String.format(Locale.getDefault(), "%.2f", meta.size / 1048576.0)));
        if (!meta.uploaded.isEmpty())
            info.append('\n').append(str("ota_released", meta.uploaded.replace('T', ' ').replace("Z", " UTC")));
        info.append('\n').append(str("STR_CURRENT_VERSION", Ota.currentVersion()));
        section(li, str("STR_UPDATE_INFO"), info);
        String caution = install
                ? str("STR_FOTA_INSTALL_CAUTION_NOT_USE_PHONE_DURING_UPDATE_EMERGENCY_CALL") + "\n\n" + str("ota_install_twrp")
                : str("STR_FOTA_INSTALL_CAUTION_BACK_UP_DATA");
        section(li, str("STR_CAUTION"), caution);
    }

    private void section(LayoutInflater li, CharSequence head, CharSequence text) {
        View sec = li.inflate(res("layout", "sub_title_and_body_content"), subContainer, false);
        ((TextView) sec.findViewById(res("id", "tv_content_title"))).setText(head);
        ((TextView) sec.findViewById(res("id", "tv_content_body"))).setText(text);
        subContainer.addView(sec);
    }

    private void setBody(CharSequence t) {
        body.setText(t);
        body.setVisibility(t == null || t.length() == 0 ? View.GONE : View.VISIBLE);
    }

    // ---- shared chrome

    private void showInfoMode(boolean info) {
        boolean was = infoContainer.getVisibility() == View.VISIBLE;
        if (info == was && (info || scroll.getVisibility() == View.VISIBLE)) return;
        infoContainer.setVisibility(info ? View.VISIBLE : View.GONE);
        scroll.setVisibility(info ? View.GONE : View.VISIBLE);
        if (!info) {
            subKey = null;
            scroll.setAlpha(0f);
            scroll.animate().alpha(1f).setDuration(200).start();
            highFrame.setAlpha(1f);
        }
        updateToolbar();
    }

    /** Transparent toolbar over the hero image; once the image has scrolled away it gets the page colour and title. */
    private void updateToolbar() {
        boolean info = infoContainer.getVisibility() == View.VISIBLE;
        boolean collapsed = !info && hero.getHeight() > 0 && scroll.getScrollY() > hero.getHeight() - toolbar.getHeight();
        gradation.setVisibility(info || collapsed ? View.GONE : View.VISIBLE);
        toolbar.setBackgroundColor(collapsed ? getColor(res("color", "content_background_color")) : 0);
        toolbar.setTitle(collapsed ? str("STR_SWUPDATE_TITLE") : null);
    }

    /**
     * buttons_content (two buttons, equal width) or one_button_content (one centred button). A null label hides that
     * button; {@link ButtonRow} lays them out. busy = the high-emphasis button is dimmed with a spinner on it (progress_button_content).
     */
    private void buttons(String mLabel, Runnable mAction, String hLabel, Runnable hAction, boolean enabled, boolean busyNow) {
        progressMode = 0;
        medium.setVisibility(mLabel != null ? View.VISIBLE : View.GONE);
        highFrame.setVisibility(hLabel != null ? View.VISIBLE : View.GONE);
        if (mLabel != null) {
            medium.setText(mLabel);
            medium.setOnClickListener(x -> mAction.run());
            medium.setEnabled(true);
            medium.setAlpha(1f);
        }
        if (hLabel != null) {
            high.setText(busyNow ? "" : hLabel);
            high.setContentDescription(hLabel);
            high.setOnClickListener(x -> hAction.run());
            high.setEnabled(enabled);
            high.setAlpha(busyNow || !enabled ? 0.4f : 1f);
            busy.setVisibility(busyNow ? View.VISIBLE : View.GONE);
        }
    }

    private void pickHero() {
        boolean land = getResources().getConfiguration().orientation == Configuration.ORIENTATION_LANDSCAPE;
        hero.setImageResource(land ? res("drawable", "software_update_image_wide_minor")
                : res("drawable", "software_update_image_square_minor"));
    }

    // ---- actions (unchanged behaviour, Samsung wording)

    private void confirmDownload() {
        Ota.Meta accepted = meta;
        ConnectivityManager cm = getSystemService(ConnectivityManager.class);
        // A recheck needs no approval. If it finds a damaged file, the service stops before it uses mobile data.
        if (!Ota.recheckable(this, accepted) && cm.isActiveNetworkMetered()) {
            new AlertDialog.Builder(this)
                    .setTitle(str("ota_mobile_data_title"))
                    .setMessage(str("ota_mobile_data_body", Formatter.formatFileSize(this, accepted.size)))
                    .setPositiveButton(str("STR_BTN_DOWNLOAD"), (x, y) -> startDownload(accepted, true))
                    .setNegativeButton(str("STR_BTN_CANCEL"), null).show();
        } else {
            startDownload(accepted, false);
        }
    }

    private void startDownload(Ota.Meta accepted, boolean allowMetered) {
        meta = accepted;
        DownloadService.state.error = null;
        DownloadService.state.running = true;
        DownloadService.start(this, accepted, allowMetered);
        render();
    }

    private void confirmInstall() {
        Ota.Meta accepted = meta;
        if (!checkInstallPower()) return;
        new AlertDialog.Builder(this)
                .setTitle(str("ota_install_confirm_title", accepted.version))
                .setMessage(str("ota_install_confirm_body"))
                .setPositiveButton(str("STR_BTN_INSTALL"), (x, y) -> install(accepted))
                .setNegativeButton(str("STR_BTN_CANCEL"), null).show();
    }

    /** PleaseWaitDialog (non-A/B): "Getting ready to restart..." while the TWRP script is written and the phone reboots. */
    private void install(Ota.Meta accepted) {
        if (!checkInstallPower()) return;
        AlertDialog wait = new AlertDialog.Builder(this)
                .setView(res("layout", "nonab_please_wait_layout"))
                .setCancelable(false).create();
        wait.setCanceledOnTouchOutside(false);
        wait.show();
        // let the dialog draw before the (blocking) reboot call
        main.postDelayed(() -> {
            try {
                if (!Ota.installPowerOk(this)) throw new Ota.LowBatteryException();
                Ota.installAndReboot(this, accepted);
            } catch (Ota.LowBatteryException e) {
                wait.dismiss();
                showLowBattery();
            } catch (Exception e) {
                wait.dismiss();
                new AlertDialog.Builder(this).setTitle(str("ota_install_start_fail"))
                        .setMessage(Ota.installFailure(e).text(this))
                        .setPositiveButton(str("STR_BTN_OK"), null).show();
            }
        }, 400);
    }

    private boolean checkInstallPower() {
        if (Ota.installPowerOk(this)) return true;
        showLowBattery();
        return false;
    }

    private void showLowBattery() {
        new AlertDialog.Builder(this).setTitle(str("STR_COMMON_LOW_BATTERY"))
                .setMessage(str("STR_FOTA_CHARGE_YOUR_BATTERY", InstallPower.MIN_PERCENT))
                .setPositiveButton(str("STR_BTN_OK"), null).show();
    }

    /** FotaMenuProvider$ForSoftwareInformation, with Last update folded in. */
    private void showSoftwareInformation() {
        StringBuilder m = new StringBuilder(str("STR_UPDATE_VERSION", Ota.currentVersion()))
                .append('\n').append(str("STR_SWUPDATE_TITLE_ONEUI", oneUi));
        long checked = Ota.prefs(this).getLong("checked", 0);
        if (checked > 0) m.append('\n').append(str("ota_last_checked", formatDate(checked)));
        String result = Ota.prefs(this).getString("result", null);
        m.append("\n\n").append(str("STR_FOTA_LAST_UPDATE_MENU")).append('\n');
        if (result == null) m.append(str("STR_FOTA_LAST_UPDATE_DESCRIPTION_NODATA"));
        else if (result.startsWith("ok:")) m.append(str("ota_last_update_ok", result.substring(3)));
        else m.append(str("ota_last_update_failed", result.substring(result.indexOf(':') + 1)));
        new AlertDialog.Builder(this).setTitle(str("STR_SOFTWARE_INFO")).setMessage(m)
                .setPositiveButton(str("STR_BTN_OK"), null).show();
    }

    // ---- formatting

    private String sizes(long done, long total) {
        return Formatter.formatFileSize(this, done) + " / " + Formatter.formatFileSize(this, total);
    }

    private static String formatDate(long t) {
        return DateFormat.getDateTimeInstance(DateFormat.MEDIUM, DateFormat.SHORT).format(new Date(t));
    }

    private void resetSpeed() {
        sampleAt = 0;
        speed = 0;
    }

    /** Remaining download time from a smoothed byte rate, or null until there are two samples. */
    private String timeLeft(long done, long total) {
        long now = SystemClock.elapsedRealtime();
        if (sampleAt > 0 && done > sampleDone && now > sampleAt) {
            double rate = (done - sampleDone) * 1000.0 / (now - sampleAt);
            speed = speed == 0 ? rate : speed * 0.7 + rate * 0.3;
        }
        if (sampleAt == 0 || done != sampleDone) {
            sampleAt = now;
            sampleDone = done;
        }
        if (speed <= 0 || total <= done) return null;
        long min = Math.max(1, (long) Math.ceil((total - done) / speed / 60));
        MeasureFormat f = MeasureFormat.getInstance(Locale.getDefault(), MeasureFormat.FormatWidth.SHORT);
        return min >= 60
                ? f.formatMeasures(new Measure(min / 60, MeasureUnit.HOUR), new Measure(min % 60, MeasureUnit.MINUTE))
                : f.formatMeasures(new Measure(min, MeasureUnit.MINUTE));
    }

    /** DeviceUtils.getOneUiVersion: ro.build.version.oneui 90000 -> "9.0", 90101 -> "9.1.1". */
    private static String oneUiVersion() {
        int v = 0;
        try {
            Process p = Runtime.getRuntime().exec(new String[]{"getprop", "ro.build.version.oneui"});
            byte[] b = new byte[64];
            int n = p.getInputStream().read(b);
            if (n > 0) v = Integer.parseInt(new String(b, 0, n, StandardCharsets.UTF_8).trim());
        } catch (Exception ignored) {
        }
        if (v > 0) {
            int major = v / 10000, minor = v % 10000 / 100, patch = v % 100;
            return patch == 0 ? major + "." + minor : major + "." + minor + "." + patch;
        }
        String[] p = Ota.currentVersion().split("\\.");
        return p.length > 1 ? p[0] + "." + p[1] : p[0];
    }

    // ---- resources by name

    private int res(String type, String name) {
        int id = getResources().getIdentifier(name, type, getPackageName());
        if (id == 0) throw new IllegalStateException("missing resource " + type + "/" + name);
        return id;
    }

    private String str(String name, Object... args) {
        return getString(res("string", name), args);
    }

    @SuppressWarnings("unchecked")
    private <T extends View> T v(String name) {
        return (T) findViewById(res("id", name));
    }
}
