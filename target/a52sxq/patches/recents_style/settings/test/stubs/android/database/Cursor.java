package android.database;

public class Cursor implements AutoCloseable {
    private final String value;
    public Cursor(String value) { this.value = value; }
    public boolean moveToFirst() { return value != null; }
    public String getString(int index) { return value; }
    public void close() {}
}
