#!/usr/bin/env python3
"""Merge the stock target factory DB into the donor one (donor schema and ids, target values).

merge_factory_db.py DONOR_DB TARGET_PROVIDER_APK    (DONOR_DB is rewritten only on success)

The donor test app (HMT) asks for rows by the donor's numeric ids, so the target DB cannot replace it.
Menu rows are matched by test name, the other tables by _id.

The provider keeps its own copy in /data and replaces it only when FACTORY_DB_VERSION differs from
assets/DB_Version.txt, so both get a number derived from the merged rows: an update takes the new tables.
"""
import hashlib, os, shutil, sqlite3, sys, tempfile, zipfile

ASSET = "assets/factoryproviderdb.db"
VERSION_SQL = "SELECT _value FROM Version WHERE _id='FACTORY_DB_VERSION'"
MENUS = ("HwTestMenu", "SensorTestMenu")
DATA = ("Sysfs", "Feature", "HardwareSpec", "TestCase")
# Ids HMT has hard coded; a donor that renumbers them needs a new look at this patch.
DONOR_IDS = {
    "HwTestMenu": {"100": "Receiver", "101": "Speaker", "102": "Speaker(R)", "200": "Touch", "250": "S-PEN",
                   "280": "HALL IC", "300": "Vibration", "310": "LED", "420": "MLC", "600": "MST Test"},
    "SensorTestMenu": {"1": "Sub Accelerometer", "2": "Sub2 Accelerometer", "3": "Accelerometer High-G",
                       "101": "Sub Gyroscope", "102": "Sub2 Gyroscope", "202": "Sub Magnetic"},
}
# Rows the target DB must have. Without them the merge would silently hide a test or keep donor values.
TARGET_ROWS = {
    "HwTestMenu": ("Receiver", "Speaker", "Vibration", "HALL IC", "MLC", "Touch", "S-PEN"),
    "SensorTestMenu": ("Accelerometer", "Gyroscope", "Magnetic", "Fingerprint"),
    "Sysfs": ("DIGITAL_HALL_IC_SELFTEST", "GRIP_IRQ_COUNT"),
    "Feature": ("CHIPSET_NAME", "SPEAKER_COUNT", "SUPPORT_EPEN"),
    "HardwareSpec": ("TSP_X_AXIS_CHANNEL", "TSP_Y_AXIS_CHANNEL"),
    "TestCase": ("HALL_IC_TEST", "HALL_IC_TEST_2ND"),
}


class MergeError(Exception):
    pass


def columns(db, table):
    return [r[1] for r in db.execute(f'PRAGMA table_info("{table}")') if r[1] != "idkey"]


def check(donor, target):
    for table in MENUS + DATA:
        key = "_name" if table in MENUS else "_id"
        need = [key, "_action", "_enable", "_testcase"] if table in MENUS else [key]
        have_d, have_t = columns(donor, table), columns(target, table)
        missing = [c for c in need if c not in have_d] + [c for c in have_d if c not in have_t]
        if not have_d or missing:
            raise MergeError(f"{table}: table or column missing ({', '.join(missing) or 'no donor table'})")
        rows = {r[0] for r in target.execute(f'SELECT {key} FROM "{table}"')}
        lost = [r for r in TARGET_ROWS[table] if r not in rows]
        if lost:
            raise MergeError(f"{table}: target DB has no row {', '.join(lost)}")
    for table, ids in DONOR_IDS.items():
        for action, name in ids.items():
            got = [r[0] for r in donor.execute(f'SELECT _name FROM "{table}" WHERE _action=?', (action,))]
            if got != [name]:
                raise MergeError(f"{table}: donor id {action} is {got}, expected {name}")


