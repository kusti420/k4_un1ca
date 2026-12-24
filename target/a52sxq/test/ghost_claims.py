#!/usr/bin/env python3
"""Finds claims of a built ROM that nothing can deliver or that nobody reads. Read-only.

  ghost_claims.py WORK_DIR [--soc sm7325] [--readers FILE]
  ghost_claims.py --selftest

1. Models and network graphs of 1 MB or more whose name says they were compiled for another Snapdragon.
2. Keys of system/etc/floating_feature.xml that no app, framework jar, library or program of the image names. These are
   notes: a line of text costs nothing and an app updated from a store may read it, but do not trust it to switch anything.
--readers writes every key with the files that name it. Exit 0 = clean, 1 = findings, 2 = could not look.
"""
import argparse
import collections
import contextlib
import io
import os
from pathlib import Path
import re
import sys
import tempfile
import zipfile

SOC = re.compile(r"(?<![a-z0-9])sm[4-8]\d{3}(?!\d)")
KEY = re.compile(rb"SEC_FLOATING_FEATURE_[A-Z0-9_]+")
MODELS = (".bin", ".dlc", ".tflite", ".onnx", ".caffemodel", ".dat")
FEATURES = "system/system/etc/floating_feature.xml"
# folder: why its models for another Snapdragon are still there
ACCEPTED = {
}


def foreign_models(root, soc, least=1 << 20):
    for folder, _, names in os.walk(root):
        for name in names:
            path = Path(folder, name)
            made_for = set(SOC.findall(name.lower()))
            if made_for and soc not in made_for and name.lower().endswith(MODELS) \
                    and not path.is_symlink() and path.stat().st_size >= least:
                yield path.relative_to(root), path.stat().st_size


def code(path):
    """The bytes of every dex and library in one file; compiled copies (odex, vdex) repeat the dex and are skipped."""
    with open(path, "rb") as file:
        magic = file.read(4)
        if magic == b"\x7fELF":
            yield magic + file.read()
        elif magic[:2] == b"PK":
            yield from packed(path)


def packed(source):
    with zipfile.ZipFile(source) as archive:
        for item in archive.infolist():
            if item.filename.endswith((".dex", ".so")):
                yield archive.read(item)
            elif item.filename.endswith((".apk", ".jar")):
                yield from packed(io.BytesIO(archive.read(item)))


def readers(root):
    found, files, errors = collections.defaultdict(set), 0, []
    for folder, _, names in os.walk(root):
        for name in names:
            path = Path(folder, name)
            if path.is_symlink() or not path.is_file() or name.endswith((".odex", ".oat", ".art", ".vdex", ".apex")):
                continue
            try:
                for data in code(path):
                    files += 1
                    for key in set(KEY.findall(data)):
                        found[key.decode()].add(str(path.relative_to(root)))
            except (OSError, zipfile.BadZipFile) as error:
                errors.append(f"{path.relative_to(root)}: {error}")
    return found, files, errors


def check(root, soc, readers_file=None):
    if not (root / FEATURES).is_file():
        print(f"NOT CHECKED: no {FEATURES} in {root}")
        return 2
    keys = re.findall(r"<(SEC_FLOATING_FEATURE_[A-Z0-9_]+)>", (root / FEATURES).read_text())
    found, files, errors = readers(root)
    if not keys or not found:
        print(f"NOT CHECKED: {len(keys)} keys, {files} code files, {len(found)} keys named in code")
        return 2
    findings = unread = 0
    for path, size in sorted(foreign_models(root, soc)):
        reason = ACCEPTED.get(str(path.parent))
        findings += not reason
        print("accepted" if reason else "GHOST MODEL", f"{path} {size / 1e6:.0f} MB", reason or "", sep="\t")
    for key in keys:
        if key not in found:
            unread += 1
            print("note: unread feature", key, "no code in the image names it", sep="\t")
    for error in errors:
        print("NOT READ", error, sep="\t")
    if readers_file:
        Path(readers_file).write_text("".join(f"{k}\t{','.join(sorted(found.get(k, [])))}\n" for k in keys))
    print(f"{len(keys)} keys, {unread} of them unread, {files} code files read, {findings} findings")
    return 2 if errors else int(findings > 0)


def selftest():
    def tree(folder, name, key):
        root = Path(folder)
        for path, data in {FEATURES: f"<a><SEC_FLOATING_FEATURE_{key}>TRUE</SEC_FLOATING_FEATURE_{key}></a>".encode(),
                           "odm/lib64/" + name: b"\0" * (1 << 20)}.items():
            (root / path).parent.mkdir(parents=True, exist_ok=True)
            (root / path).write_bytes(data)
        (root / "system/app").mkdir()
        with zipfile.ZipFile(root / "system/app/a.apk", "w") as archive:
            archive.writestr("classes.dex", b"dex\n\x20SEC_FLOATING_FEATURE_READ\0")
        return root

    failed = 0
    for name, key, wanted in (("model.sm7325.bin", "READ", 0), ("bm6a81v08s14n50.sm8850.bin", "READ", 1),
                              ("Detection_SM8850_SNPE238.dlc", "READ", 1), ("model.bin", "NOBODY", 0), ("model.bin", "READ_MORE", 0)):
        with tempfile.TemporaryDirectory() as folder:
            text = io.StringIO()
            with contextlib.redirect_stdout(text):
                got = check(tree(folder, name, key), "sm7325")
        good = got == wanted and ("unread feature" in text.getvalue()) == (key != "READ")
        print("ok  " if good else "FAIL", name, key, got)
        failed += not good
    with tempfile.TemporaryDirectory() as folder:
        failed += check(Path(folder), "sm7325") != 2
    return int(failed > 0)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("work_dir", nargs="?", type=Path)
    parser.add_argument("--soc", default="sm7325")
    parser.add_argument("--readers")
    parser.add_argument("--selftest", action="store_true")
    options = parser.parse_args()
    if options.selftest:
        sys.exit(selftest())
    if not options.work_dir:
        parser.error("WORK_DIR is missing")
    sys.exit(check(options.work_dir, options.soc.lower(), options.readers))
