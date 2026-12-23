package android.util;
public class SparseArray<E> {
    private final java.util.TreeMap<Integer, E> m = new java.util.TreeMap<>();
    public void put(int k, E v) { m.put(k, v); }
    public int size() { return m.size(); }
    public E valueAt(int i) { return new java.util.ArrayList<E>(m.values()).get(i); }
}
