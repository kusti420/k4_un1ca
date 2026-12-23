package com.android.systemui.samsung.quicksetting;

import java.util.HashMap;
import java.util.Map;
import kotlinx.coroutines.flow.ReadonlyStateFlow;
import kotlinx.coroutines.flow.StateFlowImpl;

/** Renderer stand-in: Quick Settings fully open. */
public final class SecQSPanelComposeAdapter {
    public final StateFlowImpl _isCollapsible = new StateFlowImpl(false);
    public final StateFlowImpl _legacyCustomizerVisible = new StateFlowImpl(false);
    public final Map collapsibleAreas = new HashMap();
    public final Map nonCollapsibleAreas = new HashMap();
    public final ReadonlyStateFlow detailVisible = new ReadonlyStateFlow(false);
    public final ReadonlyStateFlow expansionFraction = new ReadonlyStateFlow(1f);
    public final ReadonlyStateFlow legacyDetailVisible = new ReadonlyStateFlow(false);
    public final ReadonlyStateFlow qqsExpansionFraction = new ReadonlyStateFlow(1f);
    public final Map slidableAreas = new HashMap();
}
