#!/usr/bin/env bash
# Installeur personnalisé de Yalın : choisit la langue de l'interface, le
# dossier d'installation et le nom affiché de l'application, copie
# l'application compilée, crée le raccourci du menu et la commande `yalin`.
#
# Usage :
#   ./install.sh              installation interactive
#   ./install.sh --lang tr --dir ~/apps/yalin --name popo.com --yes
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUNDLE="$SCRIPT_DIR/build/linux/x64/release/bundle"
DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
INSTALL_DIR="${YALIN_INSTALL_DIR:-$HOME/.local/opt/yalin}"
LANG_CODE="${YALIN_LANG:-}"
APP_NAME="${YALIN_NAME:-}"
ASSUME_YES=0

usage() {
  cat <<'EOF'
Usage : ./install.sh [options]

Options :
  --lang CODE   langue de l'interface : fr, en, it, pt, es, tr, ar
  --dir CHEMIN  dossier d'installation (défaut : ~/.local/opt/yalin)
  --name NOM    nom affiché de l'application (défaut : Yalın ; ex. popo.com)
  --yes, -y     ne pas demander de confirmation (remplace une installation existante)
  --help, -h    afficher cette aide

Sans option, le script pose les questions une par une.
Prérequis : lancer `flutter build linux --release` avant, ou avoir Flutter
dans le PATH (le script compilera alors l'application).
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --lang)
      [ $# -ge 2 ] || { echo "Erreur : --lang attend un code de langue." >&2; exit 2; }
      LANG_CODE="$2"; shift 2 ;;
    --dir)
      [ $# -ge 2 ] || { echo "Erreur : --dir attend un chemin." >&2; exit 2; }
      INSTALL_DIR="$2"; shift 2 ;;
    --name)
      [ $# -ge 2 ] || { echo "Erreur : --name attend un nom." >&2; exit 2; }
      APP_NAME="$2"; shift 2 ;;
    --yes|-y)
      ASSUME_YES=1; shift ;;
    --help|-h)
      usage; exit 0 ;;
    *)
      echo "Option inconnue : $1" >&2; usage >&2; exit 2 ;;
  esac
done

valid_lang() {
  case "$1" in
    fr|en|it|pt|es|tr|ar) return 0 ;;
    *) return 1 ;;
  esac
}

# --- 1. Langue de l'interface ------------------------------------------------
if [ -z "$LANG_CODE" ]; then
  echo "Langue de l'interface :"
  echo "  1) Français (fr)"
  echo "  2) English (en)"
  echo "  3) Italiano (it)"
  echo "  4) Português (pt)"
  echo "  5) Español (es)"
  echo "  6) Türkçe (tr)"
  echo "  7) العربية (ar)"
  while true; do
    read -r -p "Choix [1] : " choice || choice=""
    choice="${choice:-1}"
    case "$choice" in
      1|fr) LANG_CODE="fr" ;;
      2|en) LANG_CODE="en" ;;
      3|it) LANG_CODE="it" ;;
      4|pt) LANG_CODE="pt" ;;
      5|es) LANG_CODE="es" ;;
      6|tr) LANG_CODE="tr" ;;
      7|ar) LANG_CODE="ar" ;;
      *) echo "Choix invalide. Réponds par 1 à 7."; continue ;;
    esac
    break
  done
fi
if ! valid_lang "$LANG_CODE"; then
  echo "Erreur : langue inconnue « $LANG_CODE » (valeurs : fr, en, it, pt, es, tr, ar)." >&2
  exit 2
fi

# --- 1b. Nom affiché de l'application ---------------------------------------
if [ -z "$APP_NAME" ]; then
  if [ "$ASSUME_YES" -eq 0 ]; then
    read -r -p "Nom affiché de l'application [Yalın] : " answer || answer=""
    APP_NAME="${answer:-Yalın}"
  else
    APP_NAME="Yalın"
  fi
fi
APP_NAME="$(printf '%s' "$APP_NAME" | tr -d '\r\n' | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
if [ -z "$APP_NAME" ]; then APP_NAME="Yalın"; fi
if [ "${#APP_NAME}" -gt 64 ]; then
  echo "Erreur : le nom affiché ne doit pas dépasser 64 caractères." >&2
  exit 2
fi

