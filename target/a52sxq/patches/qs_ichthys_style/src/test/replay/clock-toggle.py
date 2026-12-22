"""Replay the clock setting, collapsed-row decision and SystemUI observer together."""
from pathlib import Path
import subprocess
import tempfile

root = Path(__file__).resolve().parents[3]
package = Path('com/android/systemui/samsung/quicksetting/shoal')
qs = (root / 'src' / package / 'ShoalQs.java').read_text()
clock = (root / 'src' / package / 'ShoalCollapsedClock.java').read_text()
option = (root / 'settings/src/com/samsung/android/settings/extended/ui/ShoalQsOptionController.java').read_text()


def section(source, start, end):
    i = source.index(start)
    return source[i:source.index(end, i)]


# Use the shipped predicates, including the default supplied to SystemProperties.
# The property API returns the supplied fallback for an empty or absent value.
probe = """
class ClockProbe {
    static String value;
    static String style="shoal", STYLE_ON="shoal", PROP_STYLE="persist.sys.qs_panel_style";
    static boolean forced;
    static Object cr;
    static class SystemProperties {
        static String get(String key,String fallback){
            if(key.equals(PROP_STYLE))return style;
            if(!key.equals(row[2]))throw new AssertionError(key);
            return value==null || value.isEmpty() ? fallback : value;
        }
    }
    static class ShoalGuard { static boolean forcedOff(Object cr){return forced;} }
    static class ShoalCollapsedClock {
        @CLOCK@
        static boolean installed(){
            @INSTALL@
            return true;
        }
    }
    @OPTIONS@
    @CHECKED@
    @LOOKUP@
    static String[] row=rowOf("sec_ext_shoal_clock");
    static boolean restart(boolean shoalAtStart,String before,String after){
        value=before;
        @SNAPSHOT@
        value=after;
        @CALLBACK@
    }
    public static void main(String[] args){
        int errors=0;
        if(!"sec_ext_shoal_clock".equals(row[0])||!"1".equals(row[4])||!"0".equals(row[5]))
            throw new AssertionError("clock option");
        for(String[] r:ROWS){
            if(r==row)continue;
            if(checked(r,null)!=!"0".equals(r[3]) || !checked(r," 1 ") || checked(r," 0 "))
                throw new AssertionError(r[0]);
        }
        for(String before:new String[]{null,"","0","1","invalid"," 1 "}){
            value=before;
            boolean current="1".equals(before);
            String read=before==null||before.isEmpty()?null:before;
            if(checked(row,read)!=current||ShoalCollapsedClock.installed()!=current){
                System.err.println("incorrect state for "+before);
                errors++;
            }
            for(boolean on:new boolean[]{true,false}){
                String after=row[on?4:5];
                forced=false;
                style="shoal";
                if(restart(true,before,after)!=(current!=on)){
                    System.err.println("wrong restart for "+before+" -> "+after);
                    errors++;
                }
                forced=true;
                if(restart(false,before,after))throw new AssertionError("forced off");
                forced=false;
                style="off";
                if(restart(false,before,after))throw new AssertionError("Samsung style");
                if(!restart(true,before,after))throw new AssertionError("style switch");
            }
        }
        if(errors!=0)throw new AssertionError(errors+" clock mismatches");
    }
}
"""
parts = {
    'CLOCK': section(clock, 'static final String PROP =', 'private static final String[] SAMSUNG_VIEWS'),
    'INSTALL': section(clock, 'uninstall();\n            if (', 'if (!(panel.getParent()').split(';', 1)[1].replace('return;', 'return false;'),
    'OPTIONS': section(option, 'static final int SYSTEM', 'private final String[] row'),
    'LOOKUP': section(option, 'static String[] rowOf(', '@Override'),
    'CHECKED': section(option, 'static boolean checked(', '@Override'),
    'SNAPSHOT': section(qs, '// the collapsed shade', 'if (app == null)'),
    'CALLBACK': section(qs, 'String now = SystemProperties', 'Log.i(TAG,') + 'return true; } return false;',
}
for name, body in parts.items():
    probe = probe.replace('@' + name + '@', body)
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp, 'ClockProbe.java')
    path.write_text(probe)
    subprocess.run(['java', str(path)], cwd=tmp, check=True)

# These generated classes, not the Java sources, are installed by the patch.
for name in ('ShoalCollapsedClock', 'ShoalQs', 'ShoalQs$1'):
    code = (root / 'smali' / package / (name + '.smali')).read_text()
    if code.count('ShoalCollapsedClock;->enabled()Z') != 1:
        raise AssertionError('stale collapsed-clock consumer: ' + name)
observer = (root / 'smali' / package / 'ShoalQs$1.smali').read_text()
if observer.index('ShoalGuard;->deliberate()V') >= observer.index('Process;->killProcess(I)V'):
    raise AssertionError('restart was not marked deliberate')
settings = (root / 'settings/ShoalQsOptionController.smali').read_text()
checked = section(settings, '.method static checked(', '.end method')
if checked.index('String;->equals(') >= checked.index('String;->trim()'):
    raise AssertionError('clock switch must compare the exact opt-in value')
