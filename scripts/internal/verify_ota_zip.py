"""Check the staged OTA before it replaces an existing build."""
import hashlib
import io
import re
import shutil
import struct
import subprocess
import sys
import zipfile


def check_full_groups(operations, sizes):
    """Replay the full builder's group operations in recovery order."""
    if operations[0] != ["remove_all_groups"]:
        raise ValueError("full layout must reset groups first")
    remaining, membership = {}, {}
    for fields in operations[1:]:
        if len(fields) != 3:
            raise ValueError(f"invalid full layout operation: {fields}")
        op, name, value = fields
        if op == "add_group":
            if name in remaining or not value.isascii() or not value.isdigit() or not int(value):
                raise ValueError(f"invalid group: {name}")
            remaining[name] = int(value)
        elif op == "add":
            if name in membership or value not in remaining:
                raise ValueError(f"invalid group assignment for {name}")
            membership[name] = value
        elif op == "resize":
            if name not in membership:
                raise ValueError(f"resize before adding {name}")
            group = membership[name]
            remaining[group] -= sizes[name] * 4096
            if remaining[group] < 0:
                raise ValueError(f"partition group {group} exceeds capacity")
        else:
            raise ValueError(f"unexpected full layout operation: {op}")


def check_delta_operations(operations, sizes, added, shrinking):
    """Check transitions emitted by GENERATE_OP_LIST without a source image."""
    arity = {"remove": 2, "remove_group": 2, "add_group": 3, "resize_group": 3,
             "move": 3, "add": 3, "resize": 3}
    removed, created, resized, moved = set(), set(), set(), set()
    for fields in operations:
        op = fields[0]
        if len(fields) != arity.get(op):
            raise ValueError(f"invalid incremental operation: {fields}")
        name = fields[1]
        if op == "remove":
            if name in removed | added | sizes.keys() | moved:
                raise ValueError(f"conflicting removal of {name}")
            removed.add(name)
        elif op == "add":
            if name in created or name not in sizes or name in resized or name in shrinking:
                raise ValueError(f"invalid incremental addition of {name}")
            created.add(name)
        elif op == "resize":
            resized.add(name)
        elif op == "move":
            if name in removed or name in added:
                raise ValueError(f"invalid move of {name}")
            moved.add(name)
        elif op in ("add_group", "resize_group"):
            if not re.fullmatch(r"[0-9]+", fields[2]) or not int(fields[2]):
                raise ValueError(f"invalid incremental group size: {fields}")
    return removed


def partition_layout(archive):
    sizes, added = {}, set()
    full = False
    changes = {}
    operations = []
    name = "dynamic_partitions_op_list"
    if name in archive.namelist():
        for line in archive.read(name).decode().splitlines():
            # GENERATE_OP_LIST records the source size only in this annotation.
            change = re.fullmatch(r"# (Grow|Shrink) partition (\w+) from (\d+) to (\d+)", line)
            if change:
                direction, part, old, new = change.groups()
                old, new = int(old), int(new)
                if (part in changes or old % 4096 or old == new or
                        (direction == "Shrink") != (old > new)):
                    raise ValueError(f"inconsistent resize annotation: {line}")
                changes[part] = old, new
            fields = line.split()
            if not fields or fields[0].startswith("#"):
                continue
            operations.append(fields)
            if fields[0] == "remove_all_groups":
                full = True
            elif fields[0] == "add" and len(fields) == 3:
                added.add(fields[1])
            elif fields[0] == "resize":
                if len(fields) != 3 or not fields[2].isdigit():
                    raise ValueError(f"invalid resize: {line}")
                size = int(fields[2])
                if size <= 0 or size % 4096 or fields[1] in sizes:
                    raise ValueError(f"invalid or duplicate resize: {line}")
                sizes[fields[1]] = size // 4096
    if full:
        check_full_groups(operations, sizes)
    for part, (old, new) in changes.items():
        if sizes.get(part) != new // 4096 or new % 4096 or (old == 0) != (part in added):
            raise ValueError(f"resize disagrees with layout for {part}")
    if set(sizes) - added - changes.keys():
        raise ValueError("missing incremental resize direction")
    shrinking = {part for part, (old, new) in changes.items() if old > new}
    removed = set() if full else check_delta_operations(operations, sizes, added, shrinking)
    return sizes, added, full, shrinking, removed


