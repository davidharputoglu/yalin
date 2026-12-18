<p align="center">
  <img src="packaging/yalin_logo.png" alt="Yalın" width="360">
</p>

<h1 align="center">Yalın</h1>

<p align="center">
  <a href="LICENSE"><img src="assets/images/gplv3.png" alt="License: GPLv3"></a>
</p>

<p align="center">
  <a href="#-english"><img src="assets/flags/gb.png" alt="" width="18"> English</a> ·
  <a href="#-français"><img src="assets/flags/fr.png" alt="" width="18"> Français</a> ·
  <a href="#-türkçe"><img src="assets/flags/tr.png" alt="" width="18"> Türkçe</a>
</p>

---

## <img src="assets/flags/gb.png" alt="" width="24"> English

**Yalın** is a fast, minimal Linux launcher with features close to Lutris and Heroic Games Launcher.

### Features

- **Instant search**: indexes applications, games and files in SQLite and finds them as you type.
- **Library**: categories, banners, favorites and quick editing of launch commands.
- **Windows programs with Wine**: dedicated Wine prefix per program, system Wine or private Wine versions installed without root, and installation of `.exe` / `.msi` installers.
- **Supported files**: `.swf` (Ruffle, downloaded and updated automatically), `.appimage`, `.exe` (Wine, CrossOver, WineZGUI), `.sh`, MS-DOS and ScummVM games, QBasic games such as Gorillas (`.bas`, run with QBASIC.EXE in DOSBox).
- **Lutris**: online game search from the search bar.
- **GOG.com**: Yalın downloads and updates the official `gogdl` binary by itself in its data folder (no system package, works on all Linux distributions). It signs in to GOG, lists your owned games, downloads and installs them with Wine. GOG offline installers (`.exe` + `.bin`) also work without an account.
- **Battle.net helper** and per-entry option “Ask for a file at launch”.
- **Auto-update**: Yalın downloads new versions in the background and starts the new version on the next launch. No password, no system package, all Linux distributions.
- **7 interface languages**: <img src="assets/flags/gb.png" alt="" width="16"> English, <img src="assets/flags/fr.png" alt="" width="16"> Français, <img src="assets/flags/it.png" alt="" width="16"> Italiano, <img src="assets/flags/pt.png" alt="" width="16"> Português, <img src="assets/flags/es.png" alt="" width="16"> Español, <img src="assets/flags/tr.png" alt="" width="16"> Türkçe, <img src="assets/flags/sa.png" alt="" width="16"> العربية.

### Requirements

- Flutter (Dart ≥ 3.4)
- Linux with GTK 3, `clang`, `cmake`, `ninja-build`, `pkg-config`
- SQLite (`libsqlite3-dev` to build, `libsqlite3-0` at runtime)

### Build

```bash
flutter pub get
flutter build linux --release
```

The output folder is `build/linux/x64/release/bundle`.

### Install with the script

`install.sh` installs Yalın for the current user: it asks for the interface language, the displayed application name and the installation folder, copies the app, creates the menu shortcut and the `~/.local/bin/yalin` command.

```bash
./install.sh
# or without questions:
./install.sh --lang en --name 'Yalın' --dir ~/.local/opt/yalin --yes
```

Options: `--lang CODE` (`en`, `fr`, `it`, `pt`, `es`, `tr`, `ar`), `--name NAME` (name shown in the menu, window and header), `--dir PATH`, `--yes`, `--help`.

If the compiled bundle is missing, the script runs `flutter build linux --release` when Flutter is in the `PATH`.

### Packages

- RPM: `yalin.spec`
- DEB: `debian/`
- AppImage: `packaging/appimage/build-appimage.sh`
- Flatpak: `packaging/flatpak/io.github.davidharputoglu.yalin.yaml` (`packaging/flatpak/build-flatpak.sh`)
- Arch / AUR: `packaging/aur/PKGBUILD` (`.SRCINFO` included)
- openSUSE Build Service: `packaging/obs/yalin.spec` (see `packaging/obs/README.md`)
- Portable archive (`yalin-linux-x64.tar.gz`): built and published by GitHub Actions on each `v*` tag

Build with `flutter build linux --release` first. The Flatpak manifest, the AUR PKGBUILD and the OBS spec use the prebuilt bundle from the GitHub release.

### Packages by distribution

Yalın needs these packages at runtime:

