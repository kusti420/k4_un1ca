package android.content.pm;
public interface IPackageDataObserver extends android.os.IInterface {
    void onRemoveCompleted(String packageName, boolean succeeded) throws android.os.RemoteException;
    abstract class Stub extends android.os.Binder implements IPackageDataObserver {
        public Stub() { throw new RuntimeException("stub"); }
        @Override public android.os.IBinder asBinder() { throw new RuntimeException("stub"); }
    }
}
