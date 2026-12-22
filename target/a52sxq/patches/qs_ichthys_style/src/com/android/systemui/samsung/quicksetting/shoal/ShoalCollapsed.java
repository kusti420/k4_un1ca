package com.android.systemui.samsung.quicksetting.shoal;

import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;

import com.android.systemui.qs.SecQSPanel;
import com.android.systemui.qs.SecQuickQSPanel;
import com.android.systemui.qs.SecQuickQSPanelController;
import com.android.systemui.qs.SecQuickQSPanelController$$ExternalSyntheticLambda0;
import com.android.systemui.util.kotlin.JavaAdapterKt;

import java.util.ArrayList;

import kotlinx.coroutines.Job;

/**
 * Entry points called from SecQuickQSPanelController (patch qs_ichthys_style, "== COLLAPSED ==" hooks): puts the
 * Shoal collapsed row (ShoalCollapsedRow) in Samsung's collapsed quick panel while the Shoal panel is attached.
 * <p>
 * Samsung's collapsed row on One UI 9 is the legacy View SecQuickQSPanel (quick_qs_panel, in SecQuickStatusBarHeader
 * of qs_panel.xml), shown only in "together" mode (Settings.Secure split_quick_panel = 0; split mode keeps it GONE in
 * SecQuickQSPanelController.updateVisibility$6). Its tiles are in a LinearLayout tagged "qqs_expand_anim"
 * (SecQuickQSPanelController.updatePanelContents) followed by Samsung's bar items. With the Shoal panel attached the
 * tagged container is set GONE, the row goes in at its index, and SecQuickQSPanel.mMeasuredHeightSupplier (which pins
 * the panel's height to Samsung's tile layout) is cleared so the panel wraps the row; the notification stack follows
 * that height (QSImpl.getQsMinExpansionHeight = header height + shade header). Everything is put back on release.
 * Samsung's own visibility changes of SecQuickQSPanel (split mode, disable flags, LegacyQsExpandAnimator) still apply
 * to the row, its parent.
 * <p>
 * Signals: the Quick Settings expansion as the Shoal panel reads and applies it (ShoalPanelView.syncExpansion:
 * SecQSPanelComposeAdapter.expansionFraction, written by LegacyQsExpandAnimator.setQsExpansionPosition in together mode,
 * or ShadeRepositoryImpl.qsExpansion while the notifications are overscrolled) drives the fade and the travel, so the
 * row and the panel always move on the same value in the same frame; SecQuickQSPanelController.setListening
 * (header listening while QS is visible) drives the tiles' listening. Main thread only; nothing thrown gets out.
 */
public final class ShoalCollapsed {
    /** Samsung's tag on the tile container (SecQuickQSPanelController.updatePanelContents). */
    private static final String TILE_CONTAINER_TAG = "qqs_expand_anim";

    private static SecQuickQSPanelController sController;
    private static boolean sListening;

    private static ShoalCollapsedRow sRow;
    private static SecQuickQSPanel sPanel;
    private static SecQuickQSPanelController$$ExternalSyntheticLambda0 sSavedSupplier;
    private static final ArrayList<View> sHidden = new ArrayList<>();
    private static final ArrayList<Integer> sHiddenWas = new ArrayList<>();
    private static Job sExpansionJob;

    private ShoalCollapsed() {}

