# Screen off, S26U code re-runs the MARs app policy pass every 5 s; stock A52s: 15 s. China CSC keeps 5 s (its
# job-running counter counts passes).
APPLY_PATCH "system" "system/framework/services.jar" "$MODPATH/0001-mars-trigger-period.patch"
