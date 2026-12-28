# TwouichDroid 32.5.0

Twitch 32.5.0 patched with Lurk 1.29.2 (Morphe) + dex fixes. Re-signed APK, package `com.twouich.droid`.

> **French version** : [README.md](README.md)

## Download

- APK : `twouichdroid-1.0.1.apk` (177 437 846 bytes)
- SHA-256 : `dd80d9e4826d25272180c7d424cc1dd2634555d1d8b0ec2f52ab0750bdee4b85`
- Release : [v1.0.1](../../releases/tag/v1.0.1)

## Installation

```bash
adb install -r twouichdroid-1.0.1.apk
```

## Features

- Blocks ads (client, display, stitched); Mute live ads also covers ads during breaks
- Unlocks subscriber-only VODs and highlights
- Third-party emotes (7TV, BTTV, FFZ)
- Guest chat (read-only), auto-claim Drops/channel points
- Seek and quality controls in VOD player

## Rebuild

```bash
BASE_APK=/path/to/twitch-32.5.0.apk ./build.sh
```

Original Twitch 32.5.0 APK required (versionCode 3205006, arm64).

## Credits

- Lurk patches : `jordanwoodson/lurk-morphe-patches` (GPLv3)
- Morphe Desktop 2.9.0
- Dex fixes : `fixes/`
