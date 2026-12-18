Name:           yalin
Version:        0.1.0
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

%description
Yalın is a minimal, fast Linux application launcher inspired by
Rofi / Albert / Spotlight, targeting Fedora and Red Hat Enterprise
Linux (RHEL).

%description -l fr
Yalın est un launcher d'applications Linux minimaliste et rapide,
inspiré des interfaces Rofi / Albert / Spotlight, destiné aux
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
* Sun Sep 06 2026 HARPUTOGLU David Yilmaz <kasparof57@gmail.com> - 0.1.0-1
- Version initiale (0.1) du packaging RPM pour Yalın, aidé par l'IA.
