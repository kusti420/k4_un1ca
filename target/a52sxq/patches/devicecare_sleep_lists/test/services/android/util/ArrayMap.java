package android.util;
public class ArrayMap<K, V> extends java.util.LinkedHashMap<K, V> {
    public V valueAt(int i) { return new java.util.ArrayList<V>(values()).get(i); }
}