def stream_sizes(lines, limit=None, complete=False):
    """Check img2sdat v4 destinations and return required stream lengths."""
    if lines.readline().strip() != b"4":
        raise ValueError("unsupported transfer list version")
    header = [lines.readline().strip() for _ in range(3)]
    if not all(n.isdigit() for n in header):
        raise ValueError("invalid transfer header")
    blocks = written = patch_end = 0
    spans = []
    destinations = {b"new": 1, b"zero": 1, b"erase": 1, b"move": 2,
                    b"bsdiff": 5, b"imgdiff": 5}
    for line in lines:
        fields = line.split()
        if not fields:
            continue
        op = fields[0]
        # A full install and newly added partitions have no source image,
        # even if a delta command happens to cover every destination block.
        if complete and op not in (b"new", b"zero", b"erase"):
            raise ValueError(f"source-dependent or unknown full transfer: {op!r}")
        if op in (b"stash", b"free"):
            continue
        if op not in destinations or len(fields) <= destinations[op]:
            raise ValueError(f"unknown or incomplete transfer: {op!r}")
        if op in (b"bsdiff", b"imgdiff"):
            if not all(n.isdigit() for n in fields[1:3]) or not int(fields[2]):
                raise ValueError("invalid patch extent")
            patch_end = max(patch_end, int(fields[1]) + int(fields[2]))
        if destinations[op] == 1 and len(fields) != 2:
            raise ValueError("invalid range command")
        numbers = fields[destinations[op]].split(b",")
        if not all(n.isdigit() for n in numbers):
            raise ValueError("invalid destination syntax")
        count, *bounds = map(int, numbers)
        if not count or count % 2 or count != len(bounds):
            raise ValueError("invalid destination range count")
        previous = 0
        for start, end in zip(bounds[::2], bounds[1::2]):
            if start < previous or end <= start or (limit is not None and end > limit):
                raise ValueError(f"invalid destination [{start}, {end}) for {limit} blocks")
            spans.append((start, end))
            previous = end
            if op == b"new":
                blocks += end - start
            # blockimgdiff excludes erase operations from the progress total.
            if op != b"erase":
                written += end - start
    if written != int(header[0]):
        raise ValueError("transfer block count disagrees with header")
    previous = 0
    for start, end in sorted(spans):
        if start < previous or (complete and start != previous):
            raise ValueError(f"overlap or uncovered destination near block {start}")
        previous = end
    # Incrementals can leave unchanged ranges untouched.
    if complete and previous != limit:
        raise ValueError("missing resize or incomplete full partition coverage")
    return blocks * 4096, patch_end


def decoded_size(stream):
    # Use the builder's existing Brotli CLI. Neither side materializes an image.
    with subprocess.Popen(["brotli", "-d", "-c"], stdin=subprocess.PIPE,
                          stdout=subprocess.PIPE) as decoder:
        with subprocess.Popen(["wc", "-c"], stdin=decoder.stdout, stdout=subprocess.PIPE) as counter:
            decoder.stdout.close()
            try:
                with decoder.stdin:
                    shutil.copyfileobj(stream, decoder.stdin, 1024 * 1024)
            finally:
                result, _ = counter.communicate()
            if decoder.wait() or counter.returncode:
                raise ValueError("Brotli stream did not decode cleanly")
            return int(result)


