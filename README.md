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
- Portable archive (`yalin-linux-x64.tar.gz`): built and published by GitHub Actions on each `v*` tag

Build with `flutter build linux --release` first.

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
- Archive portable (`yalin-linux-x64.tar.gz`) : construite et publiée par GitHub Actions à chaque tag `v*`

Lance d'abord `flutter build linux --release`.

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
- Taşınabilir arşiv (`yalin-linux-x64.tar.gz`): her `v*` etiketinde GitHub Actions tarafından derlenir ve yayımlanır

Önce `flutter build linux --release` komutunu çalıştır.

### Ayarlar

Ayarlar (dil, klasörler, RAWG API anahtarı, özel Wine sürümleri, Wine önekleri, GOG oturumu) `~/.local/share/yalin/` klasöründe ve aynı klasördeki `yalin.db` SQLite veritabanında saklanır.

### Lisans

GPLv3 — bkz. [LICENSE](LICENSE).

<p>
  <a href="LICENSE"><img src="assets/images/gplv3.png" alt="Lisans: GPLv3"></a>
</p>

**HARPUTOGLU David Yilmaz** tarafından, yapay zekâ yardımıyla geliştirildi.
