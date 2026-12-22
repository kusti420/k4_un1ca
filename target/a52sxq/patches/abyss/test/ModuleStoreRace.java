package org.ichthys.abyss;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;

/** Pause the real installer after mkdir(staging/tree), before it enumerates the signed files. */
public final class ModuleStoreRace {
    static final String ID = "radio-test";
    static final CountDownLatch staging = new CountDownLatch(1);
    static final CountDownLatch resume = new CountDownLatch(1);

    static ModulePackage pkg(boolean pause) throws Exception {
        Map<String, ModulePackage.Entry> files = new LinkedHashMap<>() {
            @Override public Collection<ModulePackage.Entry> values() {
                if (pause) {
                    staging.countDown();
                    try {
                        check(resume.await(10, TimeUnit.SECONDS), "list waited on an install");
                    } catch (InterruptedException e) {
                        throw new AssertionError(e);
                    }
                }
                return super.values();
            }
        };
        files.put("payload", new ModulePackage.Entry("payload", false, new byte[]{42}));
        var ctor = ModulePackage.class.getDeclaredConstructor(Map.class, byte[].class,
                String.class, SshSig.Signer.class);
        ctor.setAccessible(true);
        return ctor.newInstance(files, new byte[]{1}, "1234567890abcdef",
                new SshSig.Signer("test", "fingerprint", "key"));
    }

    static ModuleSpec spec(String version) throws Exception {
        return spec(version, false);
    }

    static ModuleSpec spec(String version, boolean withCity) throws Exception {
        var ctor = ModuleSpec.class.getDeclaredConstructor(Map.class, Map.class, List.class,
                Set.class, Set.class, boolean.class, boolean.class, boolean.class, boolean.class,
                boolean.class);
        ctor.setAccessible(true);
        ModuleSpec.Setting station = new ModuleSpec.Setting();
        station.key = "station";
        station.env = "STATION";
        station.type = "text";
        station.optional = true;
        ModuleSpec.Setting city = new ModuleSpec.Setting();
        city.key = "city";
        city.env = "CITY";
        city.type = "text";
        city.optional = true;
        return ctor.newInstance(Map.of("id", ID, "name", "Radio", "version", version,
                "runtime", "test"), Map.of(), withCity ? List.of(station, city) : List.of(station),
                Set.of("station"), Set.of(),
                false, false, false, false, false);
    }

    static void check(boolean ok, String why) {
        if (!ok) throw new AssertionError(why);
    }

    interface Attempt { void run() throws Exception; }

    static void expectStale(Attempt attempt) throws Exception {
        try {
            attempt.run();
            throw new AssertionError("an open sheet overwrote a newer install or settings save");
        } catch (IOException expected) {
            check(expected.getMessage().contains("changed"), expected.toString());
        }
    }

    static void expectFailure(Attempt attempt) throws Exception {
        try {
            attempt.run();
            throw new AssertionError("write unexpectedly succeeded");
        } catch (IOException expected) {
            // The state checks below distinguish a safe failure from a partial commit.
        }
    }

