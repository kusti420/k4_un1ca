#!/usr/bin/env python3
# Emergency tool (host side, not used by the build): remove one module from Android 17's list of active Play-updated
# APEX images, so apexd falls back to that module's /system version on the next boot (see tethering/customize.sh,
# "Recovery if a Tethering train breaks boot"). From TWRP with /metadata mounted:
# Omit the output path to inspect just the named entry without writing a file.
#   adb pull /metadata/apex/images/active active
#   drop_active_apex.py active com.android.tethering active.new      # prints what it keeps and drops
#   adb push active.new /metadata/apex/images/active
#   adb shell chcon u:object_r:apex_metadata_file:s0 /metadata/apex/images/active; adb shell chmod 0640 /metadata/apex/images/active
# Format (apex_image_list.proto): repeated Entry entries = 1; Entry { string image_name = 1; string apex_name = 2; }
import argparse
from pathlib import Path


def varint(data, pos):
    value = 0
    for shift in range(0, 35, 7):
        if pos >= len(data):
            raise ValueError("truncated protobuf length or key")
        byte = data[pos]
        pos += 1
        value |= (byte & 127) << shift
        if byte < 128 and value <= 0xffffffff:
            return value, pos
    raise ValueError("invalid protobuf length or key")


def fields(data):
    pos = 0
    while pos < len(data):
        start = pos
        key, pos = varint(data, pos)
        if key & 7 != 2 or not key >> 3:
            raise ValueError(f"unexpected key at {start}")
        size, pos = varint(data, pos)
        end = pos + size
        if end > len(data):
            raise ValueError(f"truncated field at {start}")
        yield key >> 3, data[pos:end], data[start:end]
        pos = end


def inspect(data, apex):
    keep, matches = [], []
    for num, val, raw in fields(data):
        if num != 1:
            raise ValueError(f"unexpected top-level field {num}")
        entry = {}
        for tag, text, _ in fields(val):
            if tag not in (1, 2) or tag in entry or not text:
                raise ValueError(f"unexpected, repeated or empty entry field {tag}")
            entry[tag] = text.decode("utf-8")
        if entry.keys() != {1, 2}:
            raise ValueError("incomplete image list entry")
        if entry[2] == apex:
            matches.append(entry[1])
        else:
            keep.append(raw)
    if len(matches) != 1:
        raise ValueError(f"{apex}: {len(matches)} entries")
    return matches[0], b"".join(keep)


def main():
    parser = argparse.ArgumentParser(description="Inspect one APEX image or write a filtered copy.")
    parser.add_argument("src", type=Path)
    parser.add_argument("apex")
    parser.add_argument("dst", nargs="?", type=Path, help="new file, omit for read-only inspection")
    args = parser.parse_args()
    try:
        image, result = inspect(args.src.read_bytes(), args.apex)
        if args.dst is None:
            print(f"{args.apex} image {image!r}")
            return
        with args.dst.open("xb") as out:
            out.write(result)
        print(f"Excluded {args.apex} image {image!r} from {args.dst}")
    except (OSError, ValueError) as error:
        parser.error(str(error))


if __name__ == "__main__":
    main()
