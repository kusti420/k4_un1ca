package android.util.apk; interface DataSource { long size(); void feedIntoDataDigester(DataDigester d, long offset, int size) throws java.io.IOException, java.security.DigestException; }
