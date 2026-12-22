/*
 * Copyright (C) 2026 IchthysOS
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package org.ichthys.abyss;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.channels.FileChannel;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.StandardOpenOption;
import java.nio.file.attribute.PosixFilePermissions;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;
import java.util.concurrent.locks.ReentrantLock;
import java.util.regex.Pattern;

/**
 * The installed modules under /data/misc/abyss (contract §3):
 *
 * <pre>
 * store/&lt;id&gt;/install.json     install + approval record (status "ready")
 * store/&lt;id&gt;/manifest.json    abyss-app.nix as JSON, normalised, with derived caps
 * store/&lt;id&gt;/menu.json        menu.nix as JSON
 * store/&lt;id&gt;/SIGNATURE        as shipped
 * store/&lt;id&gt;/tree/…           every signed file, read-only
 * conf/settings/app-&lt;id&gt;.env   non-secret settings (#abyss-settings v1)
 * </pre>
 *
 * <p>Stage the full module under a hidden name. Keep the prior module or approval and its
 * settings under .update-ID or .approve-ID until the new settings are written and the new
 * record becomes visible. Readers skip hidden names. {@link #list()} repairs an interrupted
 * swap. Settings files are written as NAME.tmp, fsync, rename (files.md rule 2).
 *
 * <p>Ownership: this app is uid system; /data/misc/abyss is 02770 system:system, so new files
 * are group system. abyssd (root, group system, no DAC_OVERRIDE) reads them through the group:
 * files 0640, directories 0750 (signed 755 files 0750). Nothing here is group-writable: abyssd
 * never writes the store. Pure Java (java.nio), so host tests run it on a temp directory.
 */
final class ModuleStore {
    static final String ROOT = "/data/misc/abyss";
    private static final Pattern ID = ModuleSpec.ID;

    /** One installed module as listed. */
    static final class Installed {
        final String id;
        final File dir;
        final Map<String, Object> manifest;
        final Map<String, Object> install;

        Installed(String id, File dir, Map<String, Object> manifest,
                Map<String, Object> install) {
            this.id = id;
            this.dir = dir;
            this.manifest = manifest;
            this.install = install;
        }

        String name() {
            String n = ModJson.str(manifest, "name");
            return n == null ? id : n;
        }

        String version() {
            return String.valueOf(manifest.get("version"));
        }

        String fingerprint() {
            return ModJson.str(ModJson.map(install.get("signer")), "fingerprint");
        }

        @SuppressWarnings("unchecked")
        List<String> approvedNet() {
            Map<String, Object> a = ModJson.map(install.get("approved"));
            List<Object> l = a == null ? null : ModJson.list(a.get("net"));
            List<String> out = new ArrayList<>();
            if (l != null) {
                for (Object o : l) {
                    out.add(String.valueOf(o));
                }
            }
            return out;
        }

        /** Re-checks the installed tree (same rules as at install, features not re-checked). */
        ModuleSpec spec() throws ModuleSpec.Invalid {
            File tree = new File(dir, "tree");
            List<String> files = new ArrayList<>();
            listFiles(tree, "", files);
            ModuleSpec spec = ModuleSpec.parse(read(new File(tree, "abyss-app.nix")),
                    new java.util.HashSet<>(files), p -> read(new File(tree, p)), null);
            if (!install.equals(ModJson.parse(read(new File(dir, "install.json"))))) {
                throw new ModuleSpec.Invalid("module changed while reading");
            }
            return spec;
        }
    }

    // Separate users can run independent app processes against the same store.
    // Always take the JVM lock first to avoid overlapping FileChannel locks.
    // Closing the channel releases its lock, including on process death.
    private static final ReentrantLock WRITER = new ReentrantLock();

    private final File mRoot;

    ModuleStore(File root) {
        mRoot = root;
    }

    File storeDir() {
        return new File(mRoot, "store");
    }

    private FileChannel writerChannel() throws IOException {
        mkdirs(storeDir());
        File writer = new File(storeDir(), ".writer");
        // Preserve the same inode while another user may hold the lock.
        if (writer.createNewFile()) chmod(writer, "rw-rw----");
        return FileChannel.open(writer.toPath(), StandardOpenOption.WRITE, LinkOption.NOFOLLOW_LINKS);
    }

