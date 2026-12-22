import java.util.*;

class ContentResolver {
    Cursor query(String key,String[] columns,String selection,String[] args,String order) {
        if (key.equals(Settings.System.hidden) && Settings.System.blind > 0) {
            if (--Settings.System.blind == 0) Settings.System.hidden = null;
            return null;
        }
        if (key.equals(Cursor.unavailable)) return null;
        return new Cursor(key);
    }
}
class Cursor implements AutoCloseable {
    static String unavailable;
    final String key;
    Cursor(String key) {this.key=key;}
    boolean moveToFirst() {return Settings.System.db.containsKey(key);}
    String getString(int n) {return Settings.System.db.get(key);}
    public void close() {}
}

class SharedPreferences {
    final Map<String,String> p = new HashMap<>();
    String getString(String k,String d){return p.getOrDefault(k,d);}
    SharedPreferences edit(){return this;}
    SharedPreferences remove(String k){p.remove(k);return this;}
    SharedPreferences putString(String k,String v){p.put(k,v);return this;}
    final Map<String,String> disk = new HashMap<>();
    int failures;
    boolean throwing;
    String replacement;
    boolean commit(){
        // Android exposes memory changes even if the disk write fails.
        if (failures > 0) {
            failures--;
            if (replacement != null && failures == 0) {
                p.put("sec.routines.eye_comfort.preview.receipt", replacement);
                disk.putAll(p);
            }
            if (throwing) throw new IllegalStateException();
            return false;
        }
        disk.clear();
        disk.putAll(p);
        return true;
    }
}
class Bundle {
    final Map<String,Object> p=new HashMap<>();
    void putStringArray(String key,String[] a){p.put(key,a.clone());}
    String[] getStringArray(String key){return (String[])p.get(key);}
    String getString(String key){return (String)p.get(key);}
    void putString(String key,String v){p.put(key,v);}
    void putFloat(String key,float v){p.put(key,v);}
    float getFloat(String k){return (float)p.get(k);}
}
class Log {
    static int receiptWarnings;
    static void w(String tag,String message){
        if(!"EyeComfortPreview".equals(tag) || !"Could not retire preview receipt".equals(message))
            throw new AssertionError(message);
        receiptWarnings++;
    }
}
class Toast {
    static final int LENGTH_SHORT=0;
    static int warnings;
    static Toast makeText(EyeComfortRoutineActivity editor,String message,int duration){
        if(!"Localized preview — Localized unavailable".equals(message)) throw new AssertionError(message);
        return new Toast();
    }
    void show(){warnings++;}
}
class EyeComfortRoutineActivity {
    EyeComfortRoutineActivity getResources(){return this;}
    String getPackageName(){return "com.android.settings";}
    int getIdentifier(String name,String kind,String pkg){
        if(name.equals("preview_button_text"))return 1;
        if(name.equals("device_info_not_available"))return 2;
        throw new AssertionError(name);
    }
    String getString(int id){return id==1?"Localized preview":"Localized unavailable";}
    int dispatches;
    boolean on;
    EyeComfortPreview routinePreview;
    SharedPreferences prefs=new SharedPreferences();
    boolean denyDelete;
    boolean rejectDeletion;
    boolean evictOnFailure;
    boolean replaceOnFailure;
    boolean deleteSharedPreferences(String name){
        if(!"sec.routines.eye_comfort.preview.receipt".equals(name)) throw new AssertionError(name);
        if(evictOnFailure) {
            var disk=prefs.disk;
            prefs=new SharedPreferences();
            if(replaceOnFailure) disk.put("sec.routines.eye_comfort.preview.receipt","newer");
            prefs.p.putAll(disk);
            prefs.disk.putAll(disk);
        }
        if(rejectDeletion) return false;
        if(denyDelete) throw new IllegalStateException();
        prefs=new SharedPreferences(); // Context drops the cached instance as well.
        return true;
    }
    SharedPreferences getSharedPreferences(String k,int mode){return prefs;}
    ContentResolver getContentResolver(){return new ContentResolver();}
    boolean isNightModeAvailable;
    float mBlueLightFilterSwitch,mBlueLightFilterAdaptive,mBlueLightFilterScheduled,
        mBlueLightFilterType,mBlueLightFilterOpacity,mEyeComfortEnhance;
    void setEyeComfortState(boolean state){
        if(!EyeComfortPreview.previewSwitch(this,state))return;
        dispatches++;
        on=state;
    }
}
class Settings {
    static class System {
        static final String VALUE = "value";
        static String getUriFor(String k){return k;}
        static final Map<String,String> db=new LinkedHashMap<>();
        static String reject, concurrent, hidden;
        static int left, mode, calls, blind;
        static String getString(ContentResolver r,String k){return k.equals(hidden) ? null : db.get(k);}
        static boolean putString(ContentResolver r,String k,String v){
            if(k.equals(reject))calls++;
            if(k.equals(reject) && left-- > 0){
                if(mode==3 || mode==4) {
                    if(mode==3)db.put(k,v);
                    hidden=k;
                }
                if(concurrent!=null)db.put(k,concurrent);
                if(mode==2)throw new SecurityException();
                return mode==1;
            }
            db.put(k,v);
            return true;
        }
    }
}
public class Probe {
    static final String[] KEYS = {"blue_light_filter", "blue_light_filter_adaptive_mode",
        "blue_light_filter_scheduled", "blue_light_filter_type", "blue_light_filter_opacity",
        "blue_light_filter_night_dim"};

