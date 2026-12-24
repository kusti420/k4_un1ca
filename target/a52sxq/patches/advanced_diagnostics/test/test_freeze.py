"""Freeze snapshot: the collector (Settings) and the notification (SystemUI), real sources. Run under fair-run 1 1.

The dump lines follow a saved full bug report; names of third-party apps are invented."""
from pathlib import Path
import re
from limits import run, check_output
from tempfile import TemporaryDirectory
import test_words as words

ROOT = Path(__file__).resolve().parents[1]
CASES = {
    'input': '''Input Dispatcher State:
  DispatchFrozen: false
  FocusedApplications:
    displayId=0, name='ActivityRecord{1 u0 org.secret.chat/.Main t4}', dispatchingTimeout=10000ms
  FocusedWindows:
    displayId=0, name='recents_animation_input_consumer'
  Display: 0
    logicalSize=1080x2400
        transform (ROT_0) (IDENTITY)
    Windows:
      0: name=[Gesture Monitor] swipe-up, id=87, displayId=0, inputConfig=NOT_FOCUSABLE | TRUSTED_OVERLAY | SPY, alpha=1, touchableRegion=[-10800,-24000][10800,24000], pTouchableRegion=<empty>, ownerPid=1
      1: name=1d737c7 NavigationBar0, id=82, displayId=0, inputConfig=NOT_FOCUSABLE | TRUSTED_OVERLAY, alpha=1, touchableRegion=<empty>, pTouchableRegion=<empty>, ownerPid=1
      2: name=9dc454f StatusBar, id=83, displayId=0, inputConfig=NOT_FOCUSABLE | TRUSTED_OVERLAY, alpha=1, touchableRegion=[0,0][1080,88], pTouchableRegion=<empty>, ownerPid=1
          1.0000  0.0000  -0.0000
      3: name=abcdef1 SecretBubble, id=84, displayId=0, inputConfig=NOT_FOCUSABLE, alpha=1, touchableRegion=[0,0][1080,2400], pTouchableRegion=<empty>, ownerPid=2
      4: name=abcdef2 StatusBar, id=85, displayId=0, inputConfig=0x0, alpha=1, touchableRegion=[5,5][9,9], pTouchableRegion=<empty>, ownerPid=2
      5: name=92580f4 ActivityRecordInputSink org.secret.chat/.Main, id=3, displayId=0, inputConfig=NO_INPUT_CHANNEL | NOT_VISIBLE | NOT_FOCUSABLE | NOT_TOUCHABLE, alpha=1, touchableRegion=[0,0][1080,2400], pTouchableRegion=<empty>
      6: name=cb03a0b com.sec.android.app.launcher/com.android.quickstep.RecentsActivity, id=4, displayId=0, inputConfig=0x0, alpha=1, touchableRegion=[0,0][1080,2400], pTouchableRegion=<empty>
  Global Monitors: <none>
      7: name=1111111 NotificationShade, id=9, displayId=0, inputConfig=0x0, touchableRegion=[0,0][1080,2400], x
''',
    'window': '''  mCurrentFocus=null
  mCurrentFocus=Window{cb03a0b u0 org.secret.chat/org.secret.chat.Main}

  InputConsumers:
    name=recents_animation_input_consumer pid=4146 user=UserHandle{0}
    name=pip_input_consumer pid=4146 user=UserHandle{0}

  WindowInsetsStateController
''',
    'activities': '''Display #0 (activities from top to bottom):
    topResumedActivity=ActivityRecord{184419363 u0 com.sec.android.app.launcher/com.android.quickstep.RecentsActivity t480}
    Resumed: ActivityRecord{184419363 u0 org.secret.chat/.Main t481}
  ResumedActivity: ActivityRecord{184419363 u0 org.secret.chat/.Main t481}
''',
    'shell': '''    ShellTransitions
    Handlers (ordered by priority):
    Pending Transitions:
      none
    Ready-during-sync Transitions:
      none
    Tracks:
      Track #0
      active=null
      Track #1
      active=null
''',
}
EXPECTED = '''freeze_input_focus=recents_input
freeze_top1=statusbar_part_nofocus_overlay
freeze_top2=other_full_nofocus_window
freeze_top3=other_part_focus_window
freeze_top4=recents_full_focus_window
freeze_focus=other
freeze_consumers=recents_pip
freeze_resumed=recents_other
freeze_transition=idle
'''