def merge_menu(donor, target, table):
    rows = list(target.execute(f'SELECT _name,_enable,_testcase FROM "{table}"'))
    stock = {r[0]: r[1:] for r in rows}
    if len(stock) != len(rows):
        raise MergeError(f"{table}: duplicate test name in the target DB")
    used = set()
    # The donor lists some names twice (Touch 200/203): the lowest id is the test HMT opens.
    for idkey, name in donor.execute(f'SELECT idkey,_name FROM "{table}" ORDER BY CAST(_action AS INTEGER)').fetchall():
        if name in stock and name not in used:
            used.add(name)
            donor.execute(f'UPDATE "{table}" SET _enable=?,_testcase=? WHERE idkey=?', (*stock[name], idkey))
        else:
            donor.execute(f'UPDATE "{table}" SET _enable=\'false\' WHERE idkey=?', (idkey,))


def merge_data(donor, target, table):
    cols = columns(donor, table)
    names = ",".join(f'"{c}"' for c in cols)
    rows = target.execute(f'SELECT {names} FROM "{table}" ORDER BY idkey').fetchall()
    ids = {r[cols.index("_id")] for r in rows}
    donor.executemany(f'DELETE FROM "{table}" WHERE _id=?', [(i,) for i in ids])
    donor_only = [r[0] for r in donor.execute(f'SELECT DISTINCT _id FROM "{table}"') if r[0] not in ids]
    if table == "Sysfs":
        # A node the target firmware does not name: HMT treats a missing row like a missing file.
        donor.executemany('DELETE FROM Sysfs WHERE _id=?', [(i,) for i in donor_only])
    elif table == "TestCase":
        donor.executemany('UPDATE TestCase SET _enable=\'false\' WHERE _id=? AND _enable=\'true\'',
                          [(i,) for i in donor_only])
    donor.executemany(f'INSERT INTO "{table}" ({names}) VALUES ({",".join("?" * len(cols))})', rows)


def stamp(db, old):
    """A version that follows the merged rows. Decimal like Samsung's."""
    rows = hashlib.sha256()
    for table in MENUS + DATA:
        cols = ",".join(f'"{c}"' for c in columns(db, table))
        rows.update(repr(db.execute(f'SELECT {cols} FROM "{table}" ORDER BY idkey').fetchall()).encode())
    new = str(int(rows.hexdigest()[:8], 16))
    if new == old:
        raise MergeError("the merged version equals the donor's")
    db.execute("UPDATE Version SET _value=? WHERE _id='FACTORY_DB_VERSION'", (new,))
    return new


def merge(donor_path, target_path):
    version_path = os.path.join(os.path.dirname(donor_path), "DB_Version.txt")
    with open(version_path) as f:
        shipped = f.readline().strip()
    work = donor_path + ".merge"
    shutil.copyfile(donor_path, work)
    donor = target = None
    try:
        donor = sqlite3.connect(work)
        target = sqlite3.connect(f"file:{target_path}?mode=ro", uri=True)
        check(donor, target)
        if donor.execute(VERSION_SQL).fetchall() != [(shipped,)]:
            raise MergeError(f"donor DB version does not match DB_Version.txt ({shipped}): the update check changed")
        for table in MENUS:
            merge_menu(donor, target, table)
        for table in DATA:
            merge_data(donor, target, table)
        version = stamp(donor, shipped)
        donor.commit()
        donor.close()
        os.rename(work, donor_path)
        with open(version_path, "w") as f:
            f.write(version)
    finally:
        for db in (donor, target):
            if db:
                db.close()
        if os.path.exists(work):
            os.remove(work)


def main(argv):
    if len(argv) != 3:
        print(__doc__, file=sys.stderr)
        return 2
    donor, apk = argv[1:]
    try:
        if not os.path.isfile(donor):
            raise MergeError(f"donor DB not found: {donor}")
        with tempfile.TemporaryDirectory() as tmp:
            with zipfile.ZipFile(apk) as z:
                target = z.extract(ASSET, tmp)
            merge(donor, target)
    except (MergeError, KeyError, OSError, sqlite3.Error, zipfile.BadZipFile) as e:
        print(f"merge_factory_db: {e}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
