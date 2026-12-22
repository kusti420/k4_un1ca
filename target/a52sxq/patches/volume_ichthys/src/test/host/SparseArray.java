package android.util;
import java.util.ArrayList;
import java.util.LinkedHashMap;

public class SparseArray<T> {
    final LinkedHashMap<Integer,T> data = new LinkedHashMap<>();
    public int size() { return data.size(); }
    public int keyAt(int index) { return new ArrayList<>(data.keySet()).get(index); }
    public T valueAt(int index) { return data.get(keyAt(index)); }
    public void put(int key, T value) { data.put(key, value); }
    public T get(int key) { return data.get(key); }
}
