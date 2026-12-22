"""Run the composer's actual store transform against edits queued after opening a card."""
from pathlib import Path
import subprocess
import tempfile

root = Path(__file__).resolve().parents[2]
pkg = 'com/android/systemui/samsung/quicksetting/shoal'
src = root / pkg
page = (src / 'ShoalNotesPage.java').read_text()
commit = page.split('private void commit(View v)', 1)[1]
submit = 'store.submit(' if 'store.submit(' in commit else 'store.edit('
select = commit.split(submit + 'owner, current -> {', 1)[1].split('}, ok ->', 1)[0]
before = commit[commit.index('long now ='):commit.index(submit)]
draft = page[page.index('private static final class Draft {'):page.index('private static final class Drafts {')]
init = page.split('private void edit(ShoalNotes.Note n)', 1)[1].split('Draft d = new Draft();', 1)[1].split('drafts.active = d;', 1)[0]
test = """
package com.android.systemui.samsung.quicksetting.shoal;
import java.util.*;
import static com.android.systemui.samsung.quicksetting.shoal.ShoalNotes.Note;
class MergeTest {
    DRAFT
    static List<Note> submit(Note selected, Note live, String text, boolean pin, int tint) {
        Draft d = new Draft();
        { Note n = selected; INIT }
        d.text = text; d.pinned = pin; d.tint = tint;
        boolean locked = false;
        BEFORE
        List<Note> current = live == null ? List.of() : List.of(live);
        SELECT
    }
    public static void main(String[] args) {
        Note list = new Note(9, "[ ] milk\\n[x] tea", false, 1, true, 9, 9);
        Note ticked = list.withItemDone(0, true, 10).withOnLock(false);
        String withNew = list.text + "\\n[ ] oats";
        Note saved = submit(list, list, withNew, false, 1).get(0);
        Note oatTick = saved.withItemDone(2,true,20);
        assert oatTick.text.endsWith("[x] oats");
        List<Note> again = submit(list, oatTick, withNew + "\\nmore", false, 1);
        assert again == null || again.get(0).text.contains("[x] oats") : again.get(0).text;
        assert submit(list, saved, withNew + "\\nmore", false, 1) != null;
        assert submit(list, oatTick, oatTick.text + "\\nmore", false, 1) != null;
        assert submit(list, oatTick, list.text + "\\nmore", false, 1) == null;
        String newer = "title\\n" + list.text;
        Note first = submit(list, ticked, newer, false, 1).get(0);
        assert first.text.startsWith("title\\n[x] milk");
        List<Note> second = submit(list, first, newer + "\\nmore", false, 1);
        assert second.get(0).text.startsWith("title\\n[x] milk") : second.get(0).text;
        Note appended = submit(list, ticked, list.text + "\\nmore", false, 1).get(0);
        assert appended.text.equals("[x] milk\\n[x] tea\\nmore") && !appended.onLock : appended.text;
        Note moved = submit(list, ticked.withItemDone(1, false, 11),
                "title\\n[x] tea\\n[ ] milk", false, 1).get(0);
        assert moved.text.equals("title\\n[ ] tea\\n[x] milk") : moved.text;
        assert submit(list, ticked, "[ ] milk\\n[ ] milk", false, 1) == null;
        assert submit(list, ticked, "[ ] oats", false, 1) == null;
        assert submit(list, ticked, "[x] milk\\ntext", false, 1).get(0).text.equals("[x] milk\\ntext");
        assert submit(list, list, "[ ] oats", false, 1).get(0).text.equals("[ ] oats");
        Note twice = ticked.withItemDone(0, false, 11);
        assert submit(list, twice, "edited", false, 1).get(0).text.equals("edited");
        Note dup = new Note(9, "[] milk\\n[X] milk", false, 1, true, 9, 9);
        assert submit(dup, dup.withItemDone(1, false, 11), "title\\n" + dup.text, false, 1) == null;
        assert submit(list, ticked, "title\\n  []  milk", false, 1).get(0).text.equals("title\\n  [x]  milk");
        assert submit(list, ticked, "[] milk\\n" + "z".repeat(3992), false, 1) == null;
        assert submit(list, ticked, "[] milk\\n" + "z".repeat(3991), false, 1).get(0).text.length() == 4000;
        Note open = new Note(1, "first", false, 1, true, 10, 11);
        Note live = new Note(1, "second", true, 3, false, 10, 12);
        Note result = submit(open, live, "edited", false, 1).get(0);
        assert !result.onLock : "stale draft exposed private note";
        assert result.text.equals("edited") && result.pinned && result.tint == 3;
        assert result.id == 1 && result.createdAt == 10;
        result = submit(open, open, "first", true, 2).get(0);
        assert result.onLock && result.pinned && result.tint == 2;
        result = submit(open, live, "first", false, 4).get(0);
        assert result.text.equals("second") && result.tint == 4 && !result.onLock;
        assert submit(open, live, "", false, 1).isEmpty();
        result = submit(live, open, "edited", true, 3).get(0);
        assert result.onLock && !result.pinned && result.tint == 1;
        assert submit(open, null, "gone", false, 1) == null;
        assert submit(open, new Note(1, "other", false, 1, false, 99, 99), "edited", false, 1) == null;
    }
}
""".replace('DRAFT', draft).replace('INIT', init).replace('BEFORE', before).replace('SELECT', select)
with tempfile.TemporaryDirectory() as work:
    java = Path(work) / 'MergeTest.java'
    java.write_text(test)
    subprocess.run(['javac', '--release', '11', '-d', work, src / 'ShoalNotes.java', java], check=True)
    subprocess.run(['java', '-ea', '-cp', work, pkg.replace('/', '.') + '.MergeTest'], check=True)