def check_routes(archive, edify, sizes, added, full, shrinking, removed):
    """Match the literal dynamic calls emitted by the two OTA builders."""
    info = archive.read("build_info.txt").splitlines() if "build_info.txt" in archive.namelist() else []
    if b"device=a52sxq" in info and removed & {"system", "vendor", "product", "odm"}:
        raise ValueError("incremental removes a required A52s partition")
    if b"device=a52sxq" in info and b"incremental=0" in info:
        if not full or not {"system", "vendor", "product", "odm"} <= added:
            raise ValueError("incomplete A52s full OTA layout")
    if "dynamic_partitions_op_list" not in archive.namelist():
        if re.search(r'\bblock_image_update\s*\(\s*map_partition\s*\(', edify):
            raise ValueError("dynamic write without partition operations")
        return
    metadata = list(re.finditer(
        r'\bupdate_dynamic_partitions\s*\(\s*package_extract_file\s*\(\s*"dynamic_partitions_op_list"\s*\)',
        edify))
    unchanged = archive.read("dynamic_partitions_op_list") == b"# Unchanged dynamic partition layout\n"
    if unchanged and not any(re.fullmatch(rb"incremental=[1-9][0-9]*", line) for line in info):
        raise ValueError("unchanged layout requires an incremental source")
    if len(metadata) != (0 if unchanged else 1):
        raise ValueError("unexpected number of dynamic partition metadata updates")
    writes = {}
    pattern = re.compile(
        r'block_image_update\s*\(\s*map_partition\s*\(\s*"(\w+)"\s*\)\s*,\s*'
        r'package_extract_file\s*\(\s*"([^"]+)"\s*\)\s*,\s*"([^"]+)"\s*,\s*"([^"]+)"\s*\)')
    for call in re.finditer(r'\bblock_image_update\s*\(', edify):
        match = pattern.match(edify, call.start())
        if not match:
            raise ValueError("unrecognized dynamic partition write")
        part, listing, data, patch = match.groups()
        if (part in writes or listing != part + ".transfer.list" or
                data not in (part + ".new.dat", part + ".new.dat.br") or patch != part + ".patch.dat"):
            raise ValueError(f"duplicate or mismatched write to {part}")
        # Shrinks must consume source blocks before the resize. New and
        # growing partitions need their destination space allocated first.
        if not unchanged and (call.start() < metadata[0].start()) != (part in shrinking):
            raise ValueError(f"wrong write order relative to resize for {part}")
        writes[part] = data
    # The builder omits only byte-identical images. A resize changes the
    # sparse header, so even shrinks must have a matching recovery write.
    if removed & writes.keys() or not sizes.keys() <= writes.keys():
        raise ValueError("incremental write disagrees with removal or resize")
    if not added <= writes.keys() or (full and (not added or writes.keys() != added or added != set(sizes))):
        raise ValueError("partition layout disagrees with recovery writes")
    return writes


def image_digest(archive, name):
    if archive.namelist().count(name) != 1 or not archive.getinfo(name).file_size:
        raise ValueError(f"missing, empty or duplicate image: {name}")
    digest = hashlib.sha256()
    with archive.open(name) as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def check_boot_routes(edify):
    """Check each initial and fallback triplet generated by the A52s selector."""
    parts = {"boot", "vendor_boot", "dtbo"}
    writes = list(re.finditer(
        r'\bpackage_extract_file\s*\(\s*"(boot|vendor_boot|dtbo)\.img"', edify))
    if not writes or len(writes) % len(parts):
        raise ValueError("incomplete boot image writes")
    for start in range(0, len(writes), len(parts)):
        group = writes[start:start + len(parts)]
        if {call[1] for call in group} != parts:
            raise ValueError("duplicate or missing boot image write")
        for call in group:
            part = call[1]
            route = rf'\s*,\s*"/dev/block/bootdevice/by-name/{part}"\s*\)\s*\|\|\s*abort\s*\('
            if not re.compile(route).match(edify, call.end()):
                raise ValueError(f"misrouted or unchecked write for {part}.img")


