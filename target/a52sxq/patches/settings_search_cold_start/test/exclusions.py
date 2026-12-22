"""Run with the patched SSI smali/com/android/settings/intelligence/search/indexing directory."""
from pathlib import Path
import sys
import xml.etree.ElementTree as ET

root = Path(sys.argv[1])
manager = (root / "DatabaseIndexingManager.smali").read_text()
collector = (root / "PreIndexDataCollector.smali").read_text()
converter = (root / "IndexDataConverter.smali").read_text()
assert "# k4: no cursor -> null (keep the previous availability)\n    const/4 v3, 0x0" in collector
assert collector.count("if-nez p0, :sec_ext_have_keys") == 2
assert "new-instance p0, Landroidx/collection/ArraySet;" in converter.split(
    ".method public final getNonIndexableKeysForResource(")[1].split(".end method")[0]
block = manager.split("->getIndexDataFromProviders(")[1].split("move-result-object v1", 1)[1]
assert "invoke-virtual {v0, v1, v4, v12}," in block.split("->updateDatabase(")[0]
assert "Ljava/util/Collections;->EMPTY_LIST" in block.split("->setIndexed(")[0]
ops = block.split("new-instance v3,", 1)[0].split()
prefix = "Lcom/android/settings/intelligence/search/indexing/PreIndexData;"
expected = f"""
    if-eqz v4, :k4_exclusions_checked
    invoke-virtual {{v1}}, {prefix}->getDataToUpdate()Ljava/util/Map;
    move-result-object v3
    invoke-interface {{v3}}, Ljava/util/Map;->keySet()Ljava/util/Set;
    move-result-object v3
    invoke-virtual {{v1}}, {prefix}->getNonIndexableKeys()Ljava/util/Map;
    move-result-object v5
    invoke-interface {{v5}}, Ljava/util/Map;->keySet()Ljava/util/Set;
    move-result-object v5
    invoke-interface {{v3, v5}}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z
    move-result v3
    if-eqz v3, :k4_exclusions_checked
    const/4 v3, 0x1
    iput-boolean v3, v1, {prefix}->mSecSettingsIndexingFailed:Z
    :k4_exclusions_checked
"""
assert not ops or ops == expected.split(), "unrecognized full-index branch"

# Model the verified keySet.retainAll block and donor XML fallback.
xml = ET.fromstring('<PreferenceScreen xmlns:android="http://schemas.android.com/apk/res/android">'
                    '<Preference android:key="hidden"/></PreferenceScreen>')
key = xml[0].attrib["{http://schemas.android.com/apk/res/android}key"]


def rebuild(answer, previous, full=True, failed=False):
    answers = {"other": set()}
    if answer is not None:
        answers["settings"] = answer
    if not full:
        return {a: key not in answers[a] if a in answers else enabled
                for a, enabled in previous.items()}, failed
    providers = {"settings", "other"}
    if ops:
        failed |= bool(providers - answers.keys())
        providers.intersection_update(answers)
    return {a: key not in answers.get(a, set()) for a in providers}, failed


for old in ({}, {"settings": False}, {"settings": True}):
    assert rebuild({key}, old) == ({"settings": False, "other": True}, False)
    assert rebuild(set(), old) == ({"settings": True, "other": True}, False)
    assert rebuild(None, old, full=False) == (old, False)
    rows, retry = rebuild(None, old)
    assert (rows, retry) == ({"other": True}, True), (old, rows, retry)
    assert rebuild({key}, rows) == ({"settings": False, "other": True}, False)
    assert rebuild(set(), old, failed=True)[1]
print("PASS full XML missing/empty/excluded, other authority, incremental, retry and prior failure")
