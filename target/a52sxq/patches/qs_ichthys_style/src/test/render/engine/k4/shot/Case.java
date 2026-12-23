package k4.shot;

import java.util.LinkedHashMap;
import java.util.Map;

/** One picture: the screen it is made on, plus whatever the scene wants to vary ({@link #opt}). */
public final class Case {
    public String name;
    /** Screen in px, density in dpi. Landscape is just width &gt; height. */
    public int width = 1080, height = 2400, dpi = 450;
    public float fontScale = 1f;
    /** BCP 47 with region, e.g. "en-US"; "ar-EG" lays out right to left. */
    public String locale = "en-US";
    public boolean night = true;
    /** Status bar and navigation bar, dp. */
    public float statusBar = 32f, navigationBar = 48f;
    public final Map<String, String> opt = new LinkedHashMap<>();

    public Case(String name) { this.name = name; }

    public Case set(String key, Object value) { opt.put(key, String.valueOf(value)); return this; }
    public String get(String key, String def) { return opt.getOrDefault(key, def); }
    public int num(String key, int def) { return Integer.parseInt(get(key, "" + def)); }
    public float density() { return dpi / 160f; }

    public Case copy(String newName) {
        Case c = new Case(newName);
        c.width = width; c.height = height; c.dpi = dpi; c.fontScale = fontScale; c.locale = locale; c.night = night;
        c.statusBar = statusBar; c.navigationBar = navigationBar;
        c.opt.putAll(opt);
        return c;
    }
}
