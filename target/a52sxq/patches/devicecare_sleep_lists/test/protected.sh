#!/usr/bin/env bash
# Apps Samsung protects from deep sleep: never offered, never added, freed once. Run by run.sh.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
src=src/com/samsung/android/sm/battery/ui/setting/RestrictListFilter.java
guard=src/services/com/android/server/am/K4DeepSleepGuard.java
hooked=false
[ -f "$guard" ] && grep -q -- '->reason(ILjava/lang/String;I)J' customize.sh && hooked=true
cat >"$tmp/Lists.java" <<'JAVA'
import java.util.*;
import java.lang.reflect.*;
class Lists {
    static final long SOFT = 0x8L | 0x100000L;
    static String TAG="";
    static class Log { static void w(Object...a){} static void i(Object...a){} }
    static class Context { <T> T getSystemService(Class<T> c){return null;} Context getContentResolver(){return this;}
        Cursor query(Uri u,String[] a,String b,String[] c,Object d){return null;}
        Context getPackageManager(){return this;} }
    static class DevicePolicyManager { List<ComponentName> getActiveAdmins(){return null;} }
    static class ComponentName { String getPackageName(){return "";} static ComponentName unflattenFromString(String s){return null;} }
    static class Settings { static class Secure { static String getString(Object o,String n){return null;} } }
    static class WallpaperInfo { String getPackageName(){return "";} }
    static class WallpaperManager { static int FLAG_SYSTEM=1, FLAG_LOCK=2; static WallpaperManager getInstance(Context c){return new WallpaperManager();}
        WallpaperInfo getWallpaperInfo(int w){return null;} }
    static class PackageManager {}
    static class AuthenticatorDescription { String packageName, type; }
    static class AccountManager { static AccountManager get(Context c){return new AccountManager();}
        AuthenticatorDescription[] getAuthenticatorTypes(){return new AuthenticatorDescription[0];} }
    static class Cursor implements AutoCloseable { int getCount(){return 0;} public void close(){} }
    static class Uri { static Uri parse(String s){return new Uri();} Uri buildUpon(){return this;} Uri appendQueryParameter(String a,String b){return this;} Uri build(){return this;} }
    static String[] ROLES = {};
    static List<String> roleHolders(Context c,String r){return new ArrayList<>();}
    static Context context(SemAppRestrictionManager m){return new Context();}
    static boolean isCandidate(Context c,String p,int uid){return p.startsWith("allow.");}
    static boolean isTracked(SemAppRestrictionManager m,String p,int uid){return m.canRestrict(1,p,uid);}

    // mars_list.xml adjust restriction 21 and the server's exception list
    static final Set<String> ADJUST = Set.of("com.sec.android.app.clockpackage", "com.android.vending", "allow.watchmanager");
    static final Set<String> SERVER = Set.of("server.excepted");
    static boolean guarded(String p){ return ADJUST.contains(p) || SERVER.contains(p); }