| Distribution | Runtime packages | Install command |
| --- | --- | --- |
| Debian / Ubuntu | `libgtk-3-0` (or `libgtk-3-0t64` on Ubuntu 24.04+), `libsqlite3-0`, `xdg-utils`, `wget`, `unzip` | `sudo apt install libgtk-3-0 libsqlite3-0 xdg-utils wget unzip` |
| Fedora / RHEL | `gtk3`, `sqlite-libs`, `xdg-utils`, `wget`, `unzip` | `sudo dnf install gtk3 sqlite-libs xdg-utils wget unzip` |
| Arch / Manjaro | `gtk3`, `sqlite`, `xdg-utils`, `wget`, `unzip` | `sudo pacman -S gtk3 sqlite xdg-utils wget unzip` |
| openSUSE | `gtk3`, `libsqlite3-0`, `xdg-utils`, `wget`, `unzip` | `sudo zypper install gtk3 libsqlite3-0 xdg-utils wget unzip` |
| Alpine | `gtk+3.0`, `sqlite-libs`, `xdg-utils`, `wget`, `unzip` | `sudo apk add gtk+3.0 sqlite-libs xdg-utils wget unzip` (see Alpine below) |
| Solus, Mageia, Void, Gentoo, NixOS | GTK 3, SQLite 3, `xdg-utils`, `wget`, `unzip` with your package manager | see NixOS below |

On other distributions, install packages with the same roles: GTK 3, SQLite 3, `xdg-utils`, `wget` and `unzip`.

To build from source, also install `clang`, `cmake`, `ninja` / `ninja-build`, `pkg-config` / `pkgconf`, and the GTK 3 and SQLite development packages (`libgtk-3-dev libsqlite3-dev` on Debian/Ubuntu, `gtk3-devel sqlite-devel` on Fedora, `gtk3 sqlite` on Arch, `gtk3-devel sqlite3-devel` on openSUSE).

Optional tools are needed only for their feature. Yalın can install them for you from its dialogs:

- Wine: `wine`, `winetricks`
- ScummVM: `scummvm`
- MS-DOS: `dosbox` (`dosbox-staging` on Fedora)
- Lutris: `lutris`
- WineZGUI (native): `zenity`, `winetricks`, `exiftool` (`libimage-exiftool-perl` on Debian/Ubuntu), `icoutils`, `wget`, `zstd`

### NixOS

**With the flake (recommended).** The repository provides a `flake.nix` that packages the release bundle and its GTK 3 / SQLite libraries:

```bash
nix run github:davidharputoglu/yalin
```

To install Yalın:

```bash
nix profile install github:davidharputoglu/yalin
```

In a NixOS configuration, add the flake input (`inputs.yalin.url = "github:davidharputoglu/yalin";`) and `inputs.yalin.packages.x86_64-linux.default` to `environment.systemPackages`.

Yalın is distributed as a prebuilt glibc binary, and NixOS cannot run it directly without a wrapper. If you prefer not to use the flake, use one of these methods:

**AppImage.** Run it with `appimage-run`:

```bash
nix-shell -p appimage-run
appimage-run ./yalin-<version>-x86_64.AppImage
```

To open AppImages directly, add to `/etc/nixos/configuration.nix`:

```nix
programs.appimage.enable = true;
programs.appimage.binfmt = true;
```

Then run `sudo nixos-rebuild switch` and start the file with `chmod +x yalin-<version>-x86_64.AppImage && ./yalin-<version>-x86_64.AppImage`.

**Portable archive with nix-ld.** Add to `/etc/nixos/configuration.nix`:

```nix
environment.systemPackages = with pkgs; [ gtk3 xdg-utils wget unzip ];
programs.nix-ld.enable = true;
programs.nix-ld.libraries = with pkgs; [ gtk3 sqlite xdg-utils wget unzip ];
```

Apply and run:

```bash
sudo nixos-rebuild switch
# log out and log in again
mkdir -p ~/.local/opt/yalin
cd ~/Downloads   # folder with yalin-linux-x64.tar.gz
tar -xzf yalin-linux-x64.tar.gz -C ~/.local/opt/yalin
~/.local/opt/yalin/yalin
```

If a library is missing, add it to `programs.nix-ld.libraries`. Install optional tools with Nix, for example `nix-env -iA nixos.wine nixos.winetricks`, or add them to `environment.systemPackages`.

### Alpine Linux