    File settingsFile(String id) {
        return new File(mRoot, "conf/settings/app-" + id + ".env");
    }

    // ---- Listing --------------------------------------------------------------------------

    /** Installed modules by name; repairs an interrupted install or uninstall first. */
    List<Installed> list() {
        File store = storeDir();
        List<Installed> out = new ArrayList<>();
        if (store.isDirectory() && !WRITER.isHeldByCurrentThread() && WRITER.tryLock()) {
            try (FileChannel channel = writerChannel()) {
                if (channel.tryLock() != null) repair(store);
            } catch (IOException unavailable) {
                // A missing or read-only store can still be listed without repair.
            } finally {
                WRITER.unlock();
            }
        }
        String[] names = store.list();
        if (names == null) {
            return out;
        }
        for (String n : names) {
            if (n.startsWith(".") || !ID.matcher(n).matches()) {
                continue;
            }
            Installed i = get(n);
            if (i != null) {
                out.add(i);
            }
        }
        Collections.sort(out, (a, b) -> a.name().compareToIgnoreCase(b.name()));
        return out;
    }

    private void repair(File store) {
        String[] names = store.list();
        if (names == null) return;
        for (String n : names) {
            File f = new File(store, n);
            if (n.startsWith(".staging-")) {
                deleteTree(f);
            } else if (n.startsWith(".trash-")) {
                int split = n.lastIndexOf('-');
                if (split <= 7 || !n.substring(split + 1).matches("[0-9a-z]+")) continue;
                String id = n.substring(7, split);
                if (!ID.matcher(id).matches() || !Files.isDirectory(f.toPath(), LinkOption.NOFOLLOW_LINKS)) continue;
                // A later install may itself be between renames. Let its recovery run first.
                if (interrupted(id)) continue;
                boolean swapping = false;
                for (String other : names) {
                    if (other.startsWith(".old-" + id + "-") && other.lastIndexOf('-') == 5 + id.length()) {
                        swapping = true;
                        break;
                    }
                }
                if (!swapping) finishRemoval(id, f);
            } else if (n.startsWith(".update-") || n.startsWith(".approve-")) {
                String id = n.substring(n.indexOf('-') + 1);
                if (ID.matcher(id).matches()) recover(id, n.startsWith(".approve-"));
            } else if (n.startsWith(".old-")) {
                String id = n.substring(5, Math.max(5, n.lastIndexOf('-')));
                File cur = new File(store, id);
                if (ID.matcher(id).matches() && !cur.exists()) {
                    f.renameTo(cur); // the swap stopped half way: keep the old version
                } else {
                    deleteTree(f);
                }
            }
        }
    }

    Installed get(String id) {
        if (!ID.matcher(id).matches()) {
            return null;
        }
        File d = new File(storeDir(), id);
        try {
            File record = new File(d, "install.json");
            String before = read(record);
            Map<String, Object> inst = ModJson.map(ModJson.parse(before));
            Map<String, Object> man = ModJson.map(ModJson.parse(read(new File(d,
                    "manifest.json"))));
            // A swap between the two reads must never pair one signer's approval
            // with another version's manifest.
            if (inst == null || man == null || !id.equals(ModJson.str(inst, "id"))
                    || !before.equals(read(record))) {
                return null;
            }
            return new Installed(id, d, man, inst);
        } catch (RuntimeException e) {
            return null; // a broken entry is not listed (and not used by abyssd)
        }
    }

    // ---- Install / uninstall --------------------------------------------------------------

    // A settings or install sheet may have stayed open through another activity's
    // update. Recheck the record the user actually saw, under the writer lock.
    private void requireCurrent(String id, Installed expected) throws IOException {
        repair(storeDir());
        if (interrupted(id)) throw new IOException("module recovery incomplete");
        Installed current = get(id);
        if (expected == null ? !Files.notExists(new File(storeDir(), id).toPath())
                : current == null || !expected.install.equals(current.install)) {
            throw new IOException("module changed since it was opened");
        }
    }

    /**
     * Writes the module and its settings. {@code approvedBy} is how a person approved it
     * ("touch": the hold-to-install button). {@code sourceName} is the picked file's name.
     */
    void install(ModulePackage pkg, ModuleSpec spec, Map<String, Object> values,
            String approvedBy, String sourceName, long nowMs, Installed expected) throws IOException {
        WRITER.lock();
        try {
            try (FileChannel channel = writerChannel()) {
                channel.lock();
                requireCurrent(spec.id, expected);
                installLocked(pkg, spec, values, approvedBy, sourceName, nowMs);
            }
        } finally {
            WRITER.unlock();
        }
    }

