package android.database;

public interface Cursor extends AutoCloseable {
    int getCount();
    boolean moveToFirst();
    String getString(int column);
    void close();
}
