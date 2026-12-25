package org.ichthys.cause;

import android.os.SystemClock;
import android.util.Log;

/**
 * RilMonitor's own finding: an unanswered request or a radio service that does not answer at all. apply.py moves the method and its two
 * fields into RilMonitor: telephony-common.jar is on the boot class path, where every app could look up a class of ours by its name.
 */
final class RilCause {
    private static String mCauseStep;
    private static long mCauseTime;

    private static void logCause(String finding) {
        try {
            String step, got, since = "unknown", want = "answer";
            if (finding.startsWith("No Response for ")) {
                step = finding.substring(16, finding.indexOf('(')); got = "no_answer"; want = "answer_in_600000ms";
                since = Long.toString(Long.parseLong(finding.substring(finding.indexOf(") during ") + 9, finding.lastIndexOf("ms"))));
            } else if (finding.startsWith("RESET_BY_TIME_OUT")) {
                step = "status_request"; got = "no_answer_10_times";
            } else return;
            long now = SystemClock.elapsedRealtime();
            if (step.equals(mCauseStep) && now - mCauseTime < 600_000) return;
            mCauseStep = step; mCauseTime = now;
            Log.w("K4CAUSE", "K4CAUSE action=radio_restart step=rild/" + step + " expected=" + want + " got=" + got + " waiting_on=rild since=" + since + " last_good=unknown src=cause_line");
        } catch (Throwable t) { /* a broken report must not break what it reports on */ }
    }
}
