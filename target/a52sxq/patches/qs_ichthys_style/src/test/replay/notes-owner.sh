#!/usr/bin/env bash
# Compile the production owner resolution and file selector against recording
# Android stubs. Shared by the edit, lock and file integrity replays.
set -euo pipefail
src=$1
tmp=$2
{
cat <<'JAVA'
package com.android.systemui.samsung.quicksetting.shoal;
import java.io.*;

class ShoalNotesStore {
    static class Log { static void w(Object... x) {} }
    static class ShoalQs { static String TAG; }
    static class android {
        static class app {
            static class ActivityManager {
                public static int getCurrentUser() { return id; }
            }
        }
        static class os {
            static class Process {
                static UserHandle myUserHandle() { return new UserHandle(processId); }
            }
        }
    }
    record UserHandle(int id) {
        public static UserHandle of(int id) { return new UserHandle(id); }
    }
    static class UserInfo {
        public int id=ShoalNotesStore.id;
        public int serialNumber=(int)serial;
        public long creationTime=created;
    }
    static int id,processId;
    static long serial,created;
    static boolean fail;
    static class UserManager {
        public UserInfo getUserInfo(int id) { return new UserInfo(); }
        long getSerialNumberForUser(UserHandle h) {
            if(fail) throw new SecurityException();
            return h.id()==id ? serial : -1;
        }
    }
    static class Context {
        int user;
        static File dir;
        public Context createContextAsUser(UserHandle h,int flags) {
            Context c=new Context();
            c.user=h.id();
            return c;
        }
        public Context createCredentialProtectedStorageContext() { return this; }
        File getFilesDir() { return dir; }
        UserManager getSystemService(Class<?> type) { return new UserManager(); }
    }
    Context context=new Context();
JAVA
sed -n '/^    static final class Owner {/,/^    }$/p
        /^    private static UserHandle handle(/,/^    }$/p
        /^    static Owner currentUser(/,/^    }$/p
        /^    static boolean sharesStorage(/,/^    }$/p
        /^    static Context userContext(/,/^    }$/p
        /^    private File file(/,/^    }$/p' "$src/ShoalNotesStore.java"
cat <<'JAVA'
    public static void main(String[] args) throws Exception {
        ShoalNotesStore s=new ShoalNotesStore();
        Context.dir=new File(args[0]);
        if(!s.file(currentUser(s.context)).getName().equals("shoal_notes_0.json"))
            throw new AssertionError("owner lost prior filename");
        id=10;
        serial=41;
        Owner first=currentUser(s.context);
        if(first.id!=10 || userContext(s.context, first).user!=10 || !first.equals(currentUser(s.context)))
            throw new AssertionError("secondary context");
        if(!sharesStorage(first) || sharesStorage(Owner.NONE) || sharesStorage(new Owner(0,0,0)))
            throw new AssertionError("secondary storage notice");
        processId=10;
        if(sharesStorage(first)) throw new AssertionError("local storage notice");
        processId=0;
        File legacy=new File(Context.dir,"shoal_notes_10.json");
        java.nio.file.Files.writeString(legacy.toPath(),"unbound");
        File a=s.file(first);
        if(a.equals(legacy) || !first.fileName(true).equals(legacy.getName())) throw new AssertionError("CE scope");
        java.nio.file.Files.writeString(a.toPath(),"first");
        serial=42;
        Owner second=currentUser(s.context);
        if(first.equals(second) || s.file(second).exists()) throw new AssertionError("recycled ID");
        if(!java.nio.file.Files.readString(legacy.toPath()).equals("unbound")
                || !java.nio.file.Files.readString(a.toPath()).equals("first")) throw new AssertionError("file lost");
        serial=10;
        created=100;
        Owner profile=currentUser(s.context);
        created=200;
        Owner replacement=currentUser(s.context);
        if(profile.equals(replacement) || s.file(profile).equals(s.file(replacement)))
            throw new AssertionError("recycled profile serial");
        created=0;
        if(currentUser(s.context)!=Owner.NONE) throw new AssertionError("no profile epoch");
        serial=-1;
        if(currentUser(s.context)!=Owner.NONE) throw new AssertionError("serial missing");
        serial=41;
        fail=true;
        if(currentUser(s.context)!=Owner.NONE || userContext(s.context,Owner.NONE)!=null)
            throw new AssertionError("lookup failed open");
    }
}
JAVA
} >"$tmp/ShoalNotesStore.java"
javac -d "$tmp" "$tmp/ShoalNotesStore.java"
java -cp "$tmp" com.android.systemui.samsung.quicksetting.shoal.ShoalNotesStore "$tmp"
