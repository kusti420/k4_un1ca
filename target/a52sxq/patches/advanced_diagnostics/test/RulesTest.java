package com.android.systemui.k4;

import java.util.LinkedHashMap;
import java.util.Map;

// Exercise observations, never the replay adapter's "<rule id> bad" shortcut.
public final class RulesTest {
    private static final Map<String,String[]> catalog = new LinkedHashMap<>();
    private static int assertions, covered;
    private static String scenario;
    private static final long START = 100;
    private static final String UNKNOWN = "unknown";

    private static void check(boolean ok, String detail) {
        assertions++;
        if (!ok) throw new AssertionError(scenario + ": " + detail);
    }
    private static String[] claim(String id, String kind, String key, String good, long grace) {
        scenario=id;
        String[] rule=catalog.remove(id);
        check(rule!=null, "missing or duplicated test");
        check(kind.equals(rule[1]) && key.equals(rule[2]) && good.equals(rule[3])
                && grace==Long.parseLong(rule[5]), "review changed observation contract");
        covered++;
        return rule;
    }

    private static final class Run {
        final K4Rules rules=new K4Rules();
        void quiet(long at,String key,String value,String owner) {
            String hits=rules.accept(at,key,value,owner);
            check(hits.isEmpty(),"unexpected on "+key+"="+value+" at "+at+" "+hits);
        }
        void set(String key,String value) { quiet(START,key,value,UNKNOWN); }
        void clean() {
            quiet(START+90000,"tick","elapsed",UNKNOWN);
            check(rules.deadline()==Long.MAX_VALUE,"orphan deadline");
        }
        void fire(String[] rule,String key,String bad) {
            long due=START+Long.parseLong(rule[5]);
            String hit=rules.accept(START,key,bad,UNKNOWN);
            if (due>START) {
                check(hit.isEmpty() && rules.deadline()==due,"early or missing deadline "+hit);
                quiet(due-1,"tick","elapsed",UNKNOWN);
                hit=rules.accept(due,"tick","elapsed",UNKNOWN);
            }
            String level=rule[0].equals("call_restore")?"warn":rule[7];
            String expected=due+"\t"+rule[0]+"\t"+level+"\t"+UNKNOWN+"\n";
            check(hit.equals(expected),"expected "+expected+" got "+hit);
            clean(); // no repeated alarm on an unrelated event
        }
    }

