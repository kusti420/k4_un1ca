package com.android.systemui.qs.tileimpl;

import com.android.systemui.plugins.ActivityStarter;
import com.android.systemui.plugins.qs.QSTile;

public abstract class QSTileImpl implements QSTile {
    public final ActivityStarter mActivityStarter = null;
    public abstract android.content.Intent getLongClickIntent();
}
