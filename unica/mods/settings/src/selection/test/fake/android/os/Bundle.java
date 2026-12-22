package android.os;
public class Bundle {
    private final java.util.Map<String,Object> data = new java.util.HashMap<>();
    public void putInt(String k, int v) { data.put(k,v); }
    public void putString(String k, String v) { data.put(k,v); }
    public boolean containsKey(String k) { return data.containsKey(k); }
    public Object get(String k) { return data.get(k); }
}
