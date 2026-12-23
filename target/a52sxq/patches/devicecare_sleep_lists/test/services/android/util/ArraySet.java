package android.util;
public class ArraySet<E> extends java.util.LinkedHashSet<E> {
    public E valueAt(int i) { return new java.util.ArrayList<E>(this).get(i); }
}
