package androidx.preference;

/** Stub of SecSettings' androidx Preference: only the members used (settings.sh checks them in the decoded apk). */
public class Preference {
    public interface OnPreferenceChangeListener {
        boolean onPreferenceChange(Preference preference, Object newValue);
    }

    public final String getKey() { throw new RuntimeException(); }
    public final android.content.Context getContext() { throw new RuntimeException(); }
    public CharSequence getTitle() { throw new RuntimeException(); }
    public void setSummary(CharSequence s) { throw new RuntimeException(); }
    public void setOnPreferenceChangeListener(OnPreferenceChangeListener l) { throw new RuntimeException(); }
}