    private static Run base(String[] rule) {
        Run run=new Run();
        switch(rule[4]) {
            case "wifi_on": run.set("wifi","on"); break;
            case "awake": run.set("screen","on"); break;
            case "screen_off": run.set("screen","off"); break;
            case "wake_request":
                run.set("screen","off");
                run.set("wake_request","on");
                return run;
            case "boot": case "observed": case "export":
            case "after_connected": case "after_registered": case "after_present": break;
            case "screen_on": break;
            default: throw new AssertionError("uncovered condition "+rule[4]);
        }
        run.set(rule[2],rule[3]);
        return run;
    }
    private static void observation(String id,String key,String good,String bad,long grace) {
        boolean unchanged=good.equals("same");
        String[] rule=claim(id,unchanged?"unchanged":"always",key,good,grace);
        Run normal=base(rule);
        normal.set(key,good);
        normal.clean();
        base(rule).fire(rule,key,bad);
        if (grace>0) {
            Run recovered=base(rule);
            recovered.set(key,bad);
            recovered.quiet(START+grace-1,key,good,UNKNOWN);
            recovered.clean();
        }
        if (rule[4].startsWith("after_") || rule[4].equals("wifi_on") ||
                rule[4].equals("wake_request") || rule[4].equals("screen_off") ||
                rule[4].equals("awake")) {
            Run inactive=new Run();
            if (rule[4].equals("awake")) inactive.set("screen","off");
            if (rule[4].equals("screen_off")) inactive.set("screen","on");
            inactive.set(key,bad);
            if (rule[4].equals("awake")) inactive.set("screen","on");
            inactive.clean();
        }
        if (rule[4].startsWith("after_") || rule[4].equals("wifi_on") || rule[4].equals("screen_on")) {
            Run asleep=base(rule);
            asleep.set(key,bad);
            asleep.quiet(START+grace-1,"screen","off",UNKNOWN);
            asleep.clean();
        }
        if (rule[4].equals("screen_on")) {
            // Nothing runs out in the dark. A state still bad at the wake gets a new grace period,
            // and unrelated events during it neither cancel nor repeat it.
            Run dark=base(rule);
            dark.set("screen","off");
            dark.set(key,bad);
            check(dark.rules.deadline()==Long.MAX_VALUE,"armed with the screen off");
            dark.set("screen","on");
            check(dark.rules.deadline()==START+grace,"a failure seen at wake is lost");
            dark.quiet(START+1,"battery","low",UNKNOWN);
            check(dark.rules.deadline()==START+grace,"an unrelated event cancelled the grace period");
            Run recovered=base(rule);
            recovered.set(key,bad);
            recovered.quiet(START+grace-1,key,good,UNKNOWN);
            recovered.clean();
            Run missing=base(rule);
            missing.set(key,bad);
            missing.quiet(START+grace-1,key,UNKNOWN,UNKNOWN);
            missing.clean();
        }
        for (String exception:rule[6].split(",")) {
            if (exception.equals("none")) continue;
            scenario=id+" exception "+exception;
            Run exempt=base(rule);
            if (unchanged) exempt.quiet(START,key,bad,exception);
            else {
                exempt.set(exception,"on");
                exempt.set(key,bad);
                if (exception.equals("planned")) exempt.set("planned","off");
            }
            exempt.clean();
        }
    }
    private static Run enter(String mode,String field,String initial) {
        Run run=new Run();
        // Isolate restore deadlines from the independent live SIM/data loss rules.
        if (field.equals("sim") || field.equals("data")) run.set("airplane","on");
        run.set(field,initial);
        run.set(mode,"begin");
        return run;
    }
    private static void restoration(String mode) {
        String[] rule=claim(mode+"_restore","restore",mode,"wifi,sim,data,airplane",30000);
        String[][] states={{"wifi","on","off"},{"sim","present","absent"},
                           {"data","connected","disconnected"},{"airplane","off","on"}};
        for (String[] state:states) {
            String field=state[0], before=state[1], after=state[2];
            scenario=rule[0]+" "+field;
            Run failed=enter(mode,field,before);
            failed.set(field,after);
            failed.set(mode,"begin"); // duplicate entry must not replace the baseline
            if (mode.equals("call") && field.equals("airplane")) {
                check(failed.rules.deadline()==Long.MAX_VALUE,"airplane transition armed a deadline");
                failed.set(mode,"end");
                failed.quiet(START+30000,"tick","elapsed",UNKNOWN);
                failed.clean();
            } else failed.fire(rule,mode,"end");
            Run ok=enter(mode,field,before);
            ok.set(field,after);
            ok.set(mode,"end");
            ok.quiet(START+29999,field,before,UNKNOWN);
            ok.clean();
            for (String owner:rule[6].split(",")) {
                Run allowed=enter(mode,field,before);
                allowed.quiet(START,field,after,owner);
                allowed.set(mode,"end");
                allowed.clean();
            }
        }
    }
    public static void main(String[] args) throws java.io.IOException {
        java.util.List<String> source=java.nio.file.Files.readAllLines(java.nio.file.Path.of("rules.tsv"));
        source.removeIf(row -> row.startsWith("#"));
        check(source.equals(java.util.Arrays.asList(K4Catalog.ROWS)), "stale catalog for rules.tsv");
        for (String row:K4Catalog.ROWS) {
            String[] rule=row.split("\t",-1);
            check(rule.length==9 && catalog.put(rule[0],rule)==null,"invalid row "+row);
        }
        observation("standby_wifi_loss","standby_wifi","ok","bad",0);
        observation("standby_no_suspend","standby","ok","bad",0);
        observation("display_stuck_off","display","on","bad",0);
        Run pending=new Run();
        pending.set("screen","on"); pending.set("display","off"); pending.clean();
        observation("wifi_fw_stuck","wifi_fw","ok","stuck",0);
        Run passing=new Run();
        passing.set("screen","on"); passing.set("wifi_fw","recovering"); passing.set("wifi_fw","ok"); passing.clean();
        observation("sim_boot_readiness","sim_boot","ok","bad",60000);
        observation("wifi_unexpected_off","wifi_off","ok","bad",30000);
        observation("wifi_rx_stall","wifi_rx","ok","bad",0);
        observation("active_discharge","drain","ok","bad",0);
        observation("rescueparty","rescueparty","ok","triggered",0);
        observation("samsung_bootchecker","samsung_bootchecker","ok","triggered",0);
        observation("unexpected_reboot","unexpected_reboot","ok","watchdog",0);
        observation("server_restart","system_server","single","multiple",0);
        observation("crash","crash","ok","fatal",0);
        observation("share_empty","share","nonempty","empty",0);
        observation("status_icons","status_icons","ok","bad",0);
        observation("package_version","package_version","good","bad",0);
        observation("wake_timeout","screen","on","off",2000);
        observation("sleep_blocked","suspend","sleeping","awake",60000);
        observation("wifi_loss","wifi_network","connected","disconnected",30000);
        observation("mobile_loss","data","connected","disconnected",30000);
        observation("ims_loss","ims","registered","unregistered",30000);
        for (String sim:new String[]{"sim","sim0","sim1"})
            observation(sim+"_loss",sim,"present","absent",10000);
        for (String key:new String[]{"property","permission","doze","rotation","tuning",
                                     "default_home","default_dialer","font_scale"})
            observation(key+"_changed",key,"same","changed",0);
        for (String mode:new String[]{"abyss","hotspot","call","camera","dex","reboot","update"})
            restoration(mode);
        check(catalog.isEmpty(),"missing cases "+catalog.keySet());
        System.out.println("K4 rules "+covered+" covered, "+assertions+" checks passed");
    }
}
