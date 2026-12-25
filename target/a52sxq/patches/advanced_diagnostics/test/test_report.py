"""Run with python3 -B test/test_report.py. Uses a host JDK, no ROM or Android runtime."""
import limits
from pathlib import Path
import os
import re
import subprocess
import sys
import tempfile
import unittest
import zipfile

ROOT = Path(__file__).resolve().parents[1]
META = 'active=1 lost=1 events=1 gaps=0'
TRACE = f'K4TRACE v1\n{META}\nms=123 kind=measure measured=3\nEND count=2\n'
PKG = "com.samsung.android.settings.extended.ui."
STUBS = {
    'android.content.pm.PackageManager': '''
public class PackageManager {
    public static class NameNotFoundException extends Exception {}
    public Object getPackageInfo(String name,int flags) throws NameNotFoundException {throw new NameNotFoundException();}
    public boolean isDeviceUpgrading(){return false;}
}''',
    'android.content.SharedPreferences': '''
public interface SharedPreferences { int getInt(String key,int def); String getString(String key,String def); }''',
    'android.os.UserManager': 'public class UserManager { public boolean isUserUnlocked(){return true;} }',
    'android.system.Os': '''
public class Os {
    public String release="6.12.97-4k-g123456abcdef";
    public static Os uname(){ return new Os(); }
}''',
    PKG+'K4Boot': r'''class K4Boot { static String summary(android.content.Context c){
        if ("partial".equals(c.mode)) throw new SecurityException("PRIVATE");
        if (c.mode.startsWith("reset")) {
            String raw=K4BootEvidence.raw("src=ap_health rr=4 pon=0000000000000001 fault=0000000000000000");
            return "boot_reason="+("reset".equals(c.mode)?"watchdog":"user")+"\nreset_raw="+raw+
                    "\nboot_history=1797711111:watchdog\npstore=unavailable\n";
        }
        if ("mixed".equals(c.mode)) return "boot_reason=watchdog\nlast_log=call +491701234567\npstore=unavailable\n";
        return "boot_reason=watchdog\n"; } }''',
    PKG+'K4Radio': r'''class K4Radio { static String summary(android.content.Context c){
        if ("partial".equals(c.mode)) throw new SecurityException("PRIVATE");
        if ("planted".equals(c.mode)) return "slot0_sim=active\n1\tril_dial number=PRIVATE\n";
        if ("mixed".equals(c.mode)) return "slot0_sim=active\n1\tril_dial number=+491701234567\n2\tcp_reset_refused errno=13\n";
        return "slot0_sim=active\n1\tcp_reset_refused errno=13\n"; } }''',
    PKG+'K4Anr': r'''class K4Anr { static String report(android.content.Context c){
        if ("partial".equals(c.mode)) throw new SecurityException("PRIVATE");
        return "K4ANR v1\n[systemui]\nstatus=no_anr_in_24h\n"; } }''',
    PKG+'K4State': r'''class K4State { static String summary(android.content.Context c){
        if ("partial".equals(c.mode)) throw new LinkageError("PRIVATE");
        return "kernel_release=6.12.81\nkernel_wakelocks=tsp:5000:10+qrtr_ws:900:4\n"; } }''',
    PKG+'K4Wake': r'''class K4Wake { static String summary(android.content.Context c){
        return "wake_sources=available\nwake_1_count=tsp:1000:15+other:350:8\n"; } }''',
    PKG+'K4Paths': 'class K4Paths { static String[] export(android.content.Context c){ if ("partial".equals(c.mode)) throw new SecurityException("PRIVATE"); return new String[]{"nothing recorded\\n","K4PATHS v1\\nEND\\n"}; } }',
    PKG+'K4Art': 'class K4Art { static String summary(android.content.Context c){ return "art_systemui=speed\\n"; } }',
    PKG+'K4Failures': r'''class K4Failures { static String summary(android.content.Context c){
        return "fail_box=read\nfail_server_crash=24h:0,7d:0,ahead:0,newest:none\n"; } }''',
    PKG+'K4Media': r'''class K4Media { static String summary(android.content.Context c){
        return "media_rows_scope=all\nmedia_row_1=pending:0,owner:camera,file:ok\n"; } }''',
    'android.os.Build': 'public class Build { public static class VERSION { public static int SDK_INT=34; } }',
    'android.os.SystemClock': 'public class SystemClock { public static long elapsedRealtime(){return 123000;} }',
    'android.os.Bundle': '''
public class Bundle {
    public int getInt(String key,int fallback){
        return "counters".equals(android.content.Context.mode) ? ("events_lost".equals(key) ? 41 : 17) : 0;
    }
    public String getString(String key) {
        if (key.startsWith("export_wifi_")) return "planted".equals(android.content.Context.mode) ? "PRIVATE@foo" : "stuck";
        if ("events".equals(key) && "counters".equals(android.content.Context.mode))
            return "1\\tairplane\\ton\\tunknown\\n2\\toff_airplane\\t1\\tunknown\\n3\\toff_subscriptions\\t2\\tunknown\\n4\\toff_elapsed_ms\\t60000\\tunknown\\n5\\toff_uptime_ms\\t1000\\tunknown\\n6\\toff_suspend_ms\\t59000\\tunknown\\n7\\toff_wifi_loss\\t1\\tunknown\\n8\\toff_sim0_loss\\t1\\tunknown\\n9\\toff_data_loss\\t2\\tunknown\\n10\\tstandby_wifi\\tbad\\tunknown\\n11\\tstandby\\tok\\tunknown\\n12\\tdisplay\\tbad\\tunknown\\n13\\ttouch_sensitivity\\ton\\tunknown\\n";
        if ("mixed".equals(android.content.Context.mode)) {
            String bad = "2\\twifi\\t+491701234567\\tunknown\\n";
            if ("events".equals(key)) return "1\\twifi\\ton\\tunknown\\n" + bad + "3\\tstandby_why\\tcharging\\tunknown\\n4\\tcut +491701234567";
            if ("rules".equals(key)) return bad + "2\\twifi_loss\\twarn\\tunknown\\n";
            if ("events_previous".equals(key)) return bad + "5\\twifi_network\\tdisconnected\\tunknown\\n";
        }
        if ("events".equals(key)) return "planted".equals(android.content.Context.mode)
                ? "1\\twifi\\tPRIVATE@foo.com\\tunknown\\n" : "1\\twifi\\ton\\tunknown\\n";
        if ("rules".equals(key) && "public".equals(android.content.Context.mode)) return null;
        if ("rules".equals(key)) return "planted".equals(android.content.Context.mode)
                ? "2\\tPRIVATE\\twarn\\tunknown\\n" : "2\\twifi_loss\\twarn\\tunknown\\n";
        if ("incident".equals(key)) return "pair".equals(android.content.Context.mode) ? android.content.Context.saved : "saved".equals(android.content.Context.mode) ? android.content.Context.trace : null;
        if ("events_previous".equals(key)) return "planted".equals(android.content.Context.mode)
                ? "5\\twifi\\tPRIVATE\\tunknown\\n" : "previous".equals(android.content.Context.mode)
                ? "5\\twifi_network\\tdisconnected\\tunknown\\n" : null;
        if ("events_previous_start".equals(key)) return "previous".equals(android.content.Context.mode) ? "1700000075" : null;
        if (!"trace".equals(key)) throw new AssertionError();
        return android.content.Context.trace;
    }
}''',
    'android.os.SemSystemProperties': '''
public class SemSystemProperties {
    public static String get(String key) {
        if ("partial".equals(android.content.Context.mode)) return "PRIVATE\\ninjected=1";
        if ("ro.build.version.rom_release".equals(key)) return "9.3.223-degoogled";
        if ("ro.build.version.rom_commit".equals(key)) return "abcd1234-dirty";
        return System.getProperty("fixture."+key,"");
    }
}''',
    'android.os.PowerManager': '''
public class PowerManager {
    public int getCurrentThermalStatus(){ return 1; }
    public boolean isPowerSaveMode(){ return true; }
}''',
    'android.provider.Settings': '''
public class Settings {
    public static class Secure {
        public static int getInt(android.content.ContentResolver r,String key,int fallback){return 2;}
    }
    public static class Global {
        public static final String BOOT_COUNT="boot_count";
        public static int getInt(android.content.ContentResolver r,String key,int fallback){
            return "partial".equals(android.content.Context.mode) ? fallback : 3;
        }
    }
}''',
    'android.net.Uri': '''
public class Uri {
    public static Uri parse(String s) {
        if (!s.equals("content://com.android.systemui.k4diagnostics")) throw new AssertionError();
        return new Uri();
    }
}''',
    'android.app.ActivityManager': '''
public class ActivityManager {
    public static class MemoryInfo {
        public long availMem=1L<<30,totalMem=6L<<30;
        public boolean lowMemory=false;
    }
    public void getMemoryInfo(MemoryInfo m){}
    public java.util.List<ApplicationExitInfo> getHistoricalProcessExitReasons(String pkg,int pid,int n){
        if ("com.android.systemui".equals(pkg) && "denied".equals(android.content.Context.mode)) throw new SecurityException("PRIVATE");
        if (!(pkg.equals("org.test.PRIVATE") || pkg.equals("com.android.systemui")) || pid!=0) throw new AssertionError();
        java.util.List<ApplicationExitInfo> all=new java.util.ArrayList<>();
        boolean ui="com.android.systemui".equals(pkg);
        if (ui && "split".equals(android.content.Context.mode)) {
            all.add(new ApplicationExitInfo(pkg+":edgelighting",3,3500));
            all.add(new ApplicationExitInfo(pkg,4,3500));
        } else if (ui && "crowded".equals(android.content.Context.mode)) {
            all.add(new ApplicationExitInfo(pkg+":PRIVATE@example.com",4,3500));
            for (int i=0;i<20;i++) all.add(new ApplicationExitInfo(pkg+":edgelighting",3,3500));
            all.add(new ApplicationExitInfo(pkg,4,172800000));
        } else for (int i=0;i<14;i++) all.add(new ApplicationExitInfo(pkg,4,3500));
        return n>0&&n<all.size() ? all.subList(0,n) : all;
    }
}''',
    'android.app.ApplicationExitInfo': '''
public class ApplicationExitInfo {
    final String process; final int reason; final long age;
    ApplicationExitInfo(String p,int r,long a){process=p;reason=r;age=a;}
    public String getProcessName(){return process;}
    public int getReason(){return reason;}
    public long getTimestamp(){return System.currentTimeMillis()-age;}
}''',
    'android.view.View': 'public class View { public static final int LAYOUT_DIRECTION_RTL=1; }',
    'android.content.res.Resources': '''
public class Resources { public Configuration getConfiguration(){return new Configuration();} }''',
    'android.content.res.Configuration': '''
public class Configuration {
    public static final int UI_MODE_NIGHT_MASK=48, UI_MODE_NIGHT_NO=16, UI_MODE_NIGHT_YES=32;
    public int uiMode=32;
    public float fontScale=1.25f;
    public int densityDpi=420;
    public int getLayoutDirection(){return 1;}
    public java.util.List<java.util.Locale> getLocales(){
        return java.util.List.of(java.util.Locale.forLanguageTag("ar-EG-x-private"));
    }
}''',
    'android.content.ContentResolver': '''
public class ContentResolver {
    public ContentProviderClient acquireUnstableContentProviderClient(android.net.Uri uri) {
        return new ContentProviderClient();
    }
}''',
    'android.os.RemoteException': 'public class RemoteException extends Exception {}',
    'android.content.ContentProviderClient': '''
public class ContentProviderClient implements AutoCloseable {
    public void close() {}
    public android.os.Bundle call(String method,String arg,android.os.Bundle extras) throws android.os.RemoteException {
        if ("previous".equals(method) && arg==null && extras==null) {
            if ("partial".equals(Context.mode)) throw new SecurityException("PRIVATE");
            return "missing".equals(Context.mode) ? null : new android.os.Bundle();
        }
        if (!"snapshot".equals(method) || arg!=null || extras!=null) throw new AssertionError();
        if ("partial".equals(Context.mode)) throw new SecurityException("PRIVATE");
        if ("missing".equals(Context.mode)) return null;
        if ("interrupt".equals(Context.mode) || "interruptAgain".equals(Context.mode)) {
            java.io.File dir=new java.io.File(Context.cache,"k4reports");
            for (java.io.File f:dir.listFiles()) {
                if ("interrupt".equals(Context.mode) && f.getName().endsWith(".zip")) throw new AssertionError("prematurely published");
                if (f.getName().endsWith(".part") && !f.delete()) throw new AssertionError();
            }
        }
        return new android.os.Bundle();
    }
}''',
    'android.content.Context': '''
public class Context {
    public static final int MODE_PRIVATE=0;
    public android.content.SharedPreferences getSharedPreferences(String name, int mode){throw new SecurityException();}
    public android.content.pm.PackageManager getPackageManager(){throw new SecurityException();}
    public static java.io.File cache;
    public static String mode,trace,saved;
    public java.io.File getCacheDir(){return cache;}
    public ContentResolver getContentResolver(){return new ContentResolver();}
    public String getPackageName(){return "org.test.PRIVATE";}
    public android.content.res.Resources getResources(){return new android.content.res.Resources();}
    public <T> T getSystemService(Class<T> cls){
        if ("partial".equals(mode)) throw new NoSuchMethodError("PRIVATE");
        if (cls==android.os.UserManager.class) return cls.cast(new android.os.UserManager());
        if (cls==android.os.PowerManager.class) return cls.cast(new android.os.PowerManager());
        if (cls==android.app.ActivityManager.class) return cls.cast(new android.app.ActivityManager());
        throw new AssertionError();
    }
}''',
}
HARNESS = '''
package com.samsung.android.settings.extended.ui;
import android.content.Context;
import com.samsung.android.settings.extended.ui.K4Report;
public class Export {
    public static void main(String[] args) throws Exception {
        Context.cache=new java.io.File(args[0]);
        Context.mode=args[1];
        if ("contracts".equals(Context.mode)) {
            String text=K4DeviceFacts.summary(new Context());
            if (!K4DeviceFacts.valid(text) || K4DeviceFacts.valid(text+text) ||
                    K4DeviceFacts.valid(text.substring(0,text.length()-1))) throw new AssertionError();
            String old=text+"device.param_byte0=unknown\\n"; // the boots an older build stored
            if (text.contains("param_byte0") || !K4DeviceFacts.valid(old) || !K4DeviceFacts.valid(old.replace("0=unknown","0=5")) ||
                    K4DeviceFacts.valid(old+"device.param_byte0=5\\n") || K4DeviceFacts.valid(old.trim()) ||
                    K4DeviceFacts.valid(old.replace("0=unknown","0=354123456789012"))) throw new AssertionError(text);
            for(String line:text.split("\\n")) {
                String injected=line.substring(0,line.indexOf('=')+1)+"354123456789012";
                if(K4DeviceFacts.valid(text.replace(line,injected))) throw new AssertionError(line);
            }
            if (!"unknown".equals(K4InstallFacts.previous(5,3,"9.3.230")) ||
                    !"9.3.231".equals(K4InstallFacts.previous(5,4,"9.3.231"))) throw new AssertionError();
            // the module count comes from the root side (metamod); anything but its number is unknown
            for (String[] v : new String[][]{{"0","0"},{"7","7"},{"999","999"},{"","unknown"},{"unknown","unknown"},
                    {"1000","unknown"},{"07","unknown"},{"7\\nPRIVATE","unknown"}}) {
                System.setProperty("fixture.sys.module_count", v[0]);
                String facts=K4DeviceFacts.summary(new Context());
                if (!K4DeviceFacts.valid(facts) || !facts.contains("device.module_count="+v[1]+"\\n"))
                    throw new AssertionError(v[0]+": "+facts);
            }
            String wlan="2 1 1:1 /firmware/wlan/a528b/rev11/wpss.mdt /vendor/firmware/wpss.mdt ro - ext4 /dev/block/dm-1 ro\\n";
            String modem="3 1 1:2 / /vendor/firmware-modem ro - vfat /dev/block/by-name/modem ro\\n";
            java.util.Map<String,String> m=new java.util.HashMap<>();
            K4KernelFacts.mounts(new java.io.BufferedReader(new java.io.StringReader(wlan+modem)),m);
            if(!"a528b/rev11".equals(m.get("wlan_fw")) || !"modem".equals(m.get("modem_fw")))
                throw new AssertionError(m);
            K4KernelFacts.mounts(new java.io.BufferedReader(new java.io.StringReader(wlan+wlan)),m);
            if(!"unknown".equals(m.get("wlan_fw"))) throw new AssertionError();
            System.out.print("OK");
            return;
        }
        Context.trace=new String(System.in.readAllBytes(),java.nio.charset.StandardCharsets.UTF_8);
        if ("pair".equals(Context.mode)) { int i=Context.trace.indexOf(0); Context.saved=Context.trace.substring(i+1); Context.trace=Context.trace.substring(0,i); }
        try {
            if ("clear".equals(Context.mode)) {
                K4Report.clearCache(new Context());
                System.out.print("CLEARED");
            } else {
                StringBuilder notice=new StringBuilder();
                System.out.print(K4Report.create(new Context(),notice).getName());
                System.err.print(notice);
            }
        } catch(java.io.IOException e) {
            System.out.print("IO_ERROR");
        }
    }
}'''


