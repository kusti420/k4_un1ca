package com.android.systemui.volume.oneui;

import android.content.Context;
import android.os.SystemClock;

import java.util.ArrayList;

/**
 * Port of IchthysOS sliders/ui/viewmodel/VolumeDialogSliderViewModel.kt (@VolumeDialogSliderScope) together with
 * sliders/domain/interactor/VolumeDialogSliderInputEventsInteractor.kt.
 *
 * state = combine(isDisabledByZenMode, model, icon, userVolumeUpdates) -> VolumeDialogSliderStateModel, distinct.
 * The user's own value wins for VOLUME_UPDATE_GRACE_PERIOD (1000 ms) after their last change (the controller's
 * single-threaded queue lags behind a fast drag); userVolumeUpdates' distinct levels go to the controller.
 * Input events: every touch of the slider (a StateFlow: distinct) and every volume key reset the dismiss timeout;
 * touches also feed the overscroll view model. UiEventLogger / VolumeDialogLogger calls are logging only and omitted.
 */
final class VolumeDialogSliderViewModel {
    interface Listener {
        void onState(VolumeDialogSliderStateModel state);
    }

    private final Context context;
    private final VolumeDialogSliderType sliderType;
    private final VolumeDialogSliderInteractor interactor;
    private final VolumeDialogVisibilityInteractor visibilityInteractor;
    private final ArrayList<Listener> listeners = new ArrayList<>();
    private VolumeDialogStateModel lastStateModel;
    private VolumeDialogStreamModel model;
    private Float userVolume;
    private long userTimestamp;
    private Float lastSentLevel;
    private final android.os.Handler handler;
    private boolean dragging;
    private boolean abandonedDrag;
    private int routeGeneration;
    private boolean streamMissing;

    // A muted stream can still report its last audible level. Match the slider outside drag grace.
    private static float effectiveLevel(VolumeDialogStreamModel stream) {
        return stream.muted ? stream.levelMin : stream.displayLevel;
    }

    // A limiter can reject a write without sending any state callback.
    private final Runnable reconcile = () -> OneUiVolume.safe(() -> {
        userVolume = null;
        if (model != null && lastSentLevel != null && effectiveLevel(model) != lastSentLevel) lastSentLevel = null;
        recompute();
    });
    private VolumeDialogSliderStateModel state;
    VolumeDialogOverscrollViewModel overscroll;
    private int lastTouchType = -1;
    private float lastTouchX;
    private float lastTouchY;

    VolumeDialogSliderViewModel(Context context, DialogScope scope, VolumeDialogSliderType sliderType,
            VolumeDialogSliderInteractor interactor, VolumeDialogStateInteractor stateInteractor,
            VolumeDialogVisibilityInteractor visibilityInteractor, VolumeDialogCallbacksInteractor callbacks) {
        this.context = context;
        handler = callbacks.mainHandler;
        scope.add(() -> handler.removeCallbacks(reconcile));
        this.sliderType = sliderType;
        this.interactor = interactor;
        this.visibilityInteractor = visibilityInteractor;
        scope.add(stateInteractor.observe(s -> OneUiVolume.safe(() -> onStateModel(s))));
        // VolumeDialogSliderInputEventsInteractor: VolumeChangedFromKey -> SliderInputEvent.Button
        scope.add(callbacks.observe(new VolumeDialogCallbacksInteractor.Listener() {
            @Override
            public void onVolumeChangedFromKey() {
                visibilityInteractor.resetDismissTimeout();
            }
        }));
    }

    VolumeDialogSliderStateModel value() {
        return state;
    }

    Runnable observe(Listener l) {
        listeners.add(l);
        if (state != null) l.onState(state);
        return () -> listeners.remove(l);
    }

    private void onStateModel(VolumeDialogStateModel s) {
        lastStateModel = s;
        VolumeDialogStreamModel m = interactor.slider(s);
        if (m == null) streamMissing = true;
        if (m != null) {
            boolean rerouted = model != null && (streamMissing
                    || !java.util.Objects.equals(model.routeAddress, m.routeAddress)
                    || !java.util.Objects.equals(model.dualAddress, m.dualAddress)
                    || model.routedToBluetooth != m.routedToBluetooth || model.separateApp != m.separateApp);
            // Deliver even visually identical route changes without exposing device addresses to the view.
            if (rerouted) routeGeneration++;
            streamMissing = false;
            if (rerouted || m.blocked || interactor.isDisabledByZenMode(s)) {
                if (dragging) abandonedDrag = true;
                handler.removeCallbacks(reconcile);
                userVolume = null;
                lastSentLevel = null;
            }
            // Once the controller has acknowledged our request, a later change may come
            // from a key, route or another volume UI. The former target is usable again.
            if (lastSentLevel != null && model != null && effectiveLevel(model) == lastSentLevel
                    && effectiveLevel(m) != lastSentLevel) lastSentLevel = null;
            model = m;
        }
        recompute();
    }

