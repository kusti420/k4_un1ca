package com.android.systemui.volume.oneui;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.res.Configuration;
import android.graphics.Outline;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.animation.LinearInterpolator;
import android.view.animation.PathInterpolator;
import android.widget.FrameLayout;

import java.util.List;

/**
 * Port of IchthysOS sliders/ui/VolumeDialogSlidersViewBinder.kt, the vertical dialog with volume_panel_style == 1
 * (One UI), + sliders/ui/viewmodel/VolumeDialogSlidersViewModel.kt (a new slider component per sliders value).
 *
 * Start collapsed; no dialog background (INVISIBLE, it stays a layout anchor), no top section (ringer) and no bottom
 * section (settings / captions); the main slider container is the 36 x 210 dp pill at 18 dp from the screen edge and a
 * 0.34 vertical bias, its host background = applyOneUiPill (cross-window blur + black a30, or the no-blur tint, 12 dp
 * elevation, round outline); the expansion animates the floating container in; floating rows are transparent 36 dp
 * pills with 13 dp side padding (26 dp gaps + the 8 dp spacers).
 *
 * Blur: IchthysOS's own path (WindowRootViewBlurInteractor.isBlurCurrentlySupported = cross-window blur enabled +
 * high-end gfx + !persist.sysui.disableBlur, BackgroundBlurDrawable 36 dp). NOT 1:1: where cross-window blur is not
 * available but One UI's own realtime blur is (BasicRune.VOLUME_PARTIAL_BLUR, no Reduce transparency), the pill gets
 * Samsung's realtime blur at One UI's radius 256 (the value IchthysOS's 36 dp was matched to) and the blur-on tint,
 * instead of IchthysOS's opaque no-blur tint. See Hidden.samsungRealtimeBlurAvailable.
 */
final class VolumeDialogSlidersViewBinder {
    // IchthysOS: One UI 6 pill placement and background (ichthys-refs SPEC_VOLUME_ONEUI.md §2.2-2.4).
    private static final float ONEUI_VERTICAL_BIAS = 0.34f;
    private static final float ONEUI_EDGE_MARGIN_DP = 18f;
    static final float ONEUI_EXPANDED_ROW_GAP_DP = 26f;
    /** Samsung's blur radius "256" on a captured bitmap; ~36 dp of cross-window blur reads the same. */
    private static final float ONEUI_BLUR_RADIUS_DP = 36f;
    /** Dark theme: the glyphs are white, so the pill needs a dark ground of its own over a light app or wallpaper. */
    static final int ONEUI_BLUR_FOREGROUND = 0xBB000000;
    /** Light theme: the glyphs are dark, so the pill needs a light ground of its own over a dark app or wallpaper. */
    static final int ONEUI_BLUR_FOREGROUND_LIGHT = 0xBBBFBFBF;
    private static final int ONEUI_TRACK_NO_BLUR_LIGHT = 0xCCBFBFBF;
    private static final int ONEUI_TRACK_NO_BLUR_DARK = 0xCC3D3D3D;
    /** One UI's BlurEffect.setRealTimeBlur radius (the fallback only). */
    private static final int SAMSUNG_REALTIME_BLUR_RADIUS = 256;

    private final DialogScope scope;
    private final VolumeDialogLayout view;
    private final VolumeDialogViewModel dialogViewModel;
    private final VolumeDialogSlidersInteractor slidersInteractor;
    private DialogScope slidersScope;
    private Animator expandAnimator;

    VolumeDialogSlidersViewBinder(DialogScope scope, VolumeDialogLayout view, VolumeDialogViewModel dialogViewModel,
            VolumeDialogSlidersInteractor slidersInteractor) {
        this.scope = scope;
        this.view = view;
        this.dialogViewModel = dialogViewModel;
        this.slidersInteractor = slidersInteractor;
    }

