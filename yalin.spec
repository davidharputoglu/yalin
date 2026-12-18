Name:           yalin
Version:        0.1.15
Release:        1%{?dist}
Summary:        Fast, minimal Linux application launcher
Summary(fr):    Launcher d'applications Linux ultra-rapide et épuré

License:        GPLv3
Packager:       HARPUTOGLU David Yilmaz <kasparof57@gmail.com>
Vendor:         HARPUTOGLU David Yilmaz — Aidé par l'IA
URL:            https://github.com/davidharputoglu/yalin
Source0:        %{name}-%{version}.tar.gz

BuildRequires:  clang
BuildRequires:  cmake
BuildRequires:  ninja-build
BuildRequires:  pkgconfig(gtk+-3.0)
BuildRequires:  pkgconfig(glib-2.0)
BuildRequires:  sqlite-devel

Requires:       gtk3
Requires:       sqlite-libs
Requires:       unzip

%description
Yalın is a fast, minimal launcher for Linux with features close to Lutris
and Heroic Games Launcher: instant application search (SQLite indexing),
a library of games and programs, Windows program installation with Wine
(dedicated prefix per program, multiple Wine versions), and support for
.swf (Ruffle), .appimage, .exe (Wine, CrossOver, WineZGUI), .sh, games
(Lutris, ScummVM, MS-DOS) and QBasic games such as Gorillas (.bas via
DOSBox). Targets Fedora and Red Hat Enterprise Linux (RHEL).

%description -l fr
Yalın est un lanceur pour Linux rapide et épuré, avec des fonctions
proches de Lutris et Heroic Games Launcher : recherche instantanée des
applications (indexation SQLite), bibliothèque de jeux et de programmes,
installation de programmes Windows avec Wine (préfixe dédié par programme,
plusieurs versions de Wine), et prise en charge de fichiers .swf (Ruffle),
.appimage, .exe (Wine/CrossOver/WineZGUI), .sh, de jeux (Lutris, ScummVM,
MS-DOS) et de jeux QBasic comme Gorillas (.bas via DOSBox). Destiné aux
environnements Fedora et Red Hat Enterprise Linux (RHEL).

%prep
%setup -q

%build
# Le binaire Flutter est pré-compilé via 'flutter build linux --release'
# avant l'empaquetage RPM ; cette section suppose que l'arborescence
# build/linux/x64/release/bundle est déjà présente dans les sources.
echo "Utilisation du bundle Flutter pré-compilé : build/linux/x64/release/bundle"

%install
rm -rf %{buildroot}

install -d %{buildroot}/opt/%{name}
cp -r build/linux/x64/release/bundle/* %{buildroot}/opt/%{name}/

install -d %{buildroot}%{_bindir}
ln -sf /opt/%{name}/yalin %{buildroot}%{_bindir}/yalin

install -d %{buildroot}%{_datadir}/applications
install -m 644 yalin.desktop %{buildroot}%{_datadir}/applications/yalin.desktop

install -d %{buildroot}%{_datadir}/icons/hicolor/256x256/apps
install -m 644 assets/icons/app_icon.png %{buildroot}%{_datadir}/icons/hicolor/256x256/apps/yalin.png

%files
/opt/%{name}
%{_bindir}/yalin
%{_datadir}/applications/yalin.desktop
%{_datadir}/icons/hicolor/256x256/apps/yalin.png

%post
update-desktop-database %{_datadir}/applications &> /dev/null || :
gtk-update-icon-cache %{_datadir}/icons/hicolor &> /dev/null || :

%postun
update-desktop-database %{_datadir}/applications &> /dev/null || :
gtk-update-icon-cache %{_datadir}/icons/hicolor &> /dev/null || :

%changelog
* Fri Dec 18 2026 HARPUTOGLU David Yilmaz <kasparof57@gmail.com> - 0.1.4-1
- Import des archives compressées : décompression et détection du programme.
* Fri Dec 18 2026 HARPUTOGLU David Yilmaz <kasparof57@gmail.com> - 0.1.3-1
- Dossier dédié créé automatiquement pour chaque script .sh.
* Fri Dec 18 2026 HARPUTOGLU David Yilmaz <kasparof57@gmail.com> - 0.1.2-1
- Icônes des applications importées conservées, options GOG (dossier, langue, DLC, aperçu).
* Fri Dec 18 2026 HARPUTOGLU David Yilmaz <kasparof57@gmail.com> - 0.1.1-1
- Barres de progression pour tous les téléchargements (GOG, Ruffle, Battle.net, gogdl).
- Bannières Steam sans clé, Battle.net, Steam, version 0.1.1.
* Fri Dec 18 2026 HARPUTOGLU David Yilmaz <kasparof57@gmail.com> - 0.1.0-1
- Version initiale 0.1.0 de Yalın.
* Sun Sep 06 2026 HARPUTOGLU David Yilmaz <kasparof57@gmail.com> - 0.1.0-1
- Version initiale (0.1) du packaging RPM pour Yalın, aidé par l'IA.
