package com.android.systemui.volume.oneui;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Objects;

/**
 * Port of IchthysOS sliders/domain/interactor/VolumeDialogSlidersInteractor.kt (@VolumeDialogScope: one per dialog).
 *
 * The flow chain
 *   combine(volumeDialogState.filter { streamModels.isNotEmpty() }, OneUiExpandState.expanded) -> SliderAccum
 *     .runningReduce { prev, next -> if (prev.expanded != next.expanded) next else prev.types += next.types }
 *     .map { VolumeDialogSlidersModel(first, drop(1)) }.stateIn(...)            (distinct values only)
 * becomes {@link #onState} / {@link #onExpanded} feeding {@link #combineAndReduce}; listeners get each distinct model.
 */
public final class VolumeDialogSlidersInteractor {
    /** Port of sliders/domain/model/VolumeDialogSlidersModel.kt. */
    public static final class VolumeDialogSlidersModel {
        public final VolumeDialogSliderType slider;
        public final List<VolumeDialogSliderType> floatingSliders;

        VolumeDialogSlidersModel(VolumeDialogSliderType slider, List<VolumeDialogSliderType> floatingSliders) {
            this.slider = slider;
            this.floatingSliders = Collections.unmodifiableList(new ArrayList<>(floatingSliders));
        }

        @Override
        public boolean equals(Object o) {
            if (!(o instanceof VolumeDialogSlidersModel)) return false;
            VolumeDialogSlidersModel m = (VolumeDialogSlidersModel) o;
            return slider.equals(m.slider) && floatingSliders.equals(m.floatingSliders);
        }

        @Override
        public int hashCode() {
            return Objects.hash(slider, floatingSliders);
        }

        @Override
        public String toString() {
            return slider + " + " + floatingSliders;
        }
    }

    public interface Listener {
        void onSliders(VolumeDialogSlidersModel model);
    }

    private static final int DEFAULT_STREAM = SamsungStreams.STREAM_MUSIC;

    /**
     * IchthysOS: intermediate accumulator that carries the expand flag through runningReduce so the accumulator
     * resets when the One UI expand state changes (collapse removes extra streams).
     */
    static final class SliderAccum {
        final LinkedHashSet<VolumeDialogSliderType> types;
        final boolean expanded;

        SliderAccum(LinkedHashSet<VolumeDialogSliderType> types, boolean expanded) {
            this.types = types;
            this.expanded = expanded;
        }
    }

    private final boolean isTv;
    private final ArrayList<Listener> listeners = new ArrayList<>();
    private VolumeDialogStateModel lastState;
    private Boolean lastExpanded;
    private SliderAccum accum;
    private VolumeDialogSlidersModel value;

    public VolumeDialogSlidersInteractor(boolean isTv) {
        this.isTv = isTv;
    }

    /** volumeDialogState (filtered: only states with streams pass). */
    public void onState(VolumeDialogStateModel state) {
        if (state.streamModels.isEmpty()) return;
        lastState = state;
        combineAndReduce();
    }

    /** OneUiExpandState.expanded (a StateFlow: called with the value at subscription, then on every change). */
    public void onExpanded(boolean expanded) {
        lastExpanded = expanded;
        combineAndReduce();
    }

    public VolumeDialogSlidersModel value() {
        return value;
    }

    public Runnable observe(Listener l) {
        listeners.add(l);
        if (value != null) l.onSliders(value);
        return () -> listeners.remove(l);
    }

    private void combineAndReduce() {
        if (lastState == null || lastExpanded == null) return;   // combine waits for both
        SliderAccum next = new SliderAccum(new LinkedHashSet<>(sliderTypes(lastState, lastExpanded, isTv)),
                lastExpanded);
        // A remote session can disappear while the panel stays open. Use the
        // controller map, not the visible rows: an inactive cast can still exist.
        // If the main session ended, let the current active stream take its place.
        if (accum != null && accum.expanded == next.expanded) {
            java.util.Iterator<VolumeDialogSliderType> it = accum.types.iterator();
            boolean main = true;
            while (it.hasNext()) {
                VolumeDialogSliderType type = it.next();
                boolean removed = type.kind != VolumeDialogSliderType.STREAM
                        && !lastState.streamModels.containsKey(type.audioStream);
                boolean hidden = (type.audioStream == SamsungStreams.STREAM_ACCESSIBILITY
                        || type.audioStream == SamsungStreams.SEM_STREAM_DUAL_AUDIO
                        || type.audioStream == SamsungStreams.SEM_STREAM_MULTI_SOUND)
                        && !next.types.contains(type);
                if (removed || hidden) {
                    if (main) {
                        accum = null;
                        break;
                    }
                    it.remove();
                }
                main = false;
            }
        }
        accum = reduce(accum, next);
        VolumeDialogSlidersModel model = toModel(accum);
        if (model == null || model.equals(value)) return;        // map { ... ?: return@map null }.filterNotNull, stateIn
        value = model;
        for (Listener l : new ArrayList<>(listeners)) l.onSliders(model);
    }