    static void external(int size, int index, int path) {
        var db = Settings.System.db;
        db.clear();
        var e = new EyeComfortRoutineActivity();
        e.isNightModeAvailable = size == 6;
        for (String key : KEYS) db.put(key, "0");
        var expected = new HashMap<>(db);
        String key = KEYS[index];
        var p = e.routinePreview = new EyeComfortPreview(e, null);
        for (String k : KEYS) EyeComfortPreview.preview(e, k, 1);
        if (size == 5 && !"0".equals(db.get(KEYS[5]))) throw new AssertionError("unsupported night write");
        String change = path == 4 ? null : "4";
        expected.put(key, change);
        if (path == 5) {
            Settings.System.reject = key;
            Settings.System.left = 1;
            Settings.System.concurrent = change;
        } else {
            db.put(key, change);
        }
        try {
            if (EyeComfortPreview.draftInt(e,key,-1) != 1) throw new AssertionError("draft contaminated");
            if (path == 1) {
                EyeComfortPreview.preview(e, key, 7);
                if (!"7".equals(db.get(key))) throw new AssertionError("new edit missing");
            } else if (path == 2) {
                p.stop();
                if (!db.equals(expected)) throw new AssertionError("lost preference on stop");
                p.start();
                if (!"1".equals(db.get(key))) throw new AssertionError("resume lost draft");
            } else if (path == 3) {
                var b = new Bundle();
                p.save(b);
                p = e.routinePreview = new EyeComfortPreview(e, b);
                p.restoreDraft();
                for (String k : KEYS) EyeComfortPreview.preview(e, k, 1);
            }
            p.finish();
            if (!db.equals(expected)) throw new AssertionError("lost external edit: " + key + " path " + path);
        } finally {
            Settings.System.left = 0;
            Settings.System.concurrent = null;
        }
    }

    static void run(int size,int index,int mode,int path){
        var db=Settings.System.db;
        db.clear();
        var e=new EyeComfortRoutineActivity();
        e.isNightModeAvailable=size==6;
        for(int i=0;i<size;i++)db.put(KEYS[i],"0");
        String key=KEYS[index];
        db.put(key,index%2==0?null:"0");
        var expected=new HashMap<>(db);
        var p=e.routinePreview=new EyeComfortPreview(e,null);
        for(int i=0;i<size;i++)EyeComfortPreview.preview(e,KEYS[i],1);
        Bundle b=new Bundle();
        p.save(b);
        Settings.System.reject=key;
        Settings.System.mode=mode;
        Settings.System.left=path<2?1:100;
        try{
            if(path==0)p.finish();else p.stop();
            if(path>=2){
                if(e.prefs.p.isEmpty())throw new AssertionError("lost recovery receipt");
                Settings.System.left=0;
                if(path==2)p.finish();
                if(path==3){p.start();p.finish();}
                if(path==4){db.put(key,"9");expected.put(key,"9");p.finish();}
                if(path==5){
                    Bundle again=new Bundle();
                    p.save(again);
                    var next=e.routinePreview=new EyeComfortPreview(e,again);
                    next.restoreDraft();
                    next.finish();
                }
            }
            if(!db.equals(expected)||!e.prefs.p.isEmpty())throw new AssertionError("incorrect restore");
        }finally{Settings.System.left=0;}
    }
    static void uncertain(int size, int index, int path) {
        var db = Settings.System.db;
        db.clear();
        var e = new EyeComfortRoutineActivity();
        e.isNightModeAvailable = size == 6;
        String key = KEYS[index];
        for (String k : KEYS) db.put(k, "2");
        if (path == 2) db.remove(key);
        Settings.System.hidden = key;
        try {
            if (path == 1) Cursor.unavailable = key;
            var p = e.routinePreview = new EyeComfortPreview(e, null);
            EyeComfortPreview.preview(e, key, 6);
            if (path == 1) {
                if (!"2".equals(db.get(key))) throw new AssertionError("wrote with no snapshot");
                Cursor.unavailable = null;
                EyeComfortPreview.preview(e, key, 6);
            }
            if (!"6".equals(db.get(key))) throw new AssertionError("lost preview");
            if (path == 2) {
                Settings.System.reject = key;
                Settings.System.mode = 0;
                Settings.System.left = 1;
            }
            if (path == 3) {
                p.stop();
                db.put(key, "4");
                p.start();
            }
            if (path == 4) {
                Cursor.unavailable = key;
                p.stop();
                Cursor.unavailable = null;
                db.put(key, "4");
            }
            p.finish();
            String wanted = path == 2 ? null : path >= 3 ? "4" : "2";
            if (!Objects.equals(wanted, db.get(key))) throw new AssertionError("null read path " + path);
        } finally {
            Settings.System.hidden = Cursor.unavailable = null;
            Settings.System.left = 0;
        }
    }

