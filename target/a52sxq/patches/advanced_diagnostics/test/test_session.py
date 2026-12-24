"""Host IPC stand-ins, real recorder callbacks and Settings ZIP. Run python3 -B test/test_session.py."""
import limits
import os
from pathlib import Path
import subprocess
import tempfile
from unittest.mock import patch
import zipfile

import test_activity as activity
import test_events as events
import test_report as report
import test_watch as watch

ROOT = Path(__file__).resolve().parents[1]
PKG = watch.PACKAGE + '.'
MODES = ('owner', 'switch', 'managed', 'stop', 'unknown', 'denied', 'restart', 'calls')


def stubs():
    sources = events.STUBS.copy()
    sources[PKG+'K4Freeze'] = 'final class K4Freeze{static void show(android.content.Context c,boolean on){}}'
    for name, body in watch.STUBS.items():
        if name in (PKG+'K4Network', 'android.os.Handler'):
            continue
        if name == 'android.content.Context':
            prefs = 'public SharedPreferences prefs'
            body += 'public static final int MODE_PRIVATE=0;' + prefs + sources[name].split(prefs)[1].rsplit('}',1)[0]
        if name == 'android.provider.Settings':
            body += sources[name].split('{',1)[1].rsplit('}',1)[0]
        sources[name] = 'public class ' + name.split('.')[-1] + '{' + body + '}'
    handler = sources['android.os.Handler']
    for old, new in [('if(ms!=20)throw new AssertionError();',''),
                     ('void postDelayed','boolean postDelayed'),
                     ('alarm=r;}','alarm=r;return true;}')]:
        assert handler.count(old) == 1, old
        handler = handler.replace(old,new)
    sources['android.os.Handler'] = handler
    mock = sources[PKG+'Mock']
    sources[PKG+'Mock'] = (mock[:mock.index('class K4Catalog')] +
                           mock[mock.index('class K4Network'):mock.index('class K4Watch')] +
                           mock[mock.index('class K4Trace'):mock.index('class Check')])
    sources['android.os.Binder'] = '''public class Binder {
        public static int uid=1000;
        public static int getCallingUid(){return uid;}
        public static long clearCallingIdentity(){return 1;}
        public static void restoreCallingIdentity(long token){}
    }'''
    for name in ('android.content.ContentValues','android.database.Cursor','android.net.Uri'):
        sources[name] = 'public class '+name.split('.')[-1]+'{}'
    sources['android.content.ContentProvider'] = '''
        import android.database.Cursor;
        import android.net.Uri;
        import android.os.Bundle;
        public abstract class ContentProvider {
            Context c=new Context();
            public String pkg="com.android.settings";
            public Context getContext(){return c;}
            public String getCallingPackage(){return pkg;}
            public abstract boolean onCreate();
            public abstract Bundle call(String method,String arg,Bundle extras);
            public abstract Cursor query(Uri uri,String[] p,String s,String[] a,String o);
            public abstract String getType(Uri uri);
            public abstract Uri insert(Uri uri,ContentValues v);
            public abstract int update(Uri uri,ContentValues v,String s,String[] a);
            public abstract int delete(Uri uri,String s,String[] a);
        }'''
    return sources


def collect(folder):
    for name, body in stubs().items():
        package, cls = name.rsplit('.',1)
        (folder/(cls+'.java')).write_text(f'package {package};\n{body}')
    classes = ('Watch','Events','Diagnostics','Baseline','Catalog','Rules','Persist','Moments')
    limits.run(['javac','--release','11','-sourcepath',ROOT/'src/shared','-implicit:none','-d',folder,*folder.glob('*.java'),
                    ROOT/'test/SessionProbe.java',
                    *[ROOT/'src/ui'/('K4'+name+'.java') for name in classes]], check=True, timeout=30)
    samples = {}
    for mode in MODES:
        limits.run(['java','-ea','-cp',folder,PKG+'SessionProbe',mode],cwd=folder,
                       check=True,timeout=15)
        samples[mode] = (folder/(mode+'.txt')).read_text()
    assert len(set(samples.values())) == len(MODES), 'unresolved session boundary'
    return samples


def check_calls(recorded):
    # Synthetic event ingestion only. No listener delivery or audibility claim.
    keys = {'call_phase','audio_mode','mic_mute','comm_route','audio_gap','call','screen'}
    observed = []
    for line in recorded.splitlines():
        time, key, value, origin = line.split('\t')
        if key in keys and 200 <= int(time) <= 250:
            assert origin == 'unknown'
            observed.append((int(time),key,value))
    assert observed == [
        (200,'call_phase','ringing'), (200,'call','active'), (200,'audio_mode','ringtone'),
        (210,'call_phase','offhook'), (210,'audio_mode','call'), (210,'comm_route','earpiece'),
        (210,'mic_mute','on'), (220,'screen','off'), (230,'comm_route','none'), (240,'screen','on'),
        (240,'audio_gap','dropped'), (240,'mic_mute','off'), (240,'comm_route','speaker'),
        (250,'call_phase','idle'), (250,'call','idle'), (250,'audio_mode','normal'),
        (250,'comm_route','none'),
    ], observed


