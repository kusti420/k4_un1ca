# lmkd "swap is low" threshold for the A52s RAM Plus zram (2026-11-25, 9.3.182 report: lmkd killed the One UI Home launcher,
# WhatsApp, the keyboard at oom_score_adj 100 with ~2 GB MemAvailable and 6.5 GiB of 8 GiB zram free).
#
# The ROM's lmkd is the S26 one (One UI 7+ "SwapFreeLow" logic, first_api_level 30 <= 35 takes the "alter" path):
#   pct0      = map by MemTotal bucket {<4 GB:72, <6 GB:60, <8 GB:55, <12 GB:40, <16 GB:40}  (6 GB class: 60)
#   used_thr  = (100 - pct0)% x ro.slmk.base_swaptotal (3072 MB)                             = 1.2 GiB
#               + 0.9 x (persist.sys.zram.ram_expand_size - 4 GiB) when RAM Plus is above 4 GiB
#   swap_free_low_percentage = (1 - used_thr / SwapTotal + 0.001) x 100, clamped 1..100       -> 85 on an 8 GiB zram
# libfs_mgr sizes the zram as max(fstab zramsize, ram_expand_size + 4096 MB) = 8 GiB with RAM Plus 4096, so swap counts as
# "low" (free < 85% = 7130312 kB) as soon as 1.2 GiB is used, and "min watermark is breached and swap is low" kills
# down to adj 0 at level 2. The stock A52s One UI 6 lmkd/props scaled against its 2 GiB zram; the base value is the
# reference swap size the 40% is taken of.
# Fix: raise the reference size, so used_thr = 40% x 12288 MB = 4.8 GiB (the same lmkd gives 1.2 + 0.9 x 4 = 4.8 GiB
# itself for RAM Plus 8 GiB), i.e. swap is low below 40% free (3355441 kB of 8 GiB). Smaller zram sizes (RAM Plus
# off/2 GB) clamp to 1%, i.e. swap exhausted. Only the existing vendor prop's value changes.
[ "$(GET_PROP "vendor" "ro.slmk.base_swaptotal")" = "3072" ] \
    || ABORT "lmkd_swap: vendor ro.slmk.base_swaptotal is not 3072 any more (lmkd threshold maths needs a re-check)"
SET_PROP "vendor" "ro.slmk.base_swaptotal" "12288"
[ "$(GET_PROP "vendor" "ro.slmk.base_swaptotal")" = "12288" ] || ABORT "lmkd_swap: ro.slmk.base_swaptotal was not set"
LOG "- lmkd swap-low threshold: ro.slmk.base_swaptotal 3072 -> 12288 (swap low at < 40% free of the 8 GiB RAM Plus zram, was < 85%)"
