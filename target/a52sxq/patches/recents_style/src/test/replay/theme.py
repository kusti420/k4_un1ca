"""Replay observed Theme Park changes with a surviving SystemUI and a warmed task list."""
from pathlib import Path
import re
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2] / "com/android/systemui/recents/slim"
panel = (src / "SlimPanel.java").read_text()
tasks = (src / "SlimTasks.java").read_text()
icons = (src / "SlimIcons.java").read_text()


def block(text, start):
    i = text.index(start)
    return text[i:text.index("\n    }", i)+6]


# The same fake resolver handles the ordinary settings and the optional background watch.
watch = ""
if "private IconThemeWatch mIconTheme;" in panel:
    watch = panel[panel.index("private IconThemeWatch mIconTheme;"):panel.index("/** RecentController.SettingsObserver:")]
    assert len(re.findall(r"bindSettings\(\);\s*watchIconTheme\(\);", panel)) == 2
assert "if (icons != null && cn != null) icon = icons.icon(c, cn, icon);" in tasks
assert "labels.get(rq.labelVersion, key)" in tasks and "labels.put(rq.labelVersion, key, known)" in tasks
bind = re.search(r"private void readSettings\(\) \{(.*?)if \(!mSettingsStale\)", panel, re.S)[1]
methods = "".join(block(panel, start) for start in (
    "private void bindSettings()", "private void invalidateTaskSettings()", "private long labelVersion()", "private void forgetLabels(String pkg)",
    "private boolean matchesList(Pending p, long labels)"))