    static class SemAppRestrictionManager {
        SemAppRestrictionManager(){} SemAppRestrictionManager(Context c){}
        static boolean tracked(String p){ return !p.startsWith("allow."); }
        boolean canRestrict(int t,String p,int uid){
            if (!tracked(p)) return false;
            return t != 0 || !(guarded(p) || p.equals("widget.app") || p.equals("admin.app"));
        }
        long canRestrictWithReason(int t,String p,int uid){
            if (HOOKED && GUARD(t, p)) return Long.MIN_VALUE;
            // stock ActivityManagerService: deep sleep only, tracked only, and adjust 21 skips every filter
            if (t != 0 || !tracked(p) || ADJUST.contains(p)) return 0L;
            return p.equals("widget.app") ? 0x8L : p.equals("admin.app") ? 0x2L : 0L;
        }
    }
    public static void main(String[] args) {
        SemAppRestrictionManager m = new SemAppRestrictionManager();
        String[] apps = {"com.sec.android.app.clockpackage", "com.android.vending", "server.excepted", "allow.watchmanager",
                "plain.app", "widget.app", "admin.app", "allow.user"};
        List<String> failures = new ArrayList<>();
        for (int type : new int[] {0, 1, 3}) {
            List<String> offered = new ArrayList<>();
            for (String p : apps) if (canList(m, type, p, 10123)) offered.add(p);
            List<String> want = type == 0 ? List.of("plain.app", "widget.app", "allow.user")
                    : type == 1 ? List.of(apps)
                    : List.of("com.sec.android.app.clockpackage", "com.android.vending", "server.excepted", "plain.app", "widget.app", "admin.app");
            if (!offered.equals(want)) failures.add("type " + type + " offers " + offered);
        }
        if (protection(new Context(), "allow.watchmanager", 10123) == null) failures.add("allowlisted protected app passes protection()");
        if (protection(new Context(), "allow.user", 10123) != null) failures.add("allowlisted normal app refused");
        if (!failures.isEmpty()) throw new AssertionError(failures);
    }
JAVA
sed -i "s/HOOKED && GUARD(t, p)/$($hooked && echo 't == 0 \&\& guarded(p)' || echo false)/" "$tmp/Lists.java"
sed -n '/public static boolean canList(/,/FAS cache loader/{ /FAS cache loader/!p; }' "$src" >>"$tmp/Lists.java"
sed -n '/public static String protection(/,/@SuppressWarnings("unchecked")/{ /@SuppressWarnings/!p; }' "$src" >>"$tmp/Lists.java"
echo '}' >>"$tmp/Lists.java"
java -XX:ActiveProcessorCount=1 "$tmp/Lists.java"
echo 'Device Care: protected apps are not offered for deep sleep'

# The real guard: its answer (which the model above stands for), the manual add and the one-time release.
cat >"$tmp/Guard.java" <<'JAVA'
import com.android.server.am.*;
import com.android.server.am.mars.database.MARsVersionManager;
import com.android.server.am.mars.database.scpm.deepsleep.ScpmPolicyForDeepSleep;
import com.samsung.android.sdhms.SemAppRestrictionManager.AppRestrictionInfo;
import java.util.*;
public class Guard {
    static void check(boolean ok, String what) { if (!ok) throw new AssertionError(what); }
    static MARsPolicyManager m = MARsPolicyManager.MARsPolicyManagerHolder.INSTANCE;
    static void row(String name, int user, int level, int reason) {
        MARsPackageInfo p = new MARsPackageInfo();
        p.name = name; p.userId = user; p.uid = user * 100000 + 10123; p.maxLevel = level; p.disableReason = reason;
        m.mMARsTargetPackages.mMap.computeIfAbsent(name, k -> new android.util.SparseArray<>()).put(user, p);
    }
    public static void main(String[] args) throws Exception {
        String clock = "com.sec.android.app.clockpackage";
        var rules = MARsVersionManager.MARsVersionManagerHolder.INSTANCE.mRestrictionList;
        row(clock, 0, 4, 2);                  // added by hand through the old list
        row("folder.clock", 150, 4, 2);       // the same in Secure Folder
        row("server.excepted", 0, 4, 2);
        row("user.app", 0, 4, 2);             // the user's own deep sleeping app
        row("auto.protected", 0, 4, 1);       // not added by hand
        row("sleeping.protected", 0, 2, 2);   // Sleeping, not deep: stock allows it
        K4DeepSleepGuard.freeOnce();          // policy not read yet
        check(m.removed.isEmpty() && m.mContext.resolver.secure.isEmpty(), "used up the pass without a policy");
        // Device Care waits for this after adding a row (RestrictListFilter.Loads), whatever user it runs for
        check(m.mContext.resolver.told.equals(List.of("k4_mars_loaded/-1")), "load not announced: " + m.mContext.resolver.told);
        rules.addAll(List.of(clock, "folder.clock", "auto.protected", "sleeping.protected"));
        ScpmPolicyForDeepSleep.ScpmPolicyForDeepSleepHolder.INSTANCE.mExceptionList.add("server.excepted");

        check(K4DeepSleepGuard.reason(0, clock, 10123) == Long.MIN_VALUE, "reason clock");
        check(K4DeepSleepGuard.reason(0, "server.excepted", 10123) == Long.MIN_VALUE, "reason server list");
        check(K4DeepSleepGuard.reason(1, clock, 10123) == 0, "Sleeping changed");
        check(K4DeepSleepGuard.reason(0, "user.app", 10123) == 0, "normal app refused");
        check(K4DeepSleepGuard.reason(0, clock, 1010123) == 0, "other user's uid");
        List<AppRestrictionInfo> add = List.of(new AppRestrictionInfo(clock, 10123), new AppRestrictionInfo("user.app", 10124));
        for (String why : new String[] {"added_from_user_manual", "added_from_anomaly_manual"}) {
            List<?> got = K4DeepSleepGuard.allowed(why, add);
            check(got.size() == 1 && ((AppRestrictionInfo) got.get(0)).getPackageName().equals("user.app"), "manual add " + why);
        }
        check(K4DeepSleepGuard.allowed("added_from_mars_auto", add) == add, "automatic add changed");

        // every entry falls back to stock on RuntimeException and LinkageError
        for (Throwable t : new Throwable[] {new SecurityException(), new NoClassDefFoundError(), new NoSuchFieldError()}) {
            MARsPolicyManager.boom = t;
            check(K4DeepSleepGuard.reason(0, clock, 10123) == 0L, "reason " + t);
            check(K4DeepSleepGuard.allowed("added_from_user_manual", add) == add, "allowed " + t);
            K4DeepSleepGuard.freeOnce();  // must not throw
            check(m.removed.isEmpty(), "freeOnce " + t);
            m.mContext.resolver.secure.clear();
            MARsPolicyManager.boom = null;
            sTried().clear();
        }

        // package manager refuses: recorded as pending, not done, and not tried twice in one boot
        MARsPolicyManager.pmFails = true;
        K4DeepSleepGuard.freeOnce();
        check(m.removed.size() == 3, "tried " + m.removed);
        check(m.mContext.resolver.secure.get("0/k4_deepsleep_protected_pending").contains(clock), "marked done although still held");
        m.removed.clear();
        K4DeepSleepGuard.freeOnce();
        check(m.removed.isEmpty(), "tried twice in one boot " + m.removed);
        sTried().clear();                     // next boot: stock has rewritten the reason, the record still knows
        MARsPolicyManager.pmFails = false;
        K4DeepSleepGuard.freeOnce();
        check(new HashSet<>(m.removed).equals(Set.of("deleted_from_user_manual " + clock + "/10123",
                "deleted_from_user_manual folder.clock/15010123",
                "deleted_from_user_manual server.excepted/10123")), "freed " + m.removed);
        check(m.mContext.resolver.secure.get("0/k4_deepsleep_protected_pending").equals("")
                && m.mContext.resolver.secure.get("150/k4_deepsleep_protected_pending").equals(""), "not marked done");
        m.removed.clear();
        sTried().clear();
        row(clock, 0, 4, 2);                  // later state is not ours to undo
        K4DeepSleepGuard.freeOnce();
        check(m.removed.isEmpty(), "freed twice " + m.removed);

        // The server's list arrives after the boot load: its own record, then each app once.
        var list = ScpmPolicyForDeepSleep.ScpmPolicyForDeepSleepHolder.INSTANCE.mExceptionList;
        var secure = m.mContext.resolver.secure;
        String server = "0/k4_deepsleep_server_apps";
        list.clear();
        secure.clear();
        m.mMARsTargetPackages.mMap.clear();
        sTried().clear();
        row(clock, 0, 4, 2);
        row("late.excepted", 0, 4, 2);
        row("user.app", 0, 4, 2);
        K4DeepSleepGuard.freeOnce();          // boot load: list not there yet
        check(m.removed.equals(List.of("deleted_from_user_manual " + clock + "/10123")), "boot " + m.removed);
        check(secure.get("0/k4_deepsleep_protected_pending").equals("") && !secure.containsKey(server),
                "server part recorded without the list");
        m.removed.clear();
        list.add("late.excepted");
        MARsPolicyManager.pmFails = true;
        K4DeepSleepGuard.freeOnce();          // the end of setSCPMPolicy
        check(m.removed.equals(List.of("deleted_from_user_manual late.excepted/10123")), "list arrived " + m.removed);
        check(secure.get(server).equals("+late.excepted"), "marked done although still held: " + secure.get(server));
        m.removed.clear();
        sTried().clear();                     // next boot
        MARsPolicyManager.pmFails = false;
        K4DeepSleepGuard.freeOnce();
        check(m.removed.size() == 1 && secure.get(server).equals("late.excepted"), "retry " + m.removed + secure.get(server));
        m.removed.clear();
        sTried().clear();
        row("late.excepted", 0, 4, 2);        // added again in the window before the list: the user's choice now
        K4DeepSleepGuard.freeOnce();
        check(m.removed.isEmpty(), "released twice " + m.removed);
        row("newer.excepted", 0, 4, 2);       // a later list names one more
        list.add("newer.excepted");
        K4DeepSleepGuard.freeOnce();
        check(m.removed.equals(List.of("deleted_from_user_manual newer.excepted/10123")), "newer " + m.removed);

        // 9.3.242 left server-listed apps whose release failed in the local record, their reason already rewritten.
        String pending = "0/k4_deepsleep_protected_pending";
        for (boolean late : new boolean[] {false, true}) {
            list.clear();
            secure.clear();
            m.mMARsTargetPackages.mMap.clear();
            sTried().clear();
            m.removed.clear();
            secure.put(pending, "old.excepted,done.excepted,known.excepted");
            secure.put(server, "done.excepted,+known.excepted");
            row("old.excepted", 0, 4, 8);
            row("done.excepted", 0, 4, 8);
            if (!late) list.add("old.excepted");
            K4DeepSleepGuard.freeOnce();
            if (late) {
                check(m.removed.isEmpty(), "released before the list " + m.removed);
                check(Set.of(secure.get(server).split(",")).equals(Set.of("done.excepted", "+known.excepted", "+old.excepted")),
                        "not moved: " + secure.get(server));
                check(secure.get(pending).equals(""), "local record " + secure.get(pending));
                list.add("old.excepted");
                K4DeepSleepGuard.freeOnce();
            }
            check(m.removed.equals(List.of("deleted_from_user_manual old.excepted/10123")), late + " moved " + m.removed);
            check(Set.of(secure.get(server).split(",")).equals(Set.of("done.excepted", "+known.excepted", "old.excepted")),
                    late + " record " + secure.get(server));
        }
    }
    static Set<?> sTried() throws Exception {
        var f = K4DeepSleepGuard.class.getDeclaredField("sTried");
        f.setAccessible(true);
        return (Set<?>) f.get(null);
    }
}
JAVA
if [ -f "$guard" ]; then
    javac -nowarn -d "$tmp/cls" $(find test/services -name '*.java') "$guard" "$tmp/Guard.java"
    java -XX:ActiveProcessorCount=1 -cp "$tmp/cls" Guard
    echo 'Device Care: manual add refused, old entries freed once'
else
    echo 'FAIL: no services guard' >&2; exit 1
fi
grep -q 'ScpmPolicyForDeepSleep")' customize.sh || { echo 'FAIL: nothing runs when the server list arrives' >&2; exit 1; }
