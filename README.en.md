# TwouichDroid 1.0.3

Twitch 32.5.0 patched with Lurk 1.29.2 and twitch-patched 1.6.0-dev.3-lurk.2 (Morphe) + dex fixes. Re-signed APK, package `com.twouich.droid`.

> **French version** : [README.md](README.md)

## Download

- APK : `twouichdroid-1.0.3.apk` (177 589 533 bytes)
- SHA-256 : `385f8bd3654583feb5c6d1ee8cb8c4c97c5bb7605b9cc8dfa8429da3f143cef7`
- Release : [v1.0.3](../../releases/tag/v1.0.3)

## Installation

```bash
adb install -r twouichdroid-1.0.3.apk
```

## Updating

There is no automatic update: the app is not distributed on the Play Store. At startup, TwouichDroid reads the latest GitHub release and offers to open the download page when a newer version exists. This check exists only from 1.0.3 onward: versions 1.0.2 and earlier do not show a dialog, so users on 1.0.2 must install 1.0.3 manually once. Then install the new APK over the old one (`adb install -r twouichdroid-<version>.apk` or from the downloaded file): same signing key, so no uninstall is needed and data is kept.

## Features

- Blocks pre-rolls and mid-rolls: `Block stream ads` replaces ad breaks with a direct Twitch stream; `Mute live ads` as fallback
- Blocks client and display ads
- Unlocks subscriber-only VODs and highlights
- Third-party emotes (7TV, BTTV, FFZ)
- Guest chat (read-only), auto-claim Drops/channel points
- Seek and quality controls in VOD player
- Update check at startup: reads the latest GitHub release and offers to open the download page when a newer version exists

## Rebuild

```bash
BASE_APK=/path/to/twitch-32.5.0.apk ./build.sh
```

Original Twitch 32.5.0 APK required (versionCode 3205006, arm64).
Options: Lurk 1.29.2 with `Avoid stitched ads` off; twitch-patched with only `Block stream ads` on, no backup proxy.
Version used by the update check: `TWOUICH_VERSION` (default `1.0.3`), bump it for each release.

## Credits

- Lurk patches : `jordanwoodson/lurk-morphe-patches` (GPLv3)
- `Block stream ads` patch : `twitch-patched` (KillaKev fork, GPLv3)
- Morphe Desktop 2.9.0
- Dex fixes : `fixes/`
