<h1 align="center">
  <img loading="lazy" src="readme-res/banner.png"/>
</h1>
<p align="center">
  <a href="https://github.com/kusti420/k4_un1ca/blob/seventeen-s26u/LICENSE"><img loading="lazy" src="https://img.shields.io/github/license/kusti420/k4_un1ca?style=for-the-badge&logo=github"/></a>
  <a href="https://github.com/kusti420/k4_un1ca/commits/seventeen-s26u"><img loading="lazy" src="https://img.shields.io/github/last-commit/kusti420/k4_un1ca/seventeen-s26u?style=for-the-badge"/></a>
  <a href="https://github.com/kusti420/k4_un1ca/stargazers"><img loading="lazy" src="https://img.shields.io/github/stars/kusti420/k4_un1ca?style=for-the-badge"/></a>
</p>
<p align="center">UN1CA <i>(/ˈu.ni.ka/)</i> is a work-in-progress custom firmware for Samsung Galaxy devices.</p>

> [!WARNING]
> ## k4_un1ca — unofficial fork
> This repository is an **unofficial, community-maintained fork** of [UN1CA](https://github.com/salvogiangri/UN1CA) by [salvogiangri](https://github.com/salvogiangri).
> It is **not affiliated with or endorsed by** the UN1CA project. Please don't report problems with k4_un1ca builds to UN1CA.
>
> **What it is:** a port of the **Galaxy S26 Ultra (SM-S948B) One UI 9 / Android 17** system to the
> **Galaxy A52s 5G (`a52sxq`, SM7325)**, which only has an Android 14 vendor and a 5.4 kernel. The system, product and
> system_ext images come from the S26 Ultra firmware; vendor, odm and the kernel base come from the A52s firmware.
>
> **Why this fork exists:** UN1CA itself is actively developed, but its main branch currently targets One UI 8 (`sixteen`).
> The One UI 9 (`seventeen`) port this fork builds on comes from [devcore94/MonsterROM](https://github.com/devcore94/MonsterROM).
> k4_un1ca continues that One UI 9 work on the `seventeen-s26u` branch.
>
> **Status (A52s 5G):** released to testers as K4_UN1CA 9.3.x and used as a daily driver. Expect bugs. Installing needs
> the `A528BXXU5FWK4` (BIT 5) bootloader/firmware, an unlocked bootloader and TWRP.
>
> **Download:** [latest build](https://pub-6767d80b221d428f97378974ab2f32f0.r2.dev/index.html) ·
> **Support / testers:** [Telegram](https://t.me/IchthysOS)
>
> The sections below are inherited from upstream UN1CA and describe UN1CA in general. Where this fork differs, the text
> has been corrected; other device targets in `target/` are upstream's and are not built or tested here.
>
> All credit for the build system and patches goes to the UN1CA and MonsterROM authors; the license (GPL-3.0) is unchanged.

<p align="center">
  <a href="https://pub-6767d80b221d428f97378974ab2f32f0.r2.dev/index.html">⬇️ Download</a>
  •
  <a href="https://github.com/kusti420/k4_un1ca/issues">🐞 Issues</a>
  •
  <a href="https://t.me/IchthysOS">💬 Telegram</a>
</p>

# What is UN1CA?
UN1CA is a work-in-progress custom firmware for Samsung Galaxy devices, designed to provide a refined, optimized and more rich One UI experience.
It is based on the latest and greatest iteration of Samsung's UX and it integrates numerous improvements, optimizations and exclusive features.

The UN1CA build system automatically builds the required tools, downloads and extracts firmware components, applies the required patches and generates a flashable zip for the target device.

The goal is to deliver a fast, smooth and modern UX while offering additional tools, modifications and system‑level enhancements tailored for power users.

Any form of contribution, suggestions, bug report or feature request for the project will be welcome.

# Features
### Core features:
- Based on the Galaxy S26 Ultra (SM-S948B) One UI 9 firmware
- EROFS powered
- Galaxy S26 Ultra wallpapers/sounds included
- Galaxy AI support
  - Audio eraser
  - Browsing assist
  - Call assist
  - Drawing assist
  - Interpreter
  - Note assist
  - Now brief
  - Photo assist
  - Semantic search
  - Transcript assist
  - Writing assist
- High end animations
- Native/live blur support
- AOD clock transition support
- Adaptive refresh rate support
- Extra brightness support
- Picture remaster support
- Object, shadow and reflection eraser support
- Image clipper support
- Multi user support
- Samsung DeX support*
- Camera privacy toggle support
- Debloated from useless system services/additional apps
- Dual Messenger available for all apps
- Custom FlipFont fonts support
- Outdoor mode support
- Auto PIN confirm with 4 digits
- [BluetoothLibraryPatcher](https://github.com/3arthur6/BluetoothLibraryPatcher) integrated
- [KnoxPatch](https://github.com/salvogiangri/KnoxPatch) integrated
- Extra CSC features enabled (Call recording, Hiya, Network speed in status bar, AltZLife)

\* DeX via HDMI not available for devices without USB-C DP support

### K4_UN1CA Settings (Settings > K4_UN1CA Settings):
- Native/live blur toggle
- Vulkan renderer toggle
- Adreno GPU driver selector (stock V@0530, V@0530.55, V@0849 default, V@0863, or your own driver zip)
- Boot sound toggle
- Home screen depth clock (big clock behind the subject of a Gallery-made wallpaper)
- Ability to hide installed apps ([Hide My Applist](https://github.com/Dr-TSNG/Hide-My-Applist))
- Ability to hide developer options
- Allow app downgrade toggle
- Allow installing apps with old targetSdk toggle
- Disable ASKS (Samsung app signature checks) toggle
- Allow secure screenshot toggle
- Screenshot/screen recording detection toggle
- Unlimited backup storage on Google Photos
- Games FPS unlock toggle
- Keybox health check and Play Store device profile refresh (Spoof settings)

Play Integrity: Settings > K4_UN1CA Settings > Spoof settings has the built-in Play Integrity Fix switch and the hardware attestation (keybox) spoof. Both are off by default and no keybox is included, so bring your own keybox or use your own modules instead. The same page shows **Keybox health** (is your keybox module's keybox valid, expired or revoked), warns about a broken setup and has **Refresh Play device profile**.

### Tester FAQ: banking/carrier apps show "Your device isn't compatible"
Many banking and carrier apps use a Play Store filter that hides them from devices that don't pass **device integrity**. That is your keybox/PIF setup, not a ROM bug. Go through Settings > K4_UN1CA Settings > Spoof settings:
1. **Keybox health** must say "Valid until …" (or, if you use the ROM's own keybox instead of a module, the "Spoof hardware attestation" row must say "Valid keybox"). "REVOKED", "Expired …" or "Software keybox" means you need another keybox: a public or leaked keybox gets revoked by Google quickly.
2. No "Play Store isn't in your keybox module's target list" warning: add `com.android.vending` (and `com.google.android.gms`) to your module's target list (Tricky Store: `target.txt`; TEESimulator: the `apps` list in `/data/adb/teesim/config.json`).
3. Only one Play Integrity layer: either the ROM's **Play Integrity Fix** switch or a PIF module, never both (the page warns if both are on).
4. Tap **Refresh Play device profile**, restart the phone, then open Play Store and search again. Play caches the old device verdict until its data is cleared.

Region-locked apps (for example Vodafone Egypt on a Google account from another country) stay hidden whatever you do. That is the developer's country restriction, not a ROM bug.

# Licensing
This project is licensed under the terms of the [GNU General Public License v3.0](LICENSE). External dependencies might be distributed under a different license, such as:
- [android-tools](https://github.com/nmeum/android-tools), licensed under the [Apache License 2.0](https://github.com/nmeum/android-tools/blob/master/LICENSE)
- [apktool](https://github.com/iBotPeaches/Apktool), licensed under the [Apache License 2.0](https://github.com/iBotPeaches/Apktool/blob/master/LICENSE.md)
- [erofs-utils](https://github.com/sekaiacg/erofs-utils/), dual license ([GPL-2.0](https://github.com/sekaiacg/erofs-utils/blob/dev/LICENSES/GPL-2.0), [Apache-2.0](https://github.com/sekaiacg/erofs-utils/blob/dev/LICENSES/Apache-2.0))
- [img2sdat](https://github.com/xpirt/img2sdat), licensed under the [MIT License](https://github.com/xpirt/img2sdat/blob/master/LICENSE)
- [platform_build](https://android.googlesource.com/platform/build/) (ext4_utils, f2fs_utils, signapk), licensed under the [Apache License 2.0](https://source.android.com/docs/setup/about/licenses)

# Contributors (upstream UN1CA)
<a href="https://github.com/salvogiangri/UN1CA/graphs/contributors"><img loading="lazy" src="https://contrib.rocks/image?repo=salvogiangri/UN1CA"/></a>

# Credits
A special thanks goes to the following for their invaluable contributions in no particular order:
- **[ShaDisNX255](https://github.com/ShaDisNX255)** for his help, time and for his [NcX ROM](https://github.com/ShaDisNX255/NcX_Stock) which inspired this project
- **[DavidArsene](https://github.com/DavidArsene)** for his help and time
- **[paulowesll](https://github.com/paulowesll)** for his help and support
- **[Simon1511](https://github.com/Simon1511)** for his support and some of the device-specific patches
- **[ananjaser1211](https://github.com/ananjaser1211)** for troubleshooting and his time
- **[Fede2782](https://github.com/Fede2782)** for his contributions and help with Exynos/MTK support
- **[iDrinkCoffee](https://github.com/iDrinkCoffee-TG)** and **[RisenID](https://github.com/RisenID)** for their support
- **[LineageOS Team](https://www.lineageos.org/)** for their original [OTA updater implementation](https://github.com/LineageOS/android_packages_apps_Updater)
- *All the UN1CA project forks, contributors, testers and users ❤️*
