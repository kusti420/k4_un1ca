"""Limit the two visibility scans to fields used by the exclusion check."""
from pathlib import Path
import hashlib, sys

file, = Path(sys.argv[1]).glob('smali*/com/android/settings/intelligence/search/indexing/DatabaseIndexingManager.smali')
text = file.read_text()
a = text.index('.method public updateDataInDatabase(')
b = text.index('.end method\n', a) + len('.end method\n')
body = text[a:b]
digest = hashlib.sha256(body.encode()).hexdigest()
if digest == 'a0a1a82c7216e1e086ec1e090aaf5c63df34a53d95269c65daeb3fd20819321f':
    sys.exit(0)
if digest != '4015bcb8265e19a2cc2f8286ac5780c8232e61b727aa9e5803063a290093b01f':
    raise SystemExit('Unknown Settings visibility scan')

# Both sites overwrite v4 with the WHERE clause before the query.
# Do not change DatabaseResultTask.SELECT_COLUMNS used by search results.
old = '    sget-object v3, Lcom/android/settings/intelligence/search/query/DatabaseResultTask;->SELECT_COLUMNS:[Ljava/lang/String;'
projection = """    const-string v3, "authority"

    const-string v4, "data_key_reference"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3"""
updated = body.replace(old, projection)
for name, dest, column in [('v8','v4',0), ('v7','v7',1), ('v14','v4',0), ('v11','v5',1)]:
    call = f"""    invoke-interface {{v2, {name}}}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result {dest}"""
    updated = updated.replace(call, f'    const/4 {dest}, {column:#x}')
if hashlib.sha256(updated.encode()).hexdigest() != 'a0a1a82c7216e1e086ec1e090aaf5c63df34a53d95269c65daeb3fd20819321f':
    raise SystemExit('Unexpected visibility scan edit')
file.write_text(text[:a] + updated + text[b:])
