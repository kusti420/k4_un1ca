#!/usr/bin/env bash
# "Unrestricted" that an Add took away comes back when the app leaves the sleep lists, unless somebody decided since.
# Device Care's real prepare/finish and system_server's real K4DeepSleepGuard share one Settings.Global.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
src=src/com/samsung/android/sm/battery/ui/setting/RestrictListFilter.java
guard=src/services/com/android/server/am/K4DeepSleepGuard.java
# system_server's side of an allowlist write, exactly what the services.jar hook calls
told=''
grep -q 'static void forgetUnrestricted(Context context, String pkg)' "$guard" && told='K4DeepSleepGuard.forgetUnrestricted(server, p);'
cat >"$tmp/U.java" <<'JAVA'
import java.util.*;
import com.android.server.am.K4DeepSleepGuard;
import com.android.server.am.MARsPackageInfo;
import com.android.server.am.MARsPolicyManager;
import com.android.server.am.mars.database.scpm.deepsleep.ScpmPolicyForDeepSleep;
@SuppressWarnings({"unchecked","rawtypes"})
public class U {
    static final int WAIT_MS=300, SOFT=0;
    static String TAG="", FAS="", LOADED="";
    static android.content.Context server=new android.content.Context();
    static Set<String> exempt=new HashSet<>(), inserted=new HashSet<>();
    static Map<String,Integer> listed=new HashMap<>();   // "type/pkg" -> MARs state
    static boolean unreadable, refuse;
    static class Context {
        Context getPackageManager(){return this;}
        String[] getPackagesForUid(int uid){return new String[]{"app"};}
        Resolver getContentResolver(){ return new Resolver(); } }
    static class ContentValues { String pkg; void put(String k,Object v){ if(k.equals("package_name")) pkg=(String)v; } }
    static class ContentObserver { ContentObserver(Object handler){} public void onChange(boolean self){} }
    static class Resolver { void insert(String n, ContentValues v){ inserted.add(v.pkg); }
        void registerContentObserver(String uri,boolean descendants,ContentObserver o){}
        void unregisterContentObserver(ContentObserver o){} }
    static class Settings { static class Global {
        static String getString(Resolver r,String n){return android.provider.Settings.Global.getString(server.resolver,n);}
        static boolean putString(Resolver r,String n,String v){return android.provider.Settings.Global.putString(server.resolver,n,v);}
        static String getUriFor(String n){return n;} } }
    static class SystemClock { static long uptimeMillis(){return System.nanoTime()/1000000;}
        static void sleep(int n){try{Thread.sleep(n);}catch(InterruptedException e){throw new AssertionError(e);}} }
    static class Log { static void w(Object...a){} static void i(Object...a){} }
    static class kc { static class d { String a; int c=10123; d(String p){a=p;} } }
    static class SemAppRestrictionManager {
        SemAppRestrictionManager(Context c){}
        static class RestrictionInfo { int s; RestrictionInfo(int v){s=v;} int getState(){return s;} String getReason(){return "default";} }
        RestrictionInfo getRestrictionInfo(int t,String p,int uid){ return unreadable ? null : new RestrictionInfo(listed.getOrDefault(t+"/"+p,0)); }
        boolean canRestrict(int t,String p,int uid){ return !refuse && inserted.contains(p) && !exempt.contains(p); }
        long canRestrictWithReason(int t,String p,int uid){ return 0; }
    }
    static Context context(SemAppRestrictionManager m){return new Context();}
    static String protection(Context c,String p,int uid){return null;}
    static boolean isCandidate(Context c,String p,int uid){ return exempt.contains(p); }
    static Object deviceIdle(){return new Object();}
    static Object call(Object o,String n,Object... a){
        if(n.equals("getUserPowerWhitelist")) return exempt.toArray(new String[0]);
        if(n.equals("isPowerSaveWhitelistApp")) return exempt.contains(a[0]);
        if(n.equals("addPowerSaveWhitelistApp")) allow((String)a[0]);
        if(n.equals("removePowerSaveWhitelistApp")) optimize((String)a[0]);
        return null;
    }
    // DeviceIdleController: App info Unrestricted / Optimized or Restricted / uninstall
    static void allow(String p){ exempt.add(p); TOLD }
    static void optimize(String p){ exempt.remove(p); TOLD }
    // Device Care: ed.z.c() runs finish() after its stock batch update
    static void add(int type){
        SemAppRestrictionManager m=new SemAppRestrictionManager(null);
        List out=prepare(new Context(),new ArrayList<>(List.of(new kc.d("app"))),type,true);
        for(Object row:out){ listed.put(type+"/app",1); listed.remove((1-type)+"/app"); }
        if(!out.isEmpty()) finish(out,m,true,"added_from_user_manual");
    }
    static void update(String reason){ finish(new ArrayList<>(List.of(new kc.d("app"))),new SemAppRestrictionManager(null),true,reason); }
    static void delete(){ listed.clear(); update("deleted_from_user_manual"); }
    static void start(boolean unrestricted){
        exempt.clear(); inserted.clear(); listed.clear(); unreadable=refuse=false; android.content.ContentResolver.global.clear();
        if(unrestricted) exempt.add("app"); else inserted.add("app");
    }
    static List<String> failures=new ArrayList<>();
    static void want(String what, boolean unrestricted){ if(exempt.contains("app")!=unrestricted) failures.add(what); }
    static void guardRelease(String what, boolean wasUnrestricted, Runnable then, boolean back){
        MARsPolicyManager m=MARsPolicyManager.MARsPolicyManagerHolder.INSTANCE;
        MARsPolicyManager.fasStays=MARsPolicyManager.pmFails=false;
        start(wasUnrestricted); add(0); then.run();
        MARsPackageInfo p=new MARsPackageInfo(); p.name="app"; p.uid=10123; p.maxLevel=4; p.disableReason=2; p.isFASEnabled=!MARsPolicyManager.pmFails;  // a failed release is told by the level alone
        android.util.SparseArray<MARsPackageInfo> rows=new android.util.SparseArray<>(); rows.put(0,p);
        m.mMARsTargetPackages.mMap.put("app",rows);
        m.mContext.resolver.secure.clear(); m.removed.clear();
        try { var f=K4DeepSleepGuard.class.getDeclaredField("sTried"); f.setAccessible(true); ((Collection<?>)f.get(null)).clear(); }
        catch(ReflectiveOperationException e){ throw new AssertionError(e); }
        K4DeepSleepGuard.freeOnce();
        if(m.removed.size()!=1) failures.add(what+": not released "+m.removed);
        want(what,back);
    }
    public static void main(String[] args){
        for(int type:new int[]{0,1}){
            start(true); add(type); want(type+" add keeps the exemption off",false); delete(); want(type+" delete does not give it back",true);
            if(!android.content.ContentResolver.global.isEmpty()) failures.add(type+" record left after giving back");
            start(true); add(type); add(1-type); want(type+" moved to the other list",false); delete(); want(type+" delete after a move",true);
            start(true); add(type); add(type); want(type+" added twice",false); delete(); want(type+" delete after two adds",true);
            start(true); add(type); allow("app"); optimize("app"); delete(); want(type+" user chose Optimized later",false);
            start(true); add(type); optimize("app"); delete(); want(type+" user chose Restricted or uninstalled later",false);
            start(true); add(type); unreadable=true; delete(); want(type+" unreadable MARs state",false);
            start(true); add(type); update("default"); want(type+" update while still listed",false);
            start(true); refuse=true; add(type); want(type+" refused add keeps Unrestricted",true);
            if(!android.content.ContentResolver.global.isEmpty()) failures.add(type+" record left after a refused add");
            start(false); add(type); delete(); want(type+" app that never was Unrestricted",false);
        }
        // system_server releases a protected app itself: same debt, unless it is still asleep or somebody decided.
        android.os.IDeviceIdleController.Stub.add = p -> {
            if(Thread.holdsLock(MARsPolicyManager.MARsLock)) failures.add("allowlist written under MARsLock");
            allow(p); };
        ScpmPolicyForDeepSleep.ScpmPolicyForDeepSleepHolder.INSTANCE.mExceptionList.add("app");
        guardRelease("guard release gives it back", true, ()->{}, true);
        guardRelease("guard release, app never Unrestricted", false, ()->{}, false);
        guardRelease("guard release, still Sleeping", true, ()->MARsPolicyManager.fasStays=true, false);
        guardRelease("guard release failed", true, ()->MARsPolicyManager.pmFails=true, false);
        guardRelease("guard release, newer choice", true, ()->optimize("app"), false);
        guardRelease("guard release, record of another uid", true,
                ()->android.content.ContentResolver.global.put("k4_unrestricted_before_sleep:app","10999"), false);
        if(!failures.isEmpty()) throw new AssertionError(failures);
    }
JAVA
sed -n '/String UNRESTRICTED = /p' "$src" >>"$tmp/U.java"
sed -n '/public static List prepare(/,/public static boolean isCandidate(/{ /public static boolean isCandidate(/!p; }' "$src" >>"$tmp/U.java"
echo '}' >>"$tmp/U.java"
sed -i "s/ TOLD }/ $told }/" "$tmp/U.java"
javac -nowarn -d "$tmp/cls" $(find test/services -name '*.java') "$guard" "$tmp/U.java"
java -XX:ActiveProcessorCount=1 -cp "$tmp/cls" U

# The services.jar hooks: both allowlist writes of DeviceIdleController tell the guard.
grep -q 'removePowerSaveWhitelistAppInternal(' customize.sh && grep -q 'addPowerSaveWhitelistAppsInternal(' customize.sh \
    && grep -q -- '->forgetUnrestricted(Landroid/content/Context;' customize.sh || { echo 'FAIL: allowlist writes are not hooked' >&2; exit 1; }
for sig in 'Ljava/lang/String;' 'Ljava/util/List;'; do
    grep -q -- "forgetUnrestricted(Landroid/content/Context;$sig)V" smali-services/com/android/server/am/K4DeepSleepGuard.smali \
        || { echo "FAIL: built guard lacks forgetUnrestricted($sig)" >&2; exit 1; }
done
echo 'Device Care: Unrestricted given back on removal, never over a newer choice'
