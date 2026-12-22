"""Offline K4Audio replay. No framework IPC, identifiers, audio or device operations."""
import hashlib
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
PKG = 'com.android.systemui.k4'
STUBS = {
    PKG+'.K4Network':'class K4Network {public interface Sink {void event(String k,String v);}}',
    'android.util.Log':'''public class Log {
 public static int warnings;
 public static int w(String k,String s){
   if(!k.equals("K4Audio")||!(s.equals("Event delivery failed")||s.equals("Listener cleanup failed")))
      throw new AssertionError("unexpected log");
   return ++warnings;
 }
}''',
    'android.content.BroadcastReceiver':'public abstract class BroadcastReceiver {public abstract void onReceive(Context c,Intent i);}',
    'android.content.Intent':'public class Intent {String a; public Intent(String a){this.a=a;} public String getAction(){return a;}}',
    'android.content.IntentFilter':'public class IntentFilter {String a; public IntentFilter(String a){this.a=a;}}',
    'android.content.Context':'''import android.media.AudioManager;
public class Context {
 public static final int RECEIVER_NOT_EXPORTED=4;
 public AudioManager m=new AudioManager();
 public BroadcastReceiver receiver;
 public int unreg;
 public <T> T getSystemService(Class<T> t){return t.cast(m);}
 public java.util.concurrent.Executor getMainExecutor(){return Runnable::run;}
 public Intent registerReceiver(BroadcastReceiver r,IntentFilter f,int flags){
   if(flags!=4||receiver!=null||!"mute".equals(f.a))throw new AssertionError();
   if(m.fail==3)throw new SecurityException();
   receiver=r;return null;
 }
 public void unregisterReceiver(BroadcastReceiver r){
   if(receiver!=r)throw new AssertionError();
   unreg++;receiver=null;
 }
}''',
    'android.media.AudioDeviceInfo':'''public class AudioDeviceInfo {
 public static final int TYPE_UNKNOWN=0, TYPE_BUILTIN_EARPIECE=1, TYPE_BUILTIN_SPEAKER=2,
 TYPE_BUILTIN_SPEAKER_SAFE=24, TYPE_WIRED_HEADSET=3, TYPE_WIRED_HEADPHONES=4,
 TYPE_BLUETOOTH_SCO=7, TYPE_BLUETOOTH_A2DP=8, TYPE_BLE_HEADSET=26, TYPE_BLE_SPEAKER=27,
 TYPE_HEARING_AID=23, TYPE_USB_DEVICE=11, TYPE_USB_HEADSET=22, TYPE_USB_ACCESSORY=12;
 int type; public AudioDeviceInfo(int t){type=t;}
 public int getType(){return type;}
 public String toString(){throw new AssertionError("raw device");}
}''',
    'android.media.AudioManager':'''import java.util.concurrent.Executor;
public class AudioManager {
 public static final int MODE_NORMAL=0,MODE_RINGTONE=1,MODE_IN_CALL=2,MODE_IN_COMMUNICATION=3;
 public static final String ACTION_MICROPHONE_MUTE_CHANGED="mute";
 public interface OnModeChangedListener {void onModeChanged(int value);}
 public interface OnCommunicationDeviceChangedListener {void onCommunicationDeviceChanged(AudioDeviceInfo d);}
 public OnModeChangedListener mode;
 public OnCommunicationDeviceChangedListener route;
 public int fail,reads,removed,current=1;
 public boolean muted,broken,throwRemove;
 public AudioDeviceInfo device=new AudioDeviceInfo(1);
 public int getMode(){reads++;if(broken)throw new SecurityException();return current;}
 public AudioDeviceInfo getCommunicationDevice(){reads++;if(broken)throw new NoSuchMethodError();return device;}
 public boolean isMicrophoneMute(){reads++;if(broken)throw new SecurityException();return muted;}
 public void addOnModeChangedListener(Executor e,OnModeChangedListener l){
    if(mode!=null)throw new AssertionError();
    if(fail==1)throw new NoSuchMethodError(); mode=l;
 }
 public void addOnCommunicationDeviceChangedListener(Executor e,OnCommunicationDeviceChangedListener l){
    if(route!=null)throw new AssertionError();
    if(fail==2)throw new SecurityException(); route=l;
 }
 public void removeOnModeChangedListener(OnModeChangedListener l){
    if(mode!=l)throw new AssertionError();
    mode=null;removed++;if(throwRemove)throw new SecurityException();
 }
 public void removeOnCommunicationDeviceChangedListener(OnCommunicationDeviceChangedListener l){
    if(route!=l)throw new AssertionError();
    route=null;removed++;
 }
}'''
}
TRIAL = '''package com.android.systemui.k4;
import android.content.*;
import android.media.*;
import android.util.Log;
import java.util.*;
class AudioTrial {
 static int checks;
 static void check(boolean ok){checks++;if(!ok)throw new AssertionError("check "+checks);}
 Context c=new Context();
 AudioManager m=c.m;
 List<String> events=new ArrayList<>();
 String reject="";
 K4Audio a=new K4Audio(c,(key,value)->{
   if(key.equals(reject)||reject.equals("all"))throw new SecurityException();
   events.add(key+"="+value);
 });
 void expect(String... wanted){check(events.equals(Arrays.asList(wanted)));events.clear();}
 void fire(){c.receiver.onReceive(c,new Intent("mute"));}
 void lifecycle(){
   a.phase("ringing");a.open();a.open();
   var mode=m.mode;var route=m.route;var mute=c.receiver;
   mode.onModeChanged(3);route.onCommunicationDeviceChanged(null);fire();
   check(m.reads==0);expect();
   a.phase("ringing");expect("audio_mode=ringtone","comm_route=earpiece","mic_mute=off");
   a.phase("ringing");check(m.reads==3);
   m.current=2;m.device=new AudioDeviceInfo(2);
   a.phase("offhook");expect("audio_mode=call","comm_route=speaker");
   mode.onModeChanged(3);mode.onModeChanged(3);expect("audio_mode=communication");
   route.onCommunicationDeviceChanged(null);expect("comm_route=none");
   int reads=m.reads;m.muted=true;
   mute.onReceive(c,null);mute.onReceive(c,new Intent("unexpected"));check(m.reads==reads);
   fire();fire();expect("mic_mute=on");
   a.phase("unknown");expect("audio_gap=unknown");
   reads=m.reads;fire();mode.onModeChanged(0);route.onCommunicationDeviceChanged(null);
   check(m.reads==reads);expect();
   a.phase("offhook");expect("audio_mode=call","comm_route=speaker","mic_mute=on");
   a.phase("idle");fire();expect();
   a.phase("offhook");expect("audio_mode=call","comm_route=speaker","mic_mute=on");
   m.throwRemove=true;
   int prior=Log.warnings;
   a.close();a.close();check(m.removed==2&&c.unreg==1&&Log.warnings==prior+1);
   a.open();a.phase("offhook");expect("audio_mode=call","comm_route=speaker","mic_mute=on");
   reads=m.reads;m.muted=false;mode.onModeChanged(0);route.onCommunicationDeviceChanged(null);mute.onReceive(c,new Intent("mute"));
   check(m.reads==reads);expect();fire();expect("mic_mute=off");a.close();
 }
 void failure(int f){
   m.fail=f;a.open();a.phase("offhook");
   expect("audio_gap=unknown","audio_mode=ringtone","comm_route=earpiece","mic_mute=off");
   check((m.mode==null)==(f==1)&&(m.route==null)==(f==2)&&(c.receiver==null)==(f==3));
   a.close();check(m.removed+c.unreg==2);
 }
 void unavailable(boolean missing){
   if(missing)c.m=null;else m.broken=true;
   a.open();a.phase("ringing");
   if(missing)expect("audio_gap=unknown","audio_mode=unknown","comm_route=unknown","mic_mute=unknown");
   else expect("audio_mode=unknown","audio_gap=unknown","comm_route=unknown","mic_mute=unknown");
   a.close();
 }
 void delivery(){
   a.open();reject="audio_mode";a.phase("offhook");
   expect("audio_gap=dropped","comm_route=earpiece","mic_mute=off");
   reject="";m.mode.onModeChanged(1);expect("audio_mode=ringtone");
   a.phase("idle");reject="all";int n=Log.warnings;a.phase("ringing");check(Log.warnings>n);expect();a.close();
 }
 void mappings(){
   a.open();a.phase("offhook");expect("audio_mode=ringtone","comm_route=earpiece","mic_mute=off");
   for(int t:new int[]{7,8,26,27,23,11,12,22,3,4,2,24,1,99}){
     m.route.onCommunicationDeviceChanged(null);expect("comm_route=none");
     m.route.onCommunicationDeviceChanged(new AudioDeviceInfo(t));
     expect("comm_route="+(Set.of(7,8,26,27,23).contains(t)?"bluetooth":Set.of(11,12,22).contains(t)?"usb":
       t==3||t==4?"wired":t==2||t==24?"speaker":t==1?"earpiece":"other"));
   }
   m.route.onCommunicationDeviceChanged(new AudioDeviceInfo(0));expect("comm_route=unknown","audio_gap=unknown");
   m.mode.onModeChanged(0);m.mode.onModeChanged(99);m.mode.onModeChanged(-1);
   expect("audio_mode=normal","audio_mode=other","audio_mode=unknown");a.close();
 }
 public static void main(String[] args){
    new AudioTrial().lifecycle();
    for(int i=1;i<=3;i++)new AudioTrial().failure(i);
    new AudioTrial().unavailable(false);new AudioTrial().unavailable(true);
    new AudioTrial().delivery();new AudioTrial().mappings();
    System.out.println("K4Audio host checks "+checks);
 }
}
'''


