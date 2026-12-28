# TwouichDroid 1.0.3

Twitch 32.5.0 patché avec Lurk 1.29.2 et twitch-patched 1.6.0-dev.3-lurk.2 (Morphe) + correctifs dex. APK re-signé, package `com.twouich.droid`.

> **English version** : [README.en.md](README.en.md)

## Télécharger

- APK : `twouichdroid-1.0.3.apk` (177 589 533 o)
- SHA-256 : `385f8bd3654583feb5c6d1ee8cb8c4c97c5bb7605b9cc8dfa8429da3f143cef7`
- Release : [v1.0.3](../../releases/tag/v1.0.3)

## Installation

```bash
adb install -r twouichdroid-1.0.3.apk
```

## Mise à jour

Il n'y a pas de mise à jour automatique : l'appli n'est pas distribuée par le Play Store. Au démarrage, TwouichDroid lit la dernière release GitHub et propose d'ouvrir la page de téléchargement si une version plus récente existe. Ce contrôle n'existe qu'à partir de la 1.0.3 : les versions 1.0.2 et antérieures ne proposent pas de dialogue, donc les utilisateurs en 1.0.2 doivent installer la 1.0.3 à la main une fois. Il faut ensuite installer le nouvel APK par-dessus l'ancien (`adb install -r twouichdroid-<version>.apk` ou depuis le fichier téléchargé) : même clé de signature, donc pas besoin de désinstaller et les données sont conservées.

## Fonctionnalités

- Bloque les pré-rolls et mid-rolls : `Block stream ads` remplace les coupures pub par un flux Twitch direct ; `Mute live ads` en secours
- Bloque les pubs client et display
- Débloque les VOD et highlights réservés aux abonnés
- Émotes tierces (7TV, BTTV, FFZ)
- Chat invité (lecture seule), auto-claim Drops/channel points
- Sauts et qualité dans le lecteur VOD
- Vérification de mise à jour au démarrage : lit la dernière release GitHub et propose d'ouvrir la page de téléchargement si une version plus récente existe

## Reconstruction

```bash
BASE_APK=/chemin/twitch-32.5.0.apk ./build.sh
```

APK d'origine Twitch 32.5.0 requis (versionCode 3205006, arm64).
Options : Lurk 1.29.2 avec `Avoid stitched ads` désactivé ; twitch-patched avec seul `Block stream ads` activé, sans proxy de secours.
Version utilisée par le contrôle de mise à jour : `TWOUICH_VERSION` (défaut `1.0.3`), à incrémenter à chaque release.

## Crédits

- Patches Lurk : `jordanwoodson/lurk-morphe-patches` (GPLv3)
- Patch `Block stream ads` : `twitch-patched` (fork KillaKev, GPLv3)
- Morphe Desktop 2.9.0
- Correctifs dex : `fixes/`
