import com.samsung.android.settings.extended.OwnerOnly;
import android.content.ContentResolver;
import android.content.Context;
import android.content.pm.UserInfo;
import android.net.Uri;
import android.os.Bundle;
import android.provider.Settings;
import com.samsung.android.settings.extended.SelectionSave;
import java.util.*;

public final class SelectionSaveTest extends ContentResolver {
    static boolean legacy;
    static int checked,failed;
    static final String KEY = "test_selection";
    final Context c = new Context();
    final Map<Integer,String> saved = new LinkedHashMap<>();
    final Map<Integer,Integer> reads = new HashMap<>();
    final List<Integer> writes = new ArrayList<>();
    final int source;
    int badReadId=-1, badReadCall=1, badWriteCall=-1, rollbackFault=-1;
    String readFault="transport", writeFault="false";
    boolean concurrent;
    SelectionSaveTest(int source, int... ids) {
        this.source=source;
        c.resolver=this;
        for(int id:ids) {
            UserInfo info=new UserInfo();
            info.id=id;
            c.users.ids.add(info);
            saved.put(id, id==source ? "a,b" : "old"+id);
        }
    }

    public int getUserId() { return source; }
    public Bundle call(Uri uri,String method,String key,Bundle args) {
        if (uri!=Settings.Secure.CONTENT_URI || !"GET_secure".equals(method) ||
                !KEY.equals(key) || !args.containsKey("_user")) throw new AssertionError();
        int id=(Integer)args.get("_user");
        if (!saved.containsKey(id)) throw new AssertionError("unlisted read");
        int call=reads.merge(id,1,Integer::sum);
        Bundle result=new Bundle();
        if (id==badReadId && call==badReadCall) {
            switch(readFault) {
                case "transport": return null;
                case "throw": throw new SecurityException();
                case "empty": return result;
                case "wrong": result.putInt("value",2); return result;
                case "race": saved.put(id,"other"); break;
                default: throw new AssertionError();
            }
        }
        result.putString("value",saved.get(id));
        return result;
    }
    public boolean write(String key,String value,int id) {
        if (!KEY.equals(key)||!saved.containsKey(id)) throw new AssertionError("unlisted write");
        if (!legacy && !reads.keySet().containsAll(saved.keySet())) throw new AssertionError("no preflight");
        writes.add(id);
        if (writes.size()==rollbackFault) throw new SecurityException();
        if (writes.size()==badWriteCall) {
            if (concurrent) saved.put(writes.get(0),"other");
            switch(writeFault) {
                case "false": return false;
                case "ignored": return true;
                case "throw": throw new SecurityException();
                case "late": saved.put(id,value); throw new SecurityException();
                case "lateFalse": saved.put(id,value); return false;
                default: throw new AssertionError();
            }
        }
        saved.put(id,value);
        return true;
    }

    // Behavioral control for 68cb3cd9 framework patch 0004 lines 277–318 and
    // 368–419, invoked per target by Fragment:48–94 and Fragment$1:38–91.
    // The original void API supplies no failure to the picker.
    boolean oldUpdate(String item,boolean enabled) {
        for(UserInfo user:c.users.ids) {
            Bundle args=new Bundle(); args.putInt("_user",source);
            Bundle reply=call(Settings.Secure.CONTENT_URI,"GET_secure",KEY,args);
            String raw=reply==null?null:(String)reply.get("value");
            Set<String> selected=new HashSet<>();
            if (raw!=null && !raw.isEmpty() && !",".equals(raw))
                selected.addAll(Arrays.asList(raw.split(",")));
            if (item!=null) {
                if(enabled) selected.add(item); else selected.remove(item);
            }
            write(KEY,String.join(",",selected),user.id);
        }
        return true;
    }
    boolean update(String item,boolean enabled) {
        return legacy ? oldUpdate(item,enabled) : SelectionSave.update(c,KEY,item,enabled);
    }