COLLECTOR = r'''
package com.samsung.android.settings.extended.ui;
import java.io.File;
public class Check {
    public static void main(String[] a){
        K4Freeze.boxMillis=Long.parseLong(a[1]);
        System.out.print(K4Freeze.snapshot(new File(a[0])));
    }
}
'''

UI_STUBS = {
    'android.app.Notification': '''public String text; public Runnable tap;
        public static class BigTextStyle { public BigTextStyle bigText(String s){return this;} }
        public static class Action { public PendingIntent pi; public static class Builder {
            private final PendingIntent p; public Builder(Object i,String label,PendingIntent p){this.p=p;}
            public Action build(){Action a=new Action();a.pi=p;return a;} } }
        public static class Builder { private final Notification n=new Notification();
            public Builder(android.content.Context c,String channel){}
            public Builder setSmallIcon(int i){return this;} public Builder setContentTitle(String s){return this;}
            public Builder setContentText(String s){n.text=s;return this;}
            public Builder setStyle(BigTextStyle s){return this;} public Builder setOngoing(boolean b){return this;}
            public Builder setOnlyAlertOnce(boolean b){return this;} public Builder addAction(Action a){return this;}
            public Notification build(){return n;} }''',
    'android.app.NotificationChannel': '''public int importance; public boolean mute,still;
        public NotificationChannel(String i,String n,int importance){this.importance=importance;}
        public void setSound(android.net.Uri u,android.media.AudioAttributes a){mute=u==null;}
        public void enableVibration(boolean on){still=!on;}''',
    'android.app.NotificationManager': '''public static final int IMPORTANCE_LOW=2;
        public static final java.util.List<String> shown=java.util.Collections.synchronizedList(new java.util.ArrayList<>());
        public void createNotificationChannel(NotificationChannel c){
            if(c.importance!=IMPORTANCE_LOW||!c.mute||!c.still) throw new AssertionError("the notification must stay silent");}
        public void notify(int id,Notification n){shown.add(n.text);} public void cancel(int id){shown.add("cancel");}''',
    'android.net.Uri': '', 'android.media.AudioAttributes': '',
    'android.app.PendingIntent': '''public static final int FLAG_IMMUTABLE=1, FLAG_UPDATE_CURRENT=2;
        public static PendingIntent getBroadcast(android.content.Context c,int r,android.content.Intent i,int flags){
            if(flags!=3||!i.pkg.equals("com.android.systemui")) throw new AssertionError(); return new PendingIntent();}''',
    'android.content.BroadcastReceiver': 'public abstract class BroadcastReceiver { public abstract void onReceive(Context c,Intent i); }',
    'android.content.Intent': 'public String pkg; public Intent(String a){} public Intent setPackage(String p){pkg=p;return this;}',
    'android.content.IntentFilter': 'public IntentFilter(String a){}',
    'android.content.ContentProviderClient': '''public static String answer;
        public android.os.Bundle call(String m,String a,android.os.Bundle e) throws android.os.RemoteException {
            if(!m.equals("freeze")) throw new AssertionError(m);
            if(answer==null) throw new android.os.RemoteException();
            android.os.Bundle b=new android.os.Bundle(); b.value=answer; return b;}
        public void close(){}''',
    'android.content.ContentResolver': '''public ContentProviderClient acquireUnstableContentProviderClient(String a){
        if(!a.equals("com.android.settings.k4radio")) throw new AssertionError(a); return new ContentProviderClient();}''',
    'android.content.Context': '''public static final int RECEIVER_NOT_EXPORTED=4;
        public static BroadcastReceiver receiver; public static int registered; public static String language="en";
        public android.content.res.Resources getResources(){return new android.content.res.Resources();}
        public <T> T getSystemService(Class<T> k){return k.cast(new android.app.NotificationManager());}
        public Intent registerReceiver(BroadcastReceiver r,IntentFilter f,int flags){
            if(flags!=RECEIVER_NOT_EXPORTED) throw new AssertionError(); receiver=r; registered++; return null;}
        public String getPackageName(){return "com.android.systemui";}
        public ContentResolver getContentResolver(){return new ContentResolver();}''',
    'android.content.res.Resources': '''public Configuration getConfiguration(){return new Configuration();}''',
    'android.content.res.Configuration': '''public android.os.LocaleList getLocales(){return new android.os.LocaleList();}''',
    'android.os.LocaleList': '''public java.util.Locale get(int i){return new java.util.Locale(android.content.Context.language);}''',
    'android.os.Bundle': 'public String value; public String getString(String k){return k.equals("freeze")?value:null;}',
    'android.os.RemoteException': 'public class RemoteException extends Exception {}',
    'android.R': 'public final class R { public static final class drawable { public static final int ic_menu_save=1; } }',
    'com.android.systemui.k4.K4RadioCall': 'class K4RadioCall { static final String AUTHORITY="com.android.settings.k4radio"; }',
    'com.android.systemui.k4.K4Events': '''class K4Events {
        static volatile boolean on; static final StringBuffer saved=new StringBuffer();
        static boolean recording(){return on;}
        static void freeze(String lines,java.util.function.Consumer<Boolean> stored){
            saved.append(lines); if(stored!=null) stored.accept(true);} }''',
}

