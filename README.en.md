# TwouichDroid 31.7.0

Twitch 31.7.0 patched with Lurk 1.15.0 (Morphe) + dex fixes. Re-signed APK, package `com.twouich.droid`.

> **French version** : [README.md](README.md)

## Download

- APK : `twouichdroid-31.7.0-lurk-1.15.0.apk` (140 539 385 bytes)
- SHA-256 : `f5582d6528d4d354a97620f569b0d64b7b5f1a4f770d66238df20129c90a3964`
- Release : https://github.com/Endymi0n74/TwouichDroid/releases/tag/v1.0.0

## Installation

```bash
adb install -r twouichdroid-31.7.0-lurk-1.15.0.apk
```

## Features

- Blocks ads (client, display, stitched)
- Unlocks subscriber-only VODs and highlights
- Third-party emotes (7TV, BTTV, FFZ)
- Anonymous chat, auto-claim Drops/channel points
- Seek and quality controls in VOD player

## Rebuild

```bash
BASE_APK=/path/to/twitch-31.7.0.apk ./build.sh
```

Original Twitch 31.7.0 APK required (versionCode 3107006, arm64).

## Credits

- Lurk patches : `jordanwoodson/lurk-morphe-patches` (GPLv3)
- Morphe Desktop 2.8.0
- Dex fixes : `fixes/`