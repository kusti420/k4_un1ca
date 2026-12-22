package android.content;
public interface IIntentSender extends android.os.IInterface {
    void send(int code, Intent intent, String resolvedType, android.os.IBinder whitelistToken, IIntentReceiver finishedReceiver, String requiredPermission, android.os.Bundle options);
    abstract class Stub extends android.os.Binder implements IIntentSender { public Stub() { throw new RuntimeException(); } public android.os.IBinder asBinder() { throw new RuntimeException(); } }
}
