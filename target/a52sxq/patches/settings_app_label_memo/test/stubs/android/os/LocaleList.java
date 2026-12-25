package android.os; public class LocaleList { public static String tags = "en-US"; public static LocaleList getDefault() { return new LocaleList(); } public String toLanguageTags() { return tags; } }
