package android.content;
public class Context {
    public final android.os.UserManager users = new android.os.UserManager();
    public ContentResolver resolver;
    public ContentResolver getContentResolver() { return resolver; }
}