    static void interruptedRemoval(File root) throws Exception {
        ModuleStore db = new ModuleStore(root);
        File store = db.storeDir();
        File live = new File(store, ID);
        File trash = new File(store, ".trash-" + ID + "-abc");
        File env = db.settingsFile(ID);
        Map<String, Object> values = Map.of("station", "a");
        db.install(pkg(false), spec("1"), values, "touch", null, 1, null);
        check(live.renameTo(trash), "interrupt after uninstall rename");
        check(new ModuleStore(root).list().isEmpty(), "removed module visible");
        check(!env.exists() && !trash.exists(), "settings left after uninstall rename");
        check(db.list().isEmpty(), "repeat repair");

        db.install(pkg(false), spec("1"), values, "touch", null, 2, null);
        check(live.renameTo(trash) && env.delete(), "interrupt after settings delete");
        check(db.list().isEmpty() && !trash.exists(), "finish trash cleanup");

        db.install(pkg(false), spec("1"), values, "touch", null, 3, null);
        File parked = new File(root, "parked");
        check(live.renameTo(parked), "park old version");
        db.install(pkg(false), spec("2"), Map.of("station", "b"), "touch", null, 4, null);
        String newer = Files.readString(env.toPath());
        check(parked.renameTo(trash), "restore stale trash");
        check(db.list().get(0).version().equals("2") && !trash.exists(), "new install missing");
        check(newer.equals(Files.readString(env.toPath())), "new settings lost");

        File old = new File(store, ".old-" + ID + "-z");
        check(trash.mkdir() && live.renameTo(old), "simulate interrupted newer swap");
        check(db.list().size() == 1 && db.list().size() == 1, "swap recovery");
        check(newer.equals(Files.readString(env.toPath())), "swap lost settings");

        File pending = new File(store, ".update-" + ID);
        check(trash.mkdir() && live.renameTo(pending), "interrupt update before moving settings");
        check(db.list().size() == 1 && db.list().size() == 1, "update recovery");
        check(newer.equals(Files.readString(env.toPath())) && !trash.exists(), "update lost settings");

        File approval = new File(store, ".approve-" + ID);
        File record = new File(live, "install.json");
        File blocked = new File(approval, ".settings");
        check(trash.mkdir() && approval.mkdir() && record.renameTo(new File(approval, "install.json"))
                && blocked.mkdir(), "interrupt approval and block rollback");
        check(db.list().isEmpty() && trash.isDirectory() && newer.equals(Files.readString(env.toPath())),
                "trash recovery ran during blocked approval");
        check(blocked.delete() && db.list().size() == 1 && db.list().size() == 1
                && newer.equals(Files.readString(env.toPath())) && !trash.exists(), "approval lost settings");

        check(trash.mkdir() && live.renameTo(parked) && live.createNewFile(), "block live path");
        check(db.list().isEmpty() && trash.isDirectory() && newer.equals(Files.readString(env.toPath())),
                "unexpected live path treated as absent");
        check(live.delete() && parked.renameTo(live) && db.list().size() == 1 && !trash.exists(),
                "live path recovery failed");

        File saved = new File(root, "saved");
        var installed = db.get(ID);
        check(env.renameTo(saved) && env.mkdir(), "block settings cleanup");
        expectFailure(() -> db.uninstall(installed));
        check(db.list().isEmpty() && env.isDirectory(), "unexpected replacement deleted");
        check(env.delete() && saved.renameTo(env), "unblock cleanup");
        check(db.list().isEmpty() && !env.exists(), "lost retry after settings delete failed");
        check(store.list((d, n) -> n.startsWith(".trash-")).length == 0, "trash remains");
        System.out.println("Interrupted removal, retry, newer install and swap passed");
    }

    // Rotation can open the second form before the first queued save reaches the writer.
    static void staleSettings(File root) throws Exception {
        ModuleStore db = new ModuleStore(root);
        ModuleSpec spec = spec("1", true);
        Map<String, Object> initial = Map.of("station", "a", "city", "A");
        db.install(pkg(false), spec, initial, "touch", null, 1, null);
        var first = db.get(ID);
        var one = db.readSettings(spec);
        var second = db.get(ID);
        var two = db.readSettings(spec);
        check(initial.equals(one) && initial.equals(two), "wrong initial settings");
        db.save(first, spec, one, Map.of("station", "b", "city", "A"), false, 2);
        var saved = db.readSettings(spec);
        check(saved.equals(Map.of("station", "b", "city", "A")), "first save lost");
        expectStale(() -> db.save(second, spec, two, Map.of("station", "a", "city", "B"), false, 3));
        expectStale(() -> db.save(second, spec, two, initial, true, 3));
        check(saved.equals(db.readSettings(spec)), "stale form changed station");
        db.save(db.get(ID), spec, saved, Map.of("station", "b", "city", "B"), false, 4);
        check(db.readSettings(spec).equals(Map.of("station", "b", "city", "B")), "fresh save lost");
    }

