// Time-stretch of 16-bit PCM with the pitch kept (WSOLA: overlap-add of windowed frames whose positions are nudged to
// where the waveform continues best). Used for the audio of the neural slow-mo clip. Pure Java, no Android classes.
// Source of TimeStretch.smali (see SlowMoRouter.java for how the smali is generated).
package com.samsung.android.media.slowmo;

public final class TimeStretch {
    private TimeStretch() {
    }

    /**
     * @param in       interleaved samples
     * @param channels 1 or 2
     * @param rate     sample rate in Hz
     * @param factor   output duration / input duration (4 for 0.25x)
     */
    public static short[] stretch(short[] in, int channels, int rate, double factor) {
        int n = in.length / channels;
        int win = Math.max(64, rate * 40 / 1000) & ~1, hs = win / 2, tol = rate * 12 / 1000;
        double ha = hs / factor;
        int outFrames = (int) (n * factor);
        if (n < win * 2 || outFrames < win * 2) { short[] o = new short[outFrames * channels]; for (int i = 0; i < outFrames; i++) for (int c = 0; c < channels; c++) o[i * channels + c] = in[Math.min(n - 1, (int) (i / factor)) * channels + c]; return o; }
        float[] mono = new float[n];
        if (channels == 2) {
            double midEnergy = 0, sideEnergy = 0;
            for (int i = 0; i < n; i++) {
                int left = in[2 * i], right = in[2 * i + 1];
                float mid = (left + right) * 0.5f, side = (left - right) * 0.5f;
                mono[i] = mid;
                midEnergy += mid * mid;
                sideEnergy += side * side;
            }
            // Opposite-phase stereo can cancel in the timing guide. Both output channels
            // still use the same positions and their original samples.
            if (midEnergy * 64 < sideEnergy) {
                for (int i = 0; i < n; i++) mono[i] = (in[2 * i] - in[2 * i + 1]) * 0.5f;
            }
        } else {
            for (int i = 0; i < n; i++) mono[i] = in[i];
        }
        float[] w = new float[win];
        for (int i = 0; i < win; i++) w[i] = (float) (0.5 - 0.5 * Math.cos(2 * Math.PI * (i + 0.5) / win));
        short[] out = new short[outFrames * channels];
        int written = 0;
        int prev = 0;                        // start of the previous frame in the input
        for (int k = 0; (long) k * hs + win <= outFrames + hs; k++) {
            int ideal = (int) Math.round(k * ha), pos = ideal;
            if (k > 0) {
                // the waveform that would follow the previous frame naturally starts at prev + hs: find it near `ideal`
                int target = prev + hs, lo = Math.max(0, ideal - tol), hi = Math.min(n - win, ideal + tol);
                if (target + win <= n && hi > lo) {
                    double best = -1e30;
                    for (int cand = lo; cand <= hi; cand += 2) {
                        double c = 0, e = 1e-3;
                        for (int i = 0; i < win; i += 4) { float a = mono[cand + i]; c += a * mono[target + i]; e += a * a; }
                        c /= Math.sqrt(e);
                        if (c > best) { best = c; pos = cand; }
                    }
                } else pos = Math.max(0, Math.min(n - win, ideal));
            }
            pos = Math.max(0, Math.min(n - win, pos));
            // At most two windows overlap. Write the finished half directly to the result.
            for (int i = 0; i < hs; i++) {
                for (int c = 0; c < channels; c++) {
                    float sample = w[i] * in[(pos + i) * channels + c];
                    if (k > 0) {
                        sample += w[hs + i] * in[(prev + hs + i) * channels + c];
                    }
                    out[written++] = pcm16(sample);
                }
            }
            prev = pos;
        }
        // The last partial half has no following window.
        for (int i = 0; written < out.length; i++) {
            for (int c = 0; c < channels; c++) {
                out[written++] = pcm16(w[hs + i] * in[(prev + hs + i) * channels + c]);
            }
        }
        return out;
    }

    private static short pcm16(float sample) {
        return (short) Math.max(Short.MIN_VALUE, Math.min(Short.MAX_VALUE, Math.round(sample)));
    }

    // PC test: java com.samsung.android.media.slowmo.TimeStretch in.s16le channels rate factor out.s16le
    public static void main(String[] a) throws Exception {
        byte[] b = java.nio.file.Files.readAllBytes(java.nio.file.Paths.get(a[0]));
        short[] in = new short[b.length / 2];
        java.nio.ByteBuffer.wrap(b).order(java.nio.ByteOrder.LITTLE_ENDIAN).asShortBuffer().get(in);
        long t0 = System.nanoTime();
        short[] out = stretch(in, Integer.parseInt(a[1]), Integer.parseInt(a[2]), Double.parseDouble(a[3]));
        System.out.println("stretched " + in.length + " -> " + out.length + " samples in " + (System.nanoTime() - t0) / 1000000 + " ms");
        java.nio.ByteBuffer o = java.nio.ByteBuffer.allocate(out.length * 2).order(java.nio.ByteOrder.LITTLE_ENDIAN);
        o.asShortBuffer().put(out);
        java.nio.file.Files.write(java.nio.file.Paths.get(a[4]), o.array());
    }
}
