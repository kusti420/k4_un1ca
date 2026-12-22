"""Exercise the actual post-mods gate against valid and damaged A52s images."""
import os
from pathlib import Path
import subprocess
import tempfile

TARGET = Path(__file__).resolve().parents[1]
SCRIPT = (TARGET / "post_mods.sh").read_text()
GATE = SCRIPT[SCRIPT.index('FFX="$WORK_DIR/'):SCRIPT.index('# About phone device picture:')]
HFR = "SEC_FLOATING_FEATURE_LCD_CONFIG_HFR_MODE"
EU = "SEC_FLOATING_FEATURE_SETTINGS_ENABLE_EU_BATTERY_REGULATORY_WITHOUT_IC"


def check(work, image, expected, label):
    path = work / "system/system/etc/floating_feature.xml"
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(image)
    result = subprocess.run(
        ["bash", "-c", 'ABORT() { echo "$*" >&2; exit 42; }\nLOG() { :; }\n' + GATE],
        env=dict(os.environ, WORK_DIR=str(work), SRC_DIR=str(TARGET.parents[1]),
                 TARGET_CODENAME=TARGET.name), capture_output=True, text=True)
    if result.returncode != expected:
        return f"{label} wanted {expected}, got {result.returncode} {result.stderr}"
    return ""


def feature(key, value):
    return f"    <{key}>{value}</{key}>\n"


def main():
    filler = "".join(feature(f"SEC_FLOATING_FEATURE_TEST_{i}", "1") for i in range(200))
    valid = feature(HFR, "2") + feature(EU, "TRUE")
    cases = {"control": valid}
    for key, good, wrong in ((HFR, "2", "1"), (EU, "TRUE", "FALSE")):
        other = valid.replace(feature(key, good), "")
        cases[key + " missing"] = other
        for bad in ("", "x", wrong, good + " ", good + "<extra/>"):
            cases[key + " value " + repr(bad)] = other + feature(key, bad)
        cases[key + " duplicate"] = valid + feature(key, good).lstrip()
    errors = []
    with tempfile.TemporaryDirectory() as folder:
        for label, fields in cases.items():
            xml = "<SecFloatingFeatureSet>\n" + filler + fields + "</SecFloatingFeatureSet>\n"
            err = check(Path(folder), xml, 0 if label == "control" else 42, label)
            if err:
                errors.append(err)
    if errors:
        raise SystemExit("\n".join(errors))
    print(f"floating_feature final image gate: {len(cases)} passed")


if __name__ == "__main__":
    main()
