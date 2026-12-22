package com.android.systemui.samsung.quicksetting.shoal;

import android.content.res.Resources;
import android.os.SystemProperties;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;

import com.android.systemui.qs.SecQuickQSPanel;

import java.util.ArrayList;

/**
 * The IchthysOS clock in the collapsed shade. OFF unless {@link #PROP} is "1": it has never been on a phone.
 * <p>
 * What differs. In IchthysOS the collapsed shade (Shade scene) and expanded Quick Settings show one and the same header
 * (ShadeHeader.kt:217-226 CollapsedShadeHeader -> ShoalShadeHeader with showRinger = false, :440-591): "20:14" in the
 * mono face at 30 sp with ":37" at 18 sp in the accent (IchthysHeaderClock.kt), the date ("EEE, d MMMM") below it at
 * 13 sp, muted, the weather at the end; only the ringer pill is left out. In this port the expanded panel has that
 * header (ShoalHeader), but the collapsed shade's header is not Shoal's at all: it is Samsung's own row
 * quick_qs_date_buttons (sec_qqs_date_buttons.xml, the first child of SecQuickStatusBarHeader's qs_container, above
 * quick_qs_panel where the Shoal collapsed row sits): header_clock (QSClockHeaderView, the "sec" face at weight 600,
 * 23 dp = @dimen/clock_text_size, no seconds) and header_date (QSShortenDate, weight 400, 15 dp) side by side on ONE
 * line, and Samsung's header
 * buttons (qs_button_impl) at the end, in a row 34 dp high (sec_qs_buttons_container_height) with 20 / 8 dp margins.
 * So the clock the owner sees there is Samsung's shade clock, in Samsung's size, face and one-line arrangement.
 * <p>
 * What this does when switched on: Samsung's header_clock and header_date are set GONE and a collapsed ShoalHeader
 * (clock over date, weather at the end; One UI colours and faces through ShoalTheme like the expanded one) goes into
 * their container (container_for_immersive_pop_over); the row's fixed 34 dp height becomes wrap-content so the two
 * lines (about 56 dp at font scale 1) fit. Samsung's buttons stay at the row's end, its margins stay, and the row is
 * still moved and faded as a whole by Samsung's animators (tags "expand_anim" / "open_anim"). Everything is put back
 * when the Shoal row goes.
 * <p>
 * Not known without a phone, hence the switch: QSAnimViewProvider hands header_clock, header_date, clock_parent and
 * container_for_immersive_pop_over (view types QS_HEADER_CLOCK, QS_HEADER_DATE, QS_HEADER_CLOCK_DATE_PARENT,
 * QS_HEADER_CLOCK_FOR_IMMERSIVE_POP_OVER) to LegacyQsExpandAnimator, PanelTransitionAnimator, ImmersiveScrollAnimator
 * and ImmersiveScrollPopOverAnimator (and PanelSplitOpenAnimator, separate mode only); whether one of them shows the
 * hidden views again between two shade openings, sizes or places things from the 34 dp dimension instead of the row's
 * real height, and how the taller row meets the expanded
 * Shoal header during the pull (IchthysOS keeps the clock still as a shared element; here they are two views in two
 * containers) has to be looked at. Main thread only; nothing thrown gets out.
 */
final class ShoalCollapsedClock {
    /** "1" = IchthysOS clock in the collapsed shade's header (read when the collapsed row is installed). */
    static final String PROP = "persist.sys.qs_panel_clock";

    /** The installer and the restart observer must agree even before the first Settings write. */
    static boolean enabled() {
        return "1".equals(SystemProperties.get(PROP, "0"));
    }

    private static final String[] SAMSUNG_VIEWS = {"header_clock", "header_date"};
    /** How often Samsung may reset the row's height before this gives up putting it back. */
    private static final int MAX_FIXES = 20;

    private ShoalCollapsedClock() {}

    private static ShoalHeader sHeader;
    private static View sRow;
    private static int sRowHeightWas;
    private static int sFixes;
    private static final ArrayList<View> sHidden = new ArrayList<>();
    private static final ArrayList<Integer> sHiddenWas = new ArrayList<>();

