#!/bin/bash
# Construit yalin-VERSION-x86_64.AppImage à partir du bundle Flutter déjà
# compilé (flutter build linux --release, à lancer depuis la racine du
# projet avant ce script).
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
APPDIR="$SCRIPT_DIR/yalin.AppDir"
BUNDLE="$PROJECT_ROOT/build/linux/x64/release/bundle"

if [ ! -d "$BUNDLE" ]; then
  echo "Bundle introuvable : $BUNDLE"
  echo "Lance d'abord : flutter build linux --release"
  exit 1
fi

echo ">>> Préparation de l'AppDir"
rm -rf "$APPDIR/usr"
mkdir -p "$APPDIR/usr/bin" "$APPDIR/usr/lib"
cp -r "$BUNDLE"/* "$APPDIR/usr/bin/"
# yalin.AppDir/usr/bin/yalin doit être l'exécutable principal du bundle
# (déjà nommé "yalin" par le build Flutter).

mkdir -p "$APPDIR/usr/share/icons/hicolor/256x256/apps"
cp "$PROJECT_ROOT/assets/icons/app_icon.png" \
   "$APPDIR/usr/share/icons/hicolor/256x256/apps/yalin.png"
cp "$PROJECT_ROOT/assets/icons/app_icon.png" "$APPDIR/yalin.png"

chmod +x "$APPDIR/AppRun"

echo ">>> Téléchargement d'appimagetool si absent"
if [ ! -f "$SCRIPT_DIR/appimagetool" ]; then
  wget -O "$SCRIPT_DIR/appimagetool" \
    "https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage"
  chmod +x "$SCRIPT_DIR/appimagetool"
fi

echo ">>> Construction de l'AppImage"
cd "$SCRIPT_DIR"
ARCH=x86_64 ./appimagetool yalin.AppDir "yalin-0.1.0-x86_64.AppImage"

echo ">>> Terminé : $SCRIPT_DIR/yalin-0.1.0-x86_64.AppImage"
