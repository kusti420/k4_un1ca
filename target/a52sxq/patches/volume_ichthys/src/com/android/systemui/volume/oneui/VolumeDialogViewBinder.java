package com.android.systemui.volume.oneui;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.graphics.Insets;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.accessibility.AccessibilityEvent;
import android.view.animation.PathInterpolator;

/**
 * Port of IchthysOS ui/binder/VolumeDialogViewBinder.kt for the vertical One UI style (oneUiStyle = true): root
 * accessibility (title, timeout reset), hover, the show / hide motion (show: spring stiffness 150 damping 0.7,
 * minimumVisibleChange 0.01; hide: 350 ms PathInterpolator(0.7, 0, 0.83, 0.83), then dialog.dismiss();
 * progress -> alpha = ceil(fraction), translationX = lerp(width, 0, fraction)), the window title, the touchable
 * region, the root padded by the display cutout + navigation bar + status bar insets (main slider margins stay 0 in
 * the One UI style), then the view binders. IchthysOS's view binder list is sliders + ringer + settings + captions;
 * in the One UI style the ringer drawer, settings button and captions are hidden (their sections GONE / alpha 0), so
 * only the sliders binder has anything to bind here.
 *
 * The visibility collector is conflated and suspends in each animation: a Dismissed that arrives while the show
 * spring runs is handled when it settles, as in IchthysOS.
 */
final class VolumeDialogViewBinder {
    // Custom Options: One UI 6 volume pill motion (ichthys-refs SPEC_VOLUME_ONEUI.md §2.6).
    private static final float ONEUI_SHOW_STIFFNESS = 150f;
    private static final float ONEUI_SHOW_DAMPING_RATIO = 0.7f;
    private static final long ONEUI_HIDE_DURATION_MS = 350L;
    private static final float FRACTION_HIDE = 0f;
    private static final float FRACTION_SHOW = 1f;
    private static final float ANIMATION_MINIMUM_VISIBLE_CHANGE = 0.01f;

    private final DialogScope scope;
    private final VolumeDialog dialog;
    private final VolumeDialogLayout root;
    private final VolumeDialogVisibilityInteractor visibilityInteractor;

    VolumeDialogViewBinder(DialogScope scope, VolumeDialog dialog, VolumeDialogLayout root,
            VolumeDialogVisibilityInteractor visibilityInteractor) {
        this.scope = scope;
        this.dialog = dialog;
        this.root = root;
        this.visibilityInteractor = visibilityInteractor;
    }

    void bind() {
        // VolumeDialogComponent: the dialog-scoped interactor and view model
        VolumeDialogStateInteractor stateInteractor = OneUiVolume.stateInteractor();
        VolumeDialogSlidersInteractor slidersInteractor = new VolumeDialogSlidersInteractor(OneUiVolume.isTv());
        scope.add(stateInteractor.observe(s -> OneUiVolume.safe(() -> slidersInteractor.onState(s))));
        scope.add(OneUiExpandState.observe(e -> OneUiVolume.safe(() -> slidersInteractor.onExpanded(e))));
        VolumeDialogViewModel viewModel = new VolumeDialogViewModel(root.getContext(), visibilityInteractor,
                stateInteractor, slidersInteractor);

        root.setAccessibilityDelegate(new Accessibility(viewModel));
        root.setOnHoverListener((v, event) -> {
            OneUiVolume.safe(() -> viewModel.onHover(event.getActionMasked() == MotionEvent.ACTION_HOVER_ENTER
                    || event.getActionMasked() == MotionEvent.ACTION_HOVER_MOVE));
            return true;
        });
        animateVisibility();

        viewModel.observeTitle(scope, title -> {
            if (!title.isEmpty() && dialog.getWindow() != null) dialog.getWindow().setTitle(title);
        });

        scope.add(Hidden.listenToComputeInternalInsets(root.getViewTreeObserver(), viewModel::fillTouchableBounds));

        root.setOnApplyWindowInsetsListener((view, newInsets) -> {
            OneUiVolume.safe(() -> {
                Insets insetsValues = newInsets.getInsets(WindowInsets.Type.displayCutout()
                        | WindowInsets.Type.navigationBars() | WindowInsets.Type.statusBars());
                view.setPadding(insetsValues.left, insetsValues.top, insetsValues.right, insetsValues.bottom);
                // One UI keeps the pill at 0 margins and a 0.34 vertical bias (set by VolumeDialogSlidersViewBinder),
                // matching VERTICAL_PADDING_TOP_RATIO.
            });
            return WindowInsets.CONSUMED;
        });
        scope.add(() -> root.setOnApplyWindowInsetsListener(null));
        root.requestApplyInsets();

        new VolumeDialogSlidersViewBinder(scope, root, viewModel, slidersInteractor).bind();
    }