    static SliderAccum reduce(SliderAccum prev, SliderAccum next) {
        if (prev == null) return next;
        if (prev.expanded != next.expanded) {
            // IchthysOS: expand state flipped - fresh set, don't accumulate stale streams.
            return next;
        }
        // A call moving between earpiece and Bluetooth still has one volume
        // control. Keep its slot so a route change cannot leave two identical
        // call icons or push another slider off screen. Other streams retain
        // their first-seen ordering until the expand state changes.
        if (!next.types.isEmpty()) {
            VolumeDialogSliderType active = next.types.iterator().next();
            int stream = active.audioStream;
            if (stream == SamsungStreams.STREAM_VOICE_CALL || stream == SamsungStreams.STREAM_BLUETOOTH_SCO) {
                int oldRoute = stream == SamsungStreams.STREAM_VOICE_CALL
                        ? SamsungStreams.STREAM_BLUETOOTH_SCO : SamsungStreams.STREAM_VOICE_CALL;
                VolumeDialogSliderType old = new VolumeDialogSliderType(VolumeDialogSliderType.STREAM, oldRoute);
                if (prev.types.contains(old)) {
                    LinkedHashSet<VolumeDialogSliderType> updated = new LinkedHashSet<>();
                    for (VolumeDialogSliderType type : prev.types) updated.add(type.equals(old) ? active : type);
                    updated.addAll(next.types);
                    return new SliderAccum(updated, next.expanded);
                }
            }
        }
        prev.types.addAll(next.types);
        return new SliderAccum(prev.types, next.expanded);
    }

    static VolumeDialogSlidersModel toModel(SliderAccum accum) {
        if (accum.types.isEmpty()) return null;
        ArrayList<VolumeDialogSliderType> list = new ArrayList<>(accum.types);
        return new VolumeDialogSlidersModel(list.get(0), list.subList(1, list.size()));
    }

    static List<VolumeDialogSliderType> sliderTypes(VolumeDialogStateModel stateModel, boolean expanded,
            boolean isTv) {
        ArrayList<VolumeDialogStreamModel> shown = new ArrayList<>();
        for (VolumeDialogStreamModel m : stateModel.streamModels.values()) {
            if (shouldShowSliders(stateModel, m, expanded, isTv)) shown.add(m);
        }
        shown.sort(STREAMS_SORTER);   // stable, as Kotlin's sortedWith
        ArrayList<VolumeDialogSliderType> types = new ArrayList<>();
        for (VolumeDialogStreamModel m : shown) types.add(toType(m));
        return types;
    }

    static boolean shouldShowSliders(VolumeDialogStateModel stateModel, VolumeDialogStreamModel streamModel,
            boolean expanded, boolean isTv) {
        // IchthysOS: One UI expand - show the standard user-facing streams as side-by-side capsules. Internal
        // streams (DTMF, TTS, SYSTEM_ENFORCED) are excluded because the icon provider doesn't handle them and they
        // have no user-visible volume knob. The active stream stays too (a call, Bluetooth SCO, cast): the volume
        // keys move it, so expanding must not take its slider away.
        if (!isTv && (streamModel.dualAddress != null || streamModel.separateApp)) return true;
        if (expanded) return streamModel.isActive || isOneUiExpandable(streamModel.stream)
                || (!isTv && streamModel.stream == SamsungStreams.STREAM_ACCESSIBILITY
                        && stateModel.shouldShowA11ySlider);

        if (streamModel.isActive) {
            return true;
        }

        if (!isTv) {
            if (streamModel.stream == SamsungStreams.STREAM_ACCESSIBILITY) {
                return stateModel.shouldShowA11ySlider;
            }

            // Always show the stream for audio sharing if it exists.
            if (streamModel.stream == SamsungStreams.DYNAMIC_STREAM_BROADCAST) {
                return true;
            }

            return streamModel.stream == DEFAULT_STREAM || streamModel.isDynamic;
        }

        return false;
    }

    static VolumeDialogSliderType toType(VolumeDialogStreamModel m) {
        if (m.stream == SamsungStreams.DYNAMIC_STREAM_BROADCAST) {
            return new VolumeDialogSliderType(VolumeDialogSliderType.AUDIO_SHARING_STREAM, m.stream);
        } else if (m.stream >= SamsungStreams.DYNAMIC_STREAM_REMOTE_START_INDEX) {
            return new VolumeDialogSliderType(VolumeDialogSliderType.REMOTE_MEDIA_STREAM, m.stream);
        } else {
            return new VolumeDialogSliderType(VolumeDialogSliderType.STREAM, m.stream);
        }
    }

    /** ONEUI_EXPANDABLE_STREAMS: MUSIC, RING, NOTIFICATION, SYSTEM, ALARM. */
    static boolean isOneUiExpandable(int stream) {
        return stream == SamsungStreams.STREAM_MUSIC || stream == SamsungStreams.STREAM_RING
                || stream == SamsungStreams.STREAM_NOTIFICATION || stream == SamsungStreams.STREAM_SYSTEM
                || stream == SamsungStreams.STREAM_ALARM;
    }

    /**
     * StreamsSorter: the order of priorityPredicates is the order of the sorted collection; a stream that matches
     * none sorts by its stream number.
     */
    static final Comparator<VolumeDialogStreamModel> STREAMS_SORTER =
            (lhs, rhs) -> priority(lhs) - priority(rhs);

    static int priority(VolumeDialogStreamModel m) {
        if (m.isActive) return 0;
        if (m.stream == SamsungStreams.STREAM_MUSIC) return 1;
        if (m.stream == SamsungStreams.STREAM_ACCESSIBILITY) return 2;
        if (m.stream == SamsungStreams.STREAM_RING) return 3;
        if (m.stream == SamsungStreams.STREAM_NOTIFICATION) return 4;
        if (m.stream == SamsungStreams.STREAM_VOICE_CALL) return 5;
        if (m.stream == SamsungStreams.STREAM_SYSTEM) return 6;
        if (m.isDynamic) return 7;
        return m.stream;
    }
}
