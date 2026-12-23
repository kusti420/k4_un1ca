package android.os;
public interface IDeviceIdleController {
    void addPowerSaveWhitelistApp(String name) throws RemoteException;
    abstract class Stub {
        /** The test's doze allowlist. */
        public static java.util.function.Consumer<String> add = name -> { throw new AssertionError("allowlist " + name); };
        public static IDeviceIdleController asInterface(IBinder b) {
            if (b == null) return null;
            return name -> add.accept(name);
        }
    }
}