    /** End of SecQuickQSPanelController.onViewAttached (Samsung's tiles and bars are in place). */
    public static void attach(SecQuickQSPanelController controller) {
        try {
            sController = controller;
            sync();
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "collapsed attach failed, Samsung row stays", t);
            uninstallQuietly();
        }
    }

    /** Start of SecQuickQSPanelController.onViewDetached. */
    public static void detach(SecQuickQSPanelController controller) {
        try {
            if (controller != sController) return;
            uninstall();
            sController = null;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "collapsed detach failed", t);
        }
    }

    /** SecQuickQSPanelController.setListening, after Samsung's own (header listening while Quick Settings is visible). */
    public static void setListening(SecQuickQSPanelController controller, boolean on) {
        try {
            if (controller != sController) return;
            sListening = on;
            if (sRow != null) sRow.setShown(on);
            // Samsung may show its bars again (brightness option changes, re-inflation): the IchthysOS collapsed panel
            // is the tile row only (QuickQuickSettings.kt), so they go again whenever the shade starts listening.
            if (on && sRow != null && sPanel != null && sRow.getParent() == sPanel) hideSamsungTiles(sPanel);
            if (on) ShoalCollapsedClock.rehide();
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "collapsed setListening failed", t);
        }
    }

    /** ShoalQs: the Shoal panel was attached or let go of. */
    static void onPanelChanged() {
        try {
            // The collapsed row and clock bind both the expanded owner and its density.
            uninstall();
            sync();
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "collapsed sync failed, Samsung row stays", t);
            uninstallQuietly();
        }
    }

    // == MOTION ==
    /** ShoalPanelView.applyExpansion: the Quick Settings expansion it just applied (0..1); main thread. */
    static void setExpansion(float e) {
        try {
            if (sRow != null) sRow.setExpansion(e);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "collapsed setExpansion", t);
        }
    }

    /** For the motion log: the row's alpha and translation. */
    static String rowState() {
        ShoalCollapsedRow row = sRow;
        return row == null ? "none" : row.getAlpha() + "/" + row.getTranslationY();
    }

    /** ShoalPanelView.syncExpansion: the raw shade fraction (0..1); main thread. */
    static void setShade(float s) {
        try {
            if (sRow != null) sRow.setShade(s);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "collapsed setShade", t);
        }
    }

    /** The row's top on screen without its transition translation, NaN while there is no laid-out row. */
    static ShoalCollapsedRow rowForMotion() { return sRow; }

    static float rowTop() {
        ShoalCollapsedRow row = sRow;
        return row != null ? row.untranslatedTop() : Float.NaN;
    }
    // == /MOTION ==

    // == COLORS ==
    /** ShoalPanelView.loadColors: the palette changed (theme, night mode, container colour); main thread. */
    static void restyle() {
        try {
            if (sRow != null) sRow.restyle();
            ShoalCollapsedClock.restyle();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "collapsed restyle", t);
        }
    }
    // == /COLORS ==

    /** The row is in exactly while both Samsung's collapsed panel and the Shoal panel are attached. */
    private static void sync() {
        boolean want = sController != null && ShoalQs.livePanel != null && ShoalQs.liveHost != null
                && ShoalQs.liveAdapter != null && ShoalQs.liveScope != null;
        SecQuickQSPanel panel = want ? panelOf(sController) : null;
        if (panel == null) {
            uninstall();
            return;
        }
        if (sRow != null && sPanel == panel && sRow.getParent() == panel) {
            hideSamsungTiles(panel);        // a re-attach may have rebuilt Samsung's container
            return;
        }
        uninstall();
        install(panel);
    }

    private static SecQuickQSPanel panelOf(SecQuickQSPanelController controller) {
        SecQSPanel v = controller.getView();
        return v instanceof SecQuickQSPanel ? (SecQuickQSPanel) v : null;
    }

    private static void install(SecQuickQSPanel panel) {
        ShoalCollapsedRow row = new ShoalCollapsedRow(panel.getContext(), ShoalQs.livePanel, ShoalQs.liveHost);
        sRow = row;
        sPanel = panel;
        int at = hideSamsungTiles(panel);
        panel.addView(row, at, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));
        sSavedSupplier = panel.mMeasuredHeightSupplier;
        panel.mMeasuredHeightSupplier = null;
        row.start();
        row.setShown(sListening);
        final ShoalPanelView owner = ShoalQs.livePanel;
        row.setShade(owner.shadeFraction());
        row.setExpansion(owner.expansion());
        // == MOTION ==
        // The panel reads the expansion (ShoalPanelView.readExpansion, also on every pre-draw) and hands it to the row
        // in the same step (setExpansion below), so both ends of the transition always use the same value. This
        // collector only wakes the panel up; when the panel is not running the row follows expansionFraction itself.
        sExpansionJob = JavaAdapterKt.collectFlow(ShoalQs.liveScope, ShoalQs.liveAdapter.expansionFraction,
                x -> owner.onMain(() -> {
                    if (sRow != row) return;
                    owner.syncExpansion();
                    if (ShoalQs.livePanel != owner) row.setExpansion(x instanceof Number ? ((Number) x).floatValue() : 0f);
                }));
        // == /MOTION ==
        ShoalCollapsedClock.install(panel, owner);
        panel.requestLayout();
        Log.i(ShoalQs.TAG, "collapsed: Shoal row in quick_qs_panel at " + at + ", Samsung containers hidden=" + sHidden.size());
    }

    /**
     * Sets everything of Samsung's in its collapsed panel GONE — the tile container(s) and the bars after them
     * (brightness_media_device_bar: brightness slider, media/devices), remembering how they were — and returns the
     * index the row goes in at: the first tile container's, else 0. The IchthysOS collapsed panel is the tile row only.
     */
    private static int hideSamsungTiles(ViewGroup panel) {
        int at = -1;
        for (int i = 0; i < panel.getChildCount(); i++) {
            View c = panel.getChildAt(i);
            if (c == sRow) continue;
            if (at < 0 && TILE_CONTAINER_TAG.equals(c.getTag())) at = i;
            if (!sHidden.contains(c)) {
                sHidden.add(c);
                sHiddenWas.add(c.getVisibility());
            }
            if (c.getVisibility() != View.GONE) c.setVisibility(View.GONE);
        }
        return at < 0 ? 0 : at;
    }

    private static void uninstall() {
        if (sRow == null && sHidden.isEmpty() && sPanel == null) {
            ShoalCollapsedClock.uninstall();
            return;
        }
        Job job = sExpansionJob;
        sExpansionJob = null;
        if (job != null) {
            try {
                job.cancel(null);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "collapsed: job cancel", t);
            }
        }
        ShoalCollapsedClock.uninstall();
        ShoalCollapsedRow row = sRow;
        SecQuickQSPanel panel = sPanel;
        sRow = null;
        sPanel = null;
        if (row != null) {
            row.release();
            ViewGroup parent = (ViewGroup) row.getParent();
            if (parent != null) parent.removeView(row);
        }
        for (int i = 0; i < sHidden.size(); i++) {
            View c = sHidden.get(i);
            if (c.getVisibility() == View.GONE) c.setVisibility(sHiddenWas.get(i));
        }
        sHidden.clear();
        sHiddenWas.clear();
        if (panel != null) {
            if (panel.mMeasuredHeightSupplier == null) panel.mMeasuredHeightSupplier = sSavedSupplier;
            panel.requestLayout();
        }
        sSavedSupplier = null;
        Log.i(ShoalQs.TAG, "collapsed: Samsung row restored");
    }

    private static void uninstallQuietly() {
        try {
            uninstall();
        } catch (Throwable ignored) {
        }
    }
}