    private void installLocked(ModulePackage pkg, ModuleSpec spec, Map<String, Object> values,
            String approvedBy, String sourceName, long nowMs) throws IOException {
        File store = storeDir();
        mkdirs(store);
        String nonce = Long.toString(nowMs, 36);
        File staging = new File(store, ".staging-" + spec.id + "-" + nonce);
        deleteTree(staging);
        mkdir(staging);
        try {
            File tree = new File(staging, "tree");
            mkdir(tree);
            for (ModulePackage.Entry e : pkg.files.values()) {
                File f = new File(tree, e.path);
                mkdirs(f.getParentFile());
                writeFile(f, e.data, e.executable ? "rwxr-x---" : "rw-r-----");
            }
            writeFile(new File(staging, "SIGNATURE"), pkg.signatureFile, "rw-r-----");
            writeFile(new File(staging, "manifest.json"), utf8(ModJson.write(spec.manifest)),
                    "rw-r-----");
            writeFile(new File(staging, "menu.json"), utf8(ModJson.write(spec.menu)),
                    "rw-r-----");
            writeFile(new File(staging, "install.json"),
                    utf8(ModJson.write(record(pkg, spec, values, approvedBy, sourceName,
                            nowMs))), "rw-r-----");
            fsyncTree(staging);
            publish(spec, values, staging, false);
        } finally {
            deleteTree(staging);
        }
    }

    private File pending(String id, boolean approval) {
        return new File(storeDir(), (approval ? ".approve-" : ".update-") + id);
    }

    private File active(String id, boolean approval) {
        File dir = new File(storeDir(), id);
        return approval ? new File(dir, "install.json") : dir;
    }

    private boolean interrupted(String id) {
        return !Files.notExists(pending(id, false).toPath())
                || !Files.notExists(pending(id, true).toPath());
    }

    // Only the last rename publishes the ready record. Before that, neither
    // reader can load a module with settings belonging to a different approval.
    private void publish(ModuleSpec spec, Map<String, Object> values, File staged,
            boolean approval) throws IOException {
        String id = spec.id;
        File live = active(id, approval);
        File backup = pending(id, approval);
        File saved = approval ? new File(backup, "install.json") : backup;
        File env = settingsFile(id);
        boolean fresh = !approval && Files.notExists(live.toPath());
        if (approval || fresh) mkdir(backup);
        try {
            if (!fresh && !live.renameTo(saved)) {
                throw new IOException("can't set aside the installed version");
            }
            fsyncDir(backup);
            fsyncDir(storeDir());
            if (approval) fsyncDir(live.getParentFile());
            if (Files.notExists(env.toPath())) {
                writeFile(new File(backup, ".absent"), new byte[0], "rw-r-----");
            } else if (!env.isFile() || !env.renameTo(new File(backup, ".settings"))) {
                throw new IOException("can't set aside the current settings");
            }
            fsyncDir(backup);
            fsyncDir(env.getParentFile());
            writeSettings(spec, values);
            if (!staged.renameTo(live)) {
                throw new IOException("can't publish the new version");
            }
            fsyncDir(live.getParentFile());
        } finally {
            recover(id, approval);
        }
    }

    // The same recovery runs on failure and after process death. Leave the
    // backup in place if any restore fails, so a later listing can retry it.
    private void recover(String id, boolean approval) {
        File backup = pending(id, approval);
        if (!backup.isDirectory()) return;
        File live = active(id, approval);
        if (!live.exists()) {
            if (!Files.notExists(live.toPath())) return;
            File env = settingsFile(id);
            File old = new File(backup, ".settings");
            File absent = new File(backup, ".absent");
            if (!Files.notExists(old.toPath())) {
                if (!old.isFile() || !old.renameTo(env)) return;
            } else if (!Files.notExists(absent.toPath())) {
                if (!Files.notExists(env.toPath()) && (!env.isFile() || !env.delete())) return;
                if (!absent.delete()) return;
            }
            fsyncDir(env.getParentFile());
            fsyncDir(backup);
            File record = new File(backup, "install.json");
            if (!Files.notExists(record.toPath())) {
                File saved = approval ? record : backup;
                if (!saved.renameTo(live)) return;
                fsyncDir(live.getParentFile());
            }
        }
        deleteTree(backup);
        fsyncDir(storeDir());
    }

