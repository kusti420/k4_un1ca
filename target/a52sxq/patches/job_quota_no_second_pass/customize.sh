# When an app's state changes, QuotaController checks all its jobs. For every app with an ordinary (not expedited) job it
# then took the way meant for apps that ran out of quota, which posts a message that checks all the jobs a second time.
# The per-package check next to it already counts expedited jobs only; the per-uid check now does the same.
JAR="system/framework/services.jar"
DECODE_APK "system" "$JAR" || ABORT "job_quota_no_second_pass: failed to decode $JAR"
LOG "- Not checking the jobs of an app twice when its state changes"
python3 "$MODPATH/patch.py" "$APKTOOL_DIR/$JAR" || ABORT "job_quota_no_second_pass: smali patch failed"
