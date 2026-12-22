    // Inject a late system broadcast after the handoffs, before init takes over.
    static Runnable lateBoot;
    static void bootDuringEntry() {
        for (String action : new String[]{"locked", "boot"}) {
            Context c = fresh("keepInAirplane");
            BootReceiver receiver = new BootReceiver();
            clears = 0;
            lateBoot = () -> receiver.onReceive(c, new Intent(action));
            int result = Enter.request(c);
            lateBoot = null;
            if (result != Enter.STARTED || clears != 0 || !saved.getBoolean("saved",false)) {
                throw new AssertionError(action + " during entry cleared " + clears + " handoffs");
            }
            // A profile receives its own boot intent but has no session to clean up.
            event = "secondary";
            receiver.onReceive(c, new Intent(action));
            if (clears != 0) throw new AssertionError("profile cleared owner handoffs");
            // Restore the owner's session even if another user is in the foreground.
            event = "switched";
            saved.restart();
            receiver.onReceive(c, new Intent(action));
            event = null;
            if (clears != 4 || saved.getBoolean("saved",false))
                throw new AssertionError(action + " after return skipped restore");
        }
        System.err.println("Boot delivery during Abyss entry, profile isolation and return passed");
    }

    static Runnable duringClear;
    static String initState = "off";
    static void entryDuringBoot() throws InterruptedException {
        Context c = fresh("keepInAirplane");
        BootReceiver receiver = new BootReceiver();
        clears = 0;
        for (String state : new String[]{"entering", "active"}) {
            initState = state;
            receiver.onReceive(c, new Intent("boot"));
        }
        if (clears != 0) throw new AssertionError("init still owns session");
        initState = "off";
        int[] result = {-1};
        java.lang.Thread worker = new java.lang.Thread(() -> result[0] = Enter.request(c));
        worker.setDaemon(true);
        duringClear = () -> {
            duringClear = null;
            worker.start();
            long until = System.nanoTime() + 2_000_000_000L;
            while (worker.getState() != java.lang.Thread.State.BLOCKED) {
                if (!worker.isAlive() || System.nanoTime() > until)
                    throw new AssertionError("entry did not wait for cleanup");
                java.lang.Thread.yield();
            }
            if (shutdowns != 0) throw new AssertionError("radios changed during cleanup");
        };
        receiver.onReceive(c, new Intent("boot"));
        worker.join(2000);
        if (worker.isAlive() || result[0] != Enter.STARTED || clears != 4)
            throw new AssertionError("entry after cleanup " + result[0] + " clears=" + clears);
        System.err.println("Entry waits for boot cleanup and proceeds after it");
    }