    static void receipt(int size, int index, int path) {
        var db = Settings.System.db;
        db.clear();
        var e = new EyeComfortRoutineActivity();
        e.isNightModeAvailable = size == 6;
        String key = KEYS[index];
        String initial = index == 4 ? "2" : "0";
        int preview = index == 4 ? 6 : 1;
        String newer = path == 5 && index == 4 ? "4" : Integer.toString(preview);
        for (String k : KEYS) db.put(k, "0");
        db.put(key, initial);
        var p = e.routinePreview = new EyeComfortPreview(e, null);
        EyeComfortPreview.preview(e, key, preview);
        var saved = new Bundle();
        if ((path >= 9 && path <= 12) || path == 17) {
            e.prefs.failures = path <= 10 ? 1 : 2;
            e.prefs.throwing = path % 2 == 0;
        }
        p.save(saved);
        if (saved.getStringArray("sec.routines.eye_comfort.preview") == null)
            throw new AssertionError("lost draft during save");
        if (path == 17) {
            // Save exhausted storage and rolled the preview back. A same-valued
            // external edit before stop must not be mistaken for our old preview.
            if (!initial.equals(db.get(key))) throw new AssertionError("live preview");
            db.put(key, newer);
            p.stop();
            if (!newer.equals(db.get(key))) throw new AssertionError("stop reclaimed rolled-back preview");
            return;
        }
        if (path == 11 || path == 12) {
            if (!initial.equals(db.get(key))) throw new AssertionError("unrecoverable live preview");
            EyeComfortPreview.preview(e,key,preview);
            if (!Integer.toString(preview).equals(db.get(key))) throw new AssertionError("fresh edit");
            p.save(saved = new Bundle());
        }
        if (e.prefs.disk.isEmpty()) throw new AssertionError("missing receipt");
        if (path == 13) {
            // Previous releases saved the draft without a separate expected vector.
            saved.p.remove("sec.routines.eye_comfort.preview.expected");
        }
        boolean stopped = path > 0 && path < 9 || path >= 14;
        if (stopped) {
            e.prefs.failures = path == 3 || path >= 6 ? 2 : 1;
            int warnings = Log.receiptWarnings;
            e.denyDelete = path == 14 || path == 18 || path == 21;
            e.rejectDeletion = path == 19 || path == 20 || path == 22;
            e.evictOnFailure = path == 20 || path == 21;
            e.replaceOnFailure = path == 21;
            if (path == 22) e.prefs.failures = 3;
            e.prefs.throwing = path == 2 || path == 8;
            if (path == 4 || path == 16) e.prefs.replacement = "newer";
            if (path == 6) {
                p.finish();
                p.start();
                if (!initial.equals(db.get(key))) throw new AssertionError("finished editor resumed");
            }
            p.stop();
            if (!initial.equals(db.get(key))) throw new AssertionError("stop did not restore");
            if (Log.receiptWarnings != warnings + (path == 22 ? 1 : 0))
                throw new AssertionError("incorrect receipt warning, path " + path);
            if (path == 3 || path == 14 || path == 22) p.finish();
            if (path == 15) {
                p.start();
                p.save(saved = new Bundle());
                if (e.prefs.disk.isEmpty()) throw new AssertionError("wrote detached preferences");
                p.stop();
            }
            if ((path == 4 || path == 16 || path == 21) && !e.prefs.disk.containsValue("newer"))
                throw new AssertionError("cleared another editor's receipt");
            db.put(key, newer);
        }

        // Recreate from the saved bundle and only the persisted preferences.
        var next = new EyeComfortRoutineActivity();
        next.isNightModeAvailable = e.isNightModeAvailable;
        next.prefs.p.putAll(e.prefs.disk);
        next.prefs.disk.putAll(e.prefs.disk);
        var resumed = next.routinePreview = new EyeComfortPreview(next, saved);
        resumed.restoreDraft();
        EyeComfortPreview.preview(next, key, preview);
        resumed.finish();
        String wanted = stopped ? newer : initial;
        if (!wanted.equals(db.get(key))) throw new AssertionError("stale receipt path " + path
                + " for " + key + ": " + db.get(key) + " instead of " + wanted);
    }

