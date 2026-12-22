#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp -r src/stubs "$tmp/"
sed -i 's/throw new RuntimeException();/return d;/g' "$tmp/stubs/android/os/SystemProperties.java"
sed -i 's/throw new RuntimeException();/return 0;/g' "$tmp/stubs/android/util/Slog.java"
cat > "$tmp/stubs/android/os/ParcelFileDescriptor.java" <<'JAVA'
package android.os;
public class ParcelFileDescriptor {
    public byte[] bytes;
    public ParcelFileDescriptor dup() { return this; }
    public void close() {}
}
JAVA
sed -i 's/throw new RuntimeException();/return data.bytes;/; /byteArrayToSharedMemory/s/return data.bytes;/var fd = new android.os.ParcelFileDescriptor(); fd.bytes=data; return fd;/' "$tmp/stubs/android/hardware/soundtrigger/ConversionUtil.java"
sed -e 's@/data/app@./data@' -e 's@/system/@./system/@g' src/com/samsung/android/server/soundtrigger/WakeupModelGuard.java > "$tmp/WakeupModelGuard.java"
javac --release 11 -d "$tmp" $(find "$tmp/stubs" -name '*.java') "$tmp/WakeupModelGuard.java" test/LocaleTest.java
cd "$tmp"
java LocaleTest "$@"
