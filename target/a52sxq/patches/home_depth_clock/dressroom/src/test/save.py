"""Run the real Home and transform save methods against a fault-injecting provider."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[1] / "com/samsung/android/app/dressroom/homeclock"


def extract(name, start, end):
    text = (src / (name + ".java")).read_text()
    i = text.index(start)
    return text[i:text.index(end, i)]


home = extract("HomeClock", "public static void onHomeSave(", "static Object field(")
home += extract("HomeClock", "    private static boolean owner(", "    /**\n     * {@link #active}, and")
xf = "".join(extract("EditXf", start, end) for start, end in [
    ("static void saveRecord(", "    /** The frame layout's picture view"),
    ("static RectF bounds(", "static Activity activity("),
    ("static String profileOf(", "    /**\n     * Home save with T"),
    ("static String viewType(", "    /** A frame layout is showing"),
    ("static Bitmap bitmapOf(", "    // ---- fill for the area"),
    ("static Bitmap software(", "static Bitmap subjectMask("),
    ("static boolean near(", "    // ---- touch ----"),
])
for signature in ("static final class Bake {", "paint(View v, Canvas c,", "public static void bakeBackground(", "static Matrix matrix("):
    java = (src / "EditXf.java").read_text()
    start = java.rindex("\n", 0, java.index(signature))
    xf += java[start:java.index("\n    }", start)] + "\n    }\n"
fixture = """
import java.util.*;
import java.lang.ref.WeakReference;

public class SaveReplay {
    static final String TAG = "test", KEY_ITEM = "item", RECT = "item_rect", KEY_BUNDLE = "bundle",
            PROP = "enabled", KEY_ON = "own_on", KEY_XF = "xf", ITEM_CLASS = Object.class.getName(),
            BUNDLE_CONVERT = Converter.class.getName(), BUNDLE_CLASS = Layout.class.getName();
    static final Map<String,String> db = new HashMap<>();
    static final List<String> info = new ArrayList<>(), errors = new ArrayList<>();
    static String fail, mode, enabled;
    static int writes, reloads, switches, warnings, checks;
    static boolean on, converter, validRect, validItem;

    static class Log {
        static void i(String tag, String msg) { info.add(msg); }
        static void w(String tag, String msg, Throwable... t) { warnings++; }
        static void e(String tag, String msg, Throwable t) { warnings++; }
    }
    static class Resolver {
        android.os.Bundle call(String uri, String method, String key, android.os.Bundle extras) {
            if (!"GET_system".equals(method)) throw new IllegalArgumentException(method);
            if (key.equals(fail) && mode.equals("unavailable")) return null;
            if (key.equals(fail) && mode.equals("malformed")) return new android.os.Bundle();
            android.os.Bundle b = new android.os.Bundle();
            b.putString("value", db.get(key));
            return b;
        }
    }
    static class android {
        static class app { static class ActivityThread { static Context currentApplication() { return new Context(); } } }
        static class provider {
            static class Settings {
                static class System {
                    static final String CONTENT_URI = "system";
                    static String getString(Resolver r, String key) { return db.get(key); }
                    static boolean putString(Resolver r, String key, String value) {
                        writes++;
                        if (key.equals(fail) && !mode.equals("recovered")) {
                            if (mode.startsWith("lost")) {
                                db.put(key, value);
                                if (mode.equals("lost-newer")) db.put(key, "newer");
                                String fault = mode;
                                mode = "recovered";
                                if (fault.equals("lost-throw")) throw new IllegalStateException(key);
                                return false;
                            }
                            if (mode.equals("throw")) throw new SecurityException(key);
                            if (mode.equals("newer")) db.put(KEY_ITEM, "newer");
                            return mode.equals("drop");
                        }
                        if (value == null) db.remove(key);
                        else db.put(key, value);
                        return true;
                    }
                }
            }
        }
        static class os {
            static class SystemClock { static long uptimeMillis() { return 100; } }
            static class Process { static int uid = 1000; static int myUid() { return uid; } }
            static class Bundle extends HashMap<String,Object> {
                void putString(String k, String v) { put(k, v); }
                void putParcelable(String k, Object v) { put(k, v); }
            }
            static class SemSystemProperties {
                static void set(String key, String v) {
                    switches++;
                    if (!key.equals(fail)) enabled = v;
                }
                static String get(String key) { return enabled; }
            }
        }
        static class content {
            static class Intent {
                static final int FLAG_RECEIVER_FOREGROUND = 1;
                String action, pkg, extra;
                boolean pending;
                Intent(String action) { this.action = action; }
                Intent putExtra(String k, boolean v) { extra = k; pending = v; return this; }
                Intent setPackage(String p) { pkg = p; return this; }
                Intent addFlags(int flags) { return this; }
            }
        }
    }
    static class WindowManager {
        WindowManager getMaximumWindowMetrics() { return this; }
        Rect getBounds() { return new Rect(); }
    }
    static class Context {
        WindowManager getSystemService(Class<?> type) { return new WindowManager(); }
        Resolver getContentResolver() { return new Resolver(); }
        void sendBroadcast(android.content.Intent i) {
            String prefix = "com.samsung.android.wallpaper.live";
            if ((prefix + ".homeclock.action.RELOAD").equals(i.action)
                    && (prefix + ".homeclock.extra.WALLPAPER_PENDING").equals(i.extra)
                    && i.pending && prefix.equals(i.pkg)) reloads++;
            else errors.add("incorrect reload");
        }
    }