    static void check(String name,boolean ok) {
        checked++;
        if (!ok) { failed++; System.out.println("FAIL "+name); }
    }
    static SelectionSaveTest sample() { return new SelectionSaveTest(0,0,11,42); }
    boolean all(String expected) { return saved.values().stream().allMatch(expected::equals); }
    public static void main(String[] args) {
        legacy=args.length>0;
        SelectionSaveTest x;
        Map<Integer,String> old;
        for(String item:new String[]{null,"c","b"}) {
            x=sample();
            x.badReadId=0;
            old=new HashMap<>(x.saved);
            check("unavailable source "+(item==null?"attach":item.equals("b")?"remove":"add"),
                    !x.update(item,!"b".equals(item)) && x.writes.isEmpty() && x.saved.equals(old));
        }
        x=sample(); old=new HashMap<>(x.saved); x.badWriteCall=2;
        check("failed second write", !x.update("c",true) && x.saved.equals(old));
        x=sample(); x.saved.put(0,null); old=new HashMap<>(x.saved);
        check("missing attach", x.update(null,false) && x.writes.isEmpty() && x.saved.equals(old));
        x=sample(); check("attach control",x.update(null,false)&&x.all("a,b"));
        x=sample(); check("add control",x.update("c",true)&&x.all("a,b,c"));
        x=sample(); check("remove control",x.update("a",false)&&x.all("b"));
        x=sample(); x.saved.put(0,null);
        check("first add",x.update("c",true)&&x.all("c"));
        if (!legacy) {
            for (String value : new String[]{null, "", ","}) {
                x = sample();
                x.saved.put(0, value);
                check("load empty selection", SelectionSave.load(x.c, KEY).isEmpty()
                        && x.writes.isEmpty() && x.reads.equals(Collections.singletonMap(0, 1)));
            }
            x = sample();
            x.saved.put(0, "a,b,a,");
            check("load current selection", SelectionSave.load(x.c, KEY).equals(
                    new HashSet<>(Arrays.asList("a", "b"))) && x.writes.isEmpty()
                    && x.reads.equals(Collections.singletonMap(0, 1)));
            for (String fault : new String[]{"transport", "throw", "wrong", "empty"}) {
                x = sample();
                x.badReadId = 0;
                x.readFault = fault;
                boolean thrown = false;
                try {
                    SelectionSave.load(x.c, KEY);
                } catch (RuntimeException unavailable) {
                    thrown = true;
                }
                check("load failure " + fault, thrown && x.writes.isEmpty()
                        && x.reads.equals(Collections.singletonMap(0, 1)));
            }
            for(String v:new String[]{"",","}) {
                x=sample(); x.saved.put(0,v);
                check("explicit empty", x.update(null,false) && x.all(""));
            }
            x=sample(); x.saved.put(0,null);
            check("absent remove",x.update("c",false)&&x.writes.isEmpty());
            x=sample(); check("noncontiguous users", x.update("c",true) && x.writes.equals(Arrays.asList(11,42,0)));
            x.writes.clear(); check("no-op",x.update("c",true)&&x.writes.isEmpty());
            for(int id:new int[]{0,11,42}) for(String fault:new String[]{"transport","throw","wrong","empty"}) {
                x=sample(); old=new HashMap<>(x.saved);
                x.badReadId=id; x.readFault=fault;
                check("snapshot "+id+" "+fault,!x.update("c",true) && x.saved.equals(old) && x.writes.isEmpty());
            }
            for(int n=1;n<=3;n++) for(String f:new String[]{"false","ignored","throw","late","lateFalse"}) {
                x=sample(); x.saved.put(11,null); old=new HashMap<>(x.saved);
                x.badWriteCall=n; x.writeFault=f;
                check("rollback "+n+" "+f,!x.update("c",true)&&x.saved.equals(old));
            }
            for(int n=2;n<=4;n++) {
                x=sample(); old=new HashMap<>(x.saved);
                x.badReadId=42; x.badReadCall=n;
                check("read interrupted "+n,!x.update("c",true)&&x.saved.equals(old));
            }
            x=sample(); x.badReadId=42; x.badReadCall=2; x.readFault="race";
            check("before commit race",!x.update("c",true)&&x.saved.get(42).equals("other")&&x.saved.get(11).equals("old11"));
            x=sample(); x.concurrent=true; x.badWriteCall=2;
            check("rollback race",!x.update("c",true)&&x.saved.get(11).equals("other")&&x.writes.size()==2);
            x=sample(); x.badWriteCall=3; x.rollbackFault=4;
            check("rollback interrupted",!x.update("c",true)&&x.saved.get(11).equals("old11")&&x.writes.size()==5);
            for(int[] ids:new int[][]{{},{0,0},{11,42},{0,-1},{0,11,11}}) {
                x=new SelectionSaveTest(0,ids); check("invalid users",!x.update("c",true)&&x.writes.isEmpty());
            }
            // Another user or a profile of the owner: nothing is read, nothing is written.
            for(int caller:new int[]{10,150}) for(String item:new String[]{null,"c"}) {
                x=new SelectionSaveTest(caller,caller,0,42); old=new HashMap<>(x.saved);
                check("refused user "+caller,!x.update(item,true)&&x.writes.isEmpty()&&x.reads.isEmpty()
                        &&x.saved.equals(old)&&!OwnerOnly.isOwner(x.c));
            }
            x=sample(); check("owner",OwnerOnly.isOwner(x.c));
            x.c.userId=10; check("context of another user",!OwnerOnly.isOwner(x.c));
            x=sample(); check("invalid item",!x.update("a,b",true)&&x.writes.isEmpty());
            x=sample(); x.saved.put(0,"a");
            check("last removal",x.update("a",false)&&x.all(""));
        }
        System.out.println((legacy?"old model":"production")+" passed="+(checked-failed)+" failed="+failed);
        if(failed!=0) throw new AssertionError();
    }
}