UI_CHECK = r'''
package com.android.systemui.k4;
import android.app.NotificationManager;
import android.content.ContentProviderClient;
import android.content.Context;
public class Check {
    static void expect(boolean ok,Object why){if(!ok)throw new AssertionError(String.valueOf(why));}
    static void tap() throws Exception {
        Context.receiver.onReceive(new Context(),null);
        for(Thread t:Thread.getAllStackTraces().keySet()) if(t.getName().equals("k4-freeze")) t.join(10000);
    }
    public static void main(String[] a) throws Exception {
        K4Freeze.closeMillis=10;
        Context c=new Context();
        K4Events.on=true;
        K4Freeze.show(c,true); K4Freeze.show(c,true);
        expect(Context.registered==1,"registered "+Context.registered);
        expect(K4Events.saved.length()==0,"collected without a tap");
        ContentProviderClient.answer="freeze_focus=shade\n";
        tap();
        expect(K4Events.saved.toString().equals("freeze=requested\nfreeze_focus=shade\nfreeze=saved\n"),K4Events.saved);
        expect(NotificationManager.shown.get(NotificationManager.shown.size()-1).startsWith("Snapshot saved"),NotificationManager.shown);
        K4Events.saved.setLength(0);
        ContentProviderClient.answer=null;
        Context.language="de";
        tap();
        expect(K4Events.saved.toString().equals("freeze=requested\nfreeze=failed\n"),K4Events.saved);
        expect(NotificationManager.shown.get(NotificationManager.shown.size()-1).startsWith("Konnte nicht"),NotificationManager.shown);
        K4Events.on=false; K4Events.saved.setLength(0);
        K4Freeze.show(c,false);
        expect(NotificationManager.shown.get(NotificationManager.shown.size()-1).equals("cancel"),NotificationManager.shown);
        tap();
        expect(K4Events.saved.length()==0,"collected while the recorder is off");
    }
}
'''


def build(tmp, stubs, check, real):
    tmp.mkdir()
    sources = []
    for name, body in stubs.items():
        package, simple = name.rsplit('.', 1)
        path = tmp/'src'/Path(*package.split('.'))/(simple+'.java')
        path.parent.mkdir(parents=True, exist_ok=True)
        whole = body.startswith(('class ', 'public abstract', 'public final', 'public class'))
        extra = ' implements AutoCloseable' if simple == 'ContentProviderClient' else ''
        path.write_text(f'package {package};\n' + (body if whole else f'public class {simple}{extra} {{\n{body}\n}}') + '\n')
        sources.append(str(path))
    (tmp/'Check.java').write_text(check)
    run(['javac', '--release', '11', '-d', str(tmp/'out'), *sources, str(tmp/'Check.java'), str(real)], check=True)


