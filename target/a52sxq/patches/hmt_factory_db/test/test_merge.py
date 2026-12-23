#!/usr/bin/env python3
"""Tests for merge_factory_db.py and customize.sh. --baseline checks the untouched donor DB (must fail)."""
import hashlib, os, sqlite3, subprocess, sys, tempfile, zipfile
from pathlib import Path

MOD = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(MOD))
sys.dont_write_bytecode = True
import merge_factory_db as m

FW = Path(os.environ.get("FW_DIR") or MOD.parents[3] / "out/fw")
APK = "system/system/priv-app/FactoryTestProvider/FactoryTestProvider.apk"
DONOR_APK, TARGET_APK = FW / "SM-S948B_EUX" / APK, FW / "SM-A528B_BTU" / APK
failed = []


def expect(ok, what):
    if not ok:
        failed.append(what)
        print("FAIL", what)


def query(path, sql):
    db = sqlite3.connect(f"file:{path}?mode=ro", uri=True)
    try:
        return db.execute(sql).fetchall()
    finally:
        db.close()


def extract(apk, to):
    to.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(apk) as z:
        z.extract("assets/DB_Version.txt", to)
        return Path(z.extract(m.ASSET, to))


def version(db):
    """(DB row, asset file): the provider recopies its /data DB when the old row differs from the file."""
    return query(db, m.VERSION_SQL)[0][0], (db.parent / "DB_Version.txt").read_text().strip()


def product(db, stock, donor_version):
    """What HMT sees on the A52s."""
    row, asset = version(db)
    expect(row == asset != donor_version, f"version {row}/{asset}: an updated phone keeps the donor tables")
    enabled = dict(query(db, "SELECT _action,_enable FROM HwTestMenu"))
    for action, name, want in (("100", "Receiver", "true"), ("101", "Speaker", "true"), ("300", "Vibration", "true"),
                               ("280", "HALL IC", "true"), ("420", "MLC", "false"), ("250", "S-PEN", "false"),
                               ("600", "MST Test", "false")):
        expect(enabled.get(action) == want, f"{name} (id {action}) enable is {enabled.get(action)}, want {want}")
    by_name = {r[0]: r[1:] for r in query(stock, "SELECT _name,_enable,_testcase FROM HwTestMenu")}
    for table in m.MENUS:
        names = {r[0]: r[1] for r in query(stock, f"SELECT _name,_enable FROM {table}")}
        for action, name, enable in query(db, f"SELECT _action,_name,_enable FROM {table}"):
            expect(enable != "true" or names.get(name) == "true", f"{table} {name} (id {action}) on, not on stock")
    expect(query(db, "SELECT _testcase FROM HwTestMenu WHERE _action='200'") == [(by_name["Touch"][1],)],
           "Touch grid is not the stock one")
    sysfs = "SELECT _id,_path,_match FROM Sysfs ORDER BY _id"
    ours, theirs = query(db, sysfs), query(stock, sysfs)
    expect(ours == theirs, f"Sysfs: {len(set(ours) ^ set(theirs))} rows differ from stock")
    for table in ("Feature", "HardwareSpec", "TestCase"):
        cols = [c[1] for c in query(db, f"PRAGMA table_info({table})") if c[1] != "idkey"]
        sql = f"SELECT {','.join(cols)} FROM {table}"
        ours, theirs = query(db, sql), query(stock, sql)
        i = cols.index("_id")
        ids = {r[i] for r in theirs}
        diff = set(theirs) ^ {r for r in ours if r[i] in ids}
        expect(not diff, f"{table}: {len(diff)} rows differ from stock")
    cases = {r[0] for r in query(stock, "SELECT _id FROM TestCase")}
    extra = [i for i, e in query(db, "SELECT _id,_enable FROM TestCase") if e == "true" and i not in cases]
    expect(not extra, f"test cases the A52s does not have are on: {extra}")


def fixture(path, donor):
    """A minimal DB with the schema and rows the merge requires."""
    db = sqlite3.connect(path)
    db.execute("CREATE TABLE Version(idkey integer primary key, _id TEXT, _value TEXT)")
    db.execute("INSERT INTO Version(_id,_value) VALUES ('FACTORY_DB_VERSION','1')")
    (path.parent / "DB_Version.txt").write_text("1")
    for t in m.MENUS:
        db.execute(f"CREATE TABLE {t}(idkey integer primary key, _action TEXT, _name TEXT, _enable TEXT, _testcase TEXT)")
        names = dict(m.DONOR_IDS[t]) if donor else {}
        have = set(names.values())
        for n, name in enumerate(x for x in m.TARGET_ROWS[t] if x not in have):
            names[f"9{n:02}"] = name
        db.executemany(f"INSERT INTO {t}(_action,_name,_enable) VALUES (?,?,'true')", names.items())
    for t in m.DATA:
        db.execute(f"CREATE TABLE {t}(idkey integer primary key, _id TEXT, _path TEXT, _value TEXT, _enable TEXT)")
        who = "donor" if donor else "stock"
        db.executemany(f"INSERT INTO {t}(_id,_path,_value) VALUES (?,?,?)", [(i, who, who) for i in m.TARGET_ROWS[t]])
    if donor:
        db.execute("INSERT INTO Sysfs(_id,_path) VALUES ('DONOR_NODE','donor')")
        db.execute("INSERT INTO TestCase(_id,_enable) VALUES ('DONOR_CASE','true')")
    db.commit()
    db.close()


