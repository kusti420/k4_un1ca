import android.text.TextUtils;
import android.util.Log;
import android.view.View;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.samsung.android.settings.extended.picker.PickerTitles;

/** Run once per case: the helper logs once per process. */
public final class PickerTitlesTest {
    static final int TITLE = 1, FRAME = 2, SUMMARY = 3;

    static void check(boolean ok, String what) { if (!ok) throw new AssertionError(what); }

    static View row(TextView title, TextView summary) { return new View(9, new View(FRAME, title, summary)); }

    static void wrapped(TextView t) {
        check(!t.singleLine && t.maxLines == 2 && t.ellipsize == TextUtils.TruncateAt.END, "title not wrapped to two lines");
    }

    public static void main(String[] args) {
        RecyclerView list = new RecyclerView();
        list.context.res.ids.put("title_frame", FRAME);
        if (args[0].equals("noid")) {
            PickerTitles.wrap(list);
            PickerTitles.wrap(list);
            TextView t = new TextView(TITLE);
            list.attach(row(t, new TextView(SUMMARY)));
            check(list.listeners.isEmpty() && t.maxLines == 1, "list changed without an id");
            check(Log.lines.size() == 1, "expected one log line, got " + Log.lines);
            return;
        }
        list.context.res.ids.put("title", TITLE);
        TextView early = new TextView(TITLE);
        list.rows.add(row(early, new TextView(SUMMARY)));
        PickerTitles.wrap(list);
        wrapped(early);
        TextView later = new TextView(TITLE), summary = new TextView(SUMMARY);
        list.attach(row(later, summary));
        wrapped(later);
        check(summary.singleLine && summary.maxLines == 1, "summary changed");
        list.attach(new View(9, new View(7)));   // separator
        check(Log.lines.isEmpty(), "separator logged " + Log.lines);
        list.attach(new View(9, new View(FRAME)));
        list.attach(new View(9, new View(FRAME, new View(TITLE))));
        check(Log.lines.size() == 1, "expected one log line, got " + Log.lines);
        TextView after = new TextView(TITLE);
        list.attach(row(after, new TextView(SUMMARY)));
        wrapped(after);
    }
}
