#!/usr/bin/env bash
# Regenerates ./smali (the Abyss entry app code, org.ichthys.abyss) from ./src: aapt2 (R.java) + javac + d8 + baksmali,
# the same way as ../../ota_updater/src/build.sh. Run after editing src/ or res/ and commit src, res and smali together.
#
# The app calls hidden framework APIs (SystemProperties, ServiceManager, ConnectivityManager.setAirplaneMode,
# WifiManager.getPrivilegedConfiguredNetworks, ...), which the SDK android.jar does not have. javac also gets
# compile-only signatures of the One UI framework jars of a built ROM tree (SRC_DIR/out: work_dir and dex_verify/apex;
# only read), made from their dex by the generator below. Nothing of them is shipped.
# check_oneui.py then checks every framework member the smali uses against the One UI framework of the ROM work dir.
#
#   ./build.sh            regenerate smali
#   ./build.sh --apk DIR  also assemble + sign a test APK into DIR (apktool b + signapk with the ROM platform key,
#                         what install.sh + scripts/apktool.sh do during make_rom)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
export SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
APKTOOL_JAR="$SRC_DIR/out/tools/bin/apktool.jar"
generate_resources() {
    # R.java (also proves that every resource resolves against the public SDK; make_rom links against Samsung framework-res)
    sed -e "s/@SDK@/36/g" -e "s/@RELEASE@/16/g" "$HERE/AndroidManifest.xml" > "$TMP/AndroidManifest.xml"
    "$BT/aapt2" compile --dir "$HERE/res" -o "$TMP/res.zip"
    "$BT/aapt2" link -I "$JAR" --manifest "$TMP/AndroidManifest.xml" --min-sdk-version 34 --target-sdk-version 36 \
        --java "$TMP/gen" -o "$TMP/res.apk" "$TMP/res.zip"
}
# Partial regenerations use compile-only signatures. Never package their stubs.
if [ "${1:-}" = --battery ] || [ "${1:-}" = --netlog ]; then
    TMP="$(mktemp -d)"
    trap 'rm -rf "$TMP"' EXIT
    mkdir -p "$TMP/cls" "$TMP/dex"
    pkg=org/ichthys/abyss
    generate_resources
    if [ "$1" = --netlog ]; then
        names=(NetLog NetLogService NetLogActivity MarkTile R\$string)
        # getUnderlyingNetworks is a system API omitted from the public SDK.
        # Signature and inlined constants match One UI framework-connectivity.jar.
        cat > "$TMP/NetworkCapabilities.java" <<'JAVA'
package android.net;
public final class NetworkCapabilities {
    public static final int TRANSPORT_CELLULAR = 0, TRANSPORT_WIFI = 1, TRANSPORT_VPN = 4;
    public static final int NET_CAPABILITY_INTERNET = 12;
    public native boolean hasTransport(int transport);
    public native boolean hasCapability(int capability);
    public native java.util.List<Network> getUnderlyingNetworks();
}
JAVA
        javac --release 17 -g:none -cp "$JAR" -d "$TMP/cls" "$TMP/gen/$pkg/R.java" "$TMP/NetworkCapabilities.java" \
            "$HERE/src/$pkg"/{NetLog,NetLogService,NetLogActivity,NetLogProvider,MarkTile}.java
        "$BT/d8" --release --thread-count 1 --min-api 34 --lib "$JAR" --classpath "$TMP/cls" --output "$TMP/dex" \
            "$TMP/cls/$pkg"/{NetLog,NetLog\$Unmaskable,NetLogService,NetLogActivity,MarkTile}.class "$TMP/cls/$pkg"/R*.class
    else
        names=(BatteryActivity BatterySession BatteryProvider BatteryPeriod R\$string)
        # Enter uses hidden APIs. Link its existing state accessor without packaging a stub.
        grep -Fxq '.method static state()Ljava/lang/String;' "$HERE/smali/$pkg/Enter.smali"
        echo 'package org.ichthys.abyss; final class Enter { static native String state(); }' > "$TMP/Enter.java"
        javac --release 17 -g:none -cp "$JAR" -d "$TMP/cls" "$TMP/gen/$pkg/R.java" "$TMP/Enter.java" \
            "$HERE/src/$pkg"/{ModJson,BatteryActivity,BatterySession,BatteryPeriod,BatteryProvider}.java
        "$BT/d8" --release --min-api 34 --lib "$JAR" --output "$TMP/dex" "$TMP/cls/$pkg"/Battery*.class "$TMP/cls/$pkg"/R*.class
    fi
    java -cp "$APKTOOL_JAR" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
    python3 "$HERE/check_oneui.py" "$TMP/smali"
    for name in "${names[@]}"; do
        test -s "$TMP/smali/$pkg/$name.smali"
    done
    # Inlined IDs outside the selected classes must stay valid.
    for table in "$HERE/smali/$pkg"/R\$*.smali; do
        generated="$TMP/smali/$pkg/${table##*/}"
        test -s "$generated"
        grep '^\.field public static final ' "$table" > "$TMP/old-ids"
        grep -Fxvf "$generated" "$TMP/old-ids" > "$TMP/drift" || test "$?" = 1
        test ! -s "$TMP/drift" || { cat "$TMP/drift"; exit 1; }
    done
    for name in "${names[@]}"; do
        rm -f "$HERE/smali/$pkg/$name.smali" "$HERE/smali/$pkg/$name"\$*.smali
        for file in "$TMP/smali/$pkg/$name.smali" "$TMP/smali/$pkg/$name"\$*.smali; do
            [ -f "$file" ] || continue
            dest="$HERE/smali/$pkg/${file##*/}"
            test ! -e "$dest"
            cp "$file" "$dest"
        done
    done
    exit 0