def check_boot_images(archive, targets=None):
    """Check final archive bytes independently of the selector work directory."""
    manifest = "kernels/kernels.conf"
    packages = {name for name in archive.namelist()
                if name.startswith("kernels/kernel-") and name.endswith(".zip")}
    if manifest not in archive.namelist():
        if packages:
            raise ValueError("recovery packages without kernel manifest")
        return
    sections = {}
    current = None
    for line in archive.read(manifest).decode().splitlines():
        if line.startswith("[") and line.endswith("]"):
            current = line[1:-1]
            if current in sections:
                raise ValueError(f"duplicate kernel ID: {current}")
            sections[current] = {}
        elif current and re.match(r"^\w+=", line):
            key, value = line.split("=", 1)
            if key in sections[current]:
                raise ValueError(f"duplicate {current} field: {key}")
            sections[current][key] = value

    defaults = [entry for entry in sections.values() if entry.get("default") == "1"]
    if len(defaults) != 1 or defaults[0].get("enabled") != "1":
        raise ValueError("expected one enabled default kernel")
    default = defaults[0]
    for part in ("boot", "vendor_boot", "dtbo"):
        name = part + ".img"
        actual = image_digest(archive, name)
        if actual != default.get(part + "_sha256"):
            raise ValueError(f"{name} disagrees with default kernel manifest")
        if targets is not None and actual != image_digest(targets, name):
            raise ValueError(f"{name} differs from target files")

    # Optional recovery packages live in the OTA. Other selector packages
    # (including 6.12 SUSFS) live inside system and are not outer ZIP entries.
    # The installer extracts fixed filenames, independent of manifest paths.
    # An enabled root-free option always ships both it and the rooted restore.
    if sections.get("5.4-rootfree", {}).get("enabled") == "1":
        required = {"kernels/kernel-5.4.zip", "kernels/kernel-5.4-rootfree.zip"}
        if required - packages:
            raise ValueError(f"missing recovery packages: {sorted(required - packages)}")
    for path in sorted(packages):
        kernel_id = path[len("kernels/kernel-"):-4]
        entry = sections.get(kernel_id, {})
        if entry.get("enabled") != "1" or entry.get("package") != path[len("kernels/"):]:
            raise ValueError(f"recovery package disagrees with kernel manifest: {path}")
        if (str(archive.getinfo(path).file_size) != entry.get("size") or
                image_digest(archive, path) != entry.get("sha256")):
            raise ValueError(f"wrong recovery package: {path}")
        with zipfile.ZipFile(io.BytesIO(archive.read(path))) as nested:
            for part in ("boot", "vendor_boot", "dtbo"):
                if image_digest(nested, part + ".img") != entry.get(part + "_sha256"):
                    raise ValueError(f"{path} contains inconsistent {part}.img")