**With the installation script (recommended).** `packaging/alpine/install-yalin-alpine.sh` installs Distrobox if needed, creates an Ubuntu 24.04 container, installs GTK 3 and SQLite inside it, downloads the latest Yalın release, and adds the `yalin` command and the menu entry on Alpine:

```bash
chmod +x packaging/alpine/install-yalin-alpine.sh
./packaging/alpine/install-yalin-alpine.sh
# or with an archive you already downloaded:
./packaging/alpine/install-yalin-alpine.sh ~/Downloads/yalin-linux-x64.tar.gz
```

Remove it with `./packaging/alpine/install-yalin-alpine.sh --uninstall`.

**Manual method.** Alpine uses musl, and the prebuilt Yalın binary needs glibc. Run Yalın inside a glibc container with Distrobox. Distrobox shares your home folder and your display.

```bash
sudo apk add distrobox
distrobox create --name yalin --image ubuntu:24.04
distrobox enter yalin
```

Inside the container:

```bash
sudo apt update
sudo apt install -y libgtk-3-0t64 libsqlite3-0 xdg-utils wget unzip
mkdir -p ~/.local/opt/yalin
cd ~/Downloads   # folder with yalin-linux-x64.tar.gz
tar -xzf yalin-linux-x64.tar.gz -C ~/.local/opt/yalin
~/.local/opt/yalin/yalin
```

Start Yalın from Alpine without entering the container:

```bash
distrobox enter yalin -- ~/.local/opt/yalin/yalin
```

Inside the container, Yalın detects Ubuntu/Debian. Install optional tools there with `apt` (for example `sudo apt install wine winetricks`). Packages installed with Alpine `apk` use musl and are not available to the glibc binary.

### Settings

Settings (language, folders, RAWG API key, private Wine versions, Wine prefixes, GOG session) are stored in `~/.local/share/yalin/` and in the SQLite database `yalin.db` in the same folder.

### License

GPLv3 — see [LICENSE](LICENSE).

<p>
  <a href="LICENSE"><img src="assets/images/gplv3.png" alt="License: GPLv3"></a>
</p>

Developed by **HARPUTOGLU David Yilmaz**, with AI assistance.

---

## <img src="assets/flags/fr.png" alt="" width="24"> Français

**Yalın** est un lanceur pour Linux rapide et épuré, avec des fonctions proches de Lutris et Heroic Games Launcher.

### Fonctionnalités

- **Recherche instantanée** : indexe les applications, les jeux et les fichiers dans SQLite et les trouve pendant la saisie.
- **Bibliothèque** : catégories, bannières, favoris et modification rapide des commandes de lancement.
- **Programmes Windows avec Wine** : préfixe Wine dédié par programme, Wine du système ou versions privées de Wine installées sans droits root, installation des installateurs `.exe` / `.msi`.
- **Fichiers pris en charge** : `.swf` (Ruffle, téléchargé et mis à jour automatiquement), `.appimage`, `.exe` (Wine, CrossOver, WineZGUI), `.sh`, jeux MS-DOS et ScummVM, jeux QBasic comme Gorillas (`.bas`, lus avec QBASIC.EXE dans DOSBox).
- **Lutris** : recherche de jeux en ligne depuis la barre de recherche.
- **GOG.com** : Yalın télécharge et met à jour tout seul le binaire officiel `gogdl` dans son dossier de données (sans paquet système, fonctionne sur toutes les distributions Linux). Il se connecte à GOG, liste tes jeux possédés, les télécharge et les installe avec Wine. Les installateurs hors ligne GOG (`.exe` + `.bin`) fonctionnent aussi sans compte.
- **Aide Battle.net** et option « Demander un fichier à chaque lancement » par entrée.
- **Mise à jour automatique** : Yalın télécharge les nouvelles versions en arrière-plan et lance la nouvelle version au démarrage suivant. Sans mot de passe, sans paquet système, sur toutes les distributions Linux.
- **7 langues d'interface** : <img src="assets/flags/gb.png" alt="" width="16"> English, <img src="assets/flags/fr.png" alt="" width="16"> Français, <img src="assets/flags/it.png" alt="" width="16"> Italiano, <img src="assets/flags/pt.png" alt="" width="16"> Português, <img src="assets/flags/es.png" alt="" width="16"> Español, <img src="assets/flags/tr.png" alt="" width="16"> Türkçe, <img src="assets/flags/sa.png" alt="" width="16"> العربية.

