# Effect libraries loaded by the vendor audio effects config (/system/lib/... -> lib64 for the 64-bit audioserver);
# they only talk to the framework through the audio effect library interface (AELI)
for f in libsamsungSoundbooster_plus_legacy.so lib_SoundBooster_ver1050.so libmysound_legacy.so; do
    ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/$f" 0 0 644 "u:object_r:system_lib_file:s0"
done

# The source ROM's effect stage policy runs a separate SoundBoosterEQ after SoundBooster. The stock A52s has no such stage: its
# SoundBooster 1050 does the whole tuning. With the A52s SoundBoosterParam.txt the extra EQ is flat (0 dB at every volume) and
# only costs CPU in every mixer period, so take it out of the speaker stages, as in the stock policy. It also limits peaks after
# SoundAlive; SoundBooster does that on the stock A52s, so in the integrated stages it goes back behind SoundAlive.
SB_POLICY="$WORK_DIR/system/system/etc/stage_policy.conf"
[ -f "$SB_POLICY" ] || ABORT "soundbooster: $SB_POLICY not found"
grep -q "STAGE_EFFECT_SOUNDBOOSTER_EQ" "$SB_POLICY" || ABORT "soundbooster: no SoundBoosterEQ stage in stage_policy.conf, check whether this edit is still needed"
sed -i -E \
    -e '/^ *integ-pre /{s/STAGE_EFFECT_SOUNDBOOSTER\|//; s/\|?STAGE_EFFECT_SOUNDBOOSTER$//; s/integ-pre *$/integ-pre STAGE_EFFECT_NONE/}' \
    -e '/^ *integ-post /s/STAGE_EFFECT_SOUNDBOOSTER_EQ/STAGE_EFFECT_SOUNDBOOSTER/' \
    -e 's/\|STAGE_EFFECT_SOUNDBOOSTER_EQ(:lazy)?//g' \
    -e 's/STAGE_EFFECT_SOUNDBOOSTER_EQ(:lazy)?\|//g' \
    -e 's/STAGE_EFFECT_SOUNDBOOSTER_EQ(:lazy)?/STAGE_EFFECT_NONE/g' "$SB_POLICY" || ABORT "soundbooster: cannot edit stage_policy.conf"
if grep -q "SOUNDBOOSTER_EQ" "$SB_POLICY"; then ABORT "soundbooster: SoundBoosterEQ is still in stage_policy.conf"; fi
grep -q "STAGE_EFFECT_SOUNDBOOSTER" "$SB_POLICY" || ABORT "soundbooster: SoundBooster is gone from stage_policy.conf"
LOG "- Speaker effect stages run SoundBooster without the flat second EQ"
unset SB_POLICY
