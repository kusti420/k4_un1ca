package android.os;
public final class ServiceManager {
    private static final IBinder IDLE = new IBinder() {};
    public static IBinder getService(String name) { return name.equals("deviceidle") ? IDLE : null; }
}
