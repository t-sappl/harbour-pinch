Name:       harbour-pinch
Summary:    Noise control for Nothing earbuds
Version:    1.1.1
Release:    1
License:    GPL-3.0-or-later
URL:        https://github.com/t-sappl/harbour-pinch
Source0:    %{name}-%{version}.tar.bz2

Requires:   sailfishsilica-qt5 >= 0.10.9
BuildRequires:  pkgconfig(sailfishapp) >= 1.0.2
BuildRequires:  pkgconfig(Qt5Core)
BuildRequires:  pkgconfig(Qt5Qml)
BuildRequires:  pkgconfig(Qt5Quick)
BuildRequires:  pkgconfig(Qt5DBus)
BuildRequires:  desktop-file-utils
# lrelease for the translations (CONFIG += sailfishapp_i18n) - the SDK has
# it, a clean OBS/Chum build environment only with this
BuildRequires:  qt5-qttools-linguist

%description
Pinch controls Nothing and CMF earbuds: noise control (off, transparency,
noise cancellation with low, mid, high or adaptive strength), an equalizer
(presets or a custom bass/mid/treble mix), battery of both earbuds and the
case, gestures, find my earbuds, ear tip fit test, dual connection, low
latency, in-ear detection and – depending on the model – bass boost, spatial
audio, Super Mic and personalized noise cancellation. Pinch only shows what
the earbuds support. Developed with Ear (2), Ear (3) and Ear (open); other
models should work too.

Unofficial app, not affiliated with Nothing Technology.

%if 0%{?_chum}
Title: Pinch
Type: desktop-application
DeveloperName: Thomas Sappl
Categories:
 - Utility
Custom:
  Repo: https://github.com/t-sappl/harbour-pinch
PackageIcon: https://raw.githubusercontent.com/t-sappl/harbour-pinch/main/icons/172x172/harbour-pinch.png
Screenshots:
 - https://raw.githubusercontent.com/t-sappl/harbour-pinch/main/screenshots/settings1.png
 - https://raw.githubusercontent.com/t-sappl/harbour-pinch/main/screenshots/settings2.png
 - https://raw.githubusercontent.com/t-sappl/harbour-pinch/main/screenshots/equalizer.png
 - https://raw.githubusercontent.com/t-sappl/harbour-pinch/main/screenshots/more.png
 - https://raw.githubusercontent.com/t-sappl/harbour-pinch/main/screenshots/gestures.png
 - https://raw.githubusercontent.com/t-sappl/harbour-pinch/main/screenshots/cover.png
Links:
  Homepage: https://github.com/t-sappl/harbour-pinch
  Bugtracker: https://github.com/t-sappl/harbour-pinch/issues
AIRating: V
AINote: Developed by Thomas Sappl together with Claude (Anthropic) - analysis, design, code, reviews and tests.
%endif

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

%files
%defattr(-,root,root,-)
%{_bindir}/%{name}
%{_datadir}/%{name}
%{_datadir}/applications/%{name}.desktop
%{_datadir}/icons/hicolor/*/apps/%{name}.png

%changelog
* Sat Dec 26 2026 Thomas Sappl <thomas.sappl@gmail.com> - 1.1.1-1
- Noise control is greyed out while both earbuds are in the case (tested
  with Ear (3)).
- Fixed: the chosen earbuds and the settings were lost when the app was
  closed (choose your earbuds once more after the update).
- Connecting: while Pinch is in the foreground and the earbuds are not
  connected, it keeps trying to connect them; "Connect earbuds" button.
- Settings are only shown while the earbuds are connected.
- Headphone (1) and CMF Buds 2 are recognized and offer spatial audio
  (not tested on these devices).
- New About page, plainer arrows, "More" set off by a line.
- Completed German translation.

* Sun Nov 22 2026 Thomas Sappl <thomas.sappl@gmail.com> - 1.1.0-1
- Equalizer with presets and custom bass/mid/treble sliders.
- Streamlined main page with a "More" page.
- Battery case column only while the case reports a level.
- Fixed a stale "not reachable" message.

* Sat Oct 24 2026 Thomas Sappl <thomas.sappl@gmail.com> - 1.0.0-1
- First public release.
