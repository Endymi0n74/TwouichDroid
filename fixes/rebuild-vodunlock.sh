#!/usr/bin/env bash
# Regenere fixes/TwitchVodUnlock.smali depuis fixes/TwitchVodUnlock.java (javac + d8 + baksmali).
# Necessaire seulement si on modifie le .java : build.sh utilise le .smali deja present.
#
# Usage : fixes/rebuild-vodunlock.sh   (JAVA, JAVAC, WORK surchargeables par l'environnement)
#   JAVA   java 21 (d8, baksmali)              defaut : Zulu 21
#   JAVAC  javac avec --release 8 (JDK 11+)    defaut : javac du PATH
#   WORK   dossier de travail (memes outils que apply-fixes.sh ; build-tools r34 : d8.jar)
# Etapes : stub android.util.Log (d, w) ecrit dans $WORK/vodunlock-rebuild/src, javac --release 8,
# d8 --release --min-api 26, baksmali 3.0.10 ; le smali obtenu remplace fixes/TwitchVodUnlock.smali.
# Ensuite : relancer build.sh (ou fixes/apply-fixes.sh <apk-morphe> <apk-sortie>).
set -euo pipefail

JAVA="${JAVA:-C:/Program Files/Zulu/zulu-21/bin/java.exe}"
JAVAC="${JAVAC:-javac}"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOP="$(dirname "$HERE")"
WORK="${WORK:-${TMPDIR:-/tmp}/twouichdroid-31.7.0-build}"
TOOLS="$WORK/tools"
TMP="$WORK/vodunlock-rebuild"
BAKSMALI="$TOOLS/baksmali-3.0.10-fat.jar"
BT="$TOOLS/build-tools-34"
BT_ZIP="$TOOLS/build-tools_r34-windows.zip"
D8="$BT/android-14/lib/d8.jar"
SMALI_OUT="$HERE/TwitchVodUnlock.smali"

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

rm -rf "$TMP"
mkdir -p "$TMP/src/android/util" "$TMP/classes" "$TMP/dex"
cat > "$TMP/src/android/util/Log.java" <<'EOF'
package android.util;
public final class Log {
    public static int d(String tag, String msg) { System.out.println("D/" + tag + ": " + msg); return 0; }
    public static int w(String tag, String msg) { System.out.println("W/" + tag + ": " + msg); return 0; }
}
EOF

"$JAVAC" --release 8 -d "$(winpath "$TMP/classes")" "$(winpath "$TOP/fixes/TwitchVodUnlock.java")" "$(winpath "$TMP/src/android/util/Log.java")"
"$JAVA" -cp "$(winpath "$D8")" com.android.tools.r8.D8 --release --min-api 26 \
  --output "$(winpath "$TMP/dex")" \
  "$(winpath "$TMP/classes/io/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock.class")"
"$JAVA" -jar "$(winpath "$BAKSMALI")" d "$(winpath "$TMP/dex/classes.dex")" -o "$(winpath "$TMP/sm")"
cp "$TMP/sm/io/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock.smali" "$SMALI_OUT"
echo "fixes/TwitchVodUnlock.smali regenere (SHA-256 : $(sha256sum "$SMALI_OUT" | cut -d' ' -f1))"
echo "Relancer build.sh (ou fixes/apply-fixes.sh <apk-morphe> <apk-sortie>) pour reconstruire l'APK."
