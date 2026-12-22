package com.android.systemui.volume.oneui;

import android.view.View;
import android.view.animation.PathInterpolator;

/**
 * Port of IchthysOS sliders/ui/VolumeDialogSliderViewBinder.kt (vertical dialog, oneUiStyle) together with
 * sliders/ui/VolumeDialogOverscrollViewBinder.kt and the slider component (sliders/dagger/VolumeDialogSliderComponent:
 * interactor, view model, overscroll view model per slider type).
 *
 * OneUiVolumeSlider(state, iconSize = VolumeSliderDimensions.OneUi.iconSize, hapticFeedbackEnabled = Settings.Secure
 * volume_dialog_haptic_feedback != 0 (default 1, read per level drag), onValueChanged = { overscroll.setSlider(value,
 * min, max); viewModel.setStreamVolume(value, true) }, onExpandClicked = OneUiExpandState.toggle(), onSwipeDismiss =
 * dismissDialog(DISMISS_REASON_TOUCH_OUTSIDE), expanded = OneUiExpandState.expanded, panelOnLeft = false (One UI has
 * no such setting), modifier = every pointer event to viewModel.onTouchEvent).
 * Overscroll: SpringAnimation(FloatValueHolder(0)), SpringForce(0) stiffness 800 damping 0.6; Animate ->
 * animateToFinalPosition, Move -> cancel + set; both translate viewsToAnimate along Y (the vertical dialog).
 */
final class VolumeDialogSliderViewBinder {

    private VolumeDialogSliderViewBinder() {}

    /** bindSlider(component, sliderContainer, viewsToAnimate) with a scope of its own (the component's). */
    static void bindSlider(DialogScope scope, VolumeDialogSliderType type, View sliderContainer,
            OneUiVolumeSlider slider, View squishHost, View[] viewsToAnimate) {
        VolumeDialogStateInteractor stateInteractor = OneUiVolume.stateInteractor();
        VolumeDialogVisibilityInteractor visibility = OneUiVolume.visibilityInteractor();
        VolumeDialogSliderInteractor interactor =
                new VolumeDialogSliderInteractor(type, OneUiVolume.controller(), stateInteractor);
        VolumeDialogSliderViewModel viewModel = new VolumeDialogSliderViewModel(slider.getContext(), scope, type,
                interactor, stateInteractor, visibility, OneUiVolume.callbacksInteractor());

        // VolumeDialogOverscrollViewBinder
        Springs.DynSpring animation = new Springs.DynSpring(0f, 800f, 0.6f,
                v -> setTranslation(viewsToAnimate, v));
        float maxDeviation = VolumeDialogLayout.dimen(slider.getContext(),
                VolumeDialogLayout.VOLUME_DIALOG_SLIDER_MAX_DEVIATION_DP);
        PathInterpolator offsetInterpolator = new PathInterpolator(0.15f, 0.00f, 0.20f, 1.00f);
        VolumeDialogOverscrollViewModel overscroll = new VolumeDialogOverscrollViewModel(maxDeviation,
                offsetInterpolator::getInterpolation, new VolumeDialogOverscrollViewModel.Sink() {
                    @Override
                    public void move(float touchOffsetPx) {
                        animation.cancel();
                        setTranslation(viewsToAnimate, touchOffsetPx);
                        animation.setHolderValue(touchOffsetPx);
                    }

                    @Override
                    public void animate(float targetOffsetPx) {
                        animation.animateToFinalPosition(targetOffsetPx);
                    }
                });
        viewModel.overscroll = overscroll;
        scope.add(animation::cancel);

        // VolumeDialogSliderViewBinder.bind -> VolumeDialogSlider (oneUiStyle)
        slider.reset();
        slider.setSquishHost(squishHost);
        slider.setPanelOnLeft(VolumeDialog.PANEL_ON_LEFT);
        slider.setCallbacks(new OneUiVolumeSlider.Callbacks() {
            @Override
            public void onValueChanged(float value) {
                VolumeDialogSliderStateModel s = viewModel.value();
                if (s != null) overscroll.setSlider(value, s.rangeStart, s.rangeEnd);
                viewModel.setStreamVolume(value, true);
            }

            @Override
            public void onValueChangeFinished(float value) {
                viewModel.onSliderChangeFinished(value);
            }

            @Override
            public void onDragStarted() {
                viewModel.onSliderDragStarted();
            }

            @Override
            public void onDragFinished() {
                viewModel.onSliderDragFinished();
            }

            @Override
            public void onExpandClicked() {
                // IchthysOS: the "more" button (or a swipe toward the screen centre) toggles the One UI expansion -
                // shows ALL audio streams as side-by-side capsules.
                OneUiExpandState.toggle();
            }

            @Override
            public void onSwipeDismiss() {
                visibility.dismissDialog(VolumeDialogVisibilityInteractor.DISMISS_REASON_TOUCH_OUTSIDE);
            }

            @Override
            public void onTouch(int t, float x, float y) {
                viewModel.onTouchEvent(t, x, y);
            }
        });
        scope.add(() -> slider.setCallbacks(null));
        scope.add(OneUiExpandState.observe(e -> OneUiVolume.safe(() -> slider.setExpanded(e))));
        scope.add(viewModel.observe(s -> OneUiVolume.safe(() -> slider.setState(s))));
    }

    private static void setTranslation(View[] views, float translation) {
        for (View v : views) v.setTranslationY(translation);
    }
}
