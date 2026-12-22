Galaxy A52s 5G stock wallpapers for target/a52sxq/patches/wallpaper_more
========================================================================
Source: SM-A528B BTU A528BXXU5FWK4 (One UI 6 / Android 14, the stock firmware of the target), /system/priv-app/wallpaper-res/
wallpaper-res.apk (resources_info.json 0.0.1): res/drawable-nodpi-v4/default_wallpaper.webp + wallpaper_001..010.webp,
2400x2400 native, 0.4-8.8 MB, byte-identical copies, no desc_str_id/cmf in the source (the picker shows the generic preset
title): wpm_a52s_00 <- default_wallpaper, wpm_a52s_01..10 <- wallpaper_001..010, which 1. The stock video_black.mp4
(type 8 plain video) is not taken.

Lock screen video (added 2026-11-07): wpm_a52s_v00.mp4 <- res/raw/video_black.mp4 of the same APK, byte-identical
(1080x2400 H.264 High, 30 fps, 149 frames, 4.97 s, 6.56 MB), stock entry type 8 / which 2 / frame_no 0. One UI 9's
DressRoom lists it under Featured with a "Video" badge (PreloadVideo) and plays it in the lock screen preview (tested on
PHONE_A_SERIAL with a bind-mounted test APK, 9.3.112). Decoder load is trivial (H.264 1080p30).
