// Android file owner and process identity doubles for the JVM replays.
// Tests use marker files because the host runner has one Linux UID.
class Ownership {
    static int myUid() { return 10042; }
    static final int O_RDONLY = 0;
    static java.io.FileDescriptor open(String path, int flags, int perms) throws ErrnoException {
        java.io.FileDescriptor fd = new java.io.FileDescriptor();
        opened.put(fd, path);
        return fd;
    }
    static final java.util.Map<java.io.FileDescriptor, String> opened = new java.util.HashMap<>();
    /** Told the path of each folder flushed; false refuses the flush. */
    static java.util.function.Predicate<String> flush = path -> true;
    static void fsync(java.io.FileDescriptor fd) throws ErrnoException {
        if (!flush.test(opened.get(fd))) throw new ErrnoException();
    }
    static void close(java.io.FileDescriptor fd) throws ErrnoException { opened.remove(fd); }
    static final int ENOSPC = 28;
    static class ErrnoException extends Exception {
        final int errno;
        ErrnoException() { this(0); }
        ErrnoException(int errno) { this.errno = errno; }
    }
    final int st_uid;
    private Ownership(int uid) { st_uid = uid; }
    static Ownership lstat(String path) throws ErrnoException {
        if (new java.io.File(path + ".unknown").exists()) throw new ErrnoException();
        return new Ownership(new java.io.File(path + ".secondary").exists() ? 1010042 : myUid());
    }
}
