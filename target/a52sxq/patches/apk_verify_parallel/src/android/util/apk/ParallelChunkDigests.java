package android.util.apk;

import android.app.ActivityThread;
import android.os.Process;

import java.nio.ByteBuffer;
import java.security.DigestException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * ApkSigningBlockUtils.computeContentDigestsPer1MbChunk on several threads: same chunks, same digests, same errors.
 * Every chunk must be digested exactly once, else this throws and the APK is rejected.
 */
final class ParallelChunkDigests implements Runnable, DataDigester {
    private static final int CHUNK = 1024 * 1024;
    private static final int MIN_CHUNKS = 16;
    private static final int MAX_THREADS = 4;

    private static final class Job {
        int[] algorithms;
        DataSource[] contents;
        int[] firstChunk;
        int chunks;
        int priority;
        byte[][] digestsOfChunks;
        final AtomicInteger next = new AtomicInteger();
        final AtomicInteger done = new AtomicInteger();
        volatile Throwable failure;

        Job() {
        }
    }

    private final Job mJob;
    private final boolean mHelper;
    private MessageDigest[] mMds;

    private ParallelChunkDigests(Job job, boolean helper) {
        mJob = job;
        mHelper = helper;
    }

    /** null: the stock loop does the work. */
    static byte[][] compute(int[] algorithms, DataSource[] contents) throws DigestException {
        if (!ActivityThread.isSystem()) {
            return null;
        }
        return compute(algorithms, contents, Math.min(MAX_THREADS, Runtime.getRuntime().availableProcessors()));
    }

    static byte[][] compute(int[] algorithms, DataSource[] contents, int threads) throws DigestException {
        Job job = new Job();
        job.firstChunk = new int[contents.length];
        long chunks = 0;
        for (int i = 0; i < contents.length; i++) {
            job.firstChunk[i] = (int) chunks;
            chunks += (contents[i].size() + CHUNK - 1) / CHUNK;
            if (chunks >= Integer.MAX_VALUE / 1024) {
                return null;
            }
        }
        if (threads < 2 || chunks < MIN_CHUNKS) {
            return null;
        }
        job.algorithms = algorithms;
        job.contents = contents;
        job.chunks = (int) chunks;
        job.priority = Process.getThreadPriority(Process.myTid());
        job.digestsOfChunks = new byte[algorithms.length][];
        for (int i = 0; i < algorithms.length; i++) {
            byte[] all = new byte[5 + job.chunks * ApkSigningBlockUtils.getContentDigestAlgorithmOutputSizeBytes(algorithms[i])];
            all[0] = 0x5a;
            ApkSigningBlockUtils.setUnsignedInt32LittleEndian(job.chunks, all, 1);
            job.digestsOfChunks[i] = all;
        }

        Thread[] helpers = new Thread[threads - 1];
        try {
            for (int i = 0; i < helpers.length; i++) {
                Thread t = new Thread(new ParallelChunkDigests(job, true), "ApkDigest-" + i);
                t.start();
                helpers[i] = t;
            }
        } catch (OutOfMemoryError e) {
            // no thread to be had: the caller digests whatever the others do not
        }
        new ParallelChunkDigests(job, false).run();
        boolean interrupted = false;
        for (Thread t : helpers) {
            while (t != null) {
                try {
                    t.join();
                    break;
                } catch (InterruptedException e) {
                    interrupted = true;
                }
            }
        }
        if (interrupted) {
            Thread.currentThread().interrupt();
        }

        Throwable failure = job.failure;
        if (failure instanceof DigestException) {
            throw (DigestException) failure;
        } else if (failure instanceof RuntimeException) {
            throw (RuntimeException) failure;
        } else if (failure instanceof Error) {
            throw (Error) failure;
        } else if (failure != null || job.done.get() != job.chunks) {
            throw new DigestException("Digested " + job.done.get() + " of " + job.chunks + " chunks", failure);
        }
        byte[][] result = new byte[algorithms.length][];
        for (int i = 0; i < algorithms.length; i++) {
            result[i] = newDigest(algorithms[i]).digest(job.digestsOfChunks[i]);
        }
        return result;
    }

    private static MessageDigest newDigest(int algorithm) {
        String name = ApkSigningBlockUtils.getContentDigestAlgorithmJcaDigestAlgorithm(algorithm);
        try {
            return MessageDigest.getInstance(name);
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException(name + " digest not supported", e);
        }
    }

    @Override
    public void run() {
        try {
            if (mHelper) {
                Process.setThreadPriority(mJob.priority);
            }
            mMds = new MessageDigest[mJob.algorithms.length];
            for (int i = 0; i < mMds.length; i++) {
                mMds[i] = newDigest(mJob.algorithms[i]);
            }
            int chunk;
            while (mJob.failure == null && (chunk = mJob.next.getAndIncrement()) < mJob.chunks) {
                digest(chunk);
                mJob.done.incrementAndGet();
            }
        } catch (Throwable t) {
            mJob.failure = t;
        }
    }

    private void digest(int chunk) throws DigestException {
        int section = mJob.contents.length - 1;
        while (mJob.firstChunk[section] > chunk) {
            section--;
        }
        DataSource input = mJob.contents[section];
        long offset = (long) (chunk - mJob.firstChunk[section]) * CHUNK;
        int size = (int) Math.min(input.size() - offset, CHUNK);
        byte[] prefix = new byte[5];
        prefix[0] = (byte) 0xa5;
        ApkSigningBlockUtils.setUnsignedInt32LittleEndian(size, prefix, 1);
        for (MessageDigest md : mMds) {
            md.update(prefix);
        }
        try {
            input.feedIntoDataDigester(this, offset, size);
        } catch (java.io.IOException e) {
            throw new DigestException("Failed to digest chunk #" + chunk + " of section #" + section, e);
        }
        for (int i = 0; i < mMds.length; i++) {
            int want = ApkSigningBlockUtils.getContentDigestAlgorithmOutputSizeBytes(mJob.algorithms[i]);
            int got = mMds[i].digest(mJob.digestsOfChunks[i], 5 + chunk * want, want);
            if (got != want) {
                throw new RuntimeException("Unexpected output size of " + mMds[i].getAlgorithm() + " digest: " + got);
            }
        }
    }

    @Override
    public void consume(ByteBuffer buffer) {
        buffer = buffer.slice();
        for (MessageDigest md : mMds) {
            buffer.position(0);
            md.update(buffer);
        }
    }
}
