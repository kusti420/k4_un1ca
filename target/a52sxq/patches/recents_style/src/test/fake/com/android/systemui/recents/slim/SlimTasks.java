package com.android.systemui.recents.slim;
final class SlimTasks {
    static final class Item {
        CharSequence label = "Maps";
        android.graphics.drawable.Drawable icon;
        boolean favorite, top, dockable = true;
        int color, state;
    }
    static int currentUser() { return 0; }
    static void startForUser(android.content.Context c, int user, android.content.Intent i, Object options) {}
}