    static void reapply(int index, boolean night, int mode, int failures, boolean concurrent) {
        var db=Settings.System.db;
        db.clear();
        for(String k:KEYS) db.put(k,"0");
        db.put(KEYS[4],"2");
        var initial=new HashMap<>(db);
        var e=new EyeComfortRoutineActivity();
        e.isNightModeAvailable=night;
        var p=e.routinePreview=new EyeComfortPreview(e,null);
        String key=KEYS[index];
        e.mBlueLightFilterSwitch=1;
        e.mBlueLightFilterOpacity=6;
        e.mEyeComfortEnhance=night?1:0;
        EyeComfortPreview.preview(e,KEYS[0],1);
        EyeComfortPreview.preview(e,KEYS[4],6);
        if(night) EyeComfortPreview.preview(e,KEYS[5],1);
        int target=index==4?6:1;
        Bundle saved=new Bundle();
        if(index==5)p.save(saved);
        p.stop();
        if(!db.equals(initial))throw new AssertionError("initial restore");
        Toast.warnings=0;
        Settings.System.reject=key;
        Settings.System.left=failures;
        Settings.System.mode=mode;
        Settings.System.calls=0;
        if(concurrent)Settings.System.concurrent="4";
        try {
            if(index==5){
                e=new EyeComfortRoutineActivity();
                e.isNightModeAvailable=night;
                e.routinePreview=p=new EyeComfortPreview(e,saved);
                p.restoreDraft();
                EyeComfortPreview.preview(e,KEYS[4],(int)e.mBlueLightFilterOpacity);
                e.setEyeComfortState(e.mBlueLightFilterSwitch==1);
            }
            p.start();
            p.start();
            Bundle after=new Bundle();
            p.save(after);
            int budget=index==0?4:2;
            boolean rejected=concurrent || failures>=budget;
            if(Toast.warnings!=(rejected?1:0))throw new AssertionError("preview warning "+key+" "+failures);
            if(Settings.System.calls!=(concurrent?1:Math.min(failures+1,budget)))throw new AssertionError("retry budget");
            if(e.dispatches!=(index==0 && rejected?0:1) || (e.dispatches>0 && !e.on))throw new AssertionError("service");
            if(e.mBlueLightFilterSwitch!=1 || e.mBlueLightFilterOpacity!=6 || e.mEyeComfortEnhance!=(night?1:0)
                    || EyeComfortPreview.draftInt(e,key,-1)!=target
                    || !(""+target).equals(after.getStringArray("sec.routines.eye_comfort.preview")[index]))
                throw new AssertionError("draft");
            if(concurrent)initial.put(key,"4");
            if(!db.get(key).equals(rejected?initial.get(key):""+target))throw new AssertionError("provider");
        } finally {
            Settings.System.reject=Settings.System.concurrent=null;
            Settings.System.left=0;
        }
        p.stop();
        if(!db.equals(initial))throw new AssertionError("intervening edit");
        p.start();
        if(!db.get(key).equals(""+target))throw new AssertionError("resume recovery");
        p.finish();
        if(!db.equals(initial))throw new AssertionError("finish recovery");
    }

