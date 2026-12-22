package android.database;

public interface Cursor {
    boolean moveToNext();

    String getString(int i);

    void close();
}
