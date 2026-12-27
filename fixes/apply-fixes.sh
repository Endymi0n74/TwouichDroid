#!/usr/bin/env bash
# Applique les correctifs a l'APK produit par Morphe (Twitch 31.7.0 + Lurk 1.15.0) :
#   1. classes7.dex : cible du if-eqz injecte par le patch Lurk "Chat overlay" dans Lqv70;->emit
#      (-340 invalide -> +6) : corrige le VerifyError au moment de la connexion.
#   2. classes5.dex : TwitchRNHost.ensureSoLoaderInitialized ajoute une source SoLoader
#      DirectApkSoSource("base.apk!/lib/arm64-v8a") apres SoLoader.init, pour que libreactnative.so
#      (Home React Native) soit chargee sur BlueStacks (ABI x86_64 sans libs x86_64 dans l'APK).
#   3. classes2.dex : TwitchVodUnlock (smali compile de fixes/TwitchVodUnlock.java) + hook dans
#      qso.b : pour un VOD reserve aux abonnes (usher 403 vod_manifest_restricted), construit un
#      manifeste HLS CloudFront non signe a partir de GQL video(id:) et reprend la coroutine avec
#      un vso, comme pso.onLoad (deblocage des VOD abonnes, equivalent VODHunter).
# Puis zipalign + signature v2 avec la meme cle (morphe.keystore).
#
# Usage : fixes/apply-fixes.sh <apk-morphe.apk> <apk-sortie.apk>
#   JAVA, WORK, PYTHON surchargeables par l'environnement.
set -euo pipefail

JAVA="${JAVA:-C:/Program Files/Zulu/zulu-21/bin/java.exe}"
PYTHON="${PYTHON:-python}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOP="$(dirname "$HERE")"
IN_APK="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
OUT_DIR="$(cd "$(dirname "$2")" && pwd)"
OUT_APK="$OUT_DIR/$(basename "$2")"
WORK="${WORK:-${TMPDIR:-/tmp}/twouichdroid-31.7.0-build}"
TOOLS="$WORK/tools"
FIX="$WORK/fix"
# Meme cle que Morphe : celle de son dossier de travail si presente, sinon celle du dossier.
if [ -z "${KEYSTORE:-}" ]; then
  if [ -f "$WORK/morphe-data/morphe.keystore" ]; then KEYSTORE="$WORK/morphe-data/morphe.keystore"; else KEYSTORE="$TOP/morphe.keystore"; fi
fi

winpath() { if command -v cygpath >/dev/null 2>&1; then cygpath -m "$1"; else printf '%s' "$1"; fi; }

SMALI="$TOOLS/smali-3.0.10-fat.jar"
BAKSMALI="$TOOLS/baksmali-3.0.10-fat.jar"
BT_URL="https://dl.google.com/android/repository/build-tools_r34-windows.zip"
BT="$TOOLS/build-tools-34"
ZIPALIGN="$BT/android-14/zipalign.exe"
APKSIGNER_JAR="$BT/android-14/lib/apksigner.jar"

mkdir -p "$TOOLS"
if [ ! -f "$SMALI" ]; then curl -L --fail -o "$SMALI" "https://github.com/baksmali/smali/releases/download/3.0.10/smali-3.0.10-fat.jar"; fi
if [ ! -f "$BAKSMALI" ]; then curl -L --fail -o "$BAKSMALI" "https://github.com/baksmali/smali/releases/download/3.0.10/baksmali-3.0.10-fat.jar"; fi
if [ ! -f "$ZIPALIGN" ] || [ ! -f "$APKSIGNER_JAR" ]; then
  curl -L --fail -o "$TOOLS/build-tools_r34-windows.zip" "$BT_URL"
  mkdir -p "$BT"
  unzip -q -o "$TOOLS/build-tools_r34-windows.zip" "android-14/zipalign.exe" "android-14/lib/apksigner.jar" -d "$BT"
fi

rm -rf "$FIX"
mkdir -p "$FIX"
unzip -q -j "$(winpath "$IN_APK")" classes2.dex classes5.dex classes7.dex -d "$FIX"

# 1. classes7.dex (qv70.emit)
"$PYTHON" "$(winpath "$HERE/patch_classes7.py")" "$(winpath "$FIX/classes7.dex")" "$(winpath "$FIX/classes7_patched.dex")"

# 2. classes5.dex (TwitchRNHost.ensureSoLoaderInitialized)
"$JAVA" -jar "$(winpath "$BAKSMALI")" d "$(winpath "$FIX/classes5.dex")" -o "$(winpath "$FIX/smali")"
cp "$HERE/TwitchRNHost.smali" "$FIX/smali/tv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost.smali"
"$JAVA" -jar "$(winpath "$SMALI")" a "$(winpath "$FIX/smali")" -o "$(winpath "$FIX/classes5_new.dex")"

# 3. classes2.dex (TwitchVodUnlock + qso.b)
"$JAVA" -jar "$(winpath "$BAKSMALI")" d "$(winpath "$FIX/classes2.dex")" -o "$(winpath "$FIX/smali2")"
"$PYTHON" "$(winpath "$HERE/patch_qso.py")" "$(winpath "$FIX/smali2/qso.smali")"
mkdir -p "$FIX/smali2/io/github/jordanwoodson/extension/shared/twitch"
cp "$HERE/TwitchVodUnlock.smali" "$FIX/smali2/io/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock.smali"
"$JAVA" -jar "$(winpath "$SMALI")" a "$(winpath "$FIX/smali2")" -o "$(winpath "$FIX/classes2_new.dex")"

# 4. APK, alignement, signature v2 (comme le build Morphe d'origine : ni v1 ni v3)
"$PYTHON" "$(winpath "$HERE/rebuild_apk.py")" "$(winpath "$IN_APK")" "$(winpath "$FIX/unsigned.apk")" \
  "classes2.dex=$(winpath "$FIX/classes2_new.dex")" "classes5.dex=$(winpath "$FIX/classes5_new.dex")" "classes7.dex=$(winpath "$FIX/classes7_patched.dex")"
"$ZIPALIGN" -p -f 4 "$(winpath "$FIX/unsigned.apk")" "$(winpath "$FIX/aligned.apk")"
"$JAVA" -cp "$(winpath "$APKSIGNER_JAR")" com.android.apksigner.ApkSignerTool sign \
  --ks "$(winpath "$KEYSTORE")" --ks-pass pass:Morphe --key-pass pass:Morphe --ks-key-alias morphe \
  --v1-signing-enabled false --v2-signing-enabled true --v3-signing-enabled false --v4-signing-enabled false \
  --in "$(winpath "$FIX/aligned.apk")" --out "$(winpath "$OUT_APK")"
"$JAVA" -cp "$(winpath "$APKSIGNER_JAR")" com.android.apksigner.ApkSignerTool verify --print-certs "$(winpath "$OUT_APK")" | head -3
echo "APK corrige : $OUT_APK"
