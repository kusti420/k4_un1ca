# QuotaController asks PlatformCompat about every job of an app before it looks at its own small set or bucket number.
# One such question builds an ApplicationInfo for every package of the uid: 75 for uid 1000, times about 40 jobs a pass.
# Both answers are joined with AND, so the cheap half goes first; the result is the same.
JAR="system/framework/services.jar"
DECODE_APK "system" "$JAR" || ABORT "job_quota_cheap_first: failed to decode $JAR"
LOG "- Asking the cheap half of the job quota questions first"
python3 "$MODPATH/patch.py" "$APKTOOL_DIR/$JAR" || ABORT "job_quota_cheap_first: smali patch failed"
