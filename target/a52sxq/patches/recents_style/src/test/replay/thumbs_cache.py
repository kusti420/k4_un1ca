"""Host test (not shipped): run unmodified SlimThumbs.load/retain/remove against a deterministic snapshot service."""
from pathlib import Path
import subprocess
import sys
import tempfile

root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[7]
height = sys.argv[2] if len(sys.argv) > 2 else '638'  # 1080x2400 at width 637: visible 3:4 crop plus one filter row
sources = root / 'target/a52sxq/patches/recents_style/src/com/android/systemui/recents/slim'
stubs = {
    'android.graphics.Bitmap': '''public class Bitmap {
        public enum Config { HARDWARE } int w,h; public static boolean fail;
        public Bitmap(int w, int h){this.w=w;this.h=h;}
        public int getWidth(){return w;} public int getHeight(){return h;}
        public boolean isRecycled(){return false;} public Config getConfig(){return Config.HARDWARE;}
        public static Bitmap createBitmap(Picture p,int w,int h,Config c){
            if (fail) throw new IllegalStateException(); return new Bitmap(w,h);
        }
    }''',
    'android.graphics.Canvas': 'public class Canvas {public void drawBitmap(Bitmap b,Rect src,Rect dst,Paint paint){}}',
    'android.graphics.Picture': 'public class Picture {public Canvas beginRecording(int w,int h){return new Canvas();} public void endRecording(){}}',
    'android.graphics.Rect': 'public class Rect {public Rect(int x,int y,int w,int h){}}',
    'android.graphics.Paint': 'public class Paint {public static int FILTER_BITMAP_FLAG=2; public Paint(int v){}}',
    'android.util.Log': 'public class Log {public static int d(String t,String s){return 0;} public static int w(String t,String s,Throwable e){return 0;}}',
    'android.window.TaskSnapshot': '''public class TaskSnapshot {
        public long getId(){return TaskSnapshotManager.version;} public long getCaptureTime(){return 100L;}
        public static int open; public TaskSnapshot(){open++;} public void closeBuffer(){open--;}
    }''',
    'android.window.TaskSnapshotManager': '''public class TaskSnapshotManager {
        public static int width=1080,height=2400; public static long version=1; public static Runnable duringFetch;
        public static TaskSnapshotManager getInstance(){return new TaskSnapshotManager();}
        public TaskSnapshot getTaskSnapshot(int id,int resolution){if (duringFetch != null) duringFetch.run(); return version==0 ? null : new TaskSnapshot();}
    }''',
    'com.android.systemui.shared.recents.model.ThumbnailData': '''public class ThumbnailData {
        public android.graphics.Bitmap thumbnail; public static int wraps;
        public static ThumbnailData fromSnapshot(android.window.TaskSnapshot s){
            wraps++; s.closeBuffer(); ThumbnailData out=new ThumbnailData();
            out.thumbnail=new android.graphics.Bitmap(android.window.TaskSnapshotManager.width,android.window.TaskSnapshotManager.height);
            return out;
        }
    }''',
    'com.android.systemui.shared.system.ActivityManagerWrapper': '''public class ActivityManagerWrapper {
        public static com.android.systemui.shared.recents.model.ThumbnailData getTaskThumbnail(int id){return null;}
    }''',
    'com.android.systemui.recents.slim.CacheProbe': '''public class CacheProbe {
        static void check(boolean ok) { if(!ok) throw new AssertionError(); }
        public static void main(String[] args) {
            android.graphics.Bitmap first = SlimThumbs.load(5,"five",SlimThumbs.request(5,637));
            check(first.getWidth()==637 && first.getHeight()==Integer.parseInt(args[0]));
            check(SlimThumbs.cached(5)==first && SlimThumbs.load(5,"five",SlimThumbs.request(5,637))==first);
            check(com.android.systemui.shared.recents.model.ThumbnailData.wraps==1);
            if (android.window.TaskSnapshot.open != 0) throw new AssertionError("unchanged preview left a snapshot buffer open");
            android.window.TaskSnapshotManager.version++;
            android.graphics.Bitmap update=SlimThumbs.load(5,"five",SlimThumbs.request(5,637));
            check(update!=first && SlimThumbs.cached(5)==update);
            SlimThumbs.load(7,"seven",SlimThumbs.request(7,637));
            SlimThumbs.retain(new int[]{5});
            check(SlimThumbs.cached(7)==null && SlimThumbs.cached(5)==update);
            SlimThumbs.remove(5); check(SlimThumbs.cached(5)==null);
            android.window.TaskSnapshotManager.width=540;android.window.TaskSnapshotManager.height=1200;
            check(SlimThumbs.load(8,"eight",SlimThumbs.request(8,637)).getHeight()==1200);
            android.window.TaskSnapshotManager.width=1080;android.window.TaskSnapshotManager.height=2400;
            android.graphics.Bitmap.fail=true;
            check(SlimThumbs.load(9,"nine",SlimThumbs.request(9,637)).getWidth()==1080);
            android.graphics.Bitmap.fail=false;
            for(int i=10;i<31;i++) SlimThumbs.load(i,"",SlimThumbs.request(i,637));
            check(SlimThumbs.cached(10)==null && SlimThumbs.cached(30)!=null);
            SlimThumbs.Entry queued = SlimThumbs.request(30,637);
            SlimThumbs.retain(new int[0]);
            check(SlimThumbs.cached(30)==null && queued.bitmap==null);
            check(SlimThumbs.load(30,"locked",queued)==null);
            // the list lets go of the card while its snapshot is being fetched
            SlimThumbs.Entry replaced = SlimThumbs.request(31,637);
            android.window.TaskSnapshotManager.duringFetch = () -> SlimThumbs.retain(new int[0]);
            check(SlimThumbs.load(31,"replaced",replaced)==null);
            android.window.TaskSnapshotManager.duringFetch = null;
            if (android.window.TaskSnapshot.open != 0) throw new AssertionError("replaced request left a snapshot buffer open");
            System.out.println("hit reused identical bitmap without a new wrap; changed snapshot replaced; retain/remove/LRU evicted; original small and failure fallback dimensions preserved");
        }
    }'''
}
# Exercise the real deferred delivery as well as the cache. A null result
# must clear an already bound preview, including after a width change.
panel = (sources/'SlimPanel.java').read_text()
view = (sources/'SlimCardView.java').read_text()

