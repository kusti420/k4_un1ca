package com.android.systemui;

import java.util.HashMap;
import java.util.Map;

/** Renderer stand-in: what the scene registered, null for the rest (the views have a path for that). */
public class Dependency {
    public static Dependency sDependency = new Dependency();
    public final Map<Object, Object> provided = new HashMap<>();
    public final synchronized Object getDependencyInner(Object key) { return provided.get(key); }
}
