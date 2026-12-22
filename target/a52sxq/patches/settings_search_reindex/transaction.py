"""Preserve the full-index invalidators until SQLite confirms the main write."""
from pathlib import Path
import re
import sys

path, = Path(sys.argv[1]).glob('smali*/com/android/settings/intelligence/search/indexing/DatabaseIndexingManager.smali')
text = path.read_text()

def edit(name, transform):
    global text
    start = '.method public ' + name + '('
    if text.count(start) != 1:
        raise SystemExit('Unexpected method count for ' + name)
    a = text.index(start)
    b = text.index('.end method', a)
    text = text[:a] + transform(text[a:b]) + text[b:]

def add(body, anchor, extra):
    if body.count(anchor) != 1:
        raise SystemExit('Missing or ambiguous index instruction: ' + anchor)
    return body if anchor + extra in body else body.replace(anchor, anchor + extra)

def writer(body):
    # A row count of zero is a valid commit. Reserve -1 for the missing handle,
    # the common SQLiteException rollback and a full disk at endTransaction.
    if (body.count('return v3') != 2 or body.count('goto :goto_4') != 2
            or body.count('->endTransaction()V') != 2
            or body.count('->setTransactionSuccessful()V') != 1):
        raise SystemExit('Unexpected index transaction exits')
    for anchor in ('    if-nez v2, :cond_0\n', '    :catch_2\n', '    :goto_4\n'):
        body = add(body, anchor, '    const/4 v3, -0x1\n\n')
    return body

def caller(body):
    # The elapsed-time long in v13/v14 is dead here. Keep normal completion
    # callbacks and all provider, enterprise, locale and build logic unchanged.
    update, = re.findall(r'^    invoke-virtual .*;->updateDatabase\(L[^;]+;ZZ\)I\n', body, re.M)
    mark, = re.findall(r'^    invoke-static .*IndexDatabaseHelper;->setIndexed\(.*\)V\n', body, re.M)
    capture = '    move-result v13\n'
    guard = '    if-ltz v13, :index_uncommitted\n\n'
    label = '\n    :index_uncommitted\n'
    body = add(body, update, capture)
    body = add(body, mark, label)
    if guard + mark not in body:
        body = body.replace(mark, guard + mark)
    gap = body.split(update + capture)[1].split(guard + mark)[0]
    if (guard + mark not in body.split(update + capture)[1] or re.search(r'\bv13\b', gap)
            or body.count(':index_uncommitted') != 2):
        raise SystemExit('Unexpected index result lifetime')
    return body

edit('updateDatabase', writer)
edit('performIndexing', caller)
path.write_text(text)