fi
FRAMEWORK="$SRC_DIR/out/target/a52sxq/work_dir/system/system/framework"
HIDDEN=("$FRAMEWORK/framework.jar" "$FRAMEWORK/framework-telecom.jar")
# The newest extracted copy of each module jar, as check_oneui.py picks it.
for spec in com.android.wifi:framework-wifi com.android.bt:framework-bluetooth \
        com.google.android.tethering:framework-connectivity com.google.android.tethering:framework-connectivity-t \
        com.android.telephonycore:framework-telephony; do
    f="$(ls -t "$SRC_DIR/out/dex_verify/apex/${spec%:*}"*/javalib/"${spec#*:}.jar" 2>/dev/null | head -1 || true)"
    [ -n "$f" ] || { echo "missing: ${spec#*:}.jar in $SRC_DIR/out/dex_verify/apex (build the ROM, set SRC_DIR)" >&2; exit 1; }
    HIDDEN+=("$f")
done
for f in "$BT/aapt2" "$BT/d8" "$JAR" "$APKTOOL_JAR" "${HIDDEN[@]}"; do [ -e "$f" ] || { echo "missing: $f" >&2; exit 1; }; done

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/gen" "$TMP/cls" "$TMP/dex"

generate_resources

# javac reads class files only: write the signatures (types, generics, throws, constants; no code) of the dex.
cat > "$TMP/DexStubs.java" <<'JAVA'
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;
import com.android.tools.smali.dexlib2.iface.*;
import com.android.tools.smali.dexlib2.iface.Annotation;
import com.android.tools.smali.dexlib2.iface.AnnotationElement;
import com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction;
import com.android.tools.smali.dexlib2.iface.reference.FieldReference;
import com.android.tools.smali.dexlib2.iface.value.*;
import java.io.*;
import java.lang.classfile.*;
import java.lang.classfile.attribute.*;
import java.lang.constant.*;
import java.util.*;
import java.util.zip.*;

public class DexStubs {
    static Map<String, EncodedValue> annotation(Set<? extends Annotation> all, String name) {
        for (Annotation a : all) {
            if (!a.getType().equals("Ldalvik/annotation/" + name + ";")) continue;
            Map<String, EncodedValue> out = new HashMap<>();
            for (AnnotationElement e : a.getElements()) out.put(e.getName(), e.getValue());
            return out;
        }
        return null;
    }
    static String signature(Set<? extends Annotation> all) {
        var a = annotation(all, "Signature");
        if (a == null) return null;
        StringBuilder s = new StringBuilder();
        for (EncodedValue v : ((ArrayEncodedValue) a.get("value")).getValue()) s.append(((StringEncodedValue) v).getValue());
        return s.toString();
    }
    static ConstantDesc constant(EncodedValue v) {
        if (v instanceof IntEncodedValue x) return x.getValue();
        if (v instanceof LongEncodedValue x) return x.getValue();
        if (v instanceof StringEncodedValue x) return x.getValue();
        if (v instanceof BooleanEncodedValue x) return x.getValue() ? 1 : 0;
        if (v instanceof ByteEncodedValue x) return (int) x.getValue();
        if (v instanceof ShortEncodedValue x) return (int) x.getValue();
        if (v instanceof CharEncodedValue x) return (int) x.getValue();
        if (v instanceof FloatEncodedValue x) return x.getValue();
        if (v instanceof DoubleEncodedValue x) return x.getValue();
        return null;
    }
    static ClassDesc desc(String type) { return ClassDesc.ofDescriptor(type); }
    static InnerClassInfo inner(ClassDef c) {
        var in = annotation(c.getAnnotations(), "InnerClass");
        if (in == null || !(in.get("name") instanceof StringEncodedValue name)) return null;
        String type = c.getType();
        int cut = type.length() - name.getValue().length() - 2;
        if (cut < 1 || type.charAt(cut) != '$') return null;
        return InnerClassInfo.of(desc(type), Optional.of(desc(type.substring(0, cut) + ";")),
                Optional.of(name.getValue()), ((IntEncodedValue) in.get("accessFlags")).getValue() & 0xffff);
    }
    static byte[] stub(ClassDef c, Map<String, ClassDef> all) {
        Set<String> assigned = new HashSet<>(); // set in <clinit>: the dex value is a placeholder, not a constant
        for (Method m : c.getMethods()) {
            if (!m.getName().equals("<clinit>") || m.getImplementation() == null) continue;
            for (var i : m.getImplementation().getInstructions()) {
                if (i.getOpcode().name.startsWith("sput") && i instanceof ReferenceInstruction r
                        && r.getReference() instanceof FieldReference f) assigned.add(f.getName());
            }
        }
        return ClassFile.of().build(desc(c.getType()), b -> {
            int flags = c.getAccessFlags() & 0x7631;
            if ((flags & 0x200) == 0) flags |= 0x20;
            b.withVersion(61, 0).withFlags(flags);
            if (c.getSuperclass() != null) b.withSuperclass(desc(c.getSuperclass()));
            b.withInterfaceSymbols(c.getInterfaces().stream().map(DexStubs::desc).toList());
            String sig = signature(c.getAnnotations());
            if (sig != null) b.with(SignatureAttribute.of(b.constantPool().utf8Entry(sig)));
            List<InnerClassInfo> nested = new ArrayList<>();
            for (ClassDef n = c; n != null; ) {
                InnerClassInfo i = inner(n);
                if (i == null) break;
                nested.add(i);
                n = all.get(i.outerClass().get().asSymbol().descriptorString());
            }
            var members = annotation(c.getAnnotations(), "MemberClasses");
            if (members != null) {
                for (EncodedValue v : ((ArrayEncodedValue) members.get("value")).getValue()) {
                    ClassDef n = all.get(((TypeEncodedValue) v).getValue());
                    if (n != null && inner(n) != null) nested.add(inner(n));
                }
            }
            if (!nested.isEmpty()) b.with(InnerClassesAttribute.of(nested));
            for (Field f : c.getFields()) {
                int access = f.getAccessFlags() & 0xffff;
                if ((access & 0x1000) != 0) continue;
                b.withField(f.getName(), desc(f.getType()), fb -> {
                    fb.withFlags(access);
                    String s = signature(f.getAnnotations());
                    if (s != null) fb.with(SignatureAttribute.of(b.constantPool().utf8Entry(s)));
                    ConstantDesc v = constant(f.getInitialValue());
                    if (v != null && (access & 0x18) == 0x18 && !assigned.contains(f.getName()))
                        fb.with(ConstantValueAttribute.of(v));
                });
            }
            for (Method m : c.getMethods()) {
                int access = m.getAccessFlags() & 0xffff;
                if ((access & 0x1040) != 0 || m.getName().equals("<clinit>")) continue;
                var type = MethodTypeDesc.of(desc(m.getReturnType()),
                        m.getParameterTypes().stream().map(t -> desc(t.toString())).toList());
                b.withMethod(m.getName(), type, access, mb -> {
                    String s = signature(m.getAnnotations());
                    if (s != null) mb.with(SignatureAttribute.of(b.constantPool().utf8Entry(s)));
                    var thrown = annotation(m.getAnnotations(), "Throws");
                    if (thrown != null) mb.with(ExceptionsAttribute.ofSymbols(((ArrayEncodedValue) thrown.get("value"))
                            .getValue().stream().map(v -> desc(((TypeEncodedValue) v).getValue())).toList()));
                });
            }
        });
    }
    public static void main(String[] args) throws IOException {
        Map<String, ClassDef> all = new LinkedHashMap<>();
        for (int i = 1; i < args.length; i++) {
            try (ZipFile zip = new ZipFile(args[i])) {
                for (ZipEntry e : Collections.list(zip.entries())) {
                    if (!e.getName().matches("classes[0-9]*[.]dex")) continue;
                    var dex = DexBackedDexFile.fromInputStream(Opcodes.getDefault(),
                            new BufferedInputStream(zip.getInputStream(e)));
                    for (ClassDef c : dex.getClasses()) all.putIfAbsent(c.getType(), c);
                }
            }
        }
        try (ZipOutputStream out = new ZipOutputStream(new FileOutputStream(args[0]))) {
            for (ClassDef c : all.values()) {
                out.putNextEntry(new ZipEntry(c.getType().substring(1, c.getType().length() - 1) + ".class"));
                out.write(stub(c, all));
            }
        }
        System.out.println("compile-only signatures: " + all.size() + " classes");
    }
}
JAVA
java -cp "$APKTOOL_JAR" "$TMP/DexStubs.java" "$TMP/stubs.jar" "${HIDDEN[@]}"

CP="$TMP/stubs.jar:$JAR"
javac -nowarn --release 17 -encoding UTF-8 -g:none -cp "$CP" -d "$TMP/cls" \
    $(find "$HERE/src" "$TMP/gen" -name '*.java') 2>&1 | sed -E '/^(warning|Note|[0-9]+ warning)/d'
[ -n "$(find "$TMP/cls" -name 'EntryActivity.class')" ] || { echo "javac failed"; exit 1; }
"$BT/d8" --release --min-api 34 --lib "$TMP/stubs.jar" --lib "$JAR" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
rm -rf "$HERE/smali"
java -cp "$APKTOOL_JAR" com.android.tools.smali.baksmali.Main d -o "$HERE/smali" "$TMP/dex/classes.dex"
echo "smali: $(find "$HERE/smali" -name '*.smali' | wc -l) classes"

python3 "$HERE/check_oneui.py" "$HERE/smali" || { echo "check_oneui.py: the app uses framework members this One UI build lacks" >&2; exit 1; }

if [ "${1:-}" = "--apk" ]; then
    OUT="$(mkdir -p "$2" && cd "$2" && pwd)"
    P="$TMP/AbyssEntry.apk"
    FW="$SRC_DIR/out/tools/apktool/framework"
    # shellcheck disable=SC1091
    TAG="$(sed -n 's/^ro.build.version.incremental=//p' "$SRC_DIR/out/target/a52sxq/work_dir/system/system/build.prop" 2>/dev/null | head -1)"
    [ -n "$TAG" ] && [ -f "$FW/1-$TAG.apk" ] || { echo "no apktool framework for the work dir (tag '$TAG') in $FW" >&2; exit 1; }
    SDKV="$(sed -n 's/^ro.build.version.sdk=//p' "$SRC_DIR/out/target/a52sxq/work_dir/system/system/build.prop" | head -1)"
    RELV="$(sed -n 's/^ro.build.version.release=//p' "$SRC_DIR/out/target/a52sxq/work_dir/system/system/build.prop" | head -1)"
    APKTOOL_PROJECT="$P" APP_SDK="$SDKV" APP_RELEASE="$RELV" APP_TAG="$TAG" bash "$HERE/project.sh"
    PATH="$SRC_DIR/out/tools/bin:$PATH" apktool b -p "$FW" -srp "$P" > "$TMP/apktool.log" 2>&1 || { cat "$TMP/apktool.log"; exit 1; }
    PATH="$SRC_DIR/out/tools/bin:$PATH" signapk "$SRC_DIR/security/aosp_platform.x509.pem" "$SRC_DIR/security/aosp_platform.pk8" \
        "$P/dist/AbyssEntry.apk" "$OUT/AbyssEntry.apk"
    cp "$HERE/privapp-permissions-org.ichthys.abyss.xml" "$OUT/"
    echo "apk: $OUT/AbyssEntry.apk ($(stat -c %s "$OUT/AbyssEntry.apk") bytes, sdk $SDKV, framework $TAG)"
fi
