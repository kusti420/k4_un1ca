package android.content;
public class Context {
    public final android.os.UserManager users = new android.os.UserManager();
    public ContentResolver resolver;
    public int userId = -1;
    public int getUserId() { return userId < 0 ? resolver.getUserId() : userId; }
    public ContentResolver getContentResolver() { return resolver; }
}
