# TwouichDroid 31.7.0

Twitch 31.7.0 patché avec Lurk 1.15.0 (Morphe) + correctifs dex. APK re-signé, package `com.twouich.droid`.

> **English version** : [README.en.md](README.en.md)

## Télécharger

- APK : `twouichdroid-31.7.0-lurk-1.15.0.apk` (140 539 385 o)
- SHA-256 : `f5582d6528d4d354a97620f569b0d64b7b5f1a4f770d66238df20129c90a3964`
- Release : https://github.com/Endymi0n74/TwouichDroid/releases/tag/v1.0.0

## Installation

```bash
adb install -r twouichdroid-31.7.0-lurk-1.15.0.apk
```

## Fonctionnalités

- Bloque les pubs (client, display, stitchées)
- Débloque les VOD et highlights réservés aux abonnés
- Émotes tierces (7TV, BTTV, FFZ)
- Chat anonyme, auto-claim Drops/channel points
- Sauts et qualité dans le lecteur VOD

## Reconstruction

```bash
BASE_APK=/chemin/twitch-31.7.0.apk ./build.sh
```

APK d'origine Twitch 31.7.0 requis (versionCode 3107006, arm64).

## Crédits

- Patches Lurk : `jordanwoodson/lurk-morphe-patches` (GPLv3)
- Morphe Desktop 2.8.0
- Correctifs dex : `fixes/`