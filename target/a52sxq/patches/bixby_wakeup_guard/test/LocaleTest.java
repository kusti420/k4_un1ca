import android.media.soundtrigger.*;
import com.samsung.android.server.soundtrigger.WakeupModelGuard;
import java.nio.*;
import java.nio.file.*;
import java.util.*;
import java.util.zip.*;

public class LocaleTest {
    static Path apk = Path.of("system/app/BixbyWakeup/BixbyWakeup.apk");
    static Path dir = Path.of("system/etc/bixby_wakeup/32bit");

    static byte[] load(byte[] data, String... locales) {
        PhraseSoundModel model = new PhraseSoundModel();
        model.common = new SoundModel();
        model.common.vendorUuid = "a1757552-af10-11e7-985a-a3754010baa2";
        model.common.data = new android.os.ParcelFileDescriptor();
        model.common.data.bytes = data;
        model.common.dataSize = data.length;
        model.phrases = new Phrase[locales.length];
        for (int i=0; i<locales.length; i++) {
            model.phrases[i] = new Phrase();
            model.phrases[i].locale = locales[i];
        }
        WakeupModelGuard.check(model);
        return model.common.data.bytes;
    }

    static boolean matches(byte[] result, String lang) throws Exception {
        ByteBuffer b = ByteBuffer.wrap(result).order(ByteOrder.nativeOrder());
        for (String part : List.of("net", "grammar")) {
            byte[] expected = Files.readAllBytes(dir.resolve(lang + "/hibixby_dsp_" + part + "_" + lang + ".bin"));
            byte[] bytes = new byte[b.getInt()];
            b.get(bytes);
            if (!Arrays.equals(bytes, expected)) return false;
        }
        return !b.hasRemaining();
    }

    public static void main(String[] args) throws Exception {
        byte[] shared = {1,2,3};
        if (args.length > 0) {
            Files.createSymbolicLink(Path.of("system"), Path.of(args[0]));
        } else {
            Files.createDirectories(apk.getParent());
            try (ZipOutputStream zip = new ZipOutputStream(Files.newOutputStream(apk))) {
                for (String name : List.of("deDE","esMX","esES")) {
                    zip.putNextEntry(new ZipEntry("assets/kwdModel/normalbargein/"+name+"/hibixby_normalbargein_"+name+".bin"));
                    zip.write(shared);
                    zip.closeEntry();
                    String lang = name.substring(0,2)+"_"+name.substring(2).toLowerCase(Locale.US);
                    Files.createDirectories(dir.resolve(lang));
                    for (String part : List.of("net","grammar"))
                        Files.writeString(dir.resolve(lang+"/hibixby_dsp_"+part+"_"+lang+".bin"), part+lang);
                }
            }
        }
        int count=0, failed=0, refused=0;
        try (ZipFile zip = new ZipFile(apk.toFile())) {
            for (ZipEntry e : Collections.list(zip.entries())) {
                String name = e.getName();
                if (!name.startsWith("assets/kwdModel/") || !name.endsWith(".bin") || !name.endsWith(".bin")) continue;
                String code = name.split("/")[3];
                String tag = code.substring(0,2)+"-"+code.substring(2);
                String lang = tag.replace('-','_').toLowerCase(Locale.US);
                if (!name.contains("/hibixby_") || !Files.isDirectory(dir.resolve(lang))) {
                    try {
                        load(zip.getInputStream(e).readAllBytes(), tag);
                        throw new AssertionError("unexpected acceptance "+name);
                    } catch (com.android.server.soundtrigger_middleware.RecoverableException expected) {
                        refused++;
                        continue;
                    }
                }
                if (!matches(load(zip.getInputStream(e).readAllBytes(), tag),lang)) {
                    System.err.println("wrong pair "+name);
                    failed++;
                }
                count++;
            }
        }
        if (args.length > 2 && refused != Integer.parseInt(args[2])) throw new AssertionError("unexpected refusal count "+refused);
        if (args.length > 1 && count != Integer.parseInt(args[1])) throw new AssertionError("unexpected asset count "+count);
        if (count < 3 || failed != 0) throw new AssertionError(failed+" mismatches in "+count);
        if (args.length == 0) {
            if (!matches(load(shared,"es_MX"),"es_mx") || !matches(load(shared,"esES"),"es_es")
                    || !matches(load(shared),"de_de") || !matches(load(shared,"fr-FR"),"de_de")
                    || !matches(load(shared,"es-ES","es-MX"),"de_de")) throw new AssertionError("cache/fallback");
            // A Store match takes precedence even if only the system APK has the requested language.
            Path store = Path.of("data/bucket/com.samsung.android.bixby.wakeup-test/base.apk");
            Files.createDirectories(store.getParent());
            try (ZipOutputStream zip = new ZipOutputStream(Files.newOutputStream(store))) {
                for (String name : List.of("a/deDE/hibixby_a_deDE", "b/esES/hibixby_b_esES", "a/esES/bixby_a_esES")) {
                    zip.putNextEntry(new ZipEntry("assets/kwdModel/"+name+".bin"));
                    zip.write(new byte[]{4,5});
                    zip.closeEntry();
                }
                zip.putNextEntry(new ZipEntry("assets/kwdModel/a/esMX/hibixby_a_esMX.bin"));
                zip.write(shared);
                zip.closeEntry();
            }
            if (!matches(load(shared,"de-DE"),"es_mx") || !matches(load(new byte[]{4,5},"es-ES"),"de_de"))
                throw new AssertionError("Store, mode or keyword precedence");
            try {
                load(new byte[]{9,9},"es-ES");
                throw new AssertionError("unrecognized bytes must never pass");
            } catch (com.android.server.soundtrigger_middleware.RecoverableException expected) {
                // Refused before DSP load.
            }
        }
        if (args.length > 0) System.out.println("Refused "+refused+" unsupported assets");
        System.out.println("Matched "+count+" Bixby network and grammar pairs");
    }
}