    static class Rect {
        boolean isEmpty(){return false;}
        int width(){return 1080;}
        int height(){return 2400;}
        int left,top,right,bottom;
        Rect(){left=1;top=2;right=3;bottom=4;}
        Rect(Rect b){left=b.left;top=b.top;right=b.right;bottom=b.bottom;}
        public boolean equals(Object o){if(!(o instanceof Rect))return false;Rect r=(Rect)o;return left==r.left && top==r.top && right==r.right && bottom==r.bottom;}
    }
    static class RectF extends Rect {
        RectF(){}
        RectF(Rect b){super(b);}
        RectF(float a,float b,float c,float d){set(a,b,c,d);}
        void set(float a,float b,float c,float d){left=(int)a;top=(int)b;right=(int)c;bottom=(int)d;}
    }
    static class Matrix {
        float angle;
        void setTranslate(float x,float y){}
        void postTranslate(float x,float y){}
        void postScale(float x,float y){}
        void postRotate(float a){angle=a;}
    }
    static class ColorFilter {}
    static class Paint {void setColorFilter(ColorFilter f){}}
    static int calls,positive,filled;
    static float rotation;
    static class Canvas {
        Canvas(Bitmap b){}
        void scale(float x,float y){}
        int save(){return 1;}
        void concat(Matrix m){rotation+=m.angle;}
        void restoreToCount(int n){}
        void saveLayer(RectF r,Paint p){}
    }
    static class Data {}
    static class Layout {}
    public static class Converter {
        public static Layout b(Data data) { return converter ? new Layout() : null; }
    }
    public static class Store {
        public Object d(Object data, Object unused, android.os.Bundle extras) { return validItem ? "clock" : "null"; }
        public String toJson(Object o, java.lang.reflect.Type t) { return (String) o; }
    }
    static class HomeClock {
        static boolean active=true;
        static final Store store = new Store();
        static final java.lang.ref.WeakReference<Object> sStore = new java.lang.ref.WeakReference<>(store);
        static Object field(Object o, String name) {
            if ("k".equals(name)) return ((View) o).type;
            return name.equals("c") ? "7" : new Context();
        }
        static Object call(Object o, String name) {
            if (name.equals("getData")) return new Data();
            if (name.equals("getScale")) return 1f;
            if (name.equals("getClockPositionRect")) return validRect ? new Rect() : null;
            return null;
        }
        static Object gson(Object store) { return store; }
        static String styleName() { return null; }
        @HOME@
    }
    enum Type { NONE, OBJECT, FRAME_BACKGROUND }
    static class View {
        Object getResources(){return this;}
        Type type = Type.NONE;
        RectF crop = new RectF();
        Context getContext() { return new Context(); }
        int getWidth() { return 100; }
        int getHeight() { return 200; }
    }
    static class Activity {
        static Long pid = 7L;
        static ArrayList<String> regions;
        Activity getIntent() { return this; }
        Activity getExtras() { return this; }
        Object get(String key) { return "profile_id".equals(key) ? pid : null; }
        ArrayList<String> getStringArrayListExtra(String key) {
            return "saved_bg_region_path_list".equals(key) ? regions : null;
        }
        boolean getBooleanExtra(String key, boolean def) { return "re_edit_screen".equals(key); }
    }
    static class Drawable {
        Rect b = new Rect();
        Rect getBounds(){return b;}
        void setBounds(Rect r){b=new Rect(r);}
        int getAlpha(){return 255;}
        void draw(Canvas c){calls++;if(b.right>b.left && b.bottom>b.top)positive++;}
        int height = 200;
        int getIntrinsicHeight() { return height; }
        int getIntrinsicWidth() { return 100; }
    }
    static class LayerDrawable extends Drawable {
        int getNumberOfLayers() { return 0; }
        Drawable getDrawable(int n) { throw new AssertionError(); }
    }
    static class BitmapDrawable extends Drawable {
        Bitmap picture = new Bitmap();
        BitmapDrawable(){}
        BitmapDrawable(Object res, Bitmap b){picture=b;}
        void setFilterBitmap(boolean v){}
        Bitmap getBitmap() { return picture; }
    }
    static class ImageView extends View {
        ColorFilter getColorFilter(){return null;}
        Drawable layer;
        BitmapDrawable drawable = new BitmapDrawable();
        Drawable getDrawable() { return drawable; }
    }
    static class Bitmap {
        static Bitmap createBitmap(int w,int h,Config config){return new Bitmap();}
        enum Config { HARDWARE, ARGB_8888 }
        int shade = 55;
        boolean noCopy, unreadable;
        int copies;
        int getWidth() { return 32; }
        int getHeight() { return 32; }
        Config config = Config.HARDWARE;
        Config getConfig() { return config; }
        Bitmap copy(Config c, boolean mutable) {
            copies++;
            if (noCopy) return null;
            Bitmap b = new Bitmap();
            b.config = c;
            b.shade = shade;
            b.unreadable = unreadable;
            return b;
        }
        int getPixel(int x, int y) {
            if (config == Config.HARDWARE || unreadable) throw new IllegalStateException("unreadable bitmap");
            return shade * 0x010101;
        }
    }
    static class Color {
        static int red(int p) { return (p >> 16) & 255; }
        static int green(int p) { return (p >> 8) & 255; }
        static int blue(int p) { return p & 255; }
    }
    // Preserve the fields attached to each distinct provider value without a host JSON dependency.
    static class org {
        static class json {
            static class JSONException extends Exception {}
            static class JSONObject extends LinkedHashMap<String,Object> {
                static final Map<String,Map<String,Object>> records = new HashMap<>();
                JSONObject() {}
                JSONObject(String s) { putAll(records.get(s)); }
                public String toString() {
                    String token = super.toString();
                    records.put(token, new HashMap<>(this));
                    return token;
                }
                boolean has(String k) { return containsKey(k); }
                String getString(String k) { return (String) get(k); }
                String optString(String k, String def) { return (String) getOrDefault(k, def); }
                int getInt(String k) { return ((Number) get(k)).intValue(); }
                int optInt(String k, int def) { return has(k) ? getInt(k) : def; }
                double getDouble(String k) { return ((Number) get(k)).doubleValue(); }
                JSONArray getJSONArray(String k) { return (JSONArray) get(k); }
                JSONArray optJSONArray(String k) { return getJSONArray(k); }
            }
            static class JSONArray extends ArrayList<Number> {
                JSONArray put(Number x) { add(x); return this; }
                int length() { return size(); }
                double getDouble(int i) { return get(i).doubleValue(); }
                int getInt(int i) { return get(i).intValue(); }
            }
        }
    }
    static class EditXf {
        static float s, tx, ty, deg;
        static int sFill, FILL_COLOR, FILL_BLUR = 1, redraws;
        static Integer sLastFillColor, sFixedColor;
        static String sFixedStyle;
        static boolean sFrameLayout, sPendingRead;
        static long sPendingUntil;
        static WeakReference<View> sView;
        static org.json.JSONObject sPending;
        static Activity activity(View v) { return new Activity(); }
        static void redraw(View v) { redraws++; }
        static void refit() {}
        static void showSwitchLater(View v) {}
        static Drawable outer(View v) { ImageView iv=(ImageView)v; return iv.layer!=null ? iv.layer : iv.getDrawable(); }
        static Object call(View v, String name) {
            if (!"getDrawableBounds".equals(name)) throw new IllegalArgumentException();
            return v.crop;
        }
        static float shownDeg() { return deg; }
        static WeakReference<Object> sBaked;
        static int sets;
        static boolean identity(){return false;}
        static Bitmap sBakedBg;
        static class SavedFrame {static void reset(){} static void save(Object m){}}
        static class Size {int getWidth(){return 100;} int getHeight(){return 200;}}
        static Size screen(Object m){return new Size();}
        static void set(Object m,String k,Object value){sets++;}
        static View anyCrop(){return sView.get();}
        static View frameView(View v,String type){return v;}
        static void frameFill(View v,Canvas c,Bitmap b){filled++;}
        static void fill(View v,Canvas c,Bitmap b){filled++;}
        static Matrix imageMatrix(ImageView v){return new Matrix();}
        static float[] pivot(View v){return new float[]{50,100};}
        static void saveRecord(View v, Object maker, RectF b) {
            float asp = aspect(v);
            saveRecord(v, maker, b, asp, asp > 0 ? fingerprint(v) : null);
        }
        @XF@
    }

