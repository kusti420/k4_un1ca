package android.content;
public class ContentResolver { public final java.util.HashMap<String, String> secure = new java.util.HashMap<>();
    public static final java.util.HashMap<String, String> global = new java.util.HashMap<>();
    /** "key/user" of every change told. */
    public final java.util.ArrayList<String> told = new java.util.ArrayList<>();
    public void notifyChange(android.net.Uri u, android.database.ContentObserver o, boolean sync, int user) { told.add(u.name + "/" + user); } }
