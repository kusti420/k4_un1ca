package android.util.apk;

/** Host stand-in, values as in AOSP: 1 = CHUNKED_SHA256, 2 = CHUNKED_SHA512. */
class ApkSigningBlockUtils {
    static String getContentDigestAlgorithmJcaDigestAlgorithm(int a) { return a == 1 ? "SHA-256" : a == 2 ? "SHA-512" : "none"; }
    static int getContentDigestAlgorithmOutputSizeBytes(int a) { return a == 1 ? 32 : 64; }
    static void setUnsignedInt32LittleEndian(int v, byte[] r, int o) { for (int i = 0; i < 4; i++) r[o + i] = (byte) (v >>> (8 * i)); }
}
