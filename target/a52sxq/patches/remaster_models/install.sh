# Helpers for the remaster_models patch (see module.prop). Sourced by customize.sh (source check, device patch stage)
# and by target/a52sxq/post_mods.sh (install, after unica/patches/legacy replaced /vendor/etc/midas).
#
# Sources: the extracted firmwares the build already has (nothing is kept in git).
#   T = target firmware (stock A52s A528BXXU5FWK4 vendor), S = source firmware (S26 Ultra)
# Each line: <T|S> <path under vendor/etc/midas in that firmware> <path under /vendor/etc/midas to install>
REMASTER_MODELS_LIST="\
T SRIBMidas_aiHDR_Global_INT16_V430_sm7325_snpe1502.dlc SRIBMidas_aiHDR_Global_INT16_V430_sm7325_snpe1502.dlc
T SRIBMidas_aiHDR_Local_INT16_V430_sm7325_snpe1502.dlc SRIBMidas_aiHDR_Local_INT16_V430_sm7325_snpe1502.dlc
T SRIBMQA_aiIQA_V100_FP32.tflite SRIBMQA_aiIQA_V100_FP32.tflite
T SRIBMQA_aiFiQA_V100_FP32.tflite SRIBMQA_aiFiQA_V100_FP32.tflite
S 16_8_PhotoRemaster_MQA_aiBLURESTIMATE_V100_FP32.tflite 16_8_PhotoRemaster_MQA_aiBLURESTIMATE_V100_FP32.tflite
S 16_9_PhotoRemaster_MQA_aiNOISEDETECT_V100_FP32.tflite 16_9_PhotoRemaster_MQA_aiNOISEDETECT_V100_FP32.tflite
S moire_detection/moire_detection.tflite moire_detection/moire_detection.tflite"

# REMASTER_MODELS_SRC <T|S> -> firmware root
REMASTER_MODELS_SRC()
{
    case "$1" in
        # post_mods.sh runs without make_rom.sh's *_FIRMWARE_PATH variables: derive them the same way (model/csc)
        T) echo "$FW_DIR/${TARGET_FIRMWARE_PATH:-$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")}" ;;
        S) echo "$FW_DIR/${SOURCE_FIRMWARE_PATH:-$(cut -d "/" -f 1 -s <<< "$SOURCE_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$SOURCE_FIRMWARE")}" ;;
        *) return 1 ;;
    esac
}

REMASTER_MODELS_CHECK_SOURCES()
{
    local WHICH FROM TO ROOT
    while read -r WHICH FROM TO; do
        [ "$WHICH" ] || continue
        ROOT="$(REMASTER_MODELS_SRC "$WHICH")" || ABORT "remaster_models: bad source tag $WHICH"
        [ -s "$ROOT/vendor/etc/midas/$FROM" ] || ABORT "remaster_models: ${ROOT//$SRC_DIR\//}/vendor/etc/midas/$FROM is missing. It ships in the stock firmware this build extracts (T = $TARGET_FIRMWARE, S = $SOURCE_FIRMWARE); re-extract that firmware (scripts/extract_fw.sh). Without the two aiHDR .dlc files Gallery Remaster crashes photoremasterservice (SIGABRT in AIhdr::DeInit)."
    done <<< "$REMASTER_MODELS_LIST"
}

