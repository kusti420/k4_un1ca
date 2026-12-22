package androidx.preference;
public class PreferenceGroup extends Preference {
    public final java.util.Map<String, Preference> rows = new java.util.HashMap<>();
    @SuppressWarnings("unchecked")
    public final <T extends Preference> T findPreference(CharSequence key) { return (T) rows.get(key.toString()); }
}
