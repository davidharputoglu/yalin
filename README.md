# Yalın

Lanceur pour Linux rapide et épuré, avec des fonctions proches de Lutris et
Heroic Games Launcher : recherche instantanée des applications (indexation
SQLite), bibliothèque de jeux et de programmes, installation de programmes
Windows avec Wine (préfixe dédié par programme, plusieurs versions de Wine),
et prise en charge des fichiers `.swf` (Ruffle), `.appimage`, `.exe` (Wine,
CrossOver, WineZGUI), `.sh`, des jeux (Lutris, ScummVM, MS-DOS) et des jeux
QBasic comme Gorillas (`.bas`, lus par QBASIC.EXE dans DOSBox).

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
langue de l'interface, le nom affiché de l'application et le dossier
d'installation, copie l'application, crée le raccourci du menu et la commande
`~/.local/bin/yalin`.

```bash
./install.sh
# ou sans question :
./install.sh --lang fr --name 'Yalın' --dir ~/.local/opt/yalin --yes
```

Options : `--lang CODE` (`fr`, `en`, `it`, `pt`, `es`, `tr`, `ar`),
`--name NOM` (nom affiché dans le menu, la fenêtre et l'en-tête),
`--dir CHEMIN`, `--yes`, `--help`.

Si le dossier compilé est absent, le script lance
`flutter build linux --release` quand Flutter est dans le `PATH`.

## Paquets

- RPM : `yalin.spec`
- DEB : `debian/`
- AppImage : `packaging/appimage/build-appimage.sh`

Pour RPM, DEB et AppImage, lance d'abord
`flutter build linux --release`.

## Réglages

Les réglages de l'application (langue, dossiers, clé API RAWG, versions de
Wine privées, préfixes Wine) sont stockés dans
`~/.local/share/yalin/` et dans la base SQLite `yalin.db` du même dossier.

## Licence

GPLv3 — voir `LICENSE`.
