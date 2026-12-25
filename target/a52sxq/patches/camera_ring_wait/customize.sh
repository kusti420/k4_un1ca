# The camera keeps the last 12 raw preview frames in a ring; a photo reads one of them. When the preview comes round to
# that slot before the photo is done, SecUsecaseSingleAuto waits for the photo, up to 3 s in each of two places. It does
# so holding its result lock, and the photo's first result needs that lock: nobody goes on, CamX reports a stuck
# request after 7 s and the app says "Camera failed".
# patch.py makes the preview wait before it takes the lock (cave.S), with Samsung's own condition, time limit and
# exceptions. The frame is still stored, so bursts, night shots and flash shots find the frames they ask for.
CAMERA_LIB="$WORK_DIR/vendor/lib64/hw/com.qti.chi.override.so"
[ -f "$CAMERA_LIB" ] || ABORT "camera_ring_wait: ${CAMERA_LIB//$WORK_DIR/} not in the work dir"
LOG "- Camera preview waits for a photo without holding its lock"
python3 -B "$SRC_DIR/target/a52sxq/patches/camera_ring_wait/patch.py" "$CAMERA_LIB" || \
    ABORT "camera_ring_wait: patch failed"
unset CAMERA_LIB
