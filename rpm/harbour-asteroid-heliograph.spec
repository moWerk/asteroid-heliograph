# xz, not zstd: rpm on SailfishOS 3.4 can not unpack zstd payloads
%define _binary_payload w6.xzdio
# The Jolla Store build: mb2 build -- --with store. No brightness control (the store refuses
# org.nemomobile.systemsettings), so store/Brightness.qml replaces qml/pages/Brightness.qml.
%bcond_with store

Name:       harbour-asteroid-heliograph
Summary:    Heliograph, a text banner
Version:    1.4.1
Release:    1
License:    GPLv3+
URL:        https://github.com/moWerk/asteroid-heliograph
Source0:    %{name}-%{version}.tar.bz2
BuildArch:  noarch
Requires:   sailfishsilica-qt5 >= 0.10.9
Requires:   libsailfishapp-launcher
Requires:   nemo-qml-plugin-configuration-qt5
Requires:   libkeepalive
%if %{without store}
Requires:   nemo-qml-plugin-systemsettings
%endif
Requires:   qt5-qtdeclarative-import-sensors
BuildRequires:  pkgconfig(Qt5Core)
BuildRequires:  pkgconfig(Qt5Qml)
BuildRequires:  pkgconfig(Qt5Quick)
BuildRequires:  desktop-file-utils
BuildRequires:  qt5-qttools-linguist

%description
Heliograph shows a message as a big scrolling banner, to be read from
across a room or a street. Ready made messages in categories, plus your
own, typed in the app. Ported from AsteroidOS.

%prep
%setup -q -n %{name}-%{version}

%build
%qmake5
%make_build

%install
%qmake5_install
desktop-file-install --delete-original \
    --dir %{buildroot}%{_datadir}/applications \
    %{buildroot}%{_datadir}/applications/*.desktop
%if %{with store}
install -m 644 store/Brightness.qml %{buildroot}%{_datadir}/%{name}/qml/pages/Brightness.qml
%endif

%files
%defattr(-,root,root,-)
%{_datadir}/%{name}
%{_datadir}/applications/%{name}.desktop
%{_datadir}/icons/hicolor/*/apps/%{name}.png
