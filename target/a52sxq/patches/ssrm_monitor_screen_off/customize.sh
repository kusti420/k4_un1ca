# Samsung's load monitor samples CPU and GPU load every 200 ms in system_server. Screen off stops it, but the 10 s
# temperature check and an app change start it again without looking at the screen, and it then runs until the next
# screen off. Its results are only used with the screen on: the detection itself already refuses to start without it.
# The start is refused while the screen is off; screen on evaluates app and temperature again at once.
JAR="system/framework/ssrm.jar"
DECODE_APK "system" "$JAR" || ABORT "ssrm_monitor_screen_off: failed to decode $JAR"
LOG "- Keeping the 200 ms load monitor off while the screen is off"
python3 "$MODPATH/patch.py" "$APKTOOL_DIR/$JAR" || ABORT "ssrm_monitor_screen_off: smali patch failed"