fixture = """
package com.android.systemui.recents.slim;
import java.util.*;
public class ThemeReplay {
    static boolean background;
    static String TAG="tag";
    static final String THEME="current_sec_appicon_theme_package";
    static class Log {static void w(Object... a){}}
    static class Settings {static class System {static String getUriFor(String k){return k;}}}
    static class Queue {
        ArrayDeque<Runnable> jobs=new ArrayDeque<>();
        void execute(Runnable r){jobs.add(r);}
        void post(Runnable r){jobs.add(r);}
        void drain(boolean worker){
            background=worker;
            while(!jobs.isEmpty())jobs.remove().run();
            background=false;
        }
    }
    static class ContentObserver {
        Queue handler;
        ContentObserver(Queue q){handler=q;}
        public void onChange(boolean self){}
        void notifyChange(){handler.post(()->onChange(false));}
    }
    static class android {static class content {static class ContentResolver {
        Map<String,ContentObserver> watches=new HashMap<>();
        boolean deny;
        int registrations;
        void registerContentObserver(String k,boolean nested,ContentObserver o){
            if(k.equals(THEME)){
                assert background && !nested;
                if(deny)throw new SecurityException();
                registrations++;
            }
            assert watches.put(k,o)==null;
        }
        void unregisterContentObserver(ContentObserver o){
            if(o==watches.get(THEME))assert background;
            watches.values().removeIf(x->x==o);
        }
        void send(String k){
            ContentObserver observer=watches.get(k);
            if(observer!=null)observer.notifyChange();
        }
    }}}
    static class Configuration {
        int densityDpi=420,uiMode=16;
        static int UI_MODE_NIGHT_MASK=48;
        Configuration getLocales(){return this;}
        String toLanguageTags(){return "en-US";}
    }
    static class Context {
        android.content.ContentResolver r=new android.content.ContentResolver();
        android.content.ContentResolver getContentResolver(){return r;}
        Context getResources(){return this;}
        Configuration getConfiguration(){return new Configuration();}
        PackageManager getPackageManager(){return new PackageManager();}
    }
    static class PackageManager {Intent getLaunchIntentForPackage(String s){return null;}}
    static class Intent {ComponentName getComponent(){return null;}}
    static class ComponentName {
        String getPackageName(){return "camera";}
        String getClassName(){return "camera.Main";}
    }
    static class Drawable {
        String value;
        Drawable(String value){this.value=value;}
    }
    static class BitmapDrawable extends Drawable {BitmapDrawable(Context c,Drawable d){super("back:"+d.value);}}
    static class Pack {
        Map<String,String> mFilter=new HashMap<>();
        List<String> mBacks=new ArrayList<>();
        Drawable compose(Drawable d){return d;}
        Drawable drawable(String s){return s==null?null:new Drawable(s);}
""" + block(icons, "Drawable icon(Context c, ComponentName activity, Drawable own)") + """
    }
    static class SlimTasks {
        static int user;
        static Context other=new Context();
        static int currentUser(){return user;}
        static Context forUser(Context c,int id){return id==0?c:id==10?other:null;}
        static SlimLabelCache<Drawable,Pack> labels=new SlimLabelCache<>();
    }
    static class Pending {long labelVersion, removalVersion, settingsVersion; String favoritesValue;}
    long mRemovalVersion, mListSettingsVersion;
    String mFavoritesValue, mIconPack="";
    int mSettingsUser=-1;
    boolean mObserved;
    boolean mSettingsStale;
    Context mApp=new Context(),mSettingsContext;
    android.content.ContentResolver mResolver;
    Queue mMain=new Queue(), mLoader=new Queue();
    ContentObserver mSettings=new ContentObserver(mMain);
    Object mLast;
    Pending mPreload;
    void profileChanged(){forgetLabels(null);}
""" + methods + watch + """
    void bind(){
""" + bind + """
    }
    void drain(){mLoader.drain(true);mMain.drain(false);}
    int misses;
    String icon(int user,String mode,String own){
        long stamp=labelVersion();
        String key=SlimLogic.labelKey(user,"camera/.Main","camera",mIconPack);
        Drawable known=SlimTasks.labels.get(stamp,key);
        if(known==null){
            misses++;
            known=new Drawable(own);
            if(!mIconPack.isEmpty()){
                Pack pack=SlimTasks.labels.pack(stamp);
                if(pack==null){
                    pack=new Pack();
                    if(mode.equals("mapped"))pack.mFilter.put(SlimLogic.appfilterKey("camera","camera.Main"),"explicit");
                    if(mode.equals("mask"))pack.mBacks.add("back");
                    SlimTasks.labels.savePack(stamp,pack);
                }
                known=pack.icon(mApp,new ComponentName(),known);
            }
            SlimTasks.labels.put(stamp,key,known);
        }
        return known.value;
    }
    String expected(String mode,String base){
        return mode.equals("mapped")?"explicit":mode.equals("mask")?"back:"+base:base;
    }
    void run(){
        int stale=0, events=0;
        for(int user:new int[]{0,10}){
            SlimTasks.user=user;
            bind();bind();drain();
            assert mResolver==((user==0?mApp:SlimTasks.other).r);
            for(String mode:List.of("default","mapped","unmapped","mask")){
                mIconPack=mode.equals("default")?"":"icons."+mode;
                forgetLabels(null);
                String current="stock";
                assert icon(user,mode,current).equals(expected(mode,current));
                for(String next:List.of("theme.1","theme.2","stock")){
                    long old=labelVersion();
                    int prior=misses;
                    String key=SlimLogic.labelKey(user,"camera/.Main","camera",mIconPack);
                    Pending pending=mPreload=new Pending();
                    pending.labelVersion=old;
                    mLast=new Object();
                    mSettingsStale=false;
                    mResolver.send("unrelated_setting");
                    mResolver.send("current_sec_active_themepackage");
                    mMain.drain(false);
                    assert labelVersion()==old && mLast!=null && matchesList(pending,old);
                    assert icon(user,mode,"unused").equals(expected(mode,current)) && prior==misses;
                    mResolver.send(THEME);
                    mMain.drain(false);
                    events++;
                    if(labelVersion()==old){
                        assert icon(user,mode,next).equals(expected(mode,current));
                        stale++;
                        System.out.println("retained user="+user+" pack="+mode+" to="+next);
                        continue;
                    }
                    assert !mSettingsStale && mLast==null && mPreload==null;
                    assert !matchesList(pending,labelVersion());
                    SlimTasks.labels.put(old,key,new Drawable("late"));
                    SlimTasks.labels.savePack(old,new Pack());
                    assert SlimTasks.labels.pack(labelVersion())==null;
                    assert icon(user,mode,next).equals(expected(mode,next)) && misses==prior+1;
                    current=next;
                }
            }
        }
        if(stale!=0)throw new AssertionError(stale+"/"+events+" icon events retained cached data");
        assert events==24 && mApp.r.registrations==1 && SlimTasks.other.r.registrations==1;
        assert mApp.r.watches.isEmpty();
        ContentObserver old=mResolver.watches.get(THEME);
        SlimTasks.user=0;bind();
        long afterSwitch=labelVersion();
        old.notifyChange();mMain.drain(false);
        assert labelVersion()==afterSwitch;
        SlimTasks.user=10;bind();
        SlimTasks.user=11;bind();drain();
        assert mApp.r.watches.isEmpty() && SlimTasks.other.r.watches.isEmpty();
        SlimTasks.user=0;
        mApp.r.deny=true;
        bind();drain();
        assert !mResolver.watches.containsKey(THEME) && mResolver.watches.size()==SlimLogic.READ_KEYS.length;
        mIconPack="";
        icon(0,"default","old");
        mApp.r.deny=false;
        bind();drain();
        assert mResolver.watches.containsKey(THEME);
        assert icon(0,"default","new").equals("new");
        long retry=labelVersion();
        mResolver.send(THEME);drain();
        assert labelVersion()!=retry;
        System.out.println("24 theme events passed, foreground rebind, pending work, denial and retry passed");
    }
    public static void main(String[] args){new ThemeReplay().run();}
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path=Path(tmp)/"ThemeReplay.java"
    path.write_text(fixture)
    subprocess.run(["javac", "-d", tmp, src/"SlimLogic.java", src/"SlimLabelCache.java", path],check=True)
    subprocess.run(["java", "-ea", "-cp", tmp, "com.android.systemui.recents.slim.ThemeReplay"],check=True)
