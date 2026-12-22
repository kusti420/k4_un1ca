package android.content;

import android.database.ContentObserver;
import android.net.Uri;

// Hidden (@hide) framework methods the helper calls, which the public android.jar lacks. build.sh puts hidden/ BEFORE
// android.jar on the javac class path only (these classes shadow the public ones there); they are never given to d8
// and never shipped. Only the members the helper uses are declared.
public abstract class ContentResolver {
    public final void registerContentObserver(Uri uri, boolean notifyForDescendants, ContentObserver observer,
            int userHandle) {
        throw new RuntimeException();
    }

    public final android.os.Bundle call(Uri uri, String method, String arg, android.os.Bundle extras) {
        throw new RuntimeException();
    }

    public final void unregisterContentObserver(ContentObserver observer) { throw new RuntimeException(); }
}