class Report(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        tmp = tempfile.TemporaryDirectory(dir=None)
        cls.addClassCleanup(tmp.cleanup)
        cls.work = Path(tmp.name)
        for name, source in STUBS.items():
            package, _ = name.rsplit('.', 1)
            path = cls.work.joinpath(*name.split('.')).with_suffix('.java')
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(f'package {package};\n{source}')
        (cls.work / 'Export.java').write_text(HARNESS)
        limits.run(['javac', '--release', '11', '-nowarn', '-sourcepath', ROOT/'src/shared', '-implicit:none', '-d', cls.work, *sorted((ROOT/'src/settings').glob('K4*Facts.java')), ROOT/'src/settings/K4DeviceSchema.java', ROOT / 'src/settings/K4Report.java', *(ROOT/'src/settings').glob('K4Exits.java'), ROOT / 'src/settings/K4RuleIds.java', ROOT / 'src/settings/K4BootEvidence.java',
                        *cls.work.rglob('*.java')], check=True)

    def setUp(self):
        self.cache = self.work / self._testMethodName
        self.cache.mkdir()
        self.reports = self.cache / 'k4reports'

    def export(self, trace=TRACE, mode='ok'):
        return limits.run(['java', '-cp', self.work, PKG+'Export', self.cache, mode],
                              input=trace, capture_output=True, text=True, check=True).stdout

    def contents(self, trace=TRACE, mode='ok', accepted=True):
        name = self.export(trace, mode)
        self.assertRegex(name, r'^k4-[0-9a-f-]{36}\.zip$')
        path = self.reports / name
        self.assertEqual(path.stat().st_mode & 0o777, 0o600)
        self.assertFalse(list(self.reports.glob('*.part')))
        with zipfile.ZipFile(path) as z:
            self.assertIsNone(z.testzip())
            self.assertEqual(z.namelist(), ['what_happened.txt', 'summary.txt'] + (['systemui.txt'] if accepted else [])
                             + ([] if mode == 'partial' else ['boot.txt','state.txt'])
                             + ([] if mode == 'partial' else ['radio.txt'])
                             + ['anr.txt', 'paths.txt']
                             + ([] if mode in ('partial','missing','planted') else ['events.txt'] if mode == 'public' else ['events.txt','rules.txt'])
                             + (['events_previous.txt'] if mode == 'previous' else []))
            self.assertLess(path.stat().st_size, 20_000_000)
            for entry in z.namelist():
                self.assertNotIn(b'PRIVATE',z.read(entry))
            if mode == 'ok':
                self.assertEqual(z.read('radio.txt'), b'slot0_sim=active\n1\tcp_reset_refused errno=13\n')
                self.assertIn(b'radio=received\n', z.read('summary.txt'))
                self.assertEqual(z.read('anr.txt'), b'K4ANR v1\n[systemui]\nstatus=no_anr_in_24h\n')
            if mode == 'planted':
                self.assertEqual(z.read('radio.txt'), b'slot0_sim=active\n')
            if mode == 'partial':
                self.assertEqual(z.read('anr.txt'), b'K4ANR v1\nstatus=unavailable\n')
            if 'events.txt' in z.namelist():
                self.assertEqual(z.read('events.txt'), b'1\twifi\ton\tunknown\n')
                self.assertEqual(z.read('rules.txt'), b'2\twifi_loss\twarn\tunknown\n')
            if mode == 'previous':
                # The previous boot's persisted timeline stays a separate file with its own clock.
                self.assertEqual(z.read('events_previous.txt'), b'5\twifi_network\tdisconnected\tunknown\n')
                self.assertIn(b'events_previous=received\nevents_previous_boot_utc_minute=1700000040\n', z.read('summary.txt'))
                self.assertIn(b'events_previous_scope=last_recorded_boot\n', z.read('summary.txt'))
            elif mode == 'ok':
                self.assertNotIn(b'events_previous', z.read('summary.txt'))
            if accepted:
                self.assertEqual(z.read('systemui.txt').decode('ascii'), trace)
            text = z.read('summary.txt').decode('ascii')
            self.assertNotIn('private', text.lower().replace('the private cache', 'cache'))
            return text

    def test_device_contracts(self):
        self.assertEqual(self.export(mode='contracts'),'OK')

    def test_device_facts(self):
        for rev, loader, family, bit, count in [
            ('00','A528BXXU2CVH6','BXX','2','1'),
            ('01','A528BZTU5FWK4','BZT','5','2'),
            ('04','A528NKSSBGYK1','NKS','B','1')]:
            values = {'ro.boot.revision':{'01':'0x01','04':'000004'}.get(rev,rev),
                      'ro.csc.sales_code':'SEB','ro.omc.multi_csc':'OXM',
                      'ro.boot.a52sxq.k612vb':'1','ro.boot.a52sxq.susfs':'1',
                      'ro.build.expect.baseband':'A528BXXU5FWK4','ro.boot.bootloader':loader,
                      'gsm.version.baseband':loader,'ro.vendor.multisim.simslotcount':count,
                      'ro.multisim.simslotcount':count, 'persist.radio.multisim.config':'dsds' if count=='2' else 'ss'}
            report = self.fixture(values)
            for k,v in dict(board_revision=rev,bootloader=loader,bit=bit,
                            firmware_family=family,baseband=loader,modem_slots=count,
                            framework_slots=count,sim_mode=values['persist.radio.multisim.config'],
                            baseband_expected='A528BXXU5FWK4',csc='SEB',omc='OXM',
                            kernel_variant='6.12-susfs',dark_mode='on',navigation='gestures').items():
                self.assertIn('device.'+k+'='+v, report.splitlines())

    def fixture(self, values):
        props = ['-Dfixture.'+k+'='+v for k,v in values.items()]
        result = limits.run(['java',*props,'-cp',self.work,PKG+'Export',self.cache,'ok'],
                                input=TRACE,capture_output=True,text=True,check=True)
        check = limits.run([sys.executable,'-B',ROOT/'triage.py',self.reports/result.stdout],
                               capture_output=True,text=True)
        self.assertEqual(check.returncode,2)
        self.assertIn('Unknown fields excluded',check.stdout)
        with zipfile.ZipFile(self.reports/result.stdout) as z:
            for entry in z.namelist():
                for secret in (b'R5CFAKE1234',b'354123456789012',b'+15555550199',b'PRIVATE'):
                    self.assertNotIn(secret,z.read(entry))
            output = z.read('summary.txt').decode('ascii')
            self.assertEqual(len([s for s in output.splitlines() if s.startswith('device.')]),
                             len((ROOT/'device.tsv').read_text().splitlines()))
            return output

    def test_device_privacy(self):
        for secret in ('','R5CFAKE1234','354123456789012','+15555550199','SEB\nPRIVATE=1'):
            report = self.fixture(dict.fromkeys([
                'ro.serialno','ro.boot.serialno','ro.ril.oem.imei','line1.number','ro.boot.revision',
                'ro.boot.bootloader','ro.boot.em.model','ro.product.model','ro.csc.sales_code',
                'ro.boot.carrierid','ro.omc.multi_csc','gsm.version.baseband','ro.build.expect.baseband',
                'ro.csc.countryiso_code','ro.multisim.simslotcount','ro.vendor.multisim.simslotcount'],secret))
            for key in ('bootloader','bit','board_revision','baseband','csc','modem_slots'):
                self.assertIn('device.'+key+'=unknown',report.splitlines())

    def test_reset_export(self):
        for mode in ('reset','reset_user'):
            with zipfile.ZipFile(self.reports/self.export(mode=mode)) as z:
                self.assertIn(b'boot=received', z.read('summary.txt'))
                boot=z.read('boot.txt')
                self.assertIn(b'reset_raw=src=ap_health,rr=4,pon=0000000000000001,fault=0000000000000000',boot)
                self.assertIn(b'boot_history=1797711111:watchdog',boot)
                self.assertIn(b'pstore=unavailable',boot)

    def test_restart_prompt(self):
        for mode,expected in [('reset',True),('reset_user',False),('partial',False)]:
            run=limits.run(['java','-cp',self.work,PKG+'Export',self.cache,mode],
                               input=TRACE,capture_output=True,text=True,check=True)
            self.assertEqual('full Android bug report' in run.stderr, expected)
            if expected:
                self.assertIn('private information',run.stderr)
            with zipfile.ZipFile(self.reports/run.stdout) as z:
                self.assertNotIn(b'full Android bug report',z.read('summary.txt'))

    def test_counters(self):
        with zipfile.ZipFile(self.reports/self.export(mode='counters')) as z:
            self.assertIn(b'events_lost=41',z.read('summary.txt'))
            self.assertIn(b'rules_lost=17',z.read('summary.txt'))
            self.assertEqual(z.read('events.txt').splitlines(), [
                b'1\tairplane\ton\tunknown', b'2\toff_airplane\t1\tunknown', b'3\toff_subscriptions\t2\tunknown',b'4\toff_elapsed_ms\t60000\tunknown',b'5\toff_uptime_ms\t1000\tunknown',b'6\toff_suspend_ms\t59000\tunknown',b'7\toff_wifi_loss\t1\tunknown',b'8\toff_sim0_loss\t1\tunknown',b'9\toff_data_loss\t2\tunknown',b'10\tstandby_wifi\tbad\tunknown',b'11\tstandby\tok\tunknown',b'12\tdisplay\tbad\tunknown',b'13\ttouch_sensitivity\ton\tunknown'])

    def test_previous_boot(self):
        self.assertIn('events_previous=received', self.contents(mode='previous'))

    def test_bad_line_costs_only_that_line(self):
        name = self.export(mode='mixed')
        with zipfile.ZipFile(self.reports / name) as z:
            for entry in z.namelist():
                self.assertNotIn(b'491701234567', z.read(entry), entry)
            self.assertEqual(z.read('events.txt'), b'1\twifi\ton\tunknown\n3\tstandby_why\tcharging\tunknown\n')
            self.assertEqual(z.read('rules.txt'), b'2\twifi_loss\twarn\tunknown\n')
            self.assertEqual(z.read('events_previous.txt'), b'5\twifi_network\tdisconnected\tunknown\n')
            self.assertEqual(z.read('boot.txt'), b'boot_reason=watchdog\npstore=unavailable\n')
            self.assertEqual(z.read('radio.txt'), b'slot0_sim=active\n2\tcp_reset_refused errno=13\n')
            summary = z.read('summary.txt').decode('ascii').splitlines()
        for line in ('events=received', 'events_dropped=2', 'rules_dropped=1', 'events_previous_dropped=1',
                     'boot_dropped=1', 'radio_dropped=1'):
            self.assertIn(line, summary)
        self.assertFalse([line for line in summary if line.startswith('state_dropped')])
        with zipfile.ZipFile(self.reports / name) as z:
            state = z.read('state.txt').decode('ascii')
        # Rows are joined by '+'; the wake intervals follow the state.
        self.assertIn('kernel_wakelocks=tsp:5000:10+qrtr_ws:900:4\n', state)
        self.assertIn('wake_sources=available\nwake_1_count=tsp:1000:15+other:350:8\n', state)
        self.assertIn('media_rows_scope=all\nmedia_row_1=pending:0,owner:camera,file:ok\n', state)
        self.assertIn('fail_box=read\nfail_server_crash=24h:0,7d:0,ahead:0,newest:none\n', state)

    def test_planted(self):
        text = self.contents(mode='planted')
        # Every line refused: never the same as no events.
        self.assertIn("events=invalid", text)
        self.assertIn("events_dropped=1", text)
        self.assertIn("rules=invalid", text)
        self.assertIn("events_previous=invalid", text)
        self.assertIn("systemui=invalid", self.contents(TRACE.replace('kind=measure','ssid=PRIVATE'), accepted=False))

    def test_no_rule_check(self):
        # A public build has no rule check. That is not a failed reading.
        with zipfile.ZipFile(self.reports/self.export(mode='public')) as z:
            text = z.read('summary.txt').decode('ascii')
            self.assertNotIn('rules.txt', z.namelist())
        self.assertIn('\nrules_lost=lab_only\nrules=lab_only\n', text)

    def test_incident(self):
        with zipfile.ZipFile(self.reports/self.export(mode='saved')) as z:
            self.assertEqual(z.read('incident.txt'),TRACE.encode())
            self.assertIn(b'incident=snapshot_received',z.read('summary.txt'))

    def test_complete(self):
        text = self.contents()
        self.assertEqual(self.reports.stat().st_mode & 0o777, 0o700)
        for expected in ('systemui=snapshot_received', 'rom_commit=abcd1234-dirty', 'rom_release=9.3.223-degoogled',
                         'settings_exit_reasons='+','.join(['4@minute']*8), 'systemui_exit_reasons='+','.join(['4@minute']*8), 'language=ar', 'rtl=true', 'boot_count=3',
                         'font_scale=1.25', 'density_dpi=420', 'thermal_status=1', 'elapsed_seconds=123',
                         'power_saver=true', 'memory=available_mib=1024 total_mib=6144 low=false'):
            self.assertIn(expected, text.splitlines())

    def test_helper_exit_is_not_systemui(self):
        lines = self.contents(mode='split').splitlines()
        self.assertIn('systemui_exit_reasons=4@minute', lines)
        self.assertIn('systemui_helper_exit_reasons=edgelighting:3@minute', lines)

    def test_helper_exits_do_not_hide_an_older_main_exit(self):
        text = self.contents(mode='crowded')
        self.assertIn('systemui_exit_reasons=4@older', text.splitlines())
        self.assertIn('systemui_helper_exit_reasons=other:4@minute,'+','.join(['edgelighting:3@minute']*7), text.splitlines())
        self.assertNotIn('example.com', text)

    def test_ui_exit_query_denied(self):
        text = self.contents(mode='denied')
        self.assertIn('systemui_exit_reasons=unavailable', text)
        self.assertIn('settings_exit_reasons=4@minute', text)

    def test_partial(self):
        self.assertIn('systemui=missing', self.contents(mode='missing', accepted=False))
        text = self.contents(mode='partial', accepted=False)
        for expected in ('systemui=read_failed', 'rom_commit=unavailable', 'boot_count=unavailable',
                         'settings_exit_reasons=unavailable', 'language=ar'):
            self.assertIn(expected, text.splitlines())

    def test_empty_history(self):
        trace = 'K4TRACE v1\nactive=0 lost=0 events=0 gaps=0\nEND count=1\n'
        self.assertIn('systemui=incomplete_no_events', self.contents(trace))

    def test_invalid_framing(self):
        for trace in ('', TRACE[:-1], TRACE + 'PRIVATE\n', TRACE.replace('v1', 'v2'),
                      TRACE.replace('count=2', 'count=1'), TRACE.replace('events=1', 'events=1 events=2'),
                      TRACE.replace('events=1', 'x=0'), TRACE.replace('measure', '☃'), TRACE.replace('measure', 'A\x00B'),
                      TRACE.replace('measure', 'A\rB'), TRACE.replace('ms=123', 'no_value')):
            with self.subTest(trace=repr(trace[:60])):
                self.assertIn('systemui=invalid', self.contents(trace, accepted=False))

    def test_size_boundary(self):
        row = 'kind=row boxes=' + '1' * 7650 + '\n'
        exact = TRACE.replace('END count=2', row * 16 + 'END count=18')
        exact = exact.replace('boxes=', 'boxes=' + '1' * (120 * 1024 - len(exact)), 1)
        self.assertEqual(len(exact), 120 * 1024)
        self.contents(exact)
        self.assertIn('systemui=oversized', self.contents(exact.replace('123', '1234'), accepted=False))

    def test_bad_directory_and_interrupted_write(self):
        self.assertEqual(self.export(mode='interrupt'), 'IO_ERROR')
        self.assertEqual(list(self.reports.iterdir()), [])
        self.reports.rmdir()
        self.reports.symlink_to(self.work)
        self.assertEqual(self.export(), 'IO_ERROR')

    def test_clear_reports(self):
        self.assertEqual(self.export(mode='clear'), 'CLEARED')
        first = self.reports / self.export()
        previous = first.read_bytes()
        os.utime(first, (0, 0))
        self.assertEqual(self.export(mode='interruptAgain'), 'IO_ERROR')
        self.assertEqual(first.read_bytes(), previous)
        part = first.with_suffix('.part')
        part.touch()
        foreign = self.reports / 'foreign.zip'
        foreign.touch()
        self.assertEqual(self.export(mode='clear'), 'CLEARED')
        self.assertEqual(list(self.reports.iterdir()), [foreign])
        self.assertEqual(self.export(mode='clear'), 'CLEARED')

    def test_clear_handles_unexpected_directory(self):
        first = self.reports / self.export()
        first.unlink()
        first.mkdir()
        self.assertEqual(self.export(mode='clear'), 'IO_ERROR')
        self.assertTrue(first.is_dir())
        first.rmdir()
        self.assertEqual(self.export(mode='clear'), 'CLEARED')

    def test_clear_refuses_symlink_root(self):
        self.reports.symlink_to(self.work)
        self.assertEqual(self.export(mode='clear'), 'IO_ERROR')

    def test_prune_only_owned_reports(self):
        first = self.reports / self.export()
        os.utime(first, (0, 0))
        part = first.with_suffix('.part')
        part.touch()
        foreign = self.reports / 'foreign.zip'
        foreign.touch()
        os.utime(foreign, (0, 0))
        names = {self.export() for _ in range(6)}
        self.assertEqual(len(names), 6)
        self.assertTrue(foreign.exists())
        self.assertFalse(first.exists())
        self.assertFalse(part.exists())
        self.assertEqual(len(list(self.reports.glob('k4-*.zip'))), 4)


if __name__ == '__main__':
    # Keep unittest output off the child JVM diagnostic file descriptor.
    sys.stderr = sys.stdout
    unittest.main()
