// Android file owner and process identity doubles for the JVM replays.
// Tests use marker files because the host runner has one Linux UID.
class Ownership {
    static int myUid() { return 10042; }
    static class ErrnoException extends Exception {}
    final int st_uid;
    private Ownership(int uid) { st_uid = uid; }
    static Ownership lstat(String path) throws ErrnoException {
        if (new java.io.File(path + ".unknown").exists()) throw new ErrnoException();
        return new Ownership(new java.io.File(path + ".secondary").exists() ? 1010042 : myUid());
    }
}