    private Springs.DynSpring animation;
    private boolean animating;
    private VolumeDialogVisibilityInteractor.Model lastModel;

    private void animateVisibility() {
        applyAnimationProgress(FRACTION_HIDE);
        // One UI slides the pill in with a softer, slightly bouncy spring.
        animation = new Springs.DynSpring(FRACTION_HIDE, ONEUI_SHOW_STIFFNESS, ONEUI_SHOW_DAMPING_RATIO,
                this::applyAnimationProgress).setMinimumVisibleChange(ANIMATION_MINIMUM_VISIBLE_CHANGE);
        scope.add(() -> animation.cancel());
        scope.add(visibilityInteractor.observe(m -> OneUiVolume.safe(this::collect)));
    }

    /** visibilityModel.conflate().onEach { ... } : one model at a time, the newest one after each suspension. */
    private void collect() {
        if (animating || !scope.isActive()) return;
        VolumeDialogVisibilityInteractor.Model m = visibilityInteractor.value();
        if (m == lastModel) return;   // a StateFlow collector only sees a value once
        lastModel = m;
        if (m.kind == VolumeDialogVisibilityInteractor.Model.VISIBLE) {
            animating = true;
            animation.setEndListener(canceled -> OneUiVolume.safe(() -> {
                animation.setEndListener(null);
                animating = false;
                collect();
            }));
            animation.animateToFinalPosition(FRACTION_SHOW);
            if (!animation.isRunning()) {
                animating = false;
            }
        } else if (m.kind == VolumeDialogVisibilityInteractor.Model.DISMISSED) {
            animating = true;
            // One UI hides with a 350 ms accelerating slide to the edge.
            animation.setEndListener(null);
            animation.cancel();
            ValueAnimator hide = ValueAnimator.ofFloat(animation.value(), FRACTION_HIDE);
            hide.setDuration(ONEUI_HIDE_DURATION_MS);
            hide.setInterpolator(new PathInterpolator(0.7f, 0f, 0.83f, 0.83f));
            hide.addUpdateListener(a -> OneUiVolume.safe(() -> {
                float value = (Float) a.getAnimatedValue();
                animation.setHolderValue(value);
                applyAnimationProgress(value);
            }));
            hide.addListener(new AnimatorListenerAdapter() {
                private boolean done;

                private void finish() {
                    if (done) return;
                    done = true;
                    OneUiVolume.safe(dialog::dismissFromModel);
                }

                @Override
                public void onAnimationEnd(Animator a) {
                    finish();
                }

                @Override
                public void onAnimationCancel(Animator a) {
                    finish();
                }
            });
            scope.add(() -> {
                hide.removeAllUpdateListeners();
                hide.removeAllListeners();
                hide.cancel();
            });
            hide.start();
        }
        // Invisible: do nothing
    }

    /** @param fraction in range [0, 1]. 0 corresponds to the dialog being hidden and 1 - visible. */
    private void applyAnimationProgress(float fraction) {
        root.setAlpha(OneUiSliderMath.slideAlpha(fraction));
        root.setTranslationX(OneUiSliderMath.slideTranslation(root.getWidth(), fraction));
    }

    private static final class Accessibility extends View.AccessibilityDelegate {
        private final VolumeDialogViewModel viewModel;

        Accessibility(VolumeDialogViewModel viewModel) {
            this.viewModel = viewModel;
        }

        @Override
        public boolean dispatchPopulateAccessibilityEvent(View host, AccessibilityEvent event) {
            // Activities populate their title here. Follow that example.
            String title = viewModel.dialogTitle();
            if (!title.isEmpty()) event.getText().add(title);
            return true;
        }

        @Override
        public boolean onRequestSendAccessibilityEvent(ViewGroup host, View child, AccessibilityEvent event) {
            OneUiVolume.safe(viewModel::resetDialogTimeout);
            return super.onRequestSendAccessibilityEvent(host, child, event);
        }
    }
}