    private static final View.OnLayoutChangeListener KEEPER = (v, l, t, r, b, ol, ot, or, ob) -> {
        try {
            ViewGroup.LayoutParams lp = v.getLayoutParams();
            if (v != sRow || sHeader == null || lp == null || lp.height == ViewGroup.LayoutParams.WRAP_CONTENT) return;
            if (++sFixes > MAX_FIXES) return;       // Samsung insists: leave its height (the clock may be clipped)
            sRowHeightWas = lp.height;
            lp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
            v.post(() -> {
                if (v == sRow) v.setLayoutParams(v.getLayoutParams());
            });
        } catch (Throwable e) {
            Log.w(ShoalQs.TAG, "collapsed clock: row height", e);
        }
    };

    /** ShoalCollapsed.install: the Shoal collapsed row went into {@code panel}. */
    static void install(SecQuickQSPanel panel, ShoalPanelView owner) {
        try {
            uninstall();
            if (!enabled()) return;
            if (!(panel.getParent() instanceof View)) return;
            View container = (View) panel.getParent();              // qs_container
            View row = find(container, "quick_qs_date_buttons");
            View slot = row != null ? find(row, "container_for_immersive_pop_over") : null;
            if (!(slot instanceof ViewGroup) || row.getLayoutParams() == null) {
                Log.w(ShoalQs.TAG, "collapsed clock: Samsung's header row not found, its clock stays");
                return;
            }
            ArrayList<View> theirs = new ArrayList<>();
            for (String name : SAMSUNG_VIEWS) {
                View v = find(slot, name);
                if (v == null) {
                    Log.w(ShoalQs.TAG, "collapsed clock: no " + name + ", Samsung's clock stays");
                    return;
                }
                theirs.add(v);
            }
            ShoalHeader header = ShoalHeader.createCollapsed(panel.getContext(), owner);
            if (header == null) return;
            sHeader = header;
            sRow = row;
            sFixes = 0;
            for (View v : theirs) {
                sHidden.add(v);
                sHiddenWas.add(v.getVisibility());
                v.setVisibility(View.GONE);
            }
            ((ViewGroup) slot).addView(header, slot instanceof LinearLayout
                    ? new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                    : new ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            ViewGroup.LayoutParams lp = row.getLayoutParams();
            sRowHeightWas = lp.height;
            lp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
            row.setLayoutParams(lp);
            row.addOnLayoutChangeListener(KEEPER);
            Log.i(ShoalQs.TAG, "collapsed clock: IchthysOS clock in quick_qs_date_buttons (row height was "
                    + sRowHeightWas + " px)");
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "collapsed clock failed, Samsung's clock stays", t);
            uninstall();
        }
    }

    private static View find(View in, String name) {
        Resources res = in.getResources();
        int id = res.getIdentifier(name, "id", in.getContext().getPackageName());
        return id != 0 ? in.findViewById(id) : null;
    }

    /** The shade starts listening: Samsung may have shown its clock or date again. */
    static void rehide() {
        try {
            if (sHeader == null) return;
            for (View v : sHidden) {
                if (v.getVisibility() != View.GONE) v.setVisibility(View.GONE);
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "collapsed clock: rehide", t);
        }
    }

    static void restyle() {
        try {
            if (sHeader != null) sHeader.restyle();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "collapsed clock: restyle", t);
        }
    }

    /** Puts Samsung's clock, date and row height back. Does nothing when not installed. */
    static void uninstall() {
        ShoalHeader header = sHeader;
        View row = sRow;
        sHeader = null;
        sRow = null;
        try {
            if (header != null && header.getParent() instanceof ViewGroup) ((ViewGroup) header.getParent()).removeView(header);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "collapsed clock: remove", t);
        }
        try {
            for (int i = 0; i < sHidden.size(); i++) {
                View v = sHidden.get(i);
                if (v.getVisibility() == View.GONE) v.setVisibility(sHiddenWas.get(i));
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "collapsed clock: show", t);
        }
        sHidden.clear();
        sHiddenWas.clear();
        try {
            if (row != null) {
                row.removeOnLayoutChangeListener(KEEPER);
                ViewGroup.LayoutParams lp = row.getLayoutParams();
                if (lp != null && lp.height == ViewGroup.LayoutParams.WRAP_CONTENT) {
                    lp.height = sRowHeightWas;
                    row.setLayoutParams(lp);
                }
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "collapsed clock: row", t);
        }
    }
}