    /** Removes the module and its settings file. Secrets (once there are any) are abyssd's. */
    void uninstall(Installed expected) throws IOException {
        WRITER.lock();
        try {
            try (FileChannel channel = writerChannel()) {
                channel.lock();
                requireCurrent(expected.id, expected);
                uninstallLocked(expected.id);
            }
        } finally {
            WRITER.unlock();
        }
    }

    private void uninstallLocked(String id) throws IOException {
        if (!ID.matcher(id).matches()) {
            throw new IOException("bad id");
        }
        File cur = new File(storeDir(), id);
        File trash = new File(storeDir(), ".trash-" + id + "-"
                + Long.toString(System.currentTimeMillis(), 36));
        if (!cur.renameTo(trash)) {
            throw new IOException("can't remove " + id);
        }
        fsyncDir(storeDir());
        if (!finishRemoval(id, trash)) {
            throw new IOException("can't finish removing " + id);
        }
    }

    // Under the writer lock the trash directory is our recovery record. Remove it
    // last. If the ID has been reinstalled, its settings belong to that install.
    private boolean finishRemoval(String id, File trash) {
        File live = new File(storeDir(), id);
        if (!live.isDirectory()) {
            if (!Files.notExists(live.toPath(), LinkOption.NOFOLLOW_LINKS)) return false;
            File env = settingsFile(id);
            if (!Files.notExists(env.toPath(), LinkOption.NOFOLLOW_LINKS)
                    && (!Files.isRegularFile(env.toPath(), LinkOption.NOFOLLOW_LINKS) || !env.delete())) {
                return false;
            }
            fsyncDir(env.getParentFile());
        }
        deleteTree(trash);
        fsyncDir(storeDir());
        return Files.notExists(trash.toPath(), LinkOption.NOFOLLOW_LINKS);
    }

    void save(Installed expected, ModuleSpec spec, Map<String, Object> baseline,
            Map<String, Object> values,
            boolean approve, long nowMs) throws IOException {
        WRITER.lock();
        try {
            try (FileChannel channel = writerChannel()) {
                channel.lock();
                requireCurrent(spec.id, expected);
                // Ordinary saves leave the install record unchanged. Compare the
                // values the form opened with inside the same critical section.
                if (!readSettingsLocked(spec).equals(baseline)) {
                    throw new IOException("settings changed since the form was opened");
                }
                if (approve) approveNet(expected, spec, values, nowMs);
                else writeSettings(spec, values);
            }
        } finally {
            WRITER.unlock();
        }
    }

    /** Records a new approved network address list (the person held the button again). */
    private void approveNet(Installed inst, ModuleSpec spec, Map<String, Object> values, long nowMs)
            throws IOException {
        Map<String, Object> rec = new LinkedHashMap<>(inst.install);
        rec.put("approved", approval(spec, values, "touch", nowMs));
        File staged = new File(inst.dir, "install.json.tmp");
        try {
            writeFile(staged, utf8(ModJson.write(rec)), "rw-r-----");
            publish(spec, values, staged, true);
        } finally {
            staged.delete();
        }
    }

    private static Map<String, Object> record(ModulePackage pkg, ModuleSpec spec,
            Map<String, Object> values, String approvedBy, String sourceName, long nowMs) {
        Map<String, Object> r = new LinkedHashMap<>();
        r.put("v", 1L);
        r.put("id", spec.id);
        r.put("name", spec.name);
        r.put("version", spec.version);
        r.put("runtime", spec.runtime);
        r.put("status", "ready");
        Map<String, Object> src = new LinkedHashMap<>();
        src.put("kind", "file");
        if (sourceName != null) {
            src.put("name", sourceName);
        }
        r.put("source", src);
        r.put("tree_sha256", pkg.treeSha256);
        Map<String, Object> signer = new LinkedHashMap<>();
        signer.put("key_type", pkg.signer.keyType);
        signer.put("fingerprint", pkg.signer.fingerprint);
        signer.put("public_key", pkg.signer.publicKey);
        r.put("signer", signer);
        r.put("installed_at", iso(nowMs));
        r.put("installed_at_ms", nowMs);
        r.put("approved", approval(spec, values, approvedBy, nowMs));
        List<Object> req = ModJson.list(ModJson.map(spec.manifest.get("requires")) == null
                ? null : ModJson.map(spec.manifest.get("requires")).get("features"));
        r.put("requires_features", req == null ? new ArrayList<>() : req);
        return r;
    }

