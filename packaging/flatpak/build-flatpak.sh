#!/bin/sh
# Construit et installe Yalın en Flatpak pour l'utilisateur courant.
# Prérequis : flatpak, flatpak-builder et le runtime org.gnome.Platform//48
#   flatpak install --user flathub org.gnome.Platform//48 org.gnome.Sdk//48
set -e

DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"

APP_ID="io.github.davidharputoglu.yalin"
MANIFEST="$APP_ID.yaml"

flatpak-builder --user --install --force-clean \
  --repo="$DIR/repo" \
  "$DIR/build-dir" "$MANIFEST"

# Facultatif : exporte un fichier .flatpak à partager.
if [ "${1:-}" = "--bundle" ]; then
  flatpak build-bundle "$DIR/repo" "$DIR/$APP_ID.flatpak" "$APP_ID"
  echo ">>> Bundle créé : $DIR/$APP_ID.flatpak"
fi

echo ">>> Yalın est installé : flatpak run $APP_ID"