def check_descriptors(archive):
    """Check local and streaming size/CRC records that testzip() skips."""
    items = sorted(archive.infolist(), key=lambda item: item.header_offset)
    for index, item in enumerate(items):
        limit = items[index + 1].header_offset if index + 1 < len(items) else archive.start_dir
        stream = archive.fp
        stream.seek(item.header_offset)
        header = stream.read(30)
        if len(header) != 30 or not header.startswith(b"PK\x03\x04"):
            raise ValueError(f"invalid local header: {item.filename}")
        flags, method = struct.unpack_from("<HH", header, 6)
        crc, compressed, size, name_len, extra_len = struct.unpack_from("<IIIHH", header, 14)
        if (flags ^ item.flag_bits) & 8 or method != item.compress_type:
            raise ValueError(f"inconsistent local encoding: {item.filename}")
        if not flags & 8:
            if crc != item.CRC:
                raise ValueError(f"inconsistent local CRC: {item.filename}")
            # ZIP64 stores only the sizes replaced by sentinel values, in
            # uncompressed then compressed order. Offsets belong to the directory.
            expected_sizes = b""
            for value, actual in ((size, item.file_size), (compressed, item.compress_size)):
                if value == 0xffffffff:
                    expected_sizes += struct.pack("<Q", actual)
                elif value != actual:
                    raise ValueError(f"inconsistent local size: {item.filename}")
            if expected_sizes:
                stream.seek(name_len, 1)
                extra = stream.read(extra_len)
                pos = 0
                while pos + 4 <= len(extra):
                    tag, length = struct.unpack_from("<HH", extra, pos)
                    pos += 4
                    if tag == 1:
                        if length > len(extra) - pos or not extra[pos:pos + length].startswith(expected_sizes):
                            raise ValueError(f"inconsistent ZIP64 sizes: {item.filename}")
                        break
                    pos += length
                else:
                    raise ValueError(f"missing ZIP64 sizes: {item.filename}")
            continue
        offset = stream.tell() + name_len + extra_len + item.compress_size
        # A ZIP64 offset alone does not widen the descriptor's size fields.
        wide = 0xffffffff in (compressed, size) or max(item.compress_size, item.file_size) >= 0xffffffff
        expected = struct.pack("<IQQ" if wide else "<III",
                               item.CRC, item.compress_size, item.file_size)
        if offset + len(expected) > limit:
            raise ValueError(f"missing data descriptor: {item.filename}")
        stream.seek(offset)
        record = stream.read(min(limit - offset, len(expected) + 4))
        if not record.startswith((expected, b"PK\x07\x08" + expected)):
            raise ValueError(f"inconsistent data descriptor: {item.filename}")


def verify(path):
    with zipfile.ZipFile(path) as archive:
        check_descriptors(archive)
        entries = set()
        for item in archive.infolist():
            if item.filename in entries:
                raise ValueError(f"duplicate entry {item.filename}")
            entries.add(item.filename)

        def require(name, allow_empty=False):
            if name not in entries:
                raise ValueError(f"missing entry {name}")
            if not allow_empty and not archive.getinfo(name).file_size:
                raise ValueError(f"empty entry {name}")

        script = "META-INF/com/google/android/updater-script"
        for name in (script, "META-INF/com/google/android/update-binary", "META-INF/com/android/metadata"):
            require(name)

        # Both builders emit literal extraction paths. Block updates also
        # take two data filenames directly, either of which may be empty.
        edify = archive.read(script).decode("utf-8")
        edify = re.sub(r"(?m)^[ \t]*#.*$", "", edify)
        for name in re.findall(r'\bpackage_extract_file\s*\(\s*"([^"]+)"', edify):
            require(name)
        layout = partition_layout(archive)
        sizes, added, full = layout[:3]
        check_routes(archive, edify, *layout)
        commands = {}
        for name in re.findall(r'"([\w.-]+\.(?:new\.dat(?:\.br)?|patch\.dat))"', edify):
            part, stream = name.split(".", 1)
            if part not in commands:
                listing = part + ".transfer.list"
                require(listing)
                with archive.open(listing) as lines:
                    commands[part] = stream_sizes(lines, sizes.get(part), full or part in added)
            expected, patch_end = commands[part]
            require(name, allow_empty=True)
            actual = archive.getinfo(name).file_size
            if stream == "patch.dat":
                if actual < patch_end:
                    raise ValueError(f"{name} requires {patch_end} bytes, found {actual}")
                continue
            if stream.endswith(".br"):
                with archive.open(name) as data:
                    actual = decoded_size(data)
            if actual != expected:
                raise ValueError(f"{name} expected {expected} decoded bytes, found {actual}")

        if "kernels/kernels.conf" in entries:
            check_boot_routes(edify)
        check_boot_images(archive)

        # Stream every member, including ZIP64 payloads, with bounded memory.
        bad = archive.testzip()
        if bad is not None:
            raise ValueError(f"CRC or ZIP structure failure in {bad}")


if __name__ == "__main__":
    try:
        verify(sys.argv[1])
    except (ValueError, OSError, zipfile.BadZipFile) as exc:
        sys.exit(f"Invalid OTA: {exc}")
