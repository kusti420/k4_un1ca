package com.android.systemui.util.kotlin;

import java.util.function.Consumer;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.Flow;

/** Renderer stand-in: the flows never change while a picture is made, so nothing is ever delivered. */
public final class JavaAdapterKt {
    public static final Job collectFlow(CoroutineScope scope, Flow flow, Consumer consumer) { return cause -> { }; }
}