def method(source, name):
    start = source.index('    ' + name)
    return source[start:source.index('\n    }', start) + 6]

stubs['com.android.systemui.recents.slim.CardProbe'] = """
import android.graphics.Bitmap;
import android.window.TaskSnapshotManager;
import java.util.*;

class CardProbe {
    static class Queue {
        List<Runnable> posted = new ArrayList<>();
        void execute(Runnable r) { r.run(); }
        void post(Runnable r) { posted.add(r); }
        void postOnAnimation(Runnable r) { post(r); }
        void drain() { while (!posted.isEmpty()) posted.remove(0).run(); }
    }
    static class Item { int persistentId=42, state; boolean top; String pkg="example"; }
    static class Thumb { Bitmap mBitmap; void setVisibility(int i) {} void invalidate() {} }
    static class SlimCardView {
        Item item = new Item();
        Thumb mThumb = new Thumb();
        int mMode=1, VISIBLE=0, GONE=8;
        boolean mExpanded=true;
        Object getParent() { return this; }
        void updateButton() {}
        """ + method(view, 'boolean hasThumbnail(') + method(view, 'void setThumbnail(') + """
    }
    int mGeneration=1, width=637;
    boolean mShowing=true;
    Queue mThumbs=new Queue(), mMain=new Queue(), mList=new Queue();
    Map<SlimCardView, Bitmap> mPending = new HashMap<>();
    Runnable mBatch = this::applyPending;
    int thumbWidth() { return width; }
    boolean guardCard(SlimCardView card) { return true; }
    void fail(Throwable t) { throw new AssertionError(t); }
    """ + method(panel, 'private void loadThumbnail(') + method(panel, 'private void applyPending(') + """

    void run() {
        for (int next : new int[]{637, 441}) {
            SlimThumbs.retain(new int[]{42});
            TaskSnapshotManager.version++;
            Bitmap old = SlimThumbs.load(42,"example",SlimThumbs.request(42,637));
            SlimCardView card = new SlimCardView();
            card.setThumbnail(SlimThumbs.cached(42));
            assert old != null && card.hasThumbnail();
            width=next;
            TaskSnapshotManager.version=0;
            loadThumbnail(card, ++mGeneration);
            mMain.drain();
            mList.drain();
            assert SlimThumbs.cached(42)==null : "missing snapshot retained in cache";
            assert !card.hasThumbnail() : "missing snapshot retained on card";
            // Reordered callbacks after recovery must not erase a newer preview.
            loadThumbnail(card, mGeneration);
            TaskSnapshotManager.version=2;
            loadThumbnail(card, mGeneration);
            Collections.reverse(mMain.posted);
            mMain.drain();
            mList.drain();
            assert card.hasThumbnail() && card.mThumb.mBitmap!=old;
            assert card.mThumb.mBitmap==SlimThumbs.cached(42);
            // A clear queued for the next frame may itself become stale.
            TaskSnapshotManager.version=0;
            loadThumbnail(card, mGeneration);
            mMain.drain();
            TaskSnapshotManager.version=3;
            loadThumbnail(card, mGeneration);
            mList.drain();
            assert card.hasThumbnail() : "superseded clear delivered at frame";
            mMain.drain();
            mList.drain();
            assert card.mThumb.mBitmap==SlimThumbs.cached(42);
        }
    }
    public static void main(String[] args) { new CardProbe().run(); }
}
"""

with tempfile.TemporaryDirectory() as tmp:
    files = []
    for name, body in stubs.items():
        package, cls = name.rsplit('.', 1)
        path = Path(tmp, *name.split('.')).with_suffix('.java')
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(f'package {package};\n{body}\n')
        files.append(path)
    subprocess.run(['javac', '-d', tmp, *files, sources/'SlimLogic.java', sources/'SlimThumbs.java'], check=True)
    subprocess.run(['java','-cp',tmp,'com.android.systemui.recents.slim.CacheProbe',height],check=True)
    subprocess.run(['java','-ea','-cp',tmp,'com.android.systemui.recents.slim.CardProbe'],check=True)
