"""Host test of the export's media collector (K4Media), real source against stubs. Run under fair-run 1 1."""
from pathlib import Path
from limits import run
from tempfile import TemporaryDirectory

PKG = 'com.samsung.android.settings.extended.ui.'
STUBS = {
    'android.net.Uri': 'public final String s; public Uri(String s){this.s=s;}',
    'android.content.ContentUris': '''public static android.net.Uri withAppendedId(android.net.Uri u,long id){
        return new android.net.Uri(u.s+"/"+id);}''',
    'android.provider.MediaStore': '''
        public static final String QUERY_ARG_MATCH_PENDING="pend", QUERY_ARG_MATCH_TRASHED="trash";
        public static final int MATCH_INCLUDE=1;
        public static class Files { public static android.net.Uri getContentUri(String v){return new android.net.Uri(v);} }''',
    'android.os.Bundle': '''public final java.util.Map<String,Object> m=new java.util.HashMap<>();
        public void putInt(String k,int v){m.put(k,v);} public void putString(String k,String v){m.put(k,v);}''',
    'android.os.CancellationSignal': 'public static volatile boolean cancelled; public void cancel(){cancelled=true;}',
    'android.database.Cursor': '''public interface Cursor extends AutoCloseable {
        boolean moveToNext(); boolean isNull(int c); long getLong(int c); int getInt(int c); String getString(int c); void close();''',
    'android.os.ParcelFileDescriptor': '''public final long size; public ParcelFileDescriptor(long s){size=s;}
        public long getStatSize(){return size;} public void close(){}''',
    'android.content.ContentProviderClient': '''
        public static Object[][] rows; public static String failure=""; public static int opened, closed;
        public android.database.Cursor query(android.net.Uri u,String[] p,android.os.Bundle a,android.os.CancellationSignal s)
                throws Exception {
            if(!u.s.equals("external")||a.m.get("pend")!=Integer.valueOf(1)||a.m.get("trash")!=Integer.valueOf(1)
                    ||!a.m.get("android:query-arg-sql-selection").equals("media_type IN (1,3)")
                    ||!a.m.get("android:query-arg-sql-sort-order").toString().startsWith("date_added DESC")
                    ||a.m.get("android:query-arg-limit")!=Integer.valueOf(10)
                    ||!String.join(",",p).equals("_id,is_pending,is_trashed,date_added,_size,relative_path,owner_package_name"))
                throw new AssertionError(a.m);
            if(failure.equals("query")) throw new SecurityException("PRIVATE holiday.jpg");
            if(failure.equals("null")) return null;
            if(failure.equals("hang")) Thread.sleep(60000);
            return new android.database.Cursor(){
                int i=-1;
                public boolean moveToNext(){return ++i<rows.length;}
                public boolean isNull(int c){return rows[i][c]==null;}
                public long getLong(int c){return ((Number)rows[i][c]).longValue();}
                public int getInt(int c){return ((Number)rows[i][c]).intValue();}
                public String getString(int c){return (String)rows[i][c];}
                public void close(){}
            };
        }
        public android.os.ParcelFileDescriptor openFile(android.net.Uri u,String mode) throws java.io.FileNotFoundException {
            if(!mode.equals("r")) throw new AssertionError(mode);
            switch((int)(Long.parseLong(u.s.substring(u.s.indexOf('/')+1))%5)) {
                case 1: return new android.os.ParcelFileDescriptor(0);
                case 2: throw new java.io.FileNotFoundException("open failed: ENOENT /storage/PRIVATE");
                case 3: throw new java.io.FileNotFoundException("PRIVATE denied");
                case 4: throw new IllegalStateException("PRIVATE");
                default: return new android.os.ParcelFileDescriptor(5);
            }
        }
        public void close(){closed++;}''',
    'android.content.ContentResolver': '''public android.content.ContentProviderClient
        acquireUnstableContentProviderClient(android.net.Uri u){
            return android.content.ContentProviderClient.failure.equals("noclient")
                ? null : new android.content.ContentProviderClient();}''',
    'android.content.Context': '''public boolean denied;
        public ContentResolver getContentResolver(){return new ContentResolver();}
        public <T> T getSystemService(Class<T> k){
            if(denied) throw new SecurityException("PRIVATE");
            return k.cast(k==android.app.ActivityManager.class
                ? (Object)new android.app.ActivityManager() : new android.os.storage.StorageManager());}''',
    'android.app.ApplicationExitInfo': '''
        public static final int REASON_CRASH=4, REASON_CRASH_NATIVE=5, REASON_ANR=6, REASON_LOW_MEMORY=3;
        public final int reason; public ApplicationExitInfo(int r){reason=r;}
        public int getReason(){return reason;} public long getTimestamp(){return 1734429600000L;}''',
    'android.app.ActivityManager': '''public java.util.List<ApplicationExitInfo>
        getHistoricalProcessExitReasons(String p,int pid,int max){
            java.util.List<ApplicationExitInfo> l=new java.util.ArrayList<>();
            if(p.equals("com.google.android.providers.media.module")) {
                l.add(new ApplicationExitInfo(4)); l.add(new ApplicationExitInfo(10));
                for(int i=0;i<20;i++) l.add(new ApplicationExitInfo(6));
            }
            return l;}''',
    'android.os.Environment': '''public static boolean manager=true; public static String state="mounted";
        public static boolean isExternalStorageManager(){return manager;}
        public static String getExternalStorageState(){return state;}
        public static java.io.File getDataDirectory(){return new java.io.File("/data");}''',
    'android.os.StatFs': '''public StatFs(String p){if(!p.equals("/data"))throw new AssertionError(p);}
        public long getAvailableBytes(){return 3L<<30;} public long getTotalBytes(){return 100L<<30;}''',
    'android.os.storage.StorageVolume': '''private final boolean r; private final String s;
        public StorageVolume(boolean r,String s){this.r=r;this.s=s;}
        public boolean isRemovable(){return r;} public String getState(){return s;}''',
    'android.os.storage.StorageManager': '''public static String card="bad_removal";
        public java.util.List<StorageVolume> getStorageVolumes(){
            java.util.List<StorageVolume> l=new java.util.ArrayList<>(); l.add(new StorageVolume(false,"mounted"));
            if(card!=null) l.add(new StorageVolume(true,card)); return l;}''',
    PKG+'K4State': 'class K4State { static String time(long t){return "2024-12-17T10:00:00Z";} }',
}

