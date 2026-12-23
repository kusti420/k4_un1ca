package com.android.systemui.settings;

import android.content.Context;
import java.util.concurrent.Executor;

/** Renderer stand-in: one user. */
public class UserTrackerImpl implements UserTracker {
    private final Context context;
    public UserTrackerImpl(Context context) { this.context = context; }
    public Context getUserContext() { return context; }
    public void addCallback(UserTracker.Callback callback, Executor executor) { }
    public void removeCallback(UserTracker.Callback callback) { }
}
