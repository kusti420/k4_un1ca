package android.os;

/** Compile-time stand-in for the @hide class; never given to d8. */
public class SystemProperties {
    public static String get(String key, String def) { throw new UnsupportedOperationException(); }
}
