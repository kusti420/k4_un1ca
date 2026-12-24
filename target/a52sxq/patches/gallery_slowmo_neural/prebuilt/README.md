# prebuilt/mppfrcserver

Our own binary (its sha256 is pinned in ../customize.sh: a rebuilt copy must update that line) (plain C, NDK binder; no third-party code): the neural MPP front store.

- Source: `../src/{mppfrcserver.c,mfrc_engine.c,mfrc.h}`; rebuild with `../src/build.sh` (NDK 27.2.12479018,
  API 30; C only, no libc++). Working copy and test tools:
  `/mnt/B1/OneUi9/scratch/htpre/neural` on the build PC (NOTES.md one level up).
- This copy: sha256 `d653bda58a56a0613cd7098d6b80be35f2604b55d6fb1e903d9efac86f855b5b`, 115144 bytes, built 2026-12-24 with `build.sh` (now NDK 27.2.12479018,
  clang r522817c): a pipe that failed at a flush/reset is freed once its threads have ended, and the diagnostic proxy
  releases its callback object (`../test/run.sh`). The same NDK first rebuilt the code and data of the previous copy
  byte for byte (only the symbol name table differs). NOT yet run on a phone.
  Previous copy: sha256 `03d5981095640983a32bde315cb398bcbb2e0bdc1430bb85f086795c67401199`, 114008 bytes, built 2026-12-12: phase isolation and quiet-sync.c.
  Previous copy: sha256 `bae8a49c11a04b9d9be28eab7abc5e96563084582eccd4aa205581c67e561ced`, 112584 bytes, built 2026-11-14 with `build.sh`: the
  previous sources with the four own transaction codes moved from 0x4B3401-0x4B3404 to 0x10001-0x10004 (warm-up, save,
  render, status; SlowMoRouter/SlowMoExport in framework.jar use the same values) and two comments renamed; no other change.
  The same toolchain first rebuilt 0c1663b0... byte for byte from the previous sources; rebuilt twice, same hash.
  Previous copy: sha256 `0c1663b01dd49a44a1a245f58f1a8d39ad76ae1eb69bb0b366d1783278e1c62e`, 112584 bytes, built 2026-11-14 with `build.sh`: the
  previous sources with every name renamed (binary mppfrcserver, instance ISehMppStore/secvfrc, render descriptor
  vendor.samsung.hardware.media.mpp.ISehMppFrcRender, /vendor/etc/mppfrc, /vendor/lib64/mppfrc, models mfrc_*.dlc,
  log tag MppFrc, env MFRC_*, C identifiers mfrc_*; no other change; rebuilt twice, same hash).
  Previous copy: sha256 `24e9792b24f9818cbe5b8f723e73869f27f74c33ce08336b64a49266c6eab176`, 112624 bytes, built 2026-11-14 with `build.sh`: the
  sources before that with the property names renamed (persist.sys.k4.slowmo_* -> persist.sys.slowmo_*, no other change; the same
  toolchain first rebuilt the previous copy fc5cfd72... byte for byte from the previous sources).
  Previous copy: sha256 `fc5cfd72e48dabd1c941b97c3954554f0f93014344850089dad3ac8ab94cd96a`, 112552 bytes, built 2026-11-01 with `build.sh`: the idle-release
  thread is event-driven (sleeps on a condition variable armed by every engine use, wakes once at last use + 120 s) instead of
  a `sleep(5)` poll that woke the CPU every 5 s for the life of the daemon. NOT yet run on a phone.
  Previous copy: sha256 `50d3e6b4a834a7ed5a1973819820706a96e178583036da841128e8f5ebc0da80`, 111848 bytes, built 2026-10-23 with `build.sh` (the same toolchain rebuilt
  a7fb6df7... byte for byte from the previous sources first): client buffers are mapped only when the fd really has
  the claimed size (fstat / ASHMEM_GET_SIZE / dma-buf SEEK_END; a smaller memfd used to SIGBUS the daemon on first
  access), for setBuffer and the render session; setBuffer closes the fd of a buffer it rejects for its id; a buffer
  slot that already holds a mapping is replaced only once the pipe is idle (waits at most 500 ms, then -16), so a
  worker never runs on unmapped memory. NOT yet run on a phone.
  Previous copy: sha256 `a7fb6df755ecf547cbdb47a5e250ccec3ee2ff1dbedd46870ec737c2198ecdda`, 110456 bytes, built 2026-10-16 with
  `build.sh`, shipped up to 9.3.72 (runs on PHONE_A_SERIAL in hal_mpp_default): the previous copy plus no FastRPC CPU latency vote. The executable exports `remote_handle64_control`
  (build.sh `--export-dynamic-symbol`), so libSnpeHtpV68Stub.so's burst-profile request DSPRPC_CONTROL_LATENCY (100 us)
  lands there and is dropped; libcdsprpc's release of that vote (FASTRPC_IOCTL_CONTROL cmd 12, enable 0) made this 5.4
  kernel call dev_pm_qos_update_request(-1): WARN at drivers/base/power/qos.c:158 and a 0 us resume latency constraint
  on the silver cores until the session closed. Every other request is passed on to libcdsprpc.
  `persist.sys.slowmo_rpc_qos=1` lets the vote through again.
  Previous copy: sha256 `84d04202c5d73c2e2e05698933e02a536cd06603c61dd6791c576fc356fe22ff`, 106832 bytes, built 2026-10-15 with
  `build.sh` (rebuilt byte for byte from its sources on 2026-10-16): better hands in saved clips (render session): a second FILM crop when a second region moves at least half
  as much as the first, FILM also at the quarter positions for the fastest 25% of pairs (x4 saves), the strongest
  motion kept >= 48 px inside the crop; persist.sys.slowmo_save_hands (default 1) switches it off. About 1.27x the
  config-A save time on the reference clip (/mnt/B1/OneUi9/scratch/htpre/hands_patch/NOTES.md). NOT yet run on a phone.
  Previous copy: sha256 `e9a97d837fb61869c60e6c9b2d6cfd79b9514ecb92b16e0620fcf412ad054249`, 104536 bytes, built 2026-10-15 with
  `build.sh` (the same toolchain rebuilds the previous copy, b7e16c4f..., byte for byte from its sources). Robustness
  on top of the FILM save (b7e16c4f..., 9.3.32-9.3.36): the network is built on a build thread only (binder calls wait
  at most 8 s, then take the classic pipe; the engine state is read without the engine lock); transaction 0x10004
  reports the engine state (1 ready / 0 not built / -1 not usable) without waiting; a known-bad engine sends FRC
  creates straight to the classic pipe; init() hands a video the engine cannot take (size, format, no engine) to a
  classic pipe instead of failing; flush/reset wait at most 3 s, then the pipe is failed (onError, every further call
  an error, its memory kept); the idle release never blocks; 8 binder threads instead of 4. NOT yet run on a phone.
  Previous copy: sha256 `0285ba7dc049450902d3a198fe92523d81f1f0a67981405b79029cf78ffa1653`, 86216 bytes, built 2026-10-13: repeat
  bridging (d5091601...) + quality modes (2f5184b6..., see `/mnt/B1/OneUi9/scratch/htpre/quality`) + the live/save
  split: a pipe announced by the recorder with transaction 0x10002 (SlowMoExport.announceSave) uses
  `persist.sys.slowmo_quality_save` (default 1), every other pipe `persist.sys.slowmo_quality` (default 0).
  Reason: on 9.3.27 (mode 1 everywhere) the worst frame pair at live speed went from ~110 to ~160 ms (budget 133).
  The split itself has NOT run on a phone yet.
  History: 2efeffd4... shipped in 9.3.21-9.3.25; 7361ddee... in 9.3.26 (NEON warp, two-stage pipeline, hold statistics,
  single-copy pass-through - real Gallery on 9.3.26, 720p x4: 31.7 fps, intervals median 33 ms, max 52 ms). This copy
  adds bridging of repeated source frames: an isolated repeat (mean abs difference of the prepared luma tensors < 0.15)
  is held back and the next frame is interpolated against the frame before the repeat in 2 x factor steps, so 24/25/27
  -> 30 fps conversions no longer freeze for `factor` frames. Verified on the PC (bridge frames byte-identical to the
  engine at t = k/8) and on PHONE_A_SERIAL through a private instance with the real player (user's clip, full length:
  277 duplicate outputs -> 0, same output count and time stamps, intervals no worse); NOT yet run inside the ROM.
  Details: DEDUP and PERF sections of `/mnt/B1/OneUi9/scratch/htpre/NOTES.md`, test scripts in `.../htpre/perf`.
  Switches, read at the start of every hold (no daemon restart): `persist.sys.slowmo_dedup` (0 = no bridging),
  `persist.sys.slowmo_pipeline` (0 = the old single-thread order), `persist.sys.slowmo_neon` (0 = reference C
  warp), besides `persist.sys.slowmo_neural`.
- Links only LLNDK libraries: libbinder_ndk, liblog, libm, libdl, libc. dlopens
  `/vendor/lib64/mppfrc/{libSnpeHtpV68Stub.so,libSNPE.so}` by path.

Not here on purpose (see ../customize.sh): the Qualcomm AI Runtime libraries (`prebuilts/qairt/2.46.0/`)
and the model (`prebuilts/k4neural/k4n_v3_htp.dlc`); both directories are in `.git/info/exclude`.

- FILM (saved slow-mo clips): `prebuilts/k4neural/k4n_film256_htp.dlc` (not in git) is Google Research's FILM
  frame interpolation network (film_net, https://github.com/google-research/frame-interpolation, code and weights
  Apache-2.0), ported to PyTorch, rewritten without wide concats (exact), quantized to 16-bit activations / 8-bit
  per-channel weights and prepared for the SM7325 HTP. Recipe: /mnt/B1/OneUi9/scratch/htpre/quality/film_qnn (NOTES.md).