def check(src, mutations):
    original = src.read_bytes()
    print('K4Audio sha256', hashlib.sha256(original).hexdigest(), flush=True)
    with tempfile.TemporaryDirectory(dir=HERE) as folder:
        root = Path(folder)
        for name, body in STUBS.items():
            dest = root / (name.replace('.', '/') + '.java')
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_text('package ' + name.rsplit('.', 1)[0] + ';\n' + body)
        (root / 'AudioTrial.java').write_text(TRIAL)
        file = root / 'K4Audio.java'
        file.write_bytes(original)
        compiler = ['javac', '-J-XX:ActiveProcessorCount=1', '-J-Xmx192m', '--release', '11',
                    '-proc:none', '-d', root, '-cp', root]
        subprocess.run([*compiler, *root.rglob('*.java')], cwd=root, check=True)
        cmd = ['java', '-XX:ActiveProcessorCount=1', '-Xmx96m', '-cp', root, PKG+'.AudioTrial']
        subprocess.run(cmd, cwd=root, check=True)
        if mutations:
            for name, before, after in [
                ('stale callbacks', 'current == this && active != null', 'active != null'),
                ('silent gap', 'if (UNKNOWN.equals(value)) emit("audio_gap", UNKNOWN);', ''),
                ('mute filter', 'intent != null && AudioManager.ACTION_MICROPHONE_MUTE_CHANGED',
                 'intent != null && !AudioManager.ACTION_MICROPHONE_MUTE_CHANGED')
            ]:
                text = original.decode()
                if text.count(before) != 1:
                    raise RuntimeError('mutation anchor changed for ' + name)
                file.write_text(text.replace(before, after))
                subprocess.run([*compiler, file], cwd=root, check=True)
                result = subprocess.run(cmd, cwd=root, capture_output=True, text=True)
                if not result.returncode or 'java.lang.AssertionError: check ' not in result.stderr:
                    raise RuntimeError('expected failed check for ' + name + '\n' + result.stderr)
                print('Detected', name, result.stderr.splitlines()[0])
    if src.read_bytes() != original:
        raise RuntimeError('K4Audio changed during test')


if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source', nargs='?', type=Path, default=HERE.parent/'src/ui/K4Audio.java')
    parser.add_argument('--mutations', action='store_true')
    args = parser.parse_args()
    check(args.source, args.mutations)
