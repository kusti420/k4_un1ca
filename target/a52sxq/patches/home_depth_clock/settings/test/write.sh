#!/usr/bin/env bash
# Replay the Settings callbacks with rejected, dropped and mismatched property writes.
set -euo pipefail
cd "$(dirname "$0")/../src/com/samsung/android/settings/homeclock"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
{
cat <<'JAVA'
class Check {
    static int errors;
    public static void main(String[] args) {
        int callbacks=0;
        for(int mode=0;mode<=5;mode++) {
            SemSystemProperties.mode=mode;
            boolean ok=mode==0||mode==5;
            for(boolean value:new boolean[]{false,true}) {
                Context c=new Context();
                String key="persist.sys.home_depth_clock";
                SemSystemProperties.key=key;
                SemSystemProperties.value=value?"0":"1";
                boolean accepted=new HomeDepthClockSwitchController(c,"switch").setChecked(value);
                callbacks++;
                if(accepted!=ok||c.reloads!=(ok?1:0)
                        ||(ok&&!SemSystemProperties.value.equals(value?"1":"0"))) fail("switch",mode);
            }
            for(boolean color:new boolean[]{false,true}){
                Choice choice=new Choice();
                SemSystemProperties.key="persist.sys.home_depth_clock"+(color?"_color":"_y");
                SemSystemProperties.value=color?"white":"auto";
                choice.color=color;
                DialogInterface dialog=new DialogInterface();
                choice.onClick(dialog,1);
                callbacks++;
                if(!dialog.dismissed||choice.mDialog!=null||choice.mContext.reloads!=(ok?1:0)
                        ||choice.updates!=(ok?1:0)
                        ||(ok&&!SemSystemProperties.value.equals(color?"accent":"20"))) fail("choice",mode);
            }
        }
        if(errors!=0) throw new AssertionError(errors+" callback failures");
        if(callbacks!=24) throw new AssertionError("Incomplete callback replay");
        System.out.println("Home clock: "+callbacks+" switch and choice callbacks passed");
    }
    static void fail(String which,int mode){errors++; System.err.println(which+" mode="+mode);}
}
class SemSystemProperties {
    static int mode;
    static String key,value;
    static String get(String k) {
        if(!k.equals(key)) throw new AssertionError(k);
        if(mode==3) throw new RuntimeException("read");
        return mode==4?"unexpected":value;
    }
    static void set(String k,String v) {
        if(!k.equals(key)) throw new AssertionError(k);
        if(mode==1) throw new RuntimeException("write");
        if(mode!=2) value=v;
    }
}
class Context {
    int reloads;
    void sendBroadcast(Intent i){reloads++; if(SemSystemProperties.mode==5) throw new RuntimeException("reload");}
    Context getPackageManager(){return this;}
    Object getPackageInfo(String p,int n){return this;}
}
class OwnerOnly {
    static boolean isOwner(Context c){return true;}
}
class Intent {
    static final int FLAG_RECEIVER_FOREGROUND=1;
    Intent(String s){}
    Intent setPackage(String p){return this;}
    Intent addFlags(int f){return this;}
}
class Log { static void w(String k,String s,Throwable e){} static void w(String k,String s){} }
class TogglePreferenceController {
    Context mContext;
    TogglePreferenceController(Context c,String key){mContext=c;}
}
class DialogInterface { boolean dismissed; void dismiss(){dismissed=true;} }
class Choice {
    Context mContext=new Context();
    Object mPreference=new Object(), mDialog=new Object();
    boolean color;
    int updates;
    void updateState(Object p){updates++;}
    String getPreferenceKey(){return color?"_color":"_position";}
    String[] array(String s){return color?new String[]{"white","accent"}:new String[]{"auto","20","50"};}
JAVA
sed -n '/^    private String kind(/,/^    }/p; /^    private String prop(/,/^    }/p; /^    public void onClick(/,/^    }/p' HomeDepthClockChoiceController.java
echo '}'
sed -n '/^public class HomeDepthClockSwitchController/,$p' HomeDepthClockSwitchController.java | sed 's/^public class/class/; /@Override/d'
} >"$work/Check.java"
java -XX:ActiveProcessorCount=1 "$work/Check.java"
