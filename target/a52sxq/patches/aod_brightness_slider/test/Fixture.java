import java.util.*;

class R {static class string {static int cancel;}}
class Log {static void w(String t,String m,Throwable e){} static void i(String t,String m){}}
class TextUtils {static boolean equals(String a,String b){return Objects.equals(a,b);}}
class Intent {} class ControlValue {} class ControlResult {}
class Controllable {enum ControllableType{NO_INTERACTION}}
class Preference {
    String getKey(){return "sec_ext_aod_brightness";} void setEnabled(boolean enabled){}
    String dependency; public void setDependency(String key){dependency=key;}
}
class PreferenceScreen {final Preference row=new Preference(); Preference findPreference(String k){return row;}}
class LockUtils {static boolean aod=true; static boolean isSupportAodService(){return aod;}}
class BasePreferenceController {
    Context mContext; String key;
    BasePreferenceController(Context c,String k){mContext=c;key=k;}
    public void displayPreference(PreferenceScreen p){} public int getAvailabilityStatus(){return 0;} String getPreferenceKey(){return key;} void updateState(Preference p){}
}
interface DialogInterface {void dismiss();interface OnClickListener{void onClick(DialogInterface dialog,int i);}}
class AlertDialog implements DialogInterface {
    void show(){} public void dismiss(){}
    static class Builder {
        static int checked;static CharSequence[] rows;
        Builder(Context c){} void setTitle(int i){}
        void setSingleChoiceItems(CharSequence[] labels,int index,DialogInterface.OnClickListener click){rows=labels;checked=index;}
        void setNegativeButton(int i,DialogInterface.OnClickListener listener){}
        AlertDialog create(){return new AlertDialog();}
    }
}
class Context {
    Resources getResources(){return new Resources();}String getPackageName(){return "com.android.settings";}
    String getString(int id,Object...args){return switch(id){case 4->"AOD brightness";case 5->Fixture.legacy;default->"";};}
}
class Resources {
    int getIdentifier(String name,String t,String pkg){return switch(name){
        case "sec_ext_aod_brightness_entries"->1;case "sec_ext_aod_brightness_values"->2;case "sec_ext_aod_brightness_default"->3;
        case "sec_ext_aod_brightness_title"->4;case "settings_aod_brightness_legacy_highest"->5;default->0;};}
    int getInteger(int id){return 0;}int[] getIntArray(int id){return Fixture.choices;}
    String[] getStringArray(int id){return Fixture.labels;}
}
class SemSystemProperties {
    static String saved;static int writes;
    static int getInt(String key,int fallback){if(!"persist.sys.aod_brightness".equals(key))throw new AssertionError(key);
        try{return Integer.parseInt(saved);}catch(NumberFormatException e){return fallback;}}
    static void set(String key,String value){if(!"persist.sys.aod_brightness".equals(key))throw new AssertionError(key);saved=value;writes++;}
}
class SystemProperties extends SemSystemProperties {}
public class Fixture {
    static int[] choices;static String[] labels;static String legacy;
    static void check(boolean b){if(!b)throw new AssertionError("saved="+SemSystemProperties.saved);}
    static final List<String> failures=new ArrayList<>();
    static void level(String name,int mode,int sample,int expected){
        SemSystemProperties.saved=Integer.toString(mode);
        int actual=Brightness.apply(sample);
        if(actual!=expected) failures.add(name+" expected="+expected+" actual="+actual);
    }
    static void sessions(){
        level("sunlight",0,55,55);
        level("missing during sunlight",0,-1,55);
        Brightness.boundary();
        level("next session automatic",0,-1,12);
        level("new sunlight",5,55,55);
        Brightness.boundary();
        level("next session brighter",5,-1,32);
        level("real after reset",0,0,0);
        level("same session brighter",5,-1,12);
        for(int mode=1;mode<=4;mode++){
            level("before fixed",0,55,55);
            level("fixed",mode,32,new int[]{0,0,12,32,55}[mode]);
            level("back to automatic from "+mode,0,-1,12);
        }
        level("before LockStar",0,55,55);
        Brightness.manual=28;
        level("LockStar manual",5,-1,28);
        Brightness.manual=-1;
        level("LockStar released",0,-1,12);
        level("direct sun after release",0,100,100);
        if(!failures.isEmpty()) throw new AssertionError(failures);
        System.out.println("AOD session, sunlight, fixed and LockStar fallback checks passed");
    }
    public static void main(String[] args) {
        choices=Arrays.stream(args[1].split(",")).mapToInt(Integer::parseInt).toArray();labels=args[2].split("\\|");legacy=args[3];
        boolean fixed=Boolean.parseBoolean(args[0]);
        var c=new AodBrightnessPreferenceController(new Context(),"sec_ext_aod_brightness");
        for(boolean aod:new boolean[]{false,true}) {
            LockUtils.aod=aod;
            var screen=new PreferenceScreen();
            c.displayPreference(screen);
            if(c.getAvailabilityStatus()!=(aod?0:3)) throw new AssertionError("AOD service "+aod+": row availability "+c.getAvailabilityStatus());
            if(!java.util.Objects.equals(screen.row.dependency,aod?"always_on_screen":null)) throw new AssertionError("AOD service "+aod+": dependency "+screen.row.dependency);
        }
        String[] cases={null,"text","","-2147483648","-1","0","1","2","3","4","5","6","17","2147483647"};
        for(String saved:cases) {
            SemSystemProperties.saved=saved;
            int mode=SemSystemProperties.getInt("persist.sys.aod_brightness",0);
            int i=switch(mode){case 5->1;case 1->2;case 2->3;case 3->4;case 4->fixed?-1:1;default->(!fixed&&mode>5)?1:0;};
            String summary=i<0?legacy:labels[i];
            check(c.getSummary().equals(summary));
            c.handlePreferenceTreeClick(new Preference());
            check(Arrays.equals(AlertDialog.Builder.rows,labels) && AlertDialog.Builder.checked==i);
            c.onClick(null,-1); c.onClick(null,5);
            check(SemSystemProperties.writes==0 && Objects.equals(saved,SemSystemProperties.saved));
            int level=switch(mode){case 1->0;case 2->12;case 3->32;case 4->55;case 5->32;default->17;};
            check(Brightness.apply(17)==level);
        }
        for(int i=0;i<choices.length;i++){c.onClick(null,i);check(Integer.toString(choices[i]).equals(SemSystemProperties.saved));}
        check(SemSystemProperties.writes==5);
        sessions();
        System.out.printf("%s: %d stored cases; exact SystemUI level, summary, chooser row, read/cancel preservation; all five explicit writes passed%n",fixed?"candidate":"original",cases.length);
    }
}

// The caller is the owner; who else may change the row is unica/mods/settings/test/owner_guard.py.
class OwnerOnly { static boolean isOwner(Context context){return true;} }