    static void transactions(File root) throws Exception {
        ModuleStore db = new ModuleStore(root);
        File store = db.storeDir();
        File env = db.settingsFile(ID);
        File blocked = new File(env + ".tmp");
        Map<String, Object> before = Map.of("station", "https://saved.example/stream");
        Map<String, Object> after = Map.of("station", "https://new.example/stream");
        db.install(pkg(false), spec("1"), before, "touch", null, 1, null);
        var original = db.get(ID);
        String saved = Files.readString(env.toPath());
        check(saved.contains("STATION=https://saved.example/stream"), "missing saved choice");
        check(blocked.mkdir(), "block settings write");
        expectFailure(() -> db.install(pkg(false), spec("2"), after, "touch", null, 2, original));
        check(original.install.equals(db.get(ID).install)
                && db.get(ID).version().equals("1"), "failed update replaced version 1");
        check(Files.readString(env.toPath()).equals(saved), "failed update changed settings");
        expectFailure(() -> db.save(original, spec("1"), before, after, true, 3));
        check(original.install.equals(db.get(ID).install), "failed save changed approval");
        check(Files.readString(env.toPath()).equals(saved), "failed save changed settings");
        check(blocked.delete(), "unblock settings write");
        db.install(pkg(false), spec("2"), after, "touch", null, 4, original);
        var updated = db.get(ID);
        check(updated.version().equals("2") && db.readSettings(spec("2")).equals(after)
                && updated.approvedNet().equals(List.of("https://new.example")),
                "update retry");
        db.save(updated, spec("2"), after, before, true, 5);
        var approved = db.get(ID);
        check(ModJson.map(approved.install.get("approved")).get("at_ms").toString().equals("5")
                && approved.approvedNet().equals(List.of("https://saved.example"))
                && db.readSettings(spec("2")).equals(before), "approval retry");

        // Stop after changing settings but before publishing the new record.
        File active = new File(store, ID);
        File record = new File(active, "install.json");
        File approval = new File(store, ".approve-" + ID);
        check(approval.mkdir() && record.renameTo(new File(approval, "install.json"))
                && env.renameTo(new File(approval, ".settings")), "interrupt approval");
        Files.writeString(env.toPath(), "STATION=https://new.example/stream\n");
        check(new ModuleStore(root).list().get(0).install.equals(approved.install)
                && Files.readString(env.toPath()).equals(saved) && !approval.exists(),
                "approval recovery");
        File pending = new File(store, ".update-" + ID);
        check(active.renameTo(pending) && env.renameTo(new File(pending, ".settings")),
                "interrupt update");
        try {
            db.readSettings(spec("2"));
            throw new AssertionError("pending swap exposed empty settings");
        } catch (IllegalStateException expected) {
            check(expected.getMessage().contains("progress"), expected.toString());
        }
        check(env.mkdir(), "block rollback");
        check(db.list().isEmpty() && pending.exists(), "discarded recovery data");
        expectFailure(() -> db.install(pkg(false), spec("3"), after, "touch", null, 6, null));
        check(env.delete(), "unblock rollback");
        Files.writeString(env.toPath(), "STATION=https://new.example/stream\n");
        check(new ModuleStore(root).list().get(0).install.equals(approved.install)
                && Files.readString(env.toPath()).equals(saved) && !pending.exists(),
                "update recovery retry");

        // A visible version is committed. Never replay a leftover backup over it.
        check(pending.mkdir(), "leave old backup");
        Files.writeString(new File(pending, ".settings").toPath(), "STATION=obsolete\n");
        check(db.list().size() == 1 && !pending.exists()
                && db.readSettings(spec("2")).equals(before), "rolled back committed version");
        db.uninstall(approved);
        check(blocked.mkdir(), "block first install");
        expectFailure(() -> db.install(pkg(false), spec("1"), after, "touch", null, 7, null));
        check(db.list().isEmpty() && !env.exists(), "failed first install left data");
        check(blocked.delete() && pending.mkdir()
                && new File(pending, ".absent").createNewFile(), "interrupt first install");
        Files.writeString(env.toPath(), "STATION=https://new.example/stream\n");
        check(db.list().isEmpty() && !env.exists() && !pending.exists(),
                "interrupted first install left settings");
        check(env.mkdir(), "plant invalid settings path");
        try {
            db.readSettings(spec("1"));
            throw new AssertionError("invalid settings path returned defaults");
        } catch (IllegalStateException expected) {
            check(expected.getMessage().contains("settings"), expected.toString());
        }
        check(env.delete(), "clear invalid settings path");
    }

