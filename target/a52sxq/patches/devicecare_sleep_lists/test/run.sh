#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
src=com/samsung/android/sm/battery/ui/setting/RestrictListFilter
# Exercise production candidate filtering with simulated off, locked and inaccessible users.
cat >"$tmp/Profile.java" <<'JAVA'
import java.util.*;
import java.lang.reflect.*;
class Profile {
    static class UserHandle {}
    static UserHandle me=new UserHandle(), other=new UserHandle();
    static class Process { static UserHandle myUserHandle(){ return me; } }
    static class ApplicationInfo {
        static final int FLAG_SYSTEM=1, FLAG_UPDATED_SYSTEM_APP=2;
        int flags=0, uid=10123;
        boolean enabled=true;
    }
    static class PackageManager {
        static final int MATCH_DISABLED_COMPONENTS=1, MATCH_DIRECT_BOOT_AWARE=2, MATCH_DIRECT_BOOT_UNAWARE=4;
        static class NameNotFoundException extends Exception {}
        ApplicationInfo getApplicationInfo(String p,int flags) throws NameNotFoundException {
            lookups++;
            ApplicationInfo i=new ApplicationInfo();
            if (uids!=null) {
                if (!uids.containsKey(p)) throw new NameNotFoundException();
                i.uid=uids.get(p);
                i.flags=i.uid%5==0 ? 1 : 0;
            }
            return i;
        }
        String[] getPackagesForUid(int uid){
            if (uids==null) return new String[]{"app"};
            return uids.keySet().stream().filter(p->uids.get(p)==uid).toArray(String[]::new);
        }
        public ApplicationInfo getApplicationInfoAsUser(String p,int flags,UserHandle u) throws NameNotFoundException {
            if (u!=other || flags!=7 || !p.equals("app")) throw new AssertionError();
            if (mode==2) throw new NameNotFoundException();
            if (mode==3) throw new SecurityException();
            return new ApplicationInfo();
        }
    }
    static int mode;
    static class UserManager {
        public List<UserHandle> getUserHandles(boolean excludeDying){
            if (mode==4) throw new SecurityException();
            if (mode==5) return Collections.emptyList();
            return mode==0 ? List.of(me) : List.of(me,other);
        }
    }
    static class Context {
        PackageManager getPackageManager(){return new PackageManager();}
        UserManager getSystemService(Class<UserManager> c){return new UserManager();}
    }
    static Object deviceIdle(){return null;}
    static int lookups;
    static Map<String,Integer> uids;
    static String[] exempt={"app"}, sys={}, roles={};
    static Object call(Object o,String n,Object... args){return n.startsWith("getUser") ? exempt : sys;}
    static List<String> roleHolders(Context c,String r){return new ArrayList<>(Arrays.asList(roles));}
    static String[] some(Random r,int max){return r.ints(r.nextInt(max+1),0,24).distinct().mapToObj(i->"p"+i).toArray(String[]::new);}
    // One row's question gets the answer the whole list has for it, for at most one package lookup.
    static void rows() {
        Random r=new Random(1224);
        mode=0;
        int offered=0;
        for(int round=0;round<3000;round++) {
            uids=new HashMap<>();
            for(int i=0;i<20;i++) uids.put("p"+i,10100+r.nextInt(30));
            exempt=some(r,24); sys=some(r,4); roles=some(r,2);
            List<String> all=candidates(new Context());
            for(int i=0;i<25;i++) {
                lookups=0;
                if(candidates(new Context(),"p"+i).contains("p"+i)!=all.contains("p"+i)) throw new AssertionError("p"+i+" differs, round "+round);
                if(lookups>1) throw new AssertionError(lookups+" package lookups for one row");
            }
            offered+=all.size();
        }
        if(offered<3000) throw new AssertionError("too few candidates to mean anything: "+offered);
    }
    public static void main(String[] args) {
        for(mode=0;mode<6;mode++) {
            boolean allowed=candidates(new Context()).contains("app");
            if(allowed!=(mode==0 || mode==2)) throw new AssertionError("mode="+mode+" allowed="+allowed);
        }
        rows();
    }
JAVA
sed -n '/public static List<String> candidates(/,/Mirror of MARs/{ /Mirror of MARs/!p; }' "src/$src.java" >>"$tmp/Profile.java"
echo '}' >>"$tmp/Profile.java"
java -XX:ActiveProcessorCount=1 "$tmp/Profile.java"
grep -q 'getUserHandles' "smali/$src.smali"
# the row question uses it
grep -q 'candidates(c, pkg).contains(pkg)' "src/$src.java"
grep -q 'candidates(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;' "smali/$src.smali"
grep -q 'getApplicationInfoAsUser' "smali/$src.smali"
# Simulate DeviceIdle and MARs, retaining production prepare and its rollback logic.
cat >"$tmp/Batch.java" <<'JAVA'
import java.util.*;
@SuppressWarnings({"unchecked","rawtypes"})
class Batch {
    static final int WAIT_MS=300, SOFT=0;
    static String TAG="", FAS="", UNRESTRICTED="k4:", LOADED="k4_mars_loaded", fault;
    static Context context(SemAppRestrictionManager m){return new Context();}
    static class Settings { static class Global {
        static Map<String,String> map=new HashMap<>();
        static String getString(Resolver r,String n){return map.get(n);}
        static boolean putString(Resolver r,String n,String v){map.put(n,v);return true;}
        static String getUriFor(String n){return "settings/"+n;} } }
    static int sleeps, adds, reads, asks;
    static volatile boolean loaded;
    static final List<ContentObserver> observers=new java.util.concurrent.CopyOnWriteArrayList<>();
    static class ContentObserver { ContentObserver(Object handler){} public void onChange(boolean self){} }
    static Set<String> exempt, inserted;
    static class Context {
        Context getPackageManager(){return this;}
        String[] getPackagesForUid(int uid){return new String[]{fault.equals("changed") ? "replacement" : "app","good"};}
        Resolver getContentResolver(){ return new Resolver(); } }
    static class ContentValues {
        String pkg;
        void put(String key,Object value){ if(key.equals("package_name")) pkg=(String)value; }
    }
    static class Resolver {
        void registerContentObserver(String uri,boolean descendants,ContentObserver o){
            if(!uri.equals("settings/k4_mars_loaded")) throw new AssertionError(uri);
            observers.add(o);
        }
        void unregisterContentObserver(ContentObserver o){ observers.remove(o); }
        void insert(String name, ContentValues vals){ inserted.add(vals.pkg);
        if (fault.startsWith("late") && vals.pkg.equals("app")) new Thread(()->{
            // an unrelated load first, then the one with the new row; "late-silent": nobody is told
            for(int i=0;i<2;i++) {
                try { Thread.sleep(40); } catch (InterruptedException e) { return; }
                loaded=i==1;
                if(!fault.equals("late-silent")) for(ContentObserver o:observers) o.onChange(false);
            }
        }).start();
        if (fault.equals("lost-insert") && vals.pkg.equals("app")) throw new SecurityException(); } }
    static class SystemClock {
        static long uptimeMillis(){return System.nanoTime()/1000000;}
        static void sleep(int n){sleeps++;try{Thread.sleep(n);}catch(InterruptedException e){throw new AssertionError(e);}} }
    static class Log {static void w(Object...args){} static void i(Object...args){} }
    static class kc {static class d {String a; int c=10123; d(String p){a=p;}} }
    static class SemAppRestrictionManager {
        SemAppRestrictionManager(Context c){}
        static class RestrictionInfo {
            int state;
            RestrictionInfo(int s){state=s;}
            int getState(){return state;}
            String getReason(){return "default";}
        }
        RestrictionInfo getRestrictionInfo(int t,String pkg,int uid){
            if(pkg.equals("good")) return new RestrictionInfo(1);
            if(fault.equals("unreadable")) return null;
            if(fault.equals("edit")) return new RestrictionInfo(2);
            return new RestrictionInfo(0);
        }
        // As services.jar: canRestrict(deep sleep) also applies the protections; canRestrictWithReason answers
        // only for deep sleep, with the objections as bits.
        boolean canRestrict(int t,String p,int uid){
            if(p.equals("app")) asks++;
            boolean tracked = p.equals("stock") || (inserted.contains(p) && !(p.equals("app") && (fault.startsWith("timeout") || fault.startsWith("late") && !loaded)));
            return tracked && !(t==0 && p.equals("app") && fault.equals("veto"));
        }
        long canRestrictWithReason(int t,String p,int uid){
            if (p.equals("app") && fault.equals("throw")) throw new SecurityException();
            return t==0 && p.equals("app") && fault.equals("veto") ? 1:0;
        }
    }
    static String protection(Context c,String p,int uid){return null;}
    static boolean isCandidate(Context c,String p,int uid){
        if(p.equals("bad")) throw new SecurityException();
        return exempt.contains(p);
    }
    static Object deviceIdle(){return new Object();}
    static Object call(Object o,String n,Object... args){
        if(n.equals("getUserPowerWhitelist")){
            reads++;
            if(fault.equals("unknown-unavailable") || (fault.equals("unknown-transient") && reads==1)) return null;
            return exempt.toArray(new String[0]);
        }
        String p=(String)args[0];
        if(n.equals("removePowerSaveWhitelistApp") && !(p.equals("app") && (fault.equals("denied") || fault.equals("unknown-denied")))) exempt.remove(p);
        if(n.equals("isPowerSaveWhitelistApp")){
            if(p.equals("app") && fault.startsWith("unknown") && adds==0) return null;
            return exempt.contains(p);
        }
        if(n.equals("addPowerSaveWhitelistApp")){
            adds++;
            if(!fault.equals("timeout-retry") || adds>1) exempt.add(p);
        }
        return null;
    }
    public static void main(String[] args) {
        List<String> failures=new ArrayList<>();
        for(int type:new int[]{0,1}) for(String scenario:List.of("ok","timeout","timeout-retry","throw","veto","denied","unknown","timeout-batch","unknown-denied","unknown-unavailable","unknown-transient","lost-insert","late","late-silent")){
            fault=scenario;
            exempt=new HashSet<>(List.of("app","good","stock"));
            inserted=new HashSet<>();
            sleeps=adds=reads=asks=0;
            loaded=false;
            kc.d app=new kc.d("app"), good=new kc.d("good"), stock=new kc.d("stock"), bad=new kc.d("bad");
            List<kc.d> batch=new ArrayList<>(List.of(app,good,stock));
            if(fault.equals("timeout-batch")) batch.add(1,bad);
            long begin=SystemClock.uptimeMillis();
            List out=prepare(new Context(),batch,type,true);
            long took=SystemClock.uptimeMillis()-begin;
            // one question before, one per load, one at the end; no clock drives them
            if(sleeps>0 || asks>4) failures.add(type+"/"+fault+" polled: "+sleeps+" sleeps, "+asks+" questions");
            if(fault.equals("late") && took>=WAIT_MS) failures.add(type+"/late: waited "+took+" ms although told");
            if(!observers.isEmpty()) failures.add(type+"/"+fault+" observer left behind");
            boolean ok=fault.equals("ok") || fault.startsWith("late") || fault.equals("lost-insert") || (type==1 && (fault.equals("veto") || fault.equals("throw")));
            boolean attempted=!fault.equals("denied") && !fault.startsWith("unknown");
            boolean unavailable=fault.equals("unknown-unavailable");
            if(out.contains(app)!=ok || exempt.contains("app")!=(!ok && !unavailable) || inserted.contains("app")!=attempted ||
                !out.contains(good) || exempt.contains("good") || !inserted.contains("good") ||
                !out.contains(stock) || !exempt.contains("stock") || inserted.contains("stock") || out.contains(bad) ||
                (adds>0 && reads<=adds) || adds!=(ok || unavailable || fault.endsWith("denied") ? 0 : fault.equals("timeout-retry") ? 2 : 1))
                failures.add(type+"/"+fault+" exempt="+exempt+" inserted="+inserted+" adds="+adds);
        }
        for(int type:new int[]{0,1}) for(String scenario:List.of("refused","edit","changed","unreadable","success")){
            fault=scenario;
            exempt=new HashSet<>(List.of("app","good"));
            inserted=new HashSet<>();
            Context c=new Context();
            kc.d app=new kc.d("app"), good=new kc.d("good"), stock=new kc.d("stock");
            List batch=prepare(c,List.of(app,good,stock),type,true);
            boolean accepted=fault.equals("success");
            SemAppRestrictionManager manager=new SemAppRestrictionManager(c);
            if(finish(batch,manager,false,"added_from_mars_auto_specific")!=batch ||
                finish(batch,manager,false,null)!=batch || exempt.contains("app")) failures.add("nonmanual");
            List observers=finish(batch,manager,accepted,"added_from_user_manual");
            if(!observers.contains(good) || !observers.contains(stock) || exempt.contains("good") ||
                exempt.contains("stock") || exempt.contains("app")!=fault.equals("refused") ||
                observers.contains(app)!=(accepted || fault.equals("unreadable")))
                failures.add(type+"/"+fault+" exempt="+exempt+" observers="+observers.size());
        }
        if(!failures.isEmpty()) throw new AssertionError(failures);
    }
JAVA
sed -n '/public static List prepare(/,/public static boolean isCandidate(/{ /public static boolean isCandidate(/!p; }' "src/$src.java" >>"$tmp/Batch.java"
if ! grep -q -- '->finish(' customize.sh; then
    echo 'static List finish(List l,SemAppRestrictionManager m,boolean ok,String reason){return l;}' >>"$tmp/Batch.java"
fi
echo '}' >>"$tmp/Batch.java"
java -XX:ActiveProcessorCount=1 "$tmp/Batch.java"
grep -q -- "->restoreExemption(Ljava/lang/String;)V" "smali/$src.smali"
echo 'Device Care: six cross-user sleep cases passed'
# Verify the completion hook consumes the batch result before stock constructs
# observer rows. A Samsung instruction change must stop patching.
python3 - "$tmp" <<'PY'
from pathlib import Path
import subprocess, sys
root=Path(sys.argv[1])
path=root/"smali/ed/z.smali"
d=root/"smali/kc/d.smali"
for p in (d,path): p.parent.mkdir(parents=True,exist_ok=True)
d.write_text(".field public a:Ljava/lang/String;\n.field public c:I\n")
hook=Path("customize.sh").read_text().split("<< 'PYEOF'",1)[1].split("\n",1)[1].split("\nPYEOF")[0]
stock=""".method public final c(Landroid/content/Context;Ljava/util/List;IZLjava/lang/String;)V
    .locals 16

    move/from16 v0, p3

    invoke-virtual {v9, v4, v0}, Lcom/samsung/android/sm/common/utils/AppRestrictUtil;->updateRestrictionInfo(Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;Ljava/util/List;)Z

    :cond_b
    new-instance v0, Ljava/util/ArrayList;
.end method
"""
def apply():
    return subprocess.run([sys.executable,"-c",hook,str(root)],capture_output=True)
path.write_text(stock)
assert apply().returncode==0
result=path.read_text()
assert apply().returncode==0 and path.read_text()==result
tail=result.split("->updateRestrictionInfo(")[1].split(")Z")[1].split(":cond_b")[0]
assert tail.strip().startswith("move-result v6") and "->finish(" in tail and tail.strip().endswith("move-result-object p2")
path.write_text(stock.replace("v9, v4","v9, v5"))
assert apply().returncode!=0
PY
grep -q -- 'method public static finish(' "smali/$src.smali"
echo 'Device Care: batch replay and hook guards passed'
bash test/unrestricted.sh
bash test/protected.sh