    static void reopen(ImageView view, boolean expected, String label) {
        EditXf.sPendingRead = false;
        EditXf.sPending = null;
        EditXf.sView = new WeakReference<>(null);
        EditXf.s = EditXf.deg = EditXf.tx = EditXf.ty = 0;
        EditXf.sFixedColor = null;
        EditXf.redraws = 0;
        EditXf.tryRestore(view);
        check(expected ? EditXf.sView.get() == view && EditXf.redraws == 1
                        && EditXf.s == 0.75f && EditXf.deg == 12 && EditXf.tx == 6 && EditXf.ty == -4
                        && Integer.valueOf(123).equals(EditXf.sFixedColor)
                : EditXf.sView.get() == null && EditXf.redraws == 0 && EditXf.s == 0, label);
    }

    static void reedit() {
        reset("", "");
        db.clear();
        ImageView good = new ImageView();
        EditXf.s = 0.75f;
        EditXf.deg = 12;
        EditXf.tx = 6;
        EditXf.ty = -4;
        EditXf.sLastFillColor = 123;
        EditXf.saveRecord(good, new Object(), EditXf.bounds(good));
        String original = db.get(KEY_XF);
        reopen(good, true, "normal restore");
        for (String issue : List.of("copy failed", "pixels unavailable", "missing aspect")) {
            ImageView bad = new ImageView();
            bad.drawable.picture.noCopy = issue.equals("copy failed");
            bad.drawable.picture.unreadable = issue.equals("pixels unavailable");
            if (issue.equals("missing aspect")) bad.drawable.height = 0;
            reset("", issue);
            db.put(KEY_XF, original);
            EditXf.s = 0.5f;
            EditXf.saveRecord(bad, new Object(), EditXf.bounds(bad));
            check(writes == 0 && original.equals(db.get(KEY_XF)), "lost previous edit");
            check(warnings > 0 && !logged("transform saved"), "false success");
            reopen(good, true, "previous edit no longer restores");
            db.clear();
            EditXf.saveRecord(bad, new Object(), EditXf.bounds(bad));
            check(!db.containsKey(KEY_XF), "invalid first save");
        }
        reset("", "");
        db.put(KEY_XF, original);
        ImageView different = new ImageView();
        different.drawable.picture.shade = 180;
        reopen(different, false, "another picture");
        check(logged("another picture"), "different-picture guard not reached");
        reopen(good, true, "return to previous picture");
        EditXf.saveRecord(different, new Object(), EditXf.bounds(different));
        check(writes == 1 && !original.equals(db.get(KEY_XF)), "failed to replace previous record");
        reopen(different, true, "new picture restore");
        org.json.JSONObject legacy = new org.json.JSONObject(original);
        legacy.remove("fp");
        db.put(KEY_XF, legacy.toString());
        reopen(good, false, "unsafe legacy restore");
        check(logged("no picture fingerprint"), "legacy guard not reached");
        legacy = new org.json.JSONObject(original);
        legacy.put("pid", "8");
        db.put(KEY_XF, legacy.toString());
        reopen(good, false, "profile mismatch");
        check(logged("for profile 8"), "profile guard not reached");

        db.put(KEY_XF, original);
        good.type = Type.OBJECT;
        reopen(good, false, "subject consumed edit");
        good.type = Type.FRAME_BACKGROUND;
        reopen(good, false, "frame consumed edit");
        good.type = Type.NONE;
        good.crop = null;
        reopen(good, false, "missing bounds");
        int before = writes;
        EditXf.saveRecord(good, new Object(), EditXf.bounds(good));
        check(writes == before && original.equals(db.get(KEY_XF)), "lost edit before layout");
        good.crop = new RectF();
        good.crop.right += 10;
        EditXf.tryRestore(good);
        check(EditXf.redraws == 0, "wrong bounds");
        good.crop = new RectF();
        EditXf.tryRestore(good);
        check(EditXf.redraws == 1 && EditXf.deg == 12, "late bounds did not restore");

        // Samsung may omit profile_id but still name the profile in the saved crop.
        String root = "/data/user/0/com.samsung.android.app.dressroom/files/profile/";
        Activity.pid = null;
        for (String crop : List.of("/Layer/5/bg_region", "/5/bg_region")) {
            Activity.regions = new ArrayList<>(List.of(root + "7" + crop));
            reopen(good, true, "same profile " + crop);
            Activity.regions = new ArrayList<>(List.of(root + "8" + crop));
            reopen(good, false, "another profile with identical pixels " + crop);
        }
        for (String pair : List.of("77", "78", "87", "89")) {
            Activity.regions = new ArrayList<>(Arrays.asList(root + pair.charAt(0) + "/5/bg_region",
                    null, root + pair.charAt(1) + "/Layer/5/bg_region"));
            reopen(good, "77".equals(pair), "crop profiles " + pair);
        }
        Activity.pid = 7L;
        reopen(good, true, "explicit profile takes precedence");
        Activity.pid = 8L;
        Activity.regions = new ArrayList<>(List.of(root + "7/5/bg_region"));
        reopen(good, false, "explicit mismatch overrides matching crop");
        Activity.pid = null;
        Activity.regions.clear();
        reopen(good, true, "empty region list");
        Activity.regions.add(null);
        reopen(good, true, "null region entry");
        Activity.regions = null;
        reopen(good, true, "no region hint");
        Activity.regions = new ArrayList<>(Arrays.asList(null, root + "8/5/not_a_region"));
        reopen(good, true, "unknown region shape");
        Activity.regions.add(root + "8/Layer/5/bg_region");
        reopen(good, false, "profile after empty entry");
        legacy = new org.json.JSONObject(original);
        legacy.put("pid", "0");
        db.put(KEY_XF, legacy.toString());
        reopen(good, true, "new wallpaper before profile assignment");
        Activity.pid = 7L;
        Activity.regions = null;
    }

