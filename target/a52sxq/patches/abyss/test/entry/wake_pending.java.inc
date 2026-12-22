    // The locked callback can lose its worker. Only the same unchanged,
    // Abyss-owned setting in this boot may be retried after that.
    static int bootCount = 71;
    static boolean oversleep, finalDelivery, resaved;
    static int finalWrites;
    static void pendingRecovery() {
        for (String key : new String[]{"double_tap_to_wake", "double_tab_to_wake_up"}) {
            for (String why : new String[]{"drop", "workerFail", "noResult", "expiry", "overshoot",
                    "unlockBeforeRetry", "workerPermanent", "newWriter", "editedZero", "newBoot", "alreadyOn",
                    "profile", "lateWorker", "denyFinal", "checkpointFail", "bootUnavailable",
                    "unknown", "ipc", "pending", "switched", "reenter", "reenterEdited", "reenterBoot"}) {
                Context c = fresh(why.equals("unknown") ? "unknownUser" : why);
                BootReceiver receiver = new BootReceiver();
                work = null;
                started = finished = delayedWrites = finalWrites = 0;
                revision = 4000000000L;
                target = key;
                bootCount = 71;
                if (Enter.request(c) != Enter.STARTED) throw new AssertionError("entry " + why);
                saved.restart();
                writer = c.getOpPackageName();
                bootStart = now;
                if (why.equals("checkpointFail")) saved.reject = saved.commits + 1;
                receiver.onReceive(c, new Intent("locked"));
                if (why.equals("expiry")) now = bootStart + 5000;
                if (why.equals("overshoot")) now = bootStart + 4998;
                if (why.equals("unlockBeforeRetry")) unlocked = true;
                workerStart = now;
                oversleep = why.equals("overshoot");
                if (work == null && !why.equals("workerFail") && !why.equals("noResult")) throw new AssertionError("no worker " + why);
                if (oversleep || why.equals("expiry") || why.equals("unlockBeforeRetry") || why.equals("workerPermanent"))
                    work.run();
                if (oversleep && now != bootStart + 5000) throw new AssertionError("missed oversleep");
                oversleep = false;
                if (gestures.get(key) != 0 || saved.disk.containsKey("saved"))
                    throw new AssertionError("unexpected locked state " + why);
                saved.restart();
                unlocked = true;
                if (why.equals("newWriter")) writer = "com.android.settings";
                if (why.equals("editedZero")) revision += 2;
                if (why.equals("newBoot")) bootCount++;
                if (why.equals("alreadyOn")) gestures.put(key, 1);
                if (why.startsWith("reenter")) {
                    if (why.equals("reenterEdited")) revision += 2;
                    if (why.equals("reenterBoot")) bootCount++;
                    resaved = !why.equals("reenter");
                    requests = started = 0;
                    Context next = new Context();
                    next.p = saved;
                    if (Enter.request(next) != Enter.STARTED) throw new AssertionError("second entry");
                    saved.restart();
                    finalDelivery = true;
                    receiver.onReceive(next, new Intent("locked"));
                    if (gestures.get(key) != (why.equals("reenter") ? 1 : 0))
                        throw new AssertionError("second entry " + why + " " + key);
                    if (!saved.disk.isEmpty() || finalWrites != (resaved ? 0 : 1))
                        throw new AssertionError("second return " + why + " " + key + " writes=" + finalWrites);
                    finalDelivery = unlocked = resaved = false;
                    writer = target = null;
                    continue;
                }
                finalDelivery = true;
                boolean transientUser = why.equals("unknown") || why.equals("ipc");
                boolean changedUser = why.equals("pending") || why.equals("switched");
                if (transientUser || changedUser) {
                    event = why;
                    receiver.onReceive(c, new Intent("boot"));
                    event = null;
                    if (finalWrites != 0 || saved.disk.containsKey("pending_boot") != transientUser)
                        throw new AssertionError("foreground check " + why);
                    saved.restart();
                }
                if (why.equals("bootUnavailable")) {
                    bootCount = -1;
                    receiver.onReceive(c, new Intent("boot"));
                    if (finalWrites != 0 || !saved.disk.containsKey("pending_boot"))
                        throw new AssertionError("unverified boot");
                    bootCount = 71;
                }
                if (why.equals("profile")) {
                    event = "secondary";
                    receiver.onReceive(c, new Intent("boot"));
                    event = null;
                    if (finalWrites != 0) throw new AssertionError("secondary profile replay");
                }
                receiver.onReceive(c, new Intent("boot"));
                if (why.equals("denyFinal")) {
                    if (gestures.get(key) != 0 || !saved.disk.containsKey("pending_boot") || finalWrites != 1)
                        throw new AssertionError("consumed unsuccessful final restore");
                    saved.restart();
                    receiver.onReceive(c, new Intent("boot"));
                }
                boolean restore = !changedUser && !(why.equals("newWriter") || why.equals("editedZero")
                        || why.equals("newBoot") || why.equals("alreadyOn"));
                if (finalWrites != (why.equals("denyFinal") ? 2 : restore ? 1 : 0) || gestures.get(key) != (restore || why.equals("alreadyOn") ? 1 : 0)
                        || c.bt.adapter.enables != 1 || c.cm.calls != 1 || !saved.disk.isEmpty())
                    throw new AssertionError("boot recovery " + key + " " + why + " writes=" + finalWrites);
                gestures.put(key, 0);
                if (why.equals("lateWorker")) work.run();
                saved.restart();
                receiver.onReceive(c, new Intent("boot"));
                if (gestures.get(key) != 0) throw new AssertionError("stale replay " + why);
                finalDelivery = unlocked = false;
                writer = null;
                target = null;
            }
        }
        System.out.println("Pending wake recovery passed for both settings");
    }
