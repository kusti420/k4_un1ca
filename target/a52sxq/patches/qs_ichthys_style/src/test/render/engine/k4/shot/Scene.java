package k4.shot;

import android.app.Activity;
import android.view.View;
import android.widget.FrameLayout;

import java.util.List;

/** What a module supplies: which pictures, how to build its view, and what must be true of the result. */
public interface Scene {
    List<Case> cases();

    /** Adds the module's real view to {@code window} (the whole screen) and returns it. Settings are set here too. */
    View build(Activity activity, FrameLayout window, Case c) throws Exception;

    /** After layout and drawing: one line per fault, empty when all is well. */
    List<String> check(View view, Case c, ShotCanvas drawn) throws Exception;

    /** Anything worth a caption under the picture. */
    default String note(View view, Case c) throws Exception { return ""; }

    default void close(View view, Case c) throws Exception { }
}
