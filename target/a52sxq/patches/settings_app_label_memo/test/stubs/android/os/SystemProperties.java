package android.os; public class SystemProperties { public static boolean knox; public static boolean getBoolean(String k, boolean d) { return k.equals("sys.knox.app_name_change") ? knox : d; } }
