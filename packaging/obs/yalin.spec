#
# Spec openSUSE Build Service (OBS) pour Yalın : installe le bundle Flutter
# précompilé de la release GitHub. Construit pour openSUSE Leap/Tumbleweed
# (x86_64). Le fichier tar.gz est récupéré par OBS depuis Source0.
#
Name:           yalin
Version:        0.3.0
Release:        1
Summary:        Fast, minimal Linux application and game launcher
License:        GPL-3.0-or-later
URL:            https://github.com/davidharputoglu/yalin
Source0:        https://github.com/davidharputoglu/yalin/releases/download/v%{version}/yalin-linux-x64.tar.gz
Source1:        https://raw.githubusercontent.com/davidharputoglu/yalin/v%{version}/yalin.desktop
Source2:        https://raw.githubusercontent.com/davidharputoglu/yalin/v%{version}/assets/icons/app_icon.png
BuildArch:      x86_64
Requires:       gtk3
Requires:       libsqlite3-0
Requires:       xdg-utils
Requires:       wget
Requires:       unzip

%description
Yalın is a fast, minimal Linux launcher with instant search, a game
library, Wine prefixes, and support for Steam, Epic Games, GOG, itch,
EA, Ubisoft, Battle.net, Lutris, ScummVM and DOSBox.

%prep
rm -rf %{_builddir}/%{name}-%{version}
mkdir -p %{_builddir}/%{name}-%{version}
tar -xzf %{SOURCE0} -C %{_builddir}/%{name}-%{version}

%build
# Bundle Flutter précompilé : rien à compiler.

%install
rm -rf %{buildroot}
install -d %{buildroot}/opt/%{name}
cp -r %{_builddir}/%{name}-%{version}/. %{buildroot}/opt/%{name}/
chmod 755 %{buildroot}/opt/%{name}/yalin
install -d %{buildroot}%{_bindir}
ln -s /opt/%{name}/yalin %{buildroot}%{_bindir}/yalin
install -d %{buildroot}%{_datadir}/applications
install -m 644 %{SOURCE1} %{buildroot}%{_datadir}/applications/yalin.desktop
install -d %{buildroot}%{_datadir}/icons/hicolor/256x256/apps
install -m 644 %{SOURCE2} %{buildroot}%{_datadir}/icons/hicolor/256x256/apps/yalin.png

%post
update-desktop-database %{_datadir}/applications &> /dev/null || :
gtk-update-icon-cache %{_datadir}/icons/hicolor &> /dev/null || :

%postun
update-desktop-database %{_datadir}/applications &> /dev/null || :
gtk-update-icon-cache %{_datadir}/icons/hicolor &> /dev/null || :

%files
/opt/%{name}
%{_bindir}/yalin
%{_datadir}/applications/yalin.desktop
%{_datadir}/icons/hicolor/256x256/apps/yalin.png

%changelog
* Fri Dec 18 2026 HARPUTOGLU David Yilmaz <kasparof57@gmail.com> - 0.3.0-1
- Release 0.3.0.
* Fri Dec 18 2026 HARPUTOGLU David Yilmaz <kasparof57@gmail.com> - 0.2.1-1
- Release 0.2.1.
* Fri Dec 18 2026 HARPUTOGLU David Yilmaz <kasparof57@gmail.com> - 0.1.19-1
- Release 0.1.19.