    static void resize(VolumeDialogLayout view) {
        float density = view.getResources().getDisplayMetrics().density;
        // One UI 6 pill: 36 x 210 dp, 18 dp (its shadow padding) from the screen edge, top at 34% of the free height
        view.mainMatchConstraintMaxHeight = (int) (OneUiVolumeSlider.Specs.TRACK_HEIGHT * density);
        view.mainSliderContainer.getLayoutParams().width = (int) (OneUiVolumeSlider.Specs.TRACK_WIDTH * density);
        view.mainVerticalBias = ONEUI_VERTICAL_BIAS;
        // IchthysOS: the margin goes on the screen-edge side, which is the start with "Volume panel on left".
        int edgeMargin = (int) (ONEUI_EDGE_MARGIN_DP * density);
        view.mainMarginEnd = VolumeDialog.PANEL_ON_LEFT ? 0 : edgeMargin;
        view.mainMarginStart = VolumeDialog.PANEL_ON_LEFT ? edgeMargin : 0;
        applyOneUiPill(view.mainSliderContainer, Hidden.isBlurCurrentlySupported(view.getContext()));
    }

    void bind() {
        ViewGroup floatingSlidersContainer = view.floatingSlidersContainer;
        FrameLayout mainSliderContainer = view.mainSliderContainer;
        View background = view.background;

        // IchthysOS: start collapsed every time the dialog is (re-)bound.
        OneUiExpandState.collapse();

        // the AOSP dialog background must be INVISIBLE in One UI mode (INVISIBLE, not GONE: it is the anchor of the
        // floating sliders container); the top (ringer) and bottom (settings, captions) sections are GONE
        background.setVisibility(View.INVISIBLE);
        resize(view);
        view.requestLayout();
        scope.add(Hidden.observeBlurSupported(view.getContext(),
                supported -> OneUiVolume.safe(() -> applyOneUiPill(mainSliderContainer, supported))));
        scope.add(OneUiExpandState.observe(expanded -> OneUiVolume.safe(() -> {
            if (expanded) animateOneUiExpand(floatingSlidersContainer);
        })));
        scope.add(() -> {
            if (expandAnimator != null) expandAnimator.cancel();
        });

        dialogViewModel.addTouchableBounds(scope, mainSliderContainer, floatingSlidersContainer);

        scope.add(slidersInteractor.observe(model -> OneUiVolume.safe(() -> onSliders(model))));
        scope.add(() -> {
            if (slidersScope != null) slidersScope.dispose();
        });
    }

    private void onSliders(VolumeDialogSlidersInteractor.VolumeDialogSlidersModel uiModel) {
        // VolumeDialogSlidersViewModel: new slider components for every value
        if (slidersScope != null) slidersScope.dispose();
        DialogScope components = new DialogScope();
        slidersScope = components;
        FrameLayout mainSliderContainer = view.mainSliderContainer;
        VolumeDialogSliderViewBinder.bindSlider(components, uiModel.slider, mainSliderContainer, view.mainSlider,
                mainSliderContainer, new View[] {mainSliderContainer, view.background});

        List<VolumeDialogSliderType> floating = uiModel.floatingSliders;
        ViewGroup floatingSlidersContainer = view.floatingSlidersContainer;
        ensureChildCount(floatingSlidersContainer, floating.size());
        float density = view.getResources().getDisplayMetrics().density;
        for (int index = 0; index < floating.size(); index++) {
            ViewGroup sliderContainer = (ViewGroup) floatingSlidersContainer.getChildAt(index);
            // IchthysOS: expanded One UI rows draw their own track (no blur, no elevation); the wrapping FrameLayout is
            // transparent and the rows are 36 dp pills spaced like One UI's evenly weighted row container.
            sliderContainer.setBackgroundColor(0x00000000);
            ViewGroup pill = (ViewGroup) sliderContainer.getChildAt(0);
            ViewGroup.LayoutParams lp = pill.getLayoutParams();
            lp.width = (int) (OneUiVolumeSlider.Specs.TRACK_WIDTH * density);
            pill.setLayoutParams(lp);
            OneUiVolumeSlider slider = (OneUiVolumeSlider) pill.getChildAt(0);
            // the floating row's squish host is its ComposeView (no main-container ancestor)
            VolumeDialogSliderViewBinder.bindSlider(components, floating.get(index), sliderContainer, slider, slider,
                    new View[] {sliderContainer});
        }
    }

