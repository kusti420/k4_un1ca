package android.content;

import android.database.Cursor;
import java.util.HashMap;

public final class ContentResolver {
    public String reject, hidden, unavailable, partial, ignored, throwAfter, replaceAfter;
    public int seedWrites, deleteAttempts, failDeletes;
    public String changeOnFailure;
    public boolean throwOnDelete, dropDelete, dropRestore;
    public boolean clearedRows;
    public String loseReadback, blockUndo;

    public Cursor query(String key, String[] projection, String where, String[] args, String order) {
        if (key.equals(unavailable)) return null;
        String value = secure.get(key);
        boolean present = value != null || clearedRows;
        if (key.equals(loseReadback) && value != null) {
            loseReadback = null;
            return null;
        }
        return new Cursor() {
            public int getCount() { return present || key.equals(partial) ? 1 : 0; }
            public boolean moveToFirst() { return present && !key.equals(partial); }
            public String getString(int column) { return value; }
            public void close() {}
        };
    }

    public final HashMap<String, String> secure = new HashMap<>();
    public final HashMap<String, String> system = new HashMap<>();
}