    static void deniedOff(int mode) {
        var db=Settings.System.db;
        db.clear();
        for(String key:KEYS) db.put(key,"0");
        db.put(KEYS[0],"1");
        var initial=new HashMap<>(db);
        var e=new EyeComfortRoutineActivity();
        var p=e.routinePreview=new EyeComfortPreview(e,null);
        Toast.warnings=0;
        Settings.System.reject=KEYS[0];
        Settings.System.mode=mode;
        Settings.System.left=100;
        try {
            e.setEyeComfortState(false);
            e.setEyeComfortState(false);
            if(e.dispatches!=0 || Toast.warnings!=1 || !db.equals(initial))
                throw new AssertionError("rejected off edit or repeated warning");
            p.stop();
            p.start();
            if(e.dispatches!=0 || Toast.warnings!=2 || !db.equals(initial)
                    || EyeComfortPreview.draftInt(e,KEYS[0],-1)!=0)
                throw new AssertionError("rejected off resume");
        } finally {
            Settings.System.reject=null;
            Settings.System.left=0;
        }
        e.setEyeComfortState(false);
        if(e.dispatches!=1 || e.on || !"0".equals(db.get(KEYS[0])) || Toast.warnings!=2)
            throw new AssertionError("off recovery");
        p.finish();
        if(!db.equals(initial))throw new AssertionError("off restore");
    }

    static void lostReply(int size, int index, int blind, int path) {
        var db = Settings.System.db;
        db.clear();
        var e = new EyeComfortRoutineActivity();
        e.isNightModeAvailable = size == 6;
        String key = KEYS[index];
        for (String k : KEYS) db.put(k, "25");
        var p = e.routinePreview = new EyeComfortPreview(e, null);
        Settings.System.reject = key;
        if (path == 5) EyeComfortPreview.preview(e,key,40);
        Settings.System.mode = path == 5 ? 4 : 3;
        Settings.System.left = 1;
        Settings.System.blind = blind;
        Settings.System.concurrent = path == 2 ? "70" : null;
        try {
            EyeComfortPreview.preview(e,key,60);
            if (path == 3) db.put(key,"70");
            if (path == 4) {
                Bundle saved = new Bundle();
                p.save(saved);
                p = e.routinePreview = new EyeComfortPreview(e,saved);
                p.restoreDraft();
            }
            if (path == 1) p.stop();
            else p.finish();
            String wanted = (path == 2 || path == 3) ? "70" : "25";
            if (!wanted.equals(db.get(key))) throw new AssertionError(
                    key+" lost reply blind="+blind+" path="+path+" got "+db.get(key));
        } finally {
            Settings.System.reject = Settings.System.concurrent = Settings.System.hidden = null;
            Settings.System.blind = Settings.System.left = Settings.System.mode = 0;
        }
    }

    public static void main(String[] args){
        int count=0, failed=0;
        for(int size=5;size<=6;size++)for(int i=0;i<size;i++)for(int m=0;m<3;m++)for(int p=0;p<6;p++){
            count++;
            try{run(size,i,m,p);}catch(AssertionError|RuntimeException ex){
                if(failed++<4)System.err.println(size+" "+i+" "+m+" "+p+" "+ex);
            }
        }
        for (int size=5;size<=6;size++) for (int i=0;i<size;i++) for (int path=0;path<6;path++) {
            external(size,i,path);
            count++;
        }
        for (int size=5;size<=6;size++) for (int i=0;i<size;i++) for (int path=0;path<5;path++) {
            uncertain(size,i,path);
            count++;
        }
        int receipts = 0;
        for (int size=5;size<=6;size++) for (int i=0;i<size;i++) for (int path=0;path<23;path++) {
            receipt(size,i,path);
            receipts++;
        }
        int reapplies=0;
        for(int mode=0;mode<3;mode++) {
            deniedOff(mode);
            reapplies++;
        }
        for(int i:new int[]{0,4,5})for(boolean night:new boolean[]{false,true}){
            if(i==5&&!night)continue;
            for(int mode=0;mode<3;mode++){
                for(int n:new int[]{0,1,2,4}){
                    if(n==0&&mode!=0||n==4&&i!=0)continue;
                    reapply(i,night,mode,n,false);
                    reapplies++;
                }
                reapply(i,night,mode,1,true);
                reapplies++;
            }
        }
        int lost = 0;
        for(int size=5;size<=6;size++)for(int i=0;i<size;i++)
            for(int blind=1;blind<=2;blind++)for(int path=0;path<6;path++) {
                lost++;
                try { lostReply(size,i,blind,path); }
                catch (AssertionError ex) { failed++; System.err.println(ex); }
            }
        System.err.println("Lost reply checks: "+lost);
        System.err.println("Eye comfort reapply checks: "+reapplies);
        System.err.println("Eye comfort receipt checks: " + receipts);
        System.out.println("Eye comfort preview "+failed+" failures in "+(count+lost));
        if(failed!=0)throw new AssertionError();
    }
}