    private static Map<String, Object> approval(ModuleSpec spec, Map<String, Object> values,
            String by, long nowMs) {
        Map<String, Object> a = new LinkedHashMap<>();
        a.put("by", by);
        a.put("at", iso(nowMs));
        a.put("at_ms", nowMs);
        a.put("caps", new ArrayList<Object>(spec.caps(values)));
        a.put("net", new ArrayList<Object>(spec.netOrigins(values)));
        return a;
    }

    // ---- Settings (conf/settings/app-<id>.env) ---------------------------------------------

    /** Writes every non-secret setting that has a value or a default (files.md). */
    private void writeSettings(ModuleSpec spec, Map<String, Object> values) throws IOException {
        StringBuilder sb = new StringBuilder("#abyss-settings v1\n");
        sb.append("# owner app-").append(spec.id).append(", schema sha256 ")
                .append(ModulePackage.sha256(utf8(ModJson.write(
                        spec.manifest.get("settings") == null ? new LinkedHashMap<>()
                                : spec.manifest.get("settings")))).substring(0, 16))
                .append('\n');
        sb.append("# written by Settings › Abyss › Modules; change it there\n");
        for (ModuleSpec.Setting s : spec.settings) {
            if (s.isSecret()) {
                continue;
            }
            Object v = values == null ? null : values.get(s.key);
            if (v == null) {
                v = s.def;
            }
            if (v == null) {
                continue;
            }
            sb.append(s.env).append('=').append(envQuote(s.envValue(v))).append('\n');
        }
        File f = settingsFile(spec.id);
        mkdirs(f.getParentFile());
        writeAtomic(f, utf8(sb.toString()));
    }

    /** The stored values by setting key (typed per the schema); missing file = empty. */
    Map<String, Object> readSettings(ModuleSpec spec) {
        // A writer could park the settings and finish rollback between a missing
        // file check and a pending check. Never block the UI or show those defaults.
        if (WRITER.isHeldByCurrentThread() || !WRITER.tryLock()) {
            throw new IllegalStateException("module update in progress");
        }
        try (FileChannel channel = writerChannel()) {
            if (channel.tryLock() == null) throw new IllegalStateException("module update in progress");
            if (interrupted(spec.id)) throw new IllegalStateException("module update in progress");
            return readSettingsLocked(spec);
        } catch (IOException unavailable) {
            throw new IllegalStateException("cannot read module settings", unavailable);
        } finally {
            WRITER.unlock();
        }
    }

    private Map<String, Object> readSettingsLocked(ModuleSpec spec) throws IOException {
        Map<String, Object> out = new LinkedHashMap<>();
        File f = settingsFile(spec.id);
        if (!f.isFile()) {
            if (Files.notExists(f.toPath())) return out;
            throw new IllegalStateException("cannot read module settings");
        }
        String text = read(f);
        Map<String, String> env = new LinkedHashMap<>();
        for (String line : text.split("\n")) {
            int split = line.indexOf('=');
            if (split < 1 || line.startsWith("#")) {
                continue;
            }
            // Match abyssd parse_env. Whitespace inside quoted text belongs to the value.
            env.put(line.substring(0, split).strip(), envUnquote(line.substring(split + 1).strip()));
        }
        for (ModuleSpec.Setting s : spec.settings) {
            String raw = env.get(s.env);
            if (raw == null || s.isSecret()) {
                continue;
            }
            Object v;
            switch (s.type) {
                case "bool":
                    // A previous version may have used this key for a different type.
                    // As in abyssd settings_values, leave invalid values to the new default.
                    raw = raw.strip();
                    if (!"true".equals(raw) && !"false".equals(raw)) {
                        continue;
                    }
                    v = "true".equals(raw);
                    break;
                case "number":
                    v = s.parse(raw);
                    break;
                case "set":
                    // Unknown values dropped first (as abyssd does), then checked.
                    v = s.knownValues(ModuleSpec.Setting.setValues(raw));
                    break;
                default:
                    v = raw;
            }
            if (s.check(v) == null) {
                out.put(s.key, v);
            }
        }
        return out;
    }