MAIN = r'''
package com.samsung.android.settings.extended.ui;

import android.content.ContentProviderClient;
import android.content.Context;
import android.os.Environment;
import android.os.storage.StorageManager;

public class Check {
    static void check(String text,String... lines){
        for(String line:lines) if(!("\n"+text).contains("\n"+line+"\n")) throw new AssertionError(line+" not in\n"+text);
    }
    static void clean(String text){
        for(String line:text.split("\n")) if(!line.matches("[a-z0-9_]+=[a-zA-Z0-9._,:@=-]+")) throw new AssertionError(line);
        for(String word:new String[]{"PRIVATE","holiday","com.","Trip","storage/"})
            if(text.contains(word)) throw new AssertionError(word+" in\n"+text);
    }
    public static void main(String[] a){
        Context c=new Context();
        long now=System.currentTimeMillis()/1000;
        ContentProviderClient.rows=new Object[][]{
            {5L,1,0,now-720,0L,"DCIM/Camera/","com.sec.android.app.camera"},
            {6L,0,1,now-60,9L,"DCIM/Screenshots/","com.samsung.android.app.smartcapture"},
            {7L,0,0,now-60,9L,"Pictures/Trip to PRIVATE/","com.planted.secretapp"},
            {8L,null,null,null,null,null,null},
            {9L,0,0,now+999,9L,"download/holiday/","org.telegram.messenger"},
            {10L,0,0,now,9L,"Music/holiday/","com.android.chrome"}};
        String text=K4Media.summary(c);
        clean(text);
        check(text,"media_rows_scope=all","media_rows=6",
            "media_row_1=pending:1,trashed:0,age_min:12,owner:camera,folder:camera,size0:1,file:ok",
            "media_row_2=pending:0,trashed:1,age_min:1,owner:screen_capture,folder:screenshots,size0:0,file:empty",
            "media_row_3=pending:0,trashed:0,age_min:1,owner:other,folder:pictures,size0:0,file:missing",
            "media_row_4=pending:unknown,trashed:unknown,age_min:unknown,owner:unknown,folder:unknown,size0:unknown,file:failed",
            "media_row_5=pending:0,trashed:0,age_min:unknown,owner:messaging,folder:download,size0:0,file:unknown",
            "media_row_6=pending:0,trashed:0,age_min:0,owner:browser,folder:other,size0:0,file:ok",
            "data_free_mib=3072","data_total_mib=102400","volume_primary=mounted","volume_removable=bad_removal",
            "media_exits_secmedia=none_returned","media_exits_gallery=none_returned");
        String exit="anr@2024-12-17T10:00:00Z";
        check(text,"media_exits_provider=crash@2024-12-17T10:00:00Z"+(","+exit).repeat(7));
        if(ContentProviderClient.closed!=1) throw new AssertionError("client left open");

        ContentProviderClient.rows=new Object[13][];
        for(int i=0;i<13;i++) ContentProviderClient.rows[i]=new Object[]{5L,0,0,now,9L,"DCIM/x/",null};
        text=K4Media.summary(c);
        check(text,"media_rows=10"); if(text.contains("media_row_11")) throw new AssertionError(text);

        // Without all-files access the list is never called complete.
        Environment.manager=false; Environment.state="PRIVATE"; StorageManager.card=null;
        ContentProviderClient.rows=new Object[0][];
        text=K4Media.summary(c);
        clean(text);
        check(text,"media_rows_scope=unknown","media_rows=0","volume_primary=other","volume_removable=none");
        Environment.manager=true;

        for(String failure:new String[]{"query","null","noclient","hang"}) {
            ContentProviderClient.failure=failure;
            K4Media.waitMillis=failure.equals("hang")?200:10000;
            long begin=System.nanoTime();
            text=K4Media.summary(c);
            clean(text);
            check(text,"media_rows=unavailable","data_free_mib=3072");
            if(text.contains("media_row_1")||System.nanoTime()-begin>5000000000L) throw new AssertionError(failure+text);
        }
        if(!android.os.CancellationSignal.cancelled) throw new AssertionError("hung query not cancelled");
        c.denied=true;
        check(K4Media.summary(c),"media_exits_provider=unavailable","volume_removable=unavailable");
    }
}
'''


def main():
    root = Path(__file__).resolve().parents[1]
    with TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        sources = []
        for name, body in STUBS.items():
            package, simple = name.rsplit('.', 1)
            path = tmp/'src'/Path(*package.split('.'))/(simple+'.java')
            path.parent.mkdir(parents=True, exist_ok=True)
            if body.startswith(('class ', 'public interface ')):
                text = body + ('' if body.rstrip().endswith('}}') or body.startswith('class ') else ' }')
            else:
                extra = ' implements AutoCloseable' if simple in ('ParcelFileDescriptor', 'ContentProviderClient') else ''
                text = f'public class {simple}{extra} {{\n{body}\n}}'
            path.write_text(f'package {package};\n{text}\n')
            sources.append(str(path))
        (tmp/'Check.java').write_text(MAIN)
        sources += [str(tmp/'Check.java'), str(root/'src/settings/K4Media.java')]
        run(['javac', '--release', '11', '-d', str(tmp/'out'), *sources], check=True)
        run(['java', '-cp', str(tmp/'out'), PKG+'Check'], check=True)
    print('media collector ok')


if __name__ == '__main__':
    main()
