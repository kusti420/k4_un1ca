package com.android.systemui.settings;
public abstract class UserTrackerImpl implements UserTracker {
    public abstract android.content.Context getUserContext();
    public abstract void addCallback(UserTracker.Callback callback, java.util.concurrent.Executor executor);
    public abstract void removeCallback(UserTracker.Callback callback);
}
