#!/usr/bin/env bash
# Reconstruit l'APK « TwouichDroid 1.0.3 » : Twitch 32.5.0 (APK d'origine tv.twitch.android.app, versionCode 3205006)
# patché avec Morphe Desktop 2.9.0 + deux bundles : lurk-morphe-patches 1.29.2 (dont « Rename app » et
# « Clone app » : nom affiché TwouichDroid, package com.twouich.droid ; « Avoid stitched ads » désactivé) et
# twitch-patched 1.6.0-dev.3-lurk.2 (fork KillaKev, patch « Block stream ads » seul : remplace les pré-rolls et
# mid-rolls par un flux Twitch direct ; garde Lurk « Mute live ads » en secours), puis corrigé par fixes/apply-fixes.sh
# (correctifs dex : chargement de libreactnative.so, deblocage des VOD abonnes TwitchVodUnlock et
# verification de mise a jour au demarrage TwouichUpdater ; voir README).
#
# Usage : BASE_APK=/chemin/vers/twitch-32.5.0.apk ./build.sh
#   BASE_APK  APK Twitch 32.5.0 d'origine (arm64-v8a, versionCode 3205006) ; ex. bundle APKMirror
#             « 32.5.0 (arm64-v8a) (480-640dpi) » fusionne en un seul APK (APKEditor m).
#   OUT_APK   APK de sortie (défaut : twouichdroid-1.0.3.apk dans ce dossier).
#   WORK      dossier de travail (défaut : $TMPDIR/twouichdroid-32.5.0-build).
#   OPTIONS   fichier d'options Morphe (défaut : twouichdroid-options.json dans ce dossier).
#   TWOUICH_VERSION  version de TwouichDroid integree au controle de mise a jour
#             (defaut : 1.0.3) ; a incrementer a chaque nouvelle release.
# Patches activés et options (nom affiché, nom de package) : twouichdroid-options.json (--options-file de Morphe).
set -euo pipefail

JAVA="${JAVA:-C:/Program Files/Zulu/zulu-21/bin/java.exe}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK="${WORK:-${TMPDIR:-/tmp}/twouichdroid-32.5.0-build}"
MORPHE_JAR="${MORPHE_JAR:-$WORK/morphe-desktop-2.9.0-all.jar}"
MORPHE_URL="https://github.com/MorpheApp/morphe-desktop/releases/download/v2.9.0/morphe-desktop-2.9.0-all.jar"
MPP="$HERE/lurk-1.29.2.mpp"
TWITCH_PATCHED_MPP="$HERE/twitch-patched-1.6.0-dev.3-lurk.2.mpp"
OPTIONS="${OPTIONS:-$HERE/twouichdroid-options.json}"
BASE_APK="${BASE_APK:-}"
OUT_APK="${OUT_APK:-$HERE/twouichdroid-1.0.3.apk}"
KEYSTORE="$WORK/morphe-data/morphe.keystore"

winpath() { if command -v cygpath >/dev/null 2>&1; then cygpath -m "$1"; else printf '%s' "$1"; fi; }

if [ ! -f "$BASE_APK" ]; then
  echo "BASE_APK manquant : indiquez l'APK Twitch 32.5.0 (tv.twitch.android.app, versionCode 3205006)."
  echo "  ex. : BASE_APK=/chemin/twitch-32.5.0.apk ./build.sh"
  exit 1
fi

mkdir -p "$WORK/morphe-data"
# Même clé de signature que le build installé (morphe-data est voisin du jar Morphe).
if [ ! -f "$KEYSTORE" ]; then cp "$HERE/morphe.keystore" "$KEYSTORE"; fi
if [ ! -f "$MORPHE_JAR" ]; then curl -L --fail -o "$MORPHE_JAR" "$MORPHE_URL"; fi

"$JAVA" -Xmx4g -jar "$MORPHE_JAR" patch \
  --patches="$(winpath "$MPP")" \
  --patches="$(winpath "$TWITCH_PATCHED_MPP")" \
  --keystore="$(winpath "$KEYSTORE")" \
  --options-file="$(winpath "$OPTIONS")" \
  -r "$(winpath "$WORK/patch-result.json")" \
  -o "$(winpath "$WORK/morphe-patched.apk")" \
  "$(winpath "$BASE_APK")"

# Correctifs dex (TwitchRNHost SoLoader, TwitchVodUnlock VOD abonnes, TwouichUpdater) + zipalign + signature v2 (meme cle).
JAVA="$JAVA" WORK="$WORK" TWOUICH_VERSION="${TWOUICH_VERSION:-1.0.3}" bash "$HERE/fixes/apply-fixes.sh" "$WORK/morphe-patched.apk" "$OUT_APK"
