#!/usr/bin/env bash
# Applique les correctifs a l'APK produit par Morphe (Twitch 32.5.0 + Lurk 1.29.2) :
#   1. classes2.dex : TwitchRNHost.ensureSoLoaderInitialized ajoute une source SoLoader
#      DirectApkSoSource("base.apk!/lib/arm64-v8a") apres SoLoader.init, pour que libreactnative.so
#      (Home React Native) soit chargee sur BlueStacks (ABI x86_64 sans libs x86_64 dans l'APK).
#   2. classes2.dex : TwitchVodUnlock (smali compile de fixes/TwitchVodUnlock.java) + hook dans
#      t3o.b : pour un VOD reserve aux abonnes (usher 403 vod_manifest_restricted), construit un
#      manifeste HLS CloudFront non signe a partir de GQL video(id:) et reprend la coroutine m94
#      avec un y3o, comme s3o.onLoad (deblocage des VOD abonnes, equivalent VODHunter).
#   3. classes2.dex + classes7.dex : TwouichUpdater (smali compile de fixes/TwouichUpdater.java,
#      version remplacee par TWOUICH_VERSION) + hook dans TwitchApplication.onCreate : au
#      demarrage, lit la derniere release GitHub et propose d'ouvrir la page de telechargement
#      si une version plus recente existe.
# Puis zipalign + signature v2 avec la meme cle (morphe.keystore).
#
# Usage : fixes/apply-fixes.sh <apk-morphe.apk> <apk-sortie.apk>
#   JAVA, WORK, PYTHON, TWOUICH_VERSION (defaut 1.0.2) surchargeables par l'environnement.
set -euo pipefail

JAVA="${JAVA:-C:/Program Files/Zulu/zulu-21/bin/java.exe}"
PYTHON="${PYTHON:-python}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOP="$(dirname "$HERE")"
IN_APK="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
OUT_DIR="$(cd "$(dirname "$2")" && pwd)"
OUT_APK="$OUT_DIR/$(basename "$2")"
WORK="${WORK:-${TMPDIR:-/tmp}/twouichdroid-32.5.0-build}"
TWOUICH_VERSION="${TWOUICH_VERSION:-1.0.2}"
case "$TWOUICH_VERSION" in
  ''|*[!0-9.]*) echo "TWOUICH_VERSION invalide : $TWOUICH_VERSION"; exit 1 ;;
esac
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
  if [ ! -f "$TOOLS/build-tools_r34-windows.zip" ]; then curl -L --fail -o "$TOOLS/build-tools_r34-windows.zip" "$BT_URL"; fi
  mkdir -p "$BT"
  unzip -q -o "$TOOLS/build-tools_r34-windows.zip" "android-14/zipalign.exe" "android-14/lib/apksigner.jar" -d "$BT"
fi

rm -rf "$FIX"
mkdir -p "$FIX"
unzip -q -j "$(winpath "$IN_APK")" classes2.dex classes7.dex -d "$FIX"

# 1 + 2. classes2.dex (TwitchRNHost.ensureSoLoaderInitialized, t3o.b + TwitchVodUnlock)
"$JAVA" -Xmx3g -jar "$(winpath "$BAKSMALI")" d "$(winpath "$FIX/classes2.dex")" -o "$(winpath "$FIX/smali2")"
"$PYTHON" "$(winpath "$HERE/patch_t3o.py")" "$(winpath "$FIX/smali2/t3o.smali")"
cp "$HERE/TwitchRNHost.smali" "$FIX/smali2/tv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost.smali"
mkdir -p "$FIX/smali2/io/github/jordanwoodson/extension/shared/twitch"
cp "$HERE/TwitchVodUnlock.smali" "$FIX/smali2/io/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock.smali"
# 3. TwouichUpdater (version installee injectee dans le smali) dans classes2.dex
sed "s/__TWOUICH_VERSION__/$TWOUICH_VERSION/g" "$HERE/TwouichUpdater.smali" \
  > "$FIX/smali2/io/github/jordanwoodson/extension/shared/twitch/TwouichUpdater.smali"
"$JAVA" -Xmx3g -jar "$(winpath "$SMALI")" a "$(winpath "$FIX/smali2")" -o "$(winpath "$FIX/classes2_new.dex")"

# 3. classes7.dex : hook TwouichUpdater.init dans TwitchApplication.onCreate
"$JAVA" -Xmx3g -jar "$(winpath "$BAKSMALI")" d "$(winpath "$FIX/classes7.dex")" -o "$(winpath "$FIX/smali7")"
"$PYTHON" "$(winpath "$HERE/patch_twitchapplication.py")" "$(winpath "$FIX/smali7/tv/twitch/android/app/consumer/TwitchApplication.smali")"
"$JAVA" -Xmx3g -jar "$(winpath "$SMALI")" a "$(winpath "$FIX/smali7")" -o "$(winpath "$FIX/classes7_new.dex")"

# 4. APK, alignement, signature v2 (comme le build Morphe d'origine : ni v1 ni v3)
"$PYTHON" "$(winpath "$HERE/rebuild_apk.py")" "$(winpath "$IN_APK")" "$(winpath "$FIX/unsigned.apk")" \
  "classes2.dex=$(winpath "$FIX/classes2_new.dex")" \
  "classes7.dex=$(winpath "$FIX/classes7_new.dex")"
"$ZIPALIGN" -p -f 4 "$(winpath "$FIX/unsigned.apk")" "$(winpath "$FIX/aligned.apk")"
"$JAVA" -cp "$(winpath "$APKSIGNER_JAR")" com.android.apksigner.ApkSignerTool sign \
  --ks "$(winpath "$KEYSTORE")" --ks-pass pass:Morphe --key-pass pass:Morphe --ks-key-alias morphe \
  --v1-signing-enabled false --v2-signing-enabled true --v3-signing-enabled false --v4-signing-enabled false \
  --in "$(winpath "$FIX/aligned.apk")" --out "$(winpath "$OUT_APK")"
"$JAVA" -cp "$(winpath "$APKSIGNER_JAR")" com.android.apksigner.ApkSignerTool verify --print-certs "$(winpath "$OUT_APK")" | head -3
echo "APK corrige : $OUT_APK"