    private void recompute() {
        if (model == null || lastStateModel == null) return;
        VolumeDialogStreamModel m = model;
        boolean isMuted = m.muteSupported && m.muted;
        int icon;
        if (sliderType.kind == VolumeDialogSliderType.REMOTE_MEDIA_STREAM
                || SamsungStreams.looksRemote(sliderType.audioStream)) {
            icon = VolumeDialogSliderIconProvider.getCastIcon(isMuted);
        } else if (sliderType.kind == VolumeDialogSliderType.AUDIO_SHARING_STREAM
                || SamsungStreams.looksAudioSharing(sliderType.audioStream)) {
            icon = VolumeDialogSliderIconProvider.getAudioSharingIcon(isMuted);
        } else {
            boolean zen = sliderType.kind == VolumeDialogSliderType.STREAM
                    && VolumeDialogSliderInteractor.canBeBlockedByZenMode(sliderType)
                    && VolumeDialogSliderIconProvider.zenBlocksStream(sliderType.audioStream, lastStateModel);
            int iconLevel = m.displayLevel > 0 ? Math.max(1, m.level) : m.level;
            icon = VolumeDialogSliderIconProvider.getStreamIcon(sliderType.audioStream, iconLevel, m.levelMin,
                    m.levelMax, isMuted, m.routedToBluetooth, lastStateModel.ringerModeInternal, zen);
        }
        float value = OneUiSliderMath.stateValue(m, userVolume, userTimestamp,
                dragging ? userTimestamp : SystemClock.uptimeMillis());
        VolumeDialogSliderStateModel next = new VolumeDialogSliderStateModel(value,
                m.blocked || interactor.isDisabledByZenMode(lastStateModel), m.levelMin, m.levelMax, icon,
                VolumeDialogViewModel.streamLabel(context, m), routeGeneration);
        if (next.equals(state)) return;
        state = next;
        for (Listener l : new ArrayList<>(listeners)) l.onState(next);
    }

    void setStreamVolume(float volume, boolean fromUser) {
        if (fromUser && !abandonedDrag && state != null && !state.isDisabled && Float.isFinite(volume)) {
            float level = SamsungStreams.isFineMedia(sliderType.audioStream)
                    ? Math.round(volume * 10) / 10f : OneUiSliderMath.roundToInt(volume);
            level = OneUiSliderMath.coerceIn(level, state.rangeStart, state.rangeEnd);
            visibilityInteractor.resetDismissTimeout();
            userVolume = level;
            userTimestamp = SystemClock.uptimeMillis();
            if (!dragging) scheduleRecheck();
            recompute();
            // init { userVolumeUpdates.mapNotNull { it?.level }.distinctUntilChanged().onEach { setStreamVolume } }
            if (lastSentLevel == null || lastSentLevel != level) {
                lastSentLevel = level;
                interactor.setStreamVolume(level);
            }
        }
    }

    private void scheduleRecheck() {
        handler.removeCallbacks(reconcile);
        handler.postDelayed(reconcile, OneUiSliderMath.UPDATE_GRACE_MS);
    }

    void onSliderDragStarted() {
        dragging = true;
        handler.removeCallbacks(reconcile);
    }

    void onSliderDragFinished() {
        dragging = false;
        abandonedDrag = false;
        if (userVolume != null) scheduleRecheck();
    }

    void onSliderChangeFinished(float volume) {}

    /** onTouchEvent(pointerEvent): Press / Move / Release of the first pointer -> SliderInputEvent.Touch. */
    void onTouchEvent(int type, float x, float y) {
        // VolumeDialogSliderTouchEventsRepository is a StateFlow: an equal touch is not an event
        if (type == lastTouchType && x == lastTouchX && y == lastTouchY) return;
        lastTouchType = type;
        lastTouchX = x;
        lastTouchY = y;
        visibilityInteractor.resetDismissTimeout();
        if (overscroll != null) overscroll.onTouch(type, y);
    }
}