    static void reset(String key, String fault) {
        fail = key;
        mode = fault;
        info.clear();
        db.clear();
        for (String k : List.of(KEY_ITEM, RECT, KEY_BUNDLE, KEY_XF)) db.put(k, "old");
        enabled = "0";
        HomeClock.active = on = converter = validRect = validItem = true;
        writes = reloads = switches = warnings = 0;
    }
    static void check(boolean ok, String label) {
        checks++;
        if (!ok) errors.add(fail + " " + mode + " " + label);
    }
    static boolean logged(String msg) { return info.stream().anyMatch(x -> x.contains(msg)); }

    static void bake(String issue) {
        reset("", "");
        ImageView v = new ImageView();
        Object maker = new Object();
        EditXf.sFrameLayout = false;
        EditXf.sView = new WeakReference<>(v);
        EditXf.s = 1;
        EditXf.deg = 12;
        EditXf.saveRecord(v, maker, EditXf.bounds(v));
        String old = db.get(KEY_XF);
        if (issue.equals("missing")) v.drawable = null;
        if (issue.equals("empty")) v.drawable.b.right = 0;
        if (issue.equals("unreadable")) v.drawable.picture.unreadable = true;
        if (issue.equals("copy")) v.drawable.picture.noCopy = true;
        if (issue.equals("software")) v.drawable.picture.config = Bitmap.Config.ARGB_8888;
        if (issue.equals("lost bounds") || issue.equals("ambiguous")) v.crop = null;
        if (issue.equals("ambiguous")) v.layer = new LayerDrawable();
        if (v.layer != null) v.layer.b.right++;
        if (v.drawable != null) v.drawable.picture.copies=0;
        EditXf.sFrameLayout=issue.equals("frame");
        EditXf.deg = -20;
        EditXf.sets = calls = positive = writes = warnings = 0;
        rotation = 0;
        RectF port = new RectF();
        EditXf.bakeBackground(maker, port, new RectF(), new RectF());
        if (List.of("missing", "empty", "copy", "ambiguous", "unreadable").contains(issue)) {
            if (EditXf.sBaked.get()!=null || EditXf.sets!=0 || port.right!=3 || writes!=0
                    || !old.equals(db.get(KEY_XF)) || logged("background rendered") || warnings==0)
                errors.add(issue+" published incomplete picture");
        } else {
            if (v.drawable.picture.copies>1) errors.add(issue+" repeated hardware copy");
            if (EditXf.sBaked.get()!=maker || positive!=1 || rotation!=-20 || writes!=1 || port.right!=100)
                errors.add(issue+" incomplete render or metadata");
            if (issue.equals("frame")) {
                if (db.get(KEY_XF)!=null) errors.add("frame transform retained");
                return;
            }
            EditXf.sPendingRead=false;
            EditXf.sPending=null;
            EditXf.sView=new WeakReference<>(null);
            EditXf.deg=0;
            EditXf.tryRestore(new ImageView());
            if (EditXf.deg!=-20) errors.add(issue+" restored "+EditXf.deg);
        }
    }

