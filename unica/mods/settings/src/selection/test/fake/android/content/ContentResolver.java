package android.content;
import android.net.Uri;
import android.os.Bundle;
public abstract class ContentResolver {
    public abstract int getUserId();
    public abstract boolean write(String k, String v, int id);
    public abstract Bundle call(Uri uri, String method, String key, Bundle args);
}
