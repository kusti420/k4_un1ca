"""Host ICU date-field order and generated header wiring. Run with python3 -B."""
from pathlib import Path
import re
from icu_patterns import pattern

src = Path(__file__).resolve().parents[2]
header = Path("com/android/systemui/samsung/quicksetting/shoal/ShoalHeader")
java = (src / header.with_suffix(".java")).read_text()
smali = (src.parent / "smali" / header.with_suffix(".smali")).read_text()
reset = java.split("private void resetFormats() {")[1].split("clock = new ShoalHeaderTime")[0]
match = re.search(r'dateFormat = new SimpleDateFormat\(DateFormat.getBestDateTimePattern\(locale, "([EMd]+)"\), locale\);', reset)
fixed = re.search(r'String DATE_PATTERN = "([^"]+)"', java)
assert match or fixed, "unrecognized date formatter"
failures = []
for locale, expected in {
    "en-US": "EMd", "en-GB": "EdM", "ar-EG": "EdM", "de-DE": "EdM",
    "es-ES": "EdM", "ja-JP": "MdE", "ru-RU": "EdM", "tr-TR": "dME",
}.items():
    value = pattern(locale, match[1]) if match else fixed[1]
    fields = re.sub(r"'[^']*'", "", value).replace("c", "E")
    order = "".join(x[0] for x in re.findall(r"E+|M+|d+", fields))
    print(locale, value, order)
    if order != expected or value != pattern(locale, "MMMMEEEd"):
        failures.append(locale)
assert not failures, failures
assert match and match[1] == "MMMMEEEd"
assert "Locale locale = Locale.getDefault();" in reset
assert 'guarded("config", this::resetFormats)' in java
assert "canvas.drawText(date, rtl ? start - dw : start, dateBase, datePaint)" in java
code = smali.split(".method private resetFormats()V")[1].split(".end method")[0]
assert '"MMMMEEEd"' in code and "->getBestDateTimePattern(" in code.split('"MMMMEEEd"')[1].split("->setTimeZone(")[0]
print("PASS Shoal date order, locale refresh and RTL anchor wiring")