    public static void main(String[] args) throws Exception {
        File root = new File(args[0]);
        if (args.length == 2) {
            ModuleStore reader = new ModuleStore(root);
            check(reader.list().get(0).version().equals("1"), "old version missing across processes");
            check(new File(reader.storeDir(), ".staging-" + ID + "-2/tree").isDirectory(),
                    "second process deleted live staging");
            try {
                reader.readSettings(spec("1"));
                throw new AssertionError("opened settings during another process's write");
            } catch (IllegalStateException expected) {
                check(expected.getMessage().contains("progress"), expected.toString());
            }
            return;
        }
        staleSettings(new File(root, "rotation"));
        transactions(new File(root, "transactions"));
        interruptedRemoval(new File(root, "removal"));
        ModuleStore first = new ModuleStore(root);
        ModuleStore other = new ModuleStore(root);
        File store = first.storeDir();
        first.install(pkg(false), spec("1"), Map.of(), "touch", null, 1, null);
        File writer = new File(store, ".writer");
        check(Files.getPosixFilePermissions(writer.toPath()).equals(
                java.nio.file.attribute.PosixFilePermissions.fromString("rw-rw----")), "writer group");
        var original = other.get(ID);
        FutureTask<Void> task = new FutureTask<>(() -> {
            first.install(pkg(true), spec("2"), Map.of(), "touch", null, 2, original);
            return null;
        });
        CountDownLatch saving = new CountDownLatch(1);
        FutureTask<Void> settings = new FutureTask<>(() -> {
            ModuleSpec oldSpec = spec("1");
            saving.countDown();
            expectStale(() -> other.save(original, oldSpec, Map.of(), Map.of(), true, 3));
            return null;
        });
        new Thread(task, "installer").start();
        try {
            check(staging.await(5, TimeUnit.SECONDS), "installer never reached staging");
            check(other.list().get(0).version().equals("1"), "old version missing");
            // Refuse the form before inspecting the environment, even if a writer
            // has not yet moved it. The writer may finish a rollback mid-read.
            try {
                other.readSettings(spec("1"));
                throw new AssertionError("opened a settings form during a write");
            } catch (IllegalStateException expected) {
                check(expected.getMessage().contains("progress"), expected.toString());
            }
            check(new File(store, ".staging-" + ID + "-2/tree").isDirectory(),
                    "list deleted live staging in another instance");
            Process reader = new ProcessBuilder("java", "-XX:ActiveProcessorCount=1", "-cp",
                    System.getProperty("java.class.path"), ModuleStoreRace.class.getName(),
                    root.getAbsolutePath(), "reader").inheritIO().start();
            try {
                check(reader.waitFor(4, TimeUnit.SECONDS) && reader.exitValue() == 0,
                        "second process failed or blocked on the UI");
            } finally {
                if (reader.isAlive()) reader.destroyForcibly();
            }
            new Thread(settings, "settings").start();
            check(saving.await(5, TimeUnit.SECONDS), "settings writer never started");
        } finally {
            resume.countDown();
        }
        task.get(5, TimeUnit.SECONDS);
        settings.get(5, TimeUnit.SECONDS);
        expectStale(() -> other.uninstall(original));
        expectStale(() -> other.install(pkg(false), spec("3"), Map.of(), "touch", null, 2, original));
        expectStale(() -> other.install(pkg(false), spec("3"), Map.of(), "touch", null, 2, null));
        check(other.get(ID).version().equals("2"), "update lost");
        check(other.get(ID).install.get("version").equals("2"), "old approval replaced metadata");
        File old = new File(store, ".old-" + ID + "-3");
        check(new File(store, ID).renameTo(old), "simulate interrupted swap");
        File trash = new File(store, ".trash-radio-3");
        File abandoned = new File(store, ".staging-radio-4");
        check(trash.mkdir() && abandoned.mkdir(), "create orphans");
        check(other.list().get(0).version().equals("2"), "restore interrupted swap");
        check(!old.exists() && !trash.exists() && !abandoned.exists(), "orphan cleanup");
        other.save(other.get(ID), spec("2"), Map.of(), Map.of(), true, 4);
        var saved = first.get(ID);
        check(ModJson.map(saved.install.get("approved")).get("at_ms").toString().equals("4"),
                "approval not saved");
        first.save(saved, spec("2"), Map.of(), Map.of(), false, 5);
        check(Files.isRegularFile(first.settingsFile(ID).toPath()), "settings not saved");
        check(writer.delete() && writer.mkdir(), "simulate unavailable lock");
        expectFailure(() -> first.uninstall(saved));
        check(first.list().size() == 1 && first.settingsFile(ID).isFile(), "unsafe unlocked removal");
        check(writer.delete(), "restore lock access");
        first.uninstall(saved);
        check(other.list().isEmpty() && !first.settingsFile(ID).exists(), "uninstall incomplete");
        System.out.println("ModuleStore staging, concurrent list/save, stale sheets, recovery and removal OK");
    }
}
