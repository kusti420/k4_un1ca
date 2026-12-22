package com.android.systemui.plugins;
import com.android.systemui.animation.ActivityTransitionAnimator;
public interface ActivityStarter {
    void postStartActivityDismissingKeyguard(android.app.PendingIntent intent, boolean goKeyguardFirst);
    void postStartActivityDismissingKeyguard(android.content.Intent intent, int delay);
    void postStartActivityDismissingKeyguard(android.content.Intent intent, int delay,
            ActivityTransitionAnimator.Controller animationController);
    // == DIALOGS == (ShoalDialogs: One UI's unlock-first route for its detail popups)
    void postQSRunnableDismissingKeyguard(Runnable runnable);
    // == /DIALOGS ==
}