def stops(tmp, what, donor_sql=None, stock_sql=None):
    donor, stock = tmp / "donor.db", tmp / "stock.db"
    for path, is_donor, sql in ((donor, True, donor_sql), (stock, False, stock_sql)):
        path.unlink(missing_ok=True)
        fixture(path, is_donor)
        if sql:
            db = sqlite3.connect(path)
            db.execute(sql)
            db.commit()
            db.close()
    before = hashlib.sha256(donor.read_bytes()).digest()
    try:
        m.merge(str(donor), str(stock))
    except (m.MergeError, sqlite3.Error):
        expect(hashlib.sha256(donor.read_bytes()).digest() == before, f"{what}: donor DB changed")
        expect(not Path(str(donor) + ".merge").exists(), f"{what}: work file left")
        return
    expect(what == "control", f"{what}: accepted")
    if what == "control":
        expect(query(donor, "SELECT _path FROM Sysfs WHERE _id='DONOR_NODE'") == [], "donor-only node kept")
        expect(query(donor, "SELECT _enable FROM TestCase WHERE _id='DONOR_CASE'") == [("false",)], "donor case on")
        expect(query(donor, "SELECT DISTINCT _value FROM HardwareSpec") == [("stock",)], "stock values not used")
        row, asset = version(donor)
        expect(row == asset != "1", "version not changed")


def customize(tmp, stock_apk, donor_db):
    apktool = tmp / "apktool"
    asset = apktool / "system/priv-app/FactoryTestProvider/FactoryTestProvider.apk" / m.ASSET
    asset.parent.mkdir(parents=True, exist_ok=True)
    asset.write_bytes(donor_db.read_bytes())
    (asset.parent / "DB_Version.txt").write_bytes((donor_db.parent / "DB_Version.txt").read_bytes())
    script = 'set -e; ABORT() { echo "$*" >&2; exit 1; }; LOG() { :; }; DECODE_APK() { :; }; source "$MODPATH/customize.sh"'
    env = dict(os.environ, MODPATH=str(MOD), APKTOOL_DIR=str(apktool), FW_DIR=str(stock_apk),
               TARGET_FIRMWARE_PATH="SM-A528B_BTU", PYTHONDONTWRITEBYTECODE="1")
    return subprocess.run(["bash", "-c", script], env=env, capture_output=True).returncode, asset


def main():
    real = DONOR_APK.is_file() and TARGET_APK.is_file()
    with tempfile.TemporaryDirectory() as d:
        tmp = Path(d)
        if "--baseline" in sys.argv:
            if not real:
                sys.exit(f"no firmware under {FW}")
            donor = extract(DONOR_APK, tmp / "d")
            product(donor, extract(TARGET_APK, tmp / "s"), version(donor)[1])
        else:
            stops(tmp, "control")
            stops(tmp, "stock row missing", stock_sql="DELETE FROM HwTestMenu WHERE _name='MLC'")
            stops(tmp, "stock table missing", stock_sql="DROP TABLE Sysfs")
            stops(tmp, "donor table missing", donor_sql="DROP TABLE TestCase")
            stops(tmp, "stock column missing", stock_sql="ALTER TABLE Feature DROP COLUMN _value")
            stops(tmp, "donor version file differs", donor_sql="UPDATE Version SET _value='2'")
            stops(tmp, "donor renumbered", donor_sql="UPDATE HwTestMenu SET _action='421' WHERE _action='420'")
            stops(tmp, "duplicate stock name", stock_sql="INSERT INTO HwTestMenu(_name,_enable) VALUES ('MLC','true')")
            (tmp / "c").mkdir()
            fixture(tmp / "c/c.db", True)
            expect(customize(tmp / "missing", tmp / "nowhere", tmp / "c/c.db")[0] != 0, "no stock APK: build goes on")
            if real:
                stock, donor = extract(TARGET_APK, tmp / "s"), extract(DONOR_APK, tmp / "d")
                rc, merged = customize(tmp / "real", FW, donor)
                expect(rc == 0, "customize.sh failed on the firmware DBs")
                product(merged, stock, version(donor)[1])
                again = customize(tmp / "again", FW, donor)[1]
                expect(version(again) == version(merged), "the version is not reproducible")
                expect(query(merged, "PRAGMA integrity_check") == [("ok",)], "merged DB is damaged")
                rc, _ = customize(tmp / "bad", FW, tmp / "c/c.db")
                expect(rc != 0, "a donor DB without the schema: build goes on")
            else:
                print(f"SKIPPED PART: no firmware under {FW}, real DBs not checked")
    print(f"hmt_factory_db: {len(failed)} problem(s)" + (" (untouched donor DB)" if "--baseline" in sys.argv else ""))
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
