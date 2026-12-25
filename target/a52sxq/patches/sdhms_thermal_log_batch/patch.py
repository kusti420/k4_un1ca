#!/usr/bin/env python3
"""One transaction for each save of thermal_log. patch.py DECODED_SDHMS_DIR

The class names are obfuscated, so everything is found by what it does and checked; anything unexpected stops the build.
flush()  Samsung's saveLog: writes the rows of five lists, then clears the lists; catches every Exception itself.
k4Save() begins a transaction and calls flush(). flush() commits it just before it clears the lists, so rows are only
         forgotten once they are stored. If flush() failed earlier, the transaction is still open: it is rolled back and
         flush() runs once more without one, which is Samsung's code as shipped. SQLite may already have rolled back
         by itself (storage full): the second rollback then throws, which must not end the service.
"""
import glob
import re
import sys


def one(items, what):
    items = list(items)
    if len(items) != 1:
        sys.exit("sdhms_thermal_log_batch: %s: %d matches" % (what, len(items)))
    return items[0]


def method(text, head):
    return one(re.finditer(r"^\.method [^\n]*%s\n.*?^\.end method$" % head, text, re.M | re.S), head)


root = sys.argv[1]
files = {f: open(f, encoding="utf-8").read() for f in glob.glob(root + "/smali*/**/*.smali", recursive=True)}
name = {re.search(r"^\.class [^\n]*?(L[^\s;]+;)$", s, re.M)[1]: f for f, s in files.items()}

path = one((f for f, s in files.items() if '"/data/log/thermal_log"' in s), "thermal log class")
s = files[path]
CLS = re.search(r"^\.class [^\n]*?(L[^\s;]+;)$", s, re.M)[1]
if "k4Save" in s:
    sys.exit("sdhms_thermal_log_batch: already patched")
DB = "Lcom/sec/android/sdhms/thermal/api/database/ThermalDatabase;"
FIELD = one(re.findall(r"^\.field private static (\w+):%s$" % re.escape(DB), s, re.M), "database field")
ROOM = one(re.findall(r"^\.super (\S+)$", files[name[DB]], re.M), "Room base class")

# Room's public getOpenHelper(), the helper's getWritableDatabase() and the framework database behind it
room = files[name[ROOM]]
OPEN, HELPER = one(re.findall(r"^\.method public (\w+)\(\)(L\S+;)\n(?:(?!^\.end method).)*?SupportSQLiteOpenHelper\.Factory",
                              room, re.M | re.S), "getOpenHelper")
helper = files[name[HELPER]]
WRITABLE, SDB = one(re.findall(r"^\.method public abstract (\w+)\(\)(L(?!java/)\S+;)$", helper, re.M),
                    "getWritableDatabase")
impl = one((t for t in files.values() if "\n.implements %s\n" % SDB in t
            and "Landroid/database/sqlite/SQLiteDatabase;->beginTransactionNonExclusive()V" in t), "database class")


def db_call(sig):
    body = re.compile(r"^\.method public (\w+)\(\)%s\n(?:(?!^\.end method).)*?SQLiteDatabase;->%s\(\)" % (sig[1], sig[0]),
                      re.M | re.S)
    m = one(body.findall(impl), sig[0])
    one(re.findall(r"^\.method public abstract %s\(\)%s$" % (m, sig[1]), files[name[SDB]], re.M), "interface " + sig[0])
    return "%s->%s()%s" % (SDB, m, sig[1])


BEGIN, OK, END, IN = map(db_call, (("beginTransactionNonExclusive", "V"), ("setTransactionSuccessful", "V"),
                                   ("endTransaction", "V"), ("inTransaction", "Z")))

# flush(): the only static ()V method that empties the lists; its callers are the 10 minute event and one more
LIST = "Ljava/util/concurrent/CopyOnWriteArrayList;"
CLEAR = "    invoke-virtual {v0}, %s->clear()V\n" % LIST
flush = one((m for m in re.finditer(r"^\.method public static (\w+)\(\)V\n.*?^\.end method$", s, re.M | re.S)
             if CLEAR in m[0]), "flush method")
FLUSH = "%s->%s()V" % (CLS, flush[1])
lists = one(re.findall(r"((?:    sget-object v0, %s->\w+:%s\n\s*%s\s*){5}):try_end_0\n    \.catch Ljava/lang/Exception;"
                       % (re.escape(CLS), re.escape(LIST), re.escape(CLEAR)), flush[0]), "clearing of the five lists")
if flush[0].count(CLEAR) != 5 or flush[0].count(":try_start_") != 2 or "->printStackTrace()V" not in flush[0]:
    sys.exit("sdhms_thermal_log_batch: flush changed")
new = flush[0].replace(lists, "    invoke-static {}, %s->k4Commit()V\n\n%s" % (CLS, lists))
new += """

.method private static k4Db()%(sdb)s
    .locals 1

    sget-object v0, %(cls)s->%(field)s:%(db)s

    invoke-virtual {v0}, %(db)s->%(open)s()%(helper)s

    move-result-object v0

    invoke-interface {v0}, %(helper)s->%(writable)s()%(sdb)s

    move-result-object v0

    return-object v0
.end method

.method private static k4Commit()V
    .locals 2

    invoke-static {}, %(cls)s->k4Db()%(sdb)s

    move-result-object v0

    invoke-interface {v0}, %(in)s

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, %(ok)s

    invoke-interface {v0}, %(end)s

    :cond_0
    return-void
.end method

.method public static k4Save()V
    .locals 2

    :try_start_0
    invoke-static {}, %(cls)s->k4Db()%(sdb)s

    move-result-object v0

    invoke-interface {v0}, %(begin)s

    invoke-static {}, %(flush)s

    invoke-interface {v0}, %(in)s

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, %(end)s
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    invoke-static {}, %(flush)s

    :cond_0
    return-void
.end method""" % dict(cls=CLS, sdb=SDB, field=FIELD, db=DB, open=OPEN, helper=HELPER, writable=WRITABLE, begin=BEGIN,
                      ok=OK, end=END, flush=FLUSH, **{"in": IN})

call = "    invoke-static {}, %s\n" % FLUSH
callers = [f for f, t in files.items() if FLUSH in t]
if len(callers) != 2 or any(files[f].count(FLUSH) != 1 or call not in files[f] for f in callers) \
        or sum("saveLog" in files[f] for f in callers) != 1:
    sys.exit("sdhms_thermal_log_batch: the callers of flush changed: %s" % callers)
open(path, "w", encoding="utf-8").write(s.replace(flush[0], new))
for f in callers:
    open(f, "w", encoding="utf-8").write(files[f].replace(call, call.replace(FLUSH, CLS + "->k4Save()V")))
print("thermal log: %s in one transaction" % FLUSH)