    /** ensureChildCount: removes from the start, inflates at the end. */
    private static void ensureChildCount(ViewGroup group, int count) {
        int childCountDelta = group.getChildCount() - count;
        if (childCountDelta > 0) {
            group.removeViews(0, childCountDelta);
        } else if (childCountDelta < 0) {
            for (int i = 0; i < -childCountDelta; i++) {
                group.addView(VolumeDialogLayout.inflateFloatingRow(group.getContext()),
                        new ViewGroup.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                                ViewGroup.LayoutParams.WRAP_CONTENT));
            }
        }
    }

    /**
     * IchthysOS: the collapsed One UI pill host: cross-window blur clipped to the pill, the black a30 foreground on top
     * (or the opaque no-blur tint when blur is unavailable), 12 dp elevation.
     */
    private static void applyOneUiPill(View host, boolean blurSupported) {
        float density = host.getResources().getDisplayMetrics().density;
        float radius = OneUiVolumeSlider.Specs.TRACK_WIDTH * density / 2f;
        boolean night = (host.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
        boolean samsungBlur = !blurSupported && Hidden.samsungRealtimeBlurAvailable();
        boolean blurBehind = blurSupported || samsungBlur;
        GradientDrawable tint = new GradientDrawable();
        tint.setCornerRadius(radius);
        tint.setColor(blurBehind ? (night ? ONEUI_BLUR_FOREGROUND : ONEUI_BLUR_FOREGROUND_LIGHT) : night ? ONEUI_TRACK_NO_BLUR_DARK : ONEUI_TRACK_NO_BLUR_LIGHT);
        Drawable blur = Hidden.createBackgroundBlurDrawable(host, radius,
                blurSupported ? (int) (ONEUI_BLUR_RADIUS_DP * density) : 0);
        host.setBackground(blur != null ? new LayerDrawable(new Drawable[] {blur, tint}) : tint);
        Hidden.setSamsungRealtimeBlur(host, samsungBlur, SAMSUNG_REALTIME_BLUR_RADIUS, radius);
        host.setElevation(OneUiVolumeSlider.Specs.ELEVATION * density);
        host.setOutlineProvider(new ViewOutlineProvider() {
            @Override
            public void getOutline(View v, Outline outline) {
                outline.setRoundRect(0, 0, v.getWidth(), v.getHeight(), radius);
            }
        });
        host.setClipToOutline(true);
    }

    /**
     * IchthysOS: One UI's expanded-panel entrance: after 250 ms, alpha 0 -> 1 over 200 ms (linear) and scale 0.95 -> 1
     * over 400 ms with PathInterpolator(0.22, 0.25, 0, 1).
     */
    private void animateOneUiExpand(View v) {
        if (expandAnimator != null) expandAnimator.cancel();
        v.setAlpha(0f);
        v.setScaleX(0.95f);
        v.setScaleY(0.95f);
        ObjectAnimator fade = ObjectAnimator.ofFloat(v, View.ALPHA, 0f, 1f);
        fade.setDuration(200);
        fade.setInterpolator(new LinearInterpolator());
        ObjectAnimator scale = ObjectAnimator.ofPropertyValuesHolder(v,
                PropertyValuesHolder.ofFloat(View.SCALE_X, 0.95f, 1f),
                PropertyValuesHolder.ofFloat(View.SCALE_Y, 0.95f, 1f));
        scale.setDuration(400);
        scale.setInterpolator(new PathInterpolator(0.22f, 0.25f, 0f, 1f));
        AnimatorSet set = new AnimatorSet();
        set.setStartDelay(250);
        set.playTogether(fade, scale);
        expandAnimator = set;
        set.start();
    }
}