def invalid_calls(text):
    fields = [('call_phase','ringing','active'), ('audio_mode','call','on'),
              ('mic_mute','off','idle'), ('comm_route','wired','ringtone'),
              ('audio_gap','dropped','offhook')]
    for field, good, wrong in fields:
        for key, value, owner in [
            (field,wrong,'unknown'), (field,'1','unknown'), (field,'1012345','unknown'),
            ('off_'+field,'1','unknown'), (field,'PRIVATE','unknown'),
            *((field,good,tag) for tag in ('user','settings','samsung','patch','system')),
        ]:
            yield f'{key}={value}/{owner}', text + f'333\t{key}\t{value}\t{owner}\n'


def exports(samples):
    key = 'android.os.Bundle'
    marker = 'public String getString(String key) {'
    assert report.STUBS[key].count(marker) == 1
    bundle = report.STUBS[key].replace(marker,marker+'''
        if ("events".equals(key)) return System.getenv("SESSION_EVENTS");''')
    with patch.dict(report.STUBS, {key:bundle}):
        try:
            report.Report.setUpClass()
            case = report.Report()
            case.setUp()
            invalid = dict(invalid_calls(samples['calls']))
            assert len(invalid) == 50
            for field, wrong in [('owner_foreground','active'), ('camera_other','on'), ('user_switch','unknown')]:
                for key, value in [(field,wrong), (field,'1'), (field,'1012345'), ('off_'+field,'1')]:
                    invalid[key+'='+value] = samples['switch'] + f'333\t{key}\t{value}\tunknown\n'
            invalid['attributed'] = samples['switch'] + '333\towner_foreground\ton\tuser\n'
            invalid['private'] = samples['switch'] + '333\tcamera_other\tPRIVATE\tunknown\n'
            for value, owner in [('active','unknown'), ('1','unknown'), ('PRIVATE','unknown'),
                                 *(('on',who) for who in ('user','settings','samsung','patch','system'))]:
                invalid['window-'+value+owner] = samples['calls'] + f'333\tcall_window\t{value}\t{owner}\n'
            invalid['off_call_window'] = samples['calls'] + '333\toff_call_window\t1\tunknown\n'
            for mode, text in {**samples, **invalid}.items():
                with patch.dict(os.environ, {'SESSION_EVENTS':text}):
                    path = case.reports/case.export()
                with zipfile.ZipFile(path) as archive:
                    assert archive.testzip() is None
                    names = archive.namelist()
                    assert len(names) == len(set(names))
                    if mode in invalid:
                        # Only the planted last line is refused; the timeline before it stays.
                        kept = text[:text.rstrip('\n').rindex('\n') + 1]
                        assert archive.read('events.txt').decode() == kept, mode
                        assert 'events_dropped=1' in archive.read('summary.txt').decode().splitlines(), mode
                    else:
                        recorded = archive.read('events.txt').decode()
                        assert recorded == text, mode
                        if mode == 'calls':
                            check_calls(recorded)
                        if mode == 'restart':
                            assert '111\towner_foreground\toff\tunknown\n' in recorded
                            assert '\tuser_switch\t' not in recorded
                    for name in names:
                        payload = name.encode() + archive.read(name)
                        for token in (b'PRIVATE',b'OWNER_NEW',b'1012345',b'1112345',b'1001000'):
                            assert token not in payload, (mode,name)
        finally:
            report.Report.doClassCleanups()


def controls():
    key = activity.PACKAGE+'.Exercise'
    marker = 'expect(field("capture")==null,"secondary user");'
    assert activity.STUBS[key].count(marker) == 1
    assert activity.STUBS[key].count('uid=101000') == 1
    body = activity.STUBS[key].replace(marker,marker+'''
        expect(field("share")==null && field("clear")==null && field("status")==null,"secondary controls");
    ''').replace('uid=101000','uid=1001000')
    with patch.dict(activity.STUBS,{key:body}):
        activity.run(ROOT)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Session assertions disabled')
    with tempfile.TemporaryDirectory() as work:
        exports(collect(Path(work)))
    controls()
    print('K4 sessions: eight recorder modes, ZIP round trips, 64 invalid streams and secondary controls passed')