    public static void main(String[] args) {
        for (String fault : List.of("reject", "throw", "drop", "unavailable", "malformed")) {
            for (String k : List.of(KEY_ITEM, RECT, KEY_BUNDLE)) {
                reset(k, fault);
                Map<String,String> old = Map.copyOf(db);
                HomeClock.onHomeSave(null);
                check(switches == 0 && reloads == 0 && !logged(", item="), "published failed save");
                check(old.equals(db), "lost previous layout");
            }
            for (boolean clear : List.of(true, false)) {
                reset(KEY_XF, fault);
                if (clear) EditXf.clearRecord(null, new Object());
                else EditXf.saveRecord(new ImageView(), new Object(), new RectF());
                check(warnings > 0 && info.isEmpty(), clear ? "false clear" : "false save");
            }
        }
        for (String fault : List.of("lost", "lost-throw", "lost-newer")) {
            for (String key : List.of(KEY_ITEM, RECT, KEY_BUNDLE)) {
                for (boolean first : List.of(false, true)) {
                    reset(key, fault);
                    if (first) db.clear();
                    Map<String,String> expected = new HashMap<>(db);
                    if (fault.equals("lost-newer")) expected.put(key, "newer");
                    HomeClock.onHomeSave(null);
                    check(mode.equals("recovered") && db.equals(expected) && switches == 0
                            && reloads == 0 && !logged(", item="), fault + " first=" + first + " " + db);
                }
            }
        }
        reset(KEY_ITEM, "reject");
        on = false;
        enabled = "1";
        HomeClock.onHomeSave(null);
        check(switches == 0 && reloads == 0 && "1".equals(enabled), "failed disable");
        reset("", "");
        validItem = false;
        HomeClock.onHomeSave(null);
        check(writes == 0 && switches == 0 && reloads == 0, "missing item");
        reset("", "");
        validRect = false;
        HomeClock.onHomeSave(null);
        check(writes == 0 && switches == 0 && reloads == 0, "missing position");
        reset(KEY_BUNDLE, "newer");
        HomeClock.onHomeSave(null);
        check("newer".equals(db.get(KEY_ITEM)) && "old".equals(db.get(RECT)) && reloads == 0,
                "overwrote concurrent edit");
        reset(KEY_BUNDLE, "reject");
        db.clear();
        HomeClock.onHomeSave(null);
        check(db.isEmpty() && reloads == 0, "partial first save");
        reset(PROP, "drop");
        HomeClock.onHomeSave(null);
        check(reloads == 0 && !logged(", item=") && db.values().stream().allMatch("old"::equals),
                "published failed switch");
        reset("", "");
        HomeClock.active = false;
        HomeClock.onHomeSave(null);
        check(writes == 0 && reloads == 0 && switches == 0, "lock editor changed Home");
        for (boolean show : List.of(true, false)) {
            reset("", "");
            db.clear();
            on = show;
            enabled = show ? "0" : "1";
            HomeClock.onHomeSave(null);
            check(db.equals(Map.of(KEY_ITEM, "clock", RECT, "1,2,3,4,1.0,,,1080,2400", KEY_BUNDLE, "layout"))
                    && enabled.equals(show ? "1" : "0") && reloads == 1 && switches == 1
                    && logged(", item="), "valid Home apply " + show);
        }
        on = true;
        HomeClock.onHomeSave(null);
        check("1".equals(enabled) && reloads == 2, "re-enable unchanged clock");
        // A second user or guest: their choice stays theirs, in both directions, and the owner's never shows up as theirs.
        android.os.Process.uid = 1001000;
        try {
            for (boolean show : List.of(true, false)) {
                reset("", "");
                db.clear();
                enabled = show ? "0" : "1";
                check(!HomeClock.switchOn(), "second user starts with the owner's switch " + enabled);
                on = show;
                HomeClock.onHomeSave(null);
                check(enabled.equals(show ? "0" : "1") && switches == 0, "second user changed the owner's clock switch");
                check((show ? "1" : "0").equals(db.get(KEY_ON)) && reloads == 1 && HomeClock.switchOn() == show,
                        "second user's own switch");
            }
            reset(KEY_ON, "reject");
            on = true;
            HomeClock.onHomeSave(null);
            check(reloads == 0 && !logged(", item="), "published a rejected switch of a second user");
        } finally {
            android.os.Process.uid = 1000;
        }
        reset("", "");
        converter = false;
        HomeClock.onHomeSave(null);
        check(reloads == 1 && "old".equals(db.get(KEY_BUNDLE)), "optional converter");
        reset("", "");
        EditXf.saveRecord(new ImageView(), new Object(), new RectF());
        check(logged("transform saved") && writes == 1
                && new org.json.JSONObject(db.get(KEY_XF)).getJSONArray("fp").length() == 64, "save transform");
        EditXf.clearRecord(null, new Object());
        check(logged("transform cleared") && !db.containsKey(KEY_XF), "clear via maker");
        EditXf.clearRecord(new View(), null);
        check(writes == 2, "repeat clear");
        reedit();
        for (String issue : List.of("hardware","software","missing","empty","copy","lost bounds","ambiguous","unreadable","frame")) bake(issue);
        if (!errors.isEmpty()) throw new AssertionError(errors);
        System.out.println("Home save replay passed " + checks + " checks");
    }
}
""".replace("@HOME@", home).replace("@XF@", xf)

with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp)
    (path / "SaveReplay.java").write_text(fixture)
    (path / "Gson.java").write_text(
        'package com.google.gson; public class Gson { public String toJson(Object o){ return "layout"; } }'
    )
    subprocess.run(["javac", "-nowarn", "-source", "11", "-target", "11", "-d", tmp,
                    "SaveReplay.java", "Gson.java"], cwd=tmp, check=True)
    subprocess.run(["java", "-cp", tmp, "SaveReplay"], check=True)

# Fail only a legacy move. Real reads, new saves, resets and unlinks still work.
migration = extract("SavedFrame", "    /**\n     * The record in a layer directory.", "    /** The frame layout's state")
probe = """
import java.io.FileOutputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
public class FrameMigration {
    static final String TAG = "frame";
    @FILE@
    static class File extends java.io.File {
        File(String s) { super(s); }
        File(java.io.File dir, String s) { super(dir, s); }
        static boolean fail, failSave;
        @Override public boolean renameTo(java.io.File to) {
            return !(fail && getName().equals("k4_frame_edit.json"))
                    && !(failSave && getName().endsWith(".tmp")) && super.renameTo(to);
        }
    }
    static class Log {
        static void w(String t, String s, Throwable... e) {}
        static void i(String t, String s) {}
        static void e(String t, String s, Throwable e) {
            if (!File.failSave) throw new AssertionError(e);
        }
    }
    static class EditXf { static boolean sFrameLayout; }
    static class JSONObject { public String toString() { return "new"; } }
    static JSONObject record() { return new JSONObject(); }
    public String a() { return "."; }
    @METHODS@
    public static void main(String[] args) throws Exception {
        File dir = new File(".");
        File old = new File(dir,"k4_frame_edit.json"), cur = new File(dir, FILE);
        Files.writeString(old.toPath(), "old");
        File.fail = true;
        File read = inDir(dir);
        assert old.isFile() && !cur.exists() : "failed migration lost original";
        assert Files.readString(read.toPath()).equals("old") : "edit unavailable";
        File.fail = false;
        assert inDir(dir).equals(cur) && !old.exists();
        assert Files.readString(cur.toPath()).equals("old");
        Files.writeString(old.toPath(), "obsolete");
        assert inDir(dir).equals(cur) && !old.exists();
        assert Files.readString(cur.toPath()).equals("old");
        for (boolean custom : new boolean[]{true, false}) {
            Files.deleteIfExists(cur.toPath());
            Files.writeString(old.toPath(), "earlier");
            File.fail = true;
            EditXf.sFrameLayout = custom;
            save(new FrameMigration());
            File.fail = false;
            inDir(dir);
            assert !old.exists() && cur.exists() == custom : "obsolete edit resurrected";
            if (custom) assert Files.readString(cur.toPath()).equals("new");
        }
        Files.writeString(old.toPath(), "previous picture");
        File.fail = File.failSave = true;
        assert inDir(dir).equals(old) && old.exists() : "read-only move failure lost earlier picture";
        EditXf.sFrameLayout = true;
        save(new FrameMigration());
        File.fail = File.failSave = false;
        assert !inDir(dir).exists() : "previous picture returned after failed replacement";
        System.out.println("Home frame migration, retry, current precedence, new save and reset passed");
    }
}
""".replace("@METHODS@", migration).replace("@FILE@", extract("SavedFrame", "static final String FILE =", "\n"))
with tempfile.TemporaryDirectory() as tmp:
    (Path(tmp) / "FrameMigration.java").write_text(probe)
    subprocess.run(["java", "-ea", "FrameMigration.java"], cwd=tmp, check=True)
