# Yalın

Lanceur d'applications Linux rapide et épuré, inspiré de Rofi / Albert /
Spotlight. Indexation SQLite, recherche instantanée, et prise en charge des
fichiers `.swf` (Ruffle), `.appimage`, `.exe` (Wine, CrossOver, WineZGUI),
`.sh` et des jeux (Lutris, ScummVM, MS-DOS).

Interface disponible en français, anglais, italien, portugais, espagnol,
turc et arabe.

Développé par HARPUTOGLU David Yilmaz, aidé par l'IA. Licence GPLv3.

## Prérequis

- Flutter (Dart ≥ 3.4)
- Linux avec GTK 3, `clang`, `cmake`, `ninja-build`, `pkg-config`
- SQLite (`libsqlite3-dev` pour compiler, `libsqlite3-0` à l'exécution)

## Compiler

```bash
flutter pub get
flutter build linux --release
```

Le dossier produit est `build/linux/x64/release/bundle`.

## Installer avec le script

`install.sh` installe Yalın pour l'utilisateur courant : il demande la
langue de l'interface et le dossier d'installation, copie l'application,
crée le raccourci du menu et la commande `~/.local/bin/yalin`.

```bash
./install.sh
# ou sans question :
./install.sh --lang fr --dir ~/.local/opt/yalin --yes
```

Options : `--lang CODE` (`fr`, `en`, `it`, `pt`, `es`, `tr`, `ar`),
`--dir CHEMIN`, `--yes`, `--help`.

Si le dossier compilé est absent, le script lance
`flutter build linux --release` quand Flutter est dans le `PATH`.

## Paquets

- RPM : `yalin.spec`
- DEB : `debian/`
- AppImage : `packaging/appimage/build-appimage.sh`
- Flatpak : `packaging/flatpak/com.github.harputoglu.Yalin.yml` (voir
  `packaging/flatpak/README.md`)
- Snap : `packaging/snap/snapcraft.yaml`

Pour RPM, DEB, AppImage, Flatpak et Snap, lance d'abord
`flutter build linux --release`.

## Réglages

Les réglages de l'application (langue, dossiers, clé API RAWG, versions de
Wine privées, préfixes Wine) sont stockés dans
`~/.local/share/yalin/` et dans la base SQLite `yalin.db` du même dossier.

## Licence

GPLv3 — voir `LICENSE`.