### Prérequis

- Flutter (Dart ≥ 3.4)
- Linux avec GTK 3, `clang`, `cmake`, `ninja-build`, `pkg-config`
- SQLite (`libsqlite3-dev` pour compiler, `libsqlite3-0` à l'exécution)

### Compiler

```bash
flutter pub get
flutter build linux --release
```

Le dossier produit est `build/linux/x64/release/bundle`.

### Installer avec le script

`install.sh` installe Yalın pour l'utilisateur courant : il demande la langue de l'interface, le nom affiché de l'application et le dossier d'installation, copie l'application, crée le raccourci du menu et la commande `~/.local/bin/yalin`.

```bash
./install.sh
# ou sans question :
./install.sh --lang fr --name 'Yalın' --dir ~/.local/opt/yalin --yes
```

Options : `--lang CODE` (`fr`, `en`, `it`, `pt`, `es`, `tr`, `ar`), `--name NOM` (nom affiché dans le menu, la fenêtre et l'en-tête), `--dir CHEMIN`, `--yes`, `--help`.

Si le dossier compilé est absent, le script lance `flutter build linux --release` quand Flutter est dans le `PATH`.

### Paquets

- RPM : `yalin.spec`
- DEB : `debian/`
- AppImage : `packaging/appimage/build-appimage.sh`
- Flatpak : `packaging/flatpak/io.github.davidharputoglu.yalin.yaml` (`packaging/flatpak/build-flatpak.sh`)
- Arch / AUR : `packaging/aur/PKGBUILD` (`.SRCINFO` fourni)
- openSUSE Build Service : `packaging/obs/yalin.spec` (voir `packaging/obs/README.md`)
- Archive portable (`yalin-linux-x64.tar.gz`) : construite et publiée par GitHub Actions à chaque tag `v*`

Lance d'abord `flutter build linux --release`. Le manifeste Flatpak, le PKGBUILD AUR et le spec OBS utilisent le bundle précompilé de la release GitHub.

### Paquets selon la distribution

Yalın a besoin de ces paquets à l'exécution :

| Distribution | Paquets à l'exécution | Commande d'installation |
| --- | --- | --- |
| Debian / Ubuntu | `libgtk-3-0` (ou `libgtk-3-0t64` sur Ubuntu 24.04 et plus récent), `libsqlite3-0`, `xdg-utils`, `wget`, `unzip` | `sudo apt install libgtk-3-0 libsqlite3-0 xdg-utils wget unzip` |
| Fedora / RHEL | `gtk3`, `sqlite-libs`, `xdg-utils`, `wget`, `unzip` | `sudo dnf install gtk3 sqlite-libs xdg-utils wget unzip` |
| Arch / Manjaro | `gtk3`, `sqlite`, `xdg-utils`, `wget`, `unzip` | `sudo pacman -S gtk3 sqlite xdg-utils wget unzip` |
| openSUSE | `gtk3`, `libsqlite3-0`, `xdg-utils`, `wget`, `unzip` | `sudo zypper install gtk3 libsqlite3-0 xdg-utils wget unzip` |
| Alpine | `gtk+3.0`, `sqlite-libs`, `xdg-utils`, `wget`, `unzip` | `sudo apk add gtk+3.0 sqlite-libs xdg-utils wget unzip` (voir Alpine plus bas) |
| Solus, Mageia, Void, Gentoo, NixOS | GTK 3, SQLite 3, `xdg-utils`, `wget`, `unzip` avec ton gestionnaire de paquets | voir NixOS plus bas |

Sur les autres distributions, installe les paquets qui ont les mêmes rôles : GTK 3, SQLite 3, `xdg-utils`, `wget` et `unzip`.

Pour compiler depuis les sources, installe aussi `clang`, `cmake`, `ninja` / `ninja-build`, `pkg-config` / `pkgconf`, et les paquets de développement GTK 3 et SQLite (`libgtk-3-dev libsqlite3-dev` sur Debian/Ubuntu, `gtk3-devel sqlite-devel` sur Fedora, `gtk3 sqlite` sur Arch, `gtk3-devel sqlite3-devel` sur openSUSE).

Les outils optionnels ne sont nécessaires que pour leur fonction. Yalın peut les installer pour toi depuis ses dialogues :

- Wine : `wine`, `winetricks`
- ScummVM : `scummvm`
- MS-DOS : `dosbox` (`dosbox-staging` sur Fedora)
- Lutris : `lutris`
- WineZGUI (natif) : `zenity`, `winetricks`, `exiftool` (`libimage-exiftool-perl` sur Debian/Ubuntu), `icoutils`, `wget`, `zstd`

### NixOS

**Avec le flake (recommandé).** Le dépôt fournit un `flake.nix` qui emballe le bundle de la release avec ses bibliothèques GTK 3 et SQLite :

```bash
nix run github:davidharputoglu/yalin
```

Pour installer Yalın :

```bash
nix profile install github:davidharputoglu/yalin
```

Dans une configuration NixOS, ajoute l'entrée de flake (`inputs.yalin.url = "github:davidharputoglu/yalin";`) puis `inputs.yalin.packages.x86_64-linux.default` dans `environment.systemPackages`.

Yalın est distribué comme un binaire glibc précompilé, et NixOS ne peut pas le lancer directement sans emballage. Si tu ne veux pas utiliser le flake, utilise l'une de ces méthodes :

**AppImage.** Lance-le avec `appimage-run` :

```bash
nix-shell -p appimage-run
appimage-run ./yalin-<version>-x86_64.AppImage
```

Pour ouvrir les AppImage directement, ajoute dans `/etc/nixos/configuration.nix` :

```nix
programs.appimage.enable = true;
programs.appimage.binfmt = true;
```

Lance ensuite `sudo nixos-rebuild switch` et démarre le fichier avec `chmod +x yalin-<version>-x86_64.AppImage && ./yalin-<version>-x86_64.AppImage`.

**Archive portable avec nix-ld.** Ajoute dans `/etc/nixos/configuration.nix` :

```nix
environment.systemPackages = with pkgs; [ gtk3 xdg-utils wget unzip ];
programs.nix-ld.enable = true;
programs.nix-ld.libraries = with pkgs; [ gtk3 sqlite xdg-utils wget unzip ];
```

Applique et lance :

```bash
sudo nixos-rebuild switch
# déconnecte-toi puis reconnecte-toi
mkdir -p ~/.local/opt/yalin
cd ~/Téléchargements   # dossier qui contient yalin-linux-x64.tar.gz
tar -xzf yalin-linux-x64.tar.gz -C ~/.local/opt/yalin
~/.local/opt/yalin/yalin
```

Si une bibliothèque manque, ajoute-la dans `programs.nix-ld.libraries`. Installe les outils optionnels avec Nix, par exemple `nix-env -iA nixos.wine nixos.winetricks`, ou ajoute-les dans `environment.systemPackages`.

### Alpine Linux

**Avec le script d'installation (recommandé).** `packaging/alpine/install-yalin-alpine.sh` installe Distrobox si besoin, crée un conteneur Ubuntu 24.04, installe GTK 3 et SQLite dedans, télécharge la dernière version de Yalın, puis ajoute la commande `yalin` et l'entrée de menu sur Alpine :

```bash
chmod +x packaging/alpine/install-yalin-alpine.sh
./packaging/alpine/install-yalin-alpine.sh
# ou avec une archive déjà téléchargée :
./packaging/alpine/install-yalin-alpine.sh ~/Downloads/yalin-linux-x64.tar.gz
```

Pour le retirer : `./packaging/alpine/install-yalin-alpine.sh --uninstall`.

**Méthode manuelle.** Alpine utilise musl, et le binaire précompilé de Yalın a besoin de glibc. Lance Yalın dans un conteneur glibc avec Distrobox. Distrobox partage ton dossier personnel et ton affichage.

```bash
sudo apk add distrobox
distrobox create --name yalin --image ubuntu:24.04
distrobox enter yalin
```

Dans le conteneur :

```bash
sudo apt update
sudo apt install -y libgtk-3-0t64 libsqlite3-0 xdg-utils wget unzip
mkdir -p ~/.local/opt/yalin
cd ~/Downloads   # dossier qui contient yalin-linux-x64.tar.gz
tar -xzf yalin-linux-x64.tar.gz -C ~/.local/opt/yalin
~/.local/opt/yalin/yalin
```

Pour lancer Yalın depuis Alpine sans entrer dans le conteneur :

```bash
distrobox enter yalin -- ~/.local/opt/yalin/yalin
```

Dans le conteneur, Yalın détecte Ubuntu/Debian. Installe les outils optionnels avec `apt` (par exemple `sudo apt install wine winetricks`). Les paquets installés avec `apk` sur Alpine utilisent musl et ne sont pas disponibles pour le binaire glibc.

### Réglages

Les réglages (langue, dossiers, clé API RAWG, versions privées de Wine, préfixes Wine, session GOG) sont stockés dans `~/.local/share/yalin/` et dans la base SQLite `yalin.db` du même dossier.

### Licence

GPLv3 — voir [LICENSE](LICENSE).

<p>
  <a href="LICENSE"><img src="assets/images/gplv3.png" alt="Licence : GPLv3"></a>
</p>

Développé par **HARPUTOGLU David Yilmaz**, aidé par l'IA.

---

## <img src="assets/flags/tr.png" alt="" width="24"> Türkçe

**Yalın**, Lutris ve Heroic Games Launcher'a yakın özelliklere sahip, hızlı ve sade bir Linux başlatıcısıdır.

### Özellikler

- **Anında arama**: uygulamaları, oyunları ve dosyaları SQLite'ta dizinler ve yazarken bulur.
- **Kitaplık**: kategoriler, bant resimleri, favoriler ve başlatma komutlarını hızlıca düzenleme.
- **Wine ile Windows programları**: her program için ayrı Wine öneki, sistem Wine'ı veya root olmadan kurulan özel Wine sürümleri, `.exe` / `.msi` kurulum dosyalarını yükleme.
- **Desteklenen dosyalar**: `.swf` (Ruffle, otomatik indirilir ve güncellenir), `.appimage`, `.exe` (Wine, CrossOver, WineZGUI), `.sh`, MS-DOS ve ScummVM oyunları, Gorillas gibi QBasic oyunları (`.bas`, DOSBox içinde QBASIC.EXE ile çalışır).
- **Lutris**: arama çubuğundan çevrim içi oyun arama.
- **GOG.com**: Yalın, resmî `gogdl` ikilisini kendi veri klasörüne kendisi indirir ve günceller (sistem paketi yok, tüm Linux dağıtımlarında çalışır). GOG'a giriş yapar, sahip olduğun oyunları listeler, Wine ile indirir ve kurar. GOG çevrimdışı kurulum dosyaları (`.exe` + `.bin`) hesap olmadan da çalışır.
- **Battle.net yardımcısı** ve her giriş için “Başlatırken dosya sor” seçeneği.
- **Otomatik güncelleme**: Yalın yeni sürümleri arka planda indirir ve bir sonraki açılışta yeni sürümü başlatır. Parola yok, sistem paketi yok, tüm Linux dağıtımları.
- **7 arayüz dili**: <img src="assets/flags/gb.png" alt="" width="16"> English, <img src="assets/flags/fr.png" alt="" width="16"> Français, <img src="assets/flags/it.png" alt="" width="16"> Italiano, <img src="assets/flags/pt.png" alt="" width="16"> Português, <img src="assets/flags/es.png" alt="" width="16"> Español, <img src="assets/flags/tr.png" alt="" width="16"> Türkçe, <img src="assets/flags/sa.png" alt="" width="16"> العربية.

### Gereksinimler

- Flutter (Dart ≥ 3.4)
- GTK 3, `clang`, `cmake`, `ninja-build`, `pkg-config` içeren Linux
- SQLite (derleme için `libsqlite3-dev`, çalışma zamanı için `libsqlite3-0`)

### Derleme

```bash
flutter pub get
flutter build linux --release
```

Çıktı klasörü: `build/linux/x64/release/bundle`.

### Betik ile kurulum

`install.sh`, Yalın'ı geçerli kullanıcı için kurar: arayüz dilini, uygulamanın görünen adını ve kurulum klasörünü sorar, uygulamayı kopyalar, menü kısayolunu ve `~/.local/bin/yalin` komutunu oluşturur.

```bash
./install.sh
# soru sormadan:
./install.sh --lang tr --name 'Yalın' --dir ~/.local/opt/yalin --yes
```

Seçenekler: `--lang CODE` (`tr`, `en`, `fr`, `it`, `pt`, `es`, `ar`), `--name AD` (menüde, pencerede ve başlıkta görünen ad), `--dir YOL`, `--yes`, `--help`.

Derlenmiş klasör yoksa ve Flutter `PATH` içindeyse betik `flutter build linux --release` komutunu çalıştırır.

### Paketler

- RPM: `yalin.spec`
- DEB: `debian/`
- AppImage: `packaging/appimage/build-appimage.sh`
- Flatpak: `packaging/flatpak/io.github.davidharputoglu.yalin.yaml` (`packaging/flatpak/build-flatpak.sh`)
- Arch / AUR: `packaging/aur/PKGBUILD` (`.SRCINFO` dahil)
- openSUSE Build Service: `packaging/obs/yalin.spec` (bkz. `packaging/obs/README.md`)
- Taşınabilir arşiv (`yalin-linux-x64.tar.gz`): her `v*` etiketinde GitHub Actions tarafından derlenir ve yayımlanır

Önce `flutter build linux --release` komutunu çalıştır. Flatpak manifesti, AUR PKGBUILD dosyası ve OBS spec dosyası GitHub sürümündeki önceden derlenmiş paketi kullanır.

### Dağıtıma göre paketler

Yalın'ın çalışma zamanında şu paketlere ihtiyacı vardır:

| Dağıtım | Çalışma zamanı paketleri | Kurulum komutu |
| --- | --- | --- |
| Debian / Ubuntu | `libgtk-3-0` (Ubuntu 24.04 ve üstünde `libgtk-3-0t64`), `libsqlite3-0`, `xdg-utils`, `wget`, `unzip` | `sudo apt install libgtk-3-0 libsqlite3-0 xdg-utils wget unzip` |
| Fedora / RHEL | `gtk3`, `sqlite-libs`, `xdg-utils`, `wget`, `unzip` | `sudo dnf install gtk3 sqlite-libs xdg-utils wget unzip` |
| Arch / Manjaro | `gtk3`, `sqlite`, `xdg-utils`, `wget`, `unzip` | `sudo pacman -S gtk3 sqlite xdg-utils wget unzip` |
| openSUSE | `gtk3`, `libsqlite3-0`, `xdg-utils`, `wget`, `unzip` | `sudo zypper install gtk3 libsqlite3-0 xdg-utils wget unzip` |
| Alpine | `gtk+3.0`, `sqlite-libs`, `xdg-utils`, `wget`, `unzip` | `sudo apk add gtk+3.0 sqlite-libs xdg-utils wget unzip` (aşağıdaki Alpine bölümüne bak) |
| Solus, Mageia, Void, Gentoo, NixOS | GTK 3, SQLite 3, `xdg-utils`, `wget`, `unzip` (paket yöneticinle kur) | aşağıdaki NixOS bölümüne bak |

Diğer dağıtımlarda aynı işlevi gören paketleri kur: GTK 3, SQLite 3, `xdg-utils`, `wget` ve `unzip`.

Kaynaktan derlemek için ayrıca `clang`, `cmake`, `ninja` / `ninja-build`, `pkg-config` / `pkgconf` ve GTK 3 ile SQLite geliştirme paketlerini kur (`libgtk-3-dev libsqlite3-dev` Debian/Ubuntu'da, `gtk3-devel sqlite-devel` Fedora'da, `gtk3 sqlite` Arch'ta, `gtk3-devel sqlite3-devel` openSUSE'de).

İsteğe bağlı araçlar yalnızca ilgili özellik için gerekir. Yalın bunları kendi pencerelerinden kurabilir:

- Wine: `wine`, `winetricks`
- ScummVM: `scummvm`
- MS-DOS: `dosbox` (Fedora'da `dosbox-staging`)
- Lutris: `lutris`
- WineZGUI (yerel): `zenity`, `winetricks`, `exiftool` (Debian/Ubuntu'da `libimage-exiftool-perl`), `icoutils`, `wget`, `zstd`

### NixOS

**Flake ile (önerilen).** Depo, sürüm paketini GTK 3 ve SQLite kitaplıklarıyla birlikte paketleyen bir `flake.nix` içerir:

```bash
nix run github:davidharputoglu/yalin
```

Yalın'ı kurmak için:

```bash
nix profile install github:davidharputoglu/yalin
```

NixOS yapılandırmasında flake girdisini ekle (`inputs.yalin.url = "github:davidharputoglu/yalin";`) ve `inputs.yalin.packages.x86_64-linux.default` değerini `environment.systemPackages` listesine koy.

Yalın önceden derlenmiş bir glibc ikilisi olarak dağıtılır ve NixOS bunu sarmalayıcı olmadan doğrudan çalıştıramaz. Flake kullanmak istemiyorsan şu yöntemlerden birini kullan:

**AppImage.** `appimage-run` ile çalıştır:

```bash
nix-shell -p appimage-run
appimage-run ./yalin-<version>-x86_64.AppImage
```

AppImage dosyalarını doğrudan açmak için `/etc/nixos/configuration.nix` dosyasına ekle:

```nix
programs.appimage.enable = true;
programs.appimage.binfmt = true;
```

Sonra `sudo nixos-rebuild switch` komutunu çalıştır ve dosyayı `chmod +x yalin-<version>-x86_64.AppImage && ./yalin-<version>-x86_64.AppImage` ile başlat.

**Taşınabilir arşiv ve nix-ld.** `/etc/nixos/configuration.nix` dosyasına ekle:

```nix
environment.systemPackages = with pkgs; [ gtk3 xdg-utils wget unzip ];
programs.nix-ld.enable = true;
programs.nix-ld.libraries = with pkgs; [ gtk3 sqlite xdg-utils wget unzip ];
```

Uygula ve çalıştır:

```bash
sudo nixos-rebuild switch
# oturumu kapatıp yeniden aç
mkdir -p ~/.local/opt/yalin
cd ~/İndirilenler   # yalin-linux-x64.tar.gz dosyasının bulunduğu klasör
tar -xzf yalin-linux-x64.tar.gz -C ~/.local/opt/yalin
~/.local/opt/yalin/yalin
```

Eksik bir kütüphane varsa `programs.nix-ld.libraries` listesine ekle. İsteğe bağlı araçları Nix ile kur, örneğin `nix-env -iA nixos.wine nixos.winetricks`, ya da `environment.systemPackages` listesine ekle.

### Alpine Linux

**Kurulum betiği ile (önerilen).** `packaging/alpine/install-yalin-alpine.sh` gerekirse Distrobox kurar, Ubuntu 24.04 kapsayıcısı oluşturur, içine GTK 3 ve SQLite kurar, Yalın'ın son sürümünü indirir ve Alpine üzerinde `yalin` komutunu ve menü girişini ekler:

```bash
chmod +x packaging/alpine/install-yalin-alpine.sh
./packaging/alpine/install-yalin-alpine.sh
# veya indirilmiş bir arşivle:
./packaging/alpine/install-yalin-alpine.sh ~/Downloads/yalin-linux-x64.tar.gz
```

Kaldırmak için: `./packaging/alpine/install-yalin-alpine.sh --uninstall`.

**Elle yöntem.** Alpine musl kullanır, Yalın'ın önceden derlenmiş ikilisi ise glibc ister. Yalın'ı Distrobox ile glibc kullanan bir kapsayıcı içinde çalıştır. Distrobox ev klasörünü ve ekranı paylaşır.

```bash
sudo apk add distrobox
distrobox create --name yalin --image ubuntu:24.04
distrobox enter yalin
```

Kapsayıcının içinde:

```bash
sudo apt update
sudo apt install -y libgtk-3-0t64 libsqlite3-0 xdg-utils wget unzip
mkdir -p ~/.local/opt/yalin
cd ~/Downloads   # yalin-linux-x64.tar.gz dosyasının bulunduğu klasör
tar -xzf yalin-linux-x64.tar.gz -C ~/.local/opt/yalin
~/.local/opt/yalin/yalin
```

Alpine'dan kapsayıcıya girmeden başlatmak için:

```bash
distrobox enter yalin -- ~/.local/opt/yalin/yalin
```

Kapsayıcıda Yalın Ubuntu/Debian algılar. İsteğe bağlı araçları orada `apt` ile kur (örneğin `sudo apt install wine winetricks`). Alpine'da `apk` ile kurulan paketler musl kullanır ve glibc ikilisi tarafından kullanılamaz.

### Ayarlar

Ayarlar (dil, klasörler, RAWG API anahtarı, özel Wine sürümleri, Wine önekleri, GOG oturumu) `~/.local/share/yalin/` klasöründe ve aynı klasördeki `yalin.db` SQLite veritabanında saklanır.

### Lisans

GPLv3 — bkz. [LICENSE](LICENSE).

<p>
  <a href="LICENSE"><img src="assets/images/gplv3.png" alt="Lisans: GPLv3"></a>
</p>

**HARPUTOGLU David Yilmaz** tarafından, yapay zekâ yardımıyla geliştirildi.
