#!/bin/sh
# Installe Yalın sur Alpine Linux (musl) dans un conteneur glibc Distrobox.
# Usage :
#   ./install-yalin-alpine.sh [--uninstall] [chemin/vers/yalin-linux-x64.tar.gz]
set -eu

APP_NAME="Yalın"
CONTAINER="yalin"
IMAGE="ubuntu:24.04"
INSTALL_DIR="$HOME/.local/opt/yalin"
DESKTOP_DIR="$HOME/.local/share/applications"
ICON_DIR="$HOME/.local/share/icons/hicolor/256x256/apps"
ICON_FILE="$ICON_DIR/yalin.png"
WRAPPER="$HOME/.local/bin/yalin"
ARCHIVE=""
UNINSTALL=0

usage() {
  echo "Usage : $0 [--uninstall] [archive yalin-linux-x64.tar.gz]"
  echo "  Sans archive, télécharge la dernière version depuis GitHub Releases."
  exit 0
}

while [ $# -gt 0 ]; do
  case "$1" in
    --uninstall) UNINSTALL=1 ;;
    -h|--help) usage ;;
    -*) echo "Option inconnue : $1" >&2; exit 2 ;;
    *) ARCHIVE="$1" ;;
  esac
  shift
done

if [ "$UNINSTALL" -eq 1 ]; then
  if command -v distrobox >/dev/null 2>&1; then
    distrobox rm -f "$CONTAINER" >/dev/null 2>&1 || true
  fi
  rm -f "$WRAPPER" "$DESKTOP_DIR/yalin.desktop" "$ICON_FILE"
  echo ">>> Yalın est retiré du menu et de ~/.local/bin."
  echo ">>> Les données (~/.local/share/yalin) et les fichiers de $INSTALL_DIR sont conservés."
  exit 0
fi

if [ "$(id -u)" -eq 0 ]; then
  echo "Lance ce script avec ton utilisateur normal (pas root)." >&2
  exit 1
fi

# 1. Distrobox (et Podman) sur l'hôte Alpine.
if ! command -v distrobox >/dev/null 2>&1; then
  echo ">>> Installation de distrobox (et Podman)…"
  sudo apk add distrobox
fi

if ! command -v curl >/dev/null 2>&1; then
  sudo apk add curl
fi

# 2. Conteneur Ubuntu 24.04 (glibc) partagé avec le dossier personnel.
if ! distrobox list 2>/dev/null | grep -q "$CONTAINER"; then
  echo ">>> Création du conteneur $CONTAINER ($IMAGE)…"
  distrobox create --name "$CONTAINER" --image "$IMAGE" --yes
fi

# 3. Archive de Yalın : argument, ou dernière release GitHub.
if [ -z "$ARCHIVE" ]; then
  mkdir -p "$HOME/.cache/yalin"
  ARCHIVE="$HOME/.cache/yalin/yalin-linux-x64.tar.gz"
  URL="$(curl -fsSL https://api.github.com/repos/davidharputoglu/yalin/releases/latest 2>/dev/null \
    | sed -n 's/.*"browser_download_url": *"\([^"]*yalin-linux-x64\.tar\.gz\)".*/\1/p' \
    | head -n 1)"
  if [ -z "$URL" ]; then
    URL="https://github.com/davidharputoglu/yalin/releases/download/v0.1.19/yalin-linux-x64.tar.gz"
  fi
  echo ">>> Téléchargement de Yalın…"
  curl -fL --progress-bar -o "$ARCHIVE" "$URL"
fi

case "$ARCHIVE" in
  /*) ;;
  *) ARCHIVE="$(cd "$(dirname "$ARCHIVE")" && pwd)/$(basename "$ARCHIVE")" ;;
esac
if [ ! -f "$ARCHIVE" ]; then
  echo "Archive introuvable : $ARCHIVE" >&2
  exit 1
fi

# 4. Paquets GTK/SQLite dans le conteneur (glibc).
echo ">>> Installation des dépendances GTK 3 et SQLite dans le conteneur…"
distrobox enter "$CONTAINER" -- \
  sudo env DEBIAN_FRONTEND=noninteractive apt-get update
distrobox enter "$CONTAINER" -- \
  sudo env DEBIAN_FRONTEND=noninteractive apt-get install -y \
    libgtk-3-0t64 libsqlite3-0 xdg-utils wget unzip ca-certificates

# 5. Extraction du bundle dans ~/.local/opt/yalin (partagé avec l'hôte).
echo ">>> Extraction dans $INSTALL_DIR…"
distrobox enter "$CONTAINER" -- sh -c '
  set -e
  rm -rf "$1"
  mkdir -p "$1"
  tar -xzf "$2" -C "$1"
  chmod +x "$1/yalin"
' sh "$INSTALL_DIR" "$ARCHIVE"

# 6. Commande yalin sur l'hôte (passe par Distrobox).
mkdir -p "$HOME/.local/bin" "$DESKTOP_DIR" "$ICON_DIR"
cat > "$WRAPPER" <<EOF
#!/bin/sh
exec distrobox enter $CONTAINER -- "$INSTALL_DIR/yalin" "\$@"
EOF
chmod +x "$WRAPPER"

# 7. Icône et raccourci du menu.
curl -fsSL -o "$ICON_FILE" \
  "https://raw.githubusercontent.com/davidharputoglu/yalin/v0.1.19/assets/icons/app_icon.png" \
  >/dev/null 2>&1 || true

cat > "$DESKTOP_DIR/yalin.desktop" <<EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=$APP_NAME
Comment=Fast, minimal Linux application and game launcher
Exec=$WRAPPER %F
Icon=$ICON_FILE
Terminal=false
Categories=Utility;System;
EOF

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$DESKTOP_DIR" >/dev/null 2>&1 || true
fi

echo
echo ">>> Yalın est installé."
echo "    Commande : $WRAPPER"
echo "    Menu     : $DESKTOP_DIR/yalin.desktop"
echo "    Conteneur: $CONTAINER (distrobox enter $CONTAINER)"
echo "    Note : dans le conteneur, Yalın utilise Ubuntu/Debian (apt). Installe"
echo "    Wine, ScummVM ou DOSBox avec apt dans le conteneur, pas avec apk."