    static String envQuote(String v) {
        if (v.matches("[A-Za-z0-9._:/@%+,=-]*")) {
            return v;
        }
        return "\"" + v.replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "\\n")
                .replace("$", "\\$") + "\"";
    }

    static String envUnquote(String v) {
        if (v.length() < 2 || !v.startsWith("\"") || !v.endsWith("\"")) {
            return v;
        }
        StringBuilder sb = new StringBuilder();
        String in = v.substring(1, v.length() - 1);
        for (int i = 0; i < in.length(); i++) {
            char c = in.charAt(i);
            if (c == '\\' && i + 1 < in.length()) {
                char n = in.charAt(++i);
                sb.append(n == 'n' ? '\n' : n);
            } else {
                sb.append(c);
            }
        }
        return sb.toString();
    }

    // ---- File helpers ---------------------------------------------------------------------

    static String iso(long ms) {
        SimpleDateFormat f = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'", Locale.ROOT);
        f.setTimeZone(TimeZone.getTimeZone("UTC"));
        return f.format(new Date(ms));
    }

    private static byte[] utf8(String s) {
        return s.getBytes(StandardCharsets.UTF_8);
    }

    static String read(File f) {
        try {
            return new String(Files.readAllBytes(f.toPath()), StandardCharsets.UTF_8);
        } catch (IOException e) {
            throw new IllegalStateException(f + ": " + e.getMessage(), e);
        }
    }

    private static void listFiles(File dir, String prefix, List<String> out) {
        String[] names = dir.list();
        if (names == null) {
            return;
        }
        for (String n : names) {
            File f = new File(dir, n);
            if (f.isDirectory()) {
                listFiles(f, prefix + n + "/", out);
            } else {
                out.add(prefix + n);
            }
        }
    }

    private static void mkdir(File d) throws IOException {
        if (!d.mkdir() && !d.isDirectory()) {
            throw new IOException("can't create " + d);
        }
        chmod(d, "rwxr-x---");
    }

    private static void mkdirs(File d) throws IOException {
        if (d.isDirectory()) {
            return;
        }
        mkdirs(d.getParentFile());
        mkdir(d);
    }

    private static void chmod(File f, String perms) {
        try {
            Files.setPosixFilePermissions(f.toPath(), PosixFilePermissions.fromString(perms));
        } catch (IOException | UnsupportedOperationException e) {
            // best effort; the directory's group (system) still applies
        }
    }

    private static void writeFile(File f, byte[] data, String perms) throws IOException {
        try (FileOutputStream o = new FileOutputStream(f)) {
            o.write(data);
            o.getFD().sync();
        }
        chmod(f, perms);
    }

    /** NAME.tmp, fsync, rename, fsync the directory. */
    static void writeAtomic(File f, byte[] data) throws IOException {
        File tmp = new File(f.getParentFile(), f.getName() + ".tmp");
        writeFile(tmp, data, "rw-r-----");
        if (!tmp.renameTo(f)) {
            tmp.delete();
            throw new IOException("can't replace " + f);
        }
        fsyncDir(f.getParentFile());
    }

    private static void fsyncDir(File d) {
        try (FileChannel c = FileChannel.open(d.toPath(), StandardOpenOption.READ)) {
            c.force(true);
        } catch (IOException | RuntimeException e) {
            // some platforms can't open a directory for fsync; the rename is still atomic
        }
    }

    private static void fsyncTree(File d) {
        File[] kids = d.listFiles();
        if (kids != null) {
            for (File k : kids) {
                if (k.isDirectory()) {
                    fsyncTree(k);
                }
            }
        }
        fsyncDir(d);
    }

    static void deleteTree(File f) {
        if (f == null || !f.exists() && !Files.isSymbolicLink(f.toPath())) {
            return;
        }
        if (f.isDirectory() && !Files.isSymbolicLink(f.toPath())) {
            File[] kids = f.listFiles();
            if (kids != null) {
                for (File k : kids) {
                    deleteTree(k);
                }
            }
        }
        f.delete();
    }
}
