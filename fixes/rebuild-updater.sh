#!/usr/bin/env bash
# Regenere fixes/TwouichUpdater.smali depuis fixes/TwouichUpdater.java (javac + d8 + baksmali).
# Necessaire seulement si on modifie le .java : build.sh utilise le .smali deja present.
#
# Usage : fixes/rebuild-updater.sh   (JAVA, JAVAC, WORK surchargeables par l'environnement)
#   JAVA   java 21 (d8, baksmali)              defaut : Zulu 21
#   JAVAC  javac avec --release 8 (JDK 11+)    defaut : javac du PATH
#   WORK   dossier de travail (memes outils que apply-fixes.sh ; android.jar API 34 telecharge)
# Le smali contient le marqueur __TWOUICH_VERSION__ ; apply-fixes.sh le remplace par
# TWOUICH_VERSION (defaut 1.0.3).
set -euo pipefail

JAVA="${JAVA:-C:/Program Files/Zulu/zulu-21/bin/java.exe}"
JAVAC="${JAVAC:-javac}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK="${WORK:-${TMPDIR:-/tmp}/twouichdroid-32.5.0-build}"
TOOLS="$WORK/tools"
TMP="$WORK/updater-rebuild"
BAKSMALI="$TOOLS/baksmali-3.0.10-fat.jar"
BT="$TOOLS/build-tools-34"
BT_ZIP="$TOOLS/build-tools_r34-windows.zip"
D8="$BT/android-14/lib/d8.jar"
ANDROID_JAR="$TOOLS/android-34.jar"
ANDROID_JAR_URL="https://raw.githubusercontent.com/Sable/android-platforms/master/android-34/android.jar"
SMALI_OUT="$HERE/TwouichUpdater.smali"

winpath() { if command -v cygpath >/dev/null 2>&1; then cygpath -m "$1"; else printf '%s' "$1"; fi; }

mkdir -p "$TOOLS"
if [ ! -f "$BAKSMALI" ]; then
  curl -L --fail -o "$BAKSMALI" "https://github.com/baksmali/smali/releases/download/3.0.10/baksmali-3.0.10-fat.jar"
fi
if [ ! -f "$D8" ]; then
  if [ ! -f "$BT_ZIP" ]; then
    curl -L --fail -o "$BT_ZIP" "https://dl.google.com/android/repository/build-tools_r34-windows.zip"
  fi
  mkdir -p "$BT"
  unzip -q -o "$BT_ZIP" "android-14/lib/d8.jar" -d "$BT"
fi
if [ ! -f "$ANDROID_JAR" ]; then
  curl -L --fail -o "$ANDROID_JAR" "$ANDROID_JAR_URL"
fi

rm -rf "$TMP"
mkdir -p "$TMP/classes" "$TMP/dex"
"$JAVAC" --release 8 -encoding UTF-8 -cp "$(winpath "$ANDROID_JAR")" -d "$(winpath "$TMP/classes")" "$(winpath "$HERE/TwouichUpdater.java")"
"$JAVA" -cp "$(winpath "$D8")" com.android.tools.r8.D8 --release --min-api 26 \
  --lib "$(winpath "$ANDROID_JAR")" \
  --output "$(winpath "$TMP/dex")" \
  "$(winpath "$TMP/classes/io/github/jordanwoodson/extension/shared/twitch/TwouichUpdater.class")"
"$JAVA" -jar "$(winpath "$BAKSMALI")" d "$(winpath "$TMP/dex/classes.dex")" -o "$(winpath "$TMP/sm")"
cp "$TMP/sm/io/github/jordanwoodson/extension/shared/twitch/TwouichUpdater.smali" "$SMALI_OUT"
echo "fixes/TwouichUpdater.smali regenere (SHA-256 : $(sha256sum "$SMALI_OUT" | cut -d' ' -f1))"
echo "Relancer build.sh (ou fixes/apply-fixes.sh <apk-morphe> <apk-sortie>) pour reconstruire l'APK."