def main():
    with TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        build(tmp/'s', {}, COLLECTOR, ROOT/'src/settings/K4Freeze.java')
        tool = tmp/'root/system/bin/dumpsys'
        tool.parent.mkdir(parents=True)
        for name, text in CASES.items():
            (tmp/'root'/name).write_text(text)
        script = ('#!/bin/sh\ncd "${0%/system/bin/dumpsys}" || exit 1\ncase "$*" in "-t 3 input") cat input;; '
                  '"-t 3 window displays") cat window;; "-t 3 activity activities") cat activities;; '
                  '"-t 3 activity service com.android.systemui/.SystemUIService WMShell") cat shell;; *) exit 2;; esac\n')

        def snapshot(body=script, box=5000):
            tool.write_text(body)
            tool.chmod(0o755)
            text = check_output(['java', '-cp', str(tmp/'s/out'), 'com.samsung.android.settings.extended.ui.Check',
                                 str(tmp/'root'), str(box)], text=True)
            for private in ('secret', 'Secret', 'com.'):
                assert private not in text, text
            return text

        text = snapshot()
        assert text == EXPECTED, text
        outputs = {text}
        (tmp/'root/shell').write_text(CASES['shell'].replace('active=null\n      Track #1', 'active=T{RECENTS}\n      Track #1'))
        assert 'freeze_transition=running\n' in snapshot()
        (tmp/'root/shell').write_text('    ShellTransitions\n    a newer format\n')
        assert 'freeze_transition=unavailable\n' in snapshot()
        # Another way to print the record's hash still reads; a line we cannot read is not "none".
        (tmp/'root/activities').write_text(CASES['activities'].replace('184419363', 'afe0b23'))
        assert 'freeze_resumed=recents_other\n' in snapshot()
        (tmp/'root/activities').write_text(CASES['activities'].replace('ActivityRecord{', 'Record<'))
        assert 'freeze_resumed=unavailable\n' in snapshot()
        (tmp/'root/activities').write_text('Display #0 (activities from top to bottom):\n    topResumedActivity=null\n')
        assert 'freeze_resumed=none\n' in snapshot()
        (tmp/'root/activities').write_text(CASES['activities'])
        for broken, box in (('#!/bin/sh\nexit 1\n', 5000), ('#!/bin/sh\nexec sleep 30\n', 200),
                            (script.replace('case', 'echo "*** SERVICE DUMP TIMEOUT EXPIRED ***"; case'), 5000)):
            text = snapshot(broken, box)
            assert text == ''.join(f'freeze_{k}=unavailable\n' for k in
                                   ('input_focus', 'top', 'focus', 'consumers', 'resumed', 'transition')), text
            outputs.add(text)

        # Every word the collector wrote passes the Settings export and the PC reader.
        lines = sorted({'1\t' + line.replace('=', '\t') + '\tunknown' for text in outputs for line in text.splitlines()}
                       | {'1\tfreeze\t' + word + '\tunknown' for word in ('requested', 'saved', 'failed')}
                       | {'1\tfreeze_top_more\tyes\tunknown'})
        kept = set(words.export_filter(lines))
        for line in lines:
            _, key, value, _ = line.split('\t')
            assert line in kept, 'export drops ' + line
            assert not words.reader_refuses(key, value), 'reader refuses ' + line
        bad = '1\tfreeze_focus\torg_secret_chat\tunknown'
        assert bad not in words.export_filter([bad, lines[0]]), 'export keeps an unlisted word'

        build(tmp/'u', UI_STUBS, UI_CHECK, ROOT/'src/ui/K4Freeze.java')
        run(['java', '-cp', str(tmp/'u/out'), 'com.android.systemui.k4.Check'], check=True)
    print('freeze snapshot ok')


if __name__ == '__main__':
    main()
