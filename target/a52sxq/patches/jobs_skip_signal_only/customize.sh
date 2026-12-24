# Wi-Fi reports a new signal strength about every 3 s while the screen is on. JobScheduler's network callback then checked
# every waiting network job (about 200) against every network, under the job lock, although on an unmetered,
# uncongested, non-cellular network the answer does not depend on the signal strength or on WifiInfo.
# The new capabilities are still stored and the callback bookkeeping still runs; only the walk over the jobs is left out.
JAR="system/framework/services.jar"
DECODE_APK "system" "$JAR" || ABORT "jobs_skip_signal_only: failed to decode $JAR"
LOG "- Not re-checking all jobs for a signal strength change"
python3 "$MODPATH/patch.py" "$APKTOOL_DIR/$JAR" || ABORT "jobs_skip_signal_only: smali patch failed"