REMASTER_MODELS_INSTALL()
{
    local MIDAS="$WORK_DIR/vendor/etc/midas"
    local WHICH FROM TO ROOT

    [ -s "$MIDAS/midas_config.json" ] || ABORT "remaster_models: /vendor/etc/midas/midas_config.json not found"
    REMASTER_MODELS_CHECK_SOURCES

    LOG_STEP_IN "- Installing the SM7325 Remaster models into /vendor/etc/midas"
    while read -r WHICH FROM TO; do
        [ "$WHICH" ] || continue
        ROOT="$(REMASTER_MODELS_SRC "$WHICH")"
        if [[ "$TO" == */* ]] && [ ! -d "$MIDAS/$(dirname "$TO")" ]; then
            EVAL "mkdir -p \"$MIDAS/$(dirname "$TO")\"" || ABORT "remaster_models: mkdir for $TO failed"
            SET_METADATA "vendor" "etc/midas/$(dirname "$TO")" 0 2000 755 "u:object_r:vendor_configs_file:s0"
        fi
        EVAL "cp -f \"$ROOT/vendor/etc/midas/$FROM\" \"$MIDAS/$TO\"" || ABORT "remaster_models: failed to install $TO"
        SET_METADATA "vendor" "etc/midas/$TO" 0 0 644 "u:object_r:vendor_configs_file:s0"
    done <<< "$REMASTER_MODELS_LIST"

    # Resolve every module the way libmidas_DNNInterface does (entry whose models_list names ro.soc.model, else the
    # "default" entry) and check the installed files. HDR is mandatory: REMASTER_V4 applies it to every picture and a
    # missing HDR model aborts the service. Anything else unresolved is only listed.
    python3 - "$MIDAS/midas_config.json" "${TARGET_PLATFORM^^}" "$(GET_PROP "odm" "ro.product.odm.device")" \
        "$(GET_PROP "system" "ro.product.device")" "$APKTOOL_DIR/system/priv-app/PhotoRemasterService/PhotoRemasterService.apk" "$SRC_DIR/target/a52sxq/patches/remaster_models/src/moire.diff" << 'PYEOF' || ABORT "remaster_models: the SM7325 Remaster model or service checks failed, see above"
import json, os, sys
cfg, soc, donor_device, device, project, diff = sys.argv[1:]
d = os.path.dirname(cfg)
conf = json.load(open(cfg))
assert conf.get("device_property") == "ro.soc.model", "device_property is %r, expected ro.soc.model" % conf.get("device_property")
hdr_ok = False
moire_files = detector = None
for section in ("enhancements", "detection"):
    for mod in conf.get(section, []):
        pick = None
        for info in mod.get("dnn_model_info", []):
            for m in info.get("compatible_models", []):
                if any(soc.lower() == str(x).lower() for x in (m.get("models_list") or [])):
                    pick = pick or ("soc", m.get("model_file", []))
        if not pick:
            for info in mod.get("dnn_model_info", []):
                if info.get("version") == "default" and info.get("compatible_models"):
                    pick = ("default", info["compatible_models"][0].get("model_file", []))
                    break
        if not pick:
            continue
        missing = [f for f in dict.fromkeys(pick[1]) if not os.path.isfile(os.path.join(d, f))]
        print("  - %s %s (%s): %s" % (section[:3], mod.get("type"), pick[0], "ok" if not missing else "MISSING " + ", ".join(missing)))
        if section == "enhancements" and mod.get("type") == "moire":
            moire_files = pick[1]
        if section == "detection" and mod.get("type") == "moire-detect":
            detector = pick[1]
        if mod.get("type") == "hdr":
            hdr_ok = pick[0] == "soc" and not missing
if not hdr_ok:
    print("  ! hdr does not resolve to an installed %s model set" % soc)
    sys.exit(1)
# The two V900 Caffe models need the original MIDAS pipeline. The newer
# pipeline opens Fine (13 channels) with a 12-channel SNAP input.
v900 = ["SRIBMidas_aiMOIREREMOVE_" + stage + "_V900_FP32.caffemodel"
        for stage in ("Coarse", "Fine")]
legacy = soc == "SM7325" and device == "a52sxq" and moire_files == v900
if legacy:
    import hashlib, subprocess
    from pathlib import Path
    if sum(m.get('type') == 'moire' for m in conf['enhancements']) != 1 or sum(m.get('type') == 'moire-detect' for m in conf['detection']) != 1:
        sys.exit('Ambiguous moire model selection')
    if detector != ['moire_detection/moire_detection.tflite']:
        sys.exit('Unexpected moire detector')
    hashes = [
        'ea9e1e9f1ac126f53658b6e2b56ce6436891a9a90b02cd2bba2653f5ac6602ab',
        '9745359fc174786abd6a0eacf6725f898e0d4adda0669580e8d01c31f26e1ac4',
        '88e001d4007446f82bd999d71d358b6f48ae976c0cd38128fcfc77a4ec9060c1',
    ]
    for f, digest in zip(v900 + detector, hashes):
        if hashlib.sha256(Path(d, f).read_bytes()).hexdigest() != digest:
            sys.exit('Unexpected moire asset: ' + f)
    for key in ('midasMoire950_devices', 'midasMoire1050_devices'):
        if not isinstance(conf.get(key), list):
            sys.exit('Invalid MIDAS profile: ' + key)
    # The APK was decoded by the device patch before legacy replaced MIDAS.
    cmd = ['patch', '--batch', '--fuzz=0', '-p1', '-i', os.path.abspath(diff)]
    def matches(*options):
        return subprocess.run(cmd + ['--forward', '--dry-run', *options], cwd=project, stdout=subprocess.DEVNULL).returncode == 0
    if matches():
        subprocess.run(cmd + ['--forward'], cwd=project, check=True)
    elif not matches('--reverse'):
        sys.exit('Unexpected PhotoRemasterService smali')
changed = False
for key in ("midasMoire950_devices", "midasMoire1050_devices"):
    members = conf.get(key, [])
    if legacy:
        if device in members:
            conf[key] = [m for m in members if m != device]
            changed = True
        continue
    if donor_device in members and device not in members:
        members.append(device)
        changed = True
if changed:
    with open(cfg, "w") as out:
        json.dump(conf, out, indent=2)
        out.write("\n")
    print("  - updated moiré processing profiles for " + device)

PYEOF

    LOG_STEP_OUT
}
