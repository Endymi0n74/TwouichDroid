# TwouichDroid 32.5.0

Twitch 32.5.0 patché avec Lurk 1.29.2 (Morphe) + correctifs dex. APK re-signé, package `com.twouich.droid`.

> **English version** : [README.en.md](README.en.md)

## Télécharger

- APK : `twouichdroid-1.0.1.apk` (177 437 846 o)
- SHA-256 : `dd80d9e4826d25272180c7d424cc1dd2634555d1d8b0ec2f52ab0750bdee4b85`
- Release : [v1.0.1](../../releases/tag/v1.0.1)

## Installation

```bash
adb install -r twouichdroid-1.0.1.apk
```

## Fonctionnalités

- Bloque les pubs (client, display, stitchées) ; Mute live ads couvre aussi les pubs pendant les coupures
- Débloque les VOD et highlights réservés aux abonnés
- Émotes tierces (7TV, BTTV, FFZ)
- Chat invité (lecture seule), auto-claim Drops/channel points
- Sauts et qualité dans le lecteur VOD

## Reconstruction

```bash
BASE_APK=/chemin/twitch-32.5.0.apk ./build.sh
```

APK d'origine Twitch 32.5.0 requis (versionCode 3205006, arm64).

## Crédits

- Patches Lurk : `jordanwoodson/lurk-morphe-patches` (GPLv3)
- Morphe Desktop 2.9.0
- Correctifs dex : `fixes/`
