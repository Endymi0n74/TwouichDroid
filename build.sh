#!/usr/bin/env bash
# Reconstruit l'APK « TwouichDroid 31.7.0 » : Twitch 31.7.0 (APK d'origine tv.twitch.android.app, versionCode 3107006)
# patché avec Morphe Desktop 2.8.0 + le bundle lurk-morphe-patches 1.15.0 (51 patches, dont « Change app name » et
# « Clone app » : nom affiché TwouichDroid, package com.twouich.droid), puis corrigé par fixes/apply-fixes.sh
# (3 correctifs dex : VerifyError qv70, chargement de libreactnative.so et deblocage des VOD abonnes
# TwitchVodUnlock ; voir README).
#
# Usage : BASE_APK=/chemin/vers/twitch-31.7.0.apk ./build.sh
#   BASE_APK  APK Twitch 31.7.0 d'origine (arm64-v8a) ; ex. assets/lspatch/origin.apk de PurpleTV-ReVive 1.9.3,
#             ou la variante APKMirror « 31.7.0 BUNDLE 4 arm64-v8a + armeabi-v7a » (3107006).
#   OUT_APK   APK de sortie (défaut : twouichdroid-31.7.0-lurk-1.15.0.apk dans ce dossier).
#   WORK      dossier de travail (défaut : $TMPDIR/twouichdroid-31.7.0-build).
#   OPTIONS   fichier d'options Morphe (défaut : twouichdroid-options.json dans ce dossier).
# Patches activés et options (nom affiché, nom de package) : twouichdroid-options.json (--options-file de Morphe).
set -euo pipefail

JAVA="${JAVA:-C:/Program Files/Zulu/zulu-21/bin/java.exe}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK="${WORK:-${TMPDIR:-/tmp}/twouichdroid-31.7.0-build}"
MORPHE_JAR="${MORPHE_JAR:-$WORK/morphe-desktop-2.8.0-all.jar}"
MORPHE_URL="https://github.com/MorpheApp/morphe-desktop/releases/download/v2.8.0/morphe-desktop-2.8.0-all.jar"
MPP="$HERE/lurk-1.15.0.mpp"
OPTIONS="${OPTIONS:-$HERE/twouichdroid-options.json}"
BASE_APK="${BASE_APK:-}"
OUT_APK="${OUT_APK:-$HERE/twouichdroid-31.7.0-lurk-1.15.0.apk}"
KEYSTORE="$WORK/morphe-data/morphe.keystore"

winpath() { if command -v cygpath >/dev/null 2>&1; then cygpath -m "$1"; else printf '%s' "$1"; fi; }

if [ ! -f "$BASE_APK" ]; then
  echo "BASE_APK manquant : indiquez l'APK Twitch 31.7.0 (tv.twitch.android.app, versionCode 3107006)."
  echo "  ex. : BASE_APK=/chemin/twitch-31.7.0.apk ./build.sh"
  exit 1
fi

mkdir -p "$WORK/morphe-data"
# Même clé de signature que le build installé (morphe-data est voisin du jar Morphe).
if [ ! -f "$KEYSTORE" ]; then cp "$HERE/morphe.keystore" "$KEYSTORE"; fi
if [ ! -f "$MORPHE_JAR" ]; then curl -L --fail -o "$MORPHE_JAR" "$MORPHE_URL"; fi

"$JAVA" -Xmx4g -jar "$MORPHE_JAR" patch \
  --patches="$(winpath "$MPP")" \
  --keystore="$(winpath "$KEYSTORE")" \
  --options-file="$(winpath "$OPTIONS")" \
  -r "$(winpath "$WORK/patch-result.json")" \
  -o "$(winpath "$WORK/morphe-patched.apk")" \
  "$(winpath "$BASE_APK")"

# Correctifs dex (qv70.emit, TwitchRNHost SoLoader, TwitchVodUnlock VOD abonnes) + zipalign + signature v2 (meme cle).
JAVA="$JAVA" WORK="$WORK" bash "$HERE/fixes/apply-fixes.sh" "$WORK/morphe-patched.apk" "$OUT_APK"
