package com.android.systemui.settings;
public interface UserTracker {
    interface Callback {
        void onUserChanged(int userId, android.content.Context userContext);
    }
}