# --- 2. Dossier d'installation ----------------------------------------------
if [ "$ASSUME_YES" -eq 0 ]; then
  read -r -p "Dossier d'installation [$INSTALL_DIR] : " answer || answer=""
  if [ -n "$answer" ]; then
    INSTALL_DIR="$answer"
  fi
fi
case "$INSTALL_DIR" in
  "~") INSTALL_DIR="$HOME" ;;
  "~/"*) INSTALL_DIR="$HOME/${INSTALL_DIR#\~/}" ;;
esac
if [ -z "$INSTALL_DIR" ] || [ "$INSTALL_DIR" = "/" ]; then
  echo "Erreur : dossier d'installation invalide." >&2
  exit 2
fi
case "$INSTALL_DIR" in
  *'"'*|*'$'*|*'`'*|*\\*|*'&'*|*'|'*)
    echo "Erreur : le chemin ne doit pas contenir les caractères \" \$ \` \\ & |." >&2
    exit 2 ;;
esac

# --- 3. Bundle Flutter -------------------------------------------------------
if [ ! -x "$BUNDLE/yalin" ]; then
  if command -v flutter >/dev/null 2>&1; then
    echo ">>> Compilation de Yalın (flutter build linux --release)…"
    (cd "$SCRIPT_DIR" && flutter build linux --release)
  else
    echo "Erreur : application compilée introuvable dans $BUNDLE" >&2
    echo "Lance d'abord : flutter build linux --release" >&2
    exit 1
  fi
fi
if [ ! -x "$BUNDLE/yalin" ]; then
  echo "Erreur : l'exécutable yalin est absent du bundle : $BUNDLE" >&2
  exit 1
fi

# --- 4. Copie des fichiers ---------------------------------------------------
if [ -e "$INSTALL_DIR/yalin" ]; then
  if [ "$ASSUME_YES" -eq 1 ]; then
    replace="o"
  else
    read -r -p "Yalın est déjà installé dans $INSTALL_DIR. Remplacer ? [o/N] " replace || replace=""
  fi
  case "$replace" in
    o|O|oui|Oui|y|Y|yes|Yes) rm -rf "$INSTALL_DIR" ;;
    *) echo "Installation annulée."; exit 1 ;;
  esac
fi

echo ">>> Installation dans $INSTALL_DIR"
mkdir -p "$INSTALL_DIR"
cp -r "$BUNDLE"/. "$INSTALL_DIR"/
chmod +x "$INSTALL_DIR/yalin"

# Icône dans le dossier d'installation.
cp "$SCRIPT_DIR/assets/icons/app_icon.png" "$INSTALL_DIR/yalin.png"

# --- 5. Raccourci du menu et commande ---------------------------------------
APPS_DIR="$DATA_HOME/applications"
mkdir -p "$APPS_DIR"
DESKTOP_FILE="$APPS_DIR/yalin.desktop"
APP_NAME_ESC="$(printf '%s' "$APP_NAME" | sed -e 's/[\\&|]/\\&/g')"
sed \
  -e "s|^Name=.*|Name=$APP_NAME_ESC|" \
  -e "s|^Exec=.*|Exec=\"$INSTALL_DIR/yalin\" %F|" \
  -e "s|^Icon=.*|Icon=$INSTALL_DIR/yalin.png|" \
  "$SCRIPT_DIR/yalin.desktop" > "$DESKTOP_FILE"

BIN_DIR="$HOME/.local/bin"
mkdir -p "$BIN_DIR"
ln -sf "$INSTALL_DIR/yalin" "$BIN_DIR/yalin"

# --- 6. Langue et nom affiché ------------------------------------------------
# Lue au premier lancement par Yalın, puis enregistrée dans ses réglages.
mkdir -p "$DATA_HOME/yalin"
printf '%s\n' "$LANG_CODE" > "$DATA_HOME/yalin/language"
printf '%s\n' "$APP_NAME" > "$DATA_HOME/yalin/local_name"

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$APPS_DIR" >/dev/null 2>&1 || true
fi

echo
echo "Yalın est installé."
echo "  Dossier : $INSTALL_DIR"
echo "  Langue  : $LANG_CODE"
echo "  Nom     : $APP_NAME"
echo "  Menu    : $DESKTOP_FILE"
echo "  Commande: $BIN_DIR/yalin"
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *) echo "Note : ajoute $BIN_DIR à ton PATH pour taper « yalin » dans le terminal." ;;
esac
