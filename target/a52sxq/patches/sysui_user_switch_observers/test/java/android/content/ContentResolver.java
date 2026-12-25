package android.content;
import android.database.ContentObserver;
import java.util.ArrayList;
import java.util.List;
/** Like the platform: every register adds a row, unregister removes all rows of an observer. */
public class ContentResolver {
    public final List<ContentObserver> rows = new ArrayList<>();
    public void registerContentObserver(ContentObserver o) { rows.add(o); }
    public void unregisterContentObserver(ContentObserver o) { rows.removeIf(r -> r == o); }
}
