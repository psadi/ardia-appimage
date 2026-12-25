#!/bin/sh

set -eu

ARCH=$(uname -m)

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --noconfirm \
	flac               \
	glu                \
	gvfs               \
	kvantum            \
	libepoxy           \
	libheif            \
	libsecret          \
	libsm              \
	librsvg            \
	libtiff            \
	libxkbcommon-x11   \
	lxqt-qtplugin      \
	nss                \
	pipewire-audio     \
	pipewire-jack      \
	pulseaudio-alsa    \
	qt6ct              \
	vulkan-mesa-layers \
	xcb-util-cursor    \
	xcb-util-keysyms   \
	xcb-util-wm        \
	zsync

if [ "$ARCH" = 'x86_64' ]; then
	pacman -Syu --noconfirm libva-intel-driver
fi

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano \
	intel-media-driver-mini \
	ffmpeg-mini

# Comment this out if you need an AUR package
#make-aur-package PACKAGENAME

echo "Downloading Ardia..."
echo "---------------------------------------------------------------"
case "$ARCH" in
	x86_64)  farch=x64;;
	aarch64) farch=arm64;;
	*) echo "Unsupported architecture: $ARCH" >&2; exit 1;;
esac

if [ -z "${VERSION:-}" ] && [ -f ./LATEST_VERSION ]; then
	VERSION=$(tr -d '[:space:]' < ./LATEST_VERSION)
fi
VERSION=${VERSION#v}

if [ -n "${VERSION:-}" ]; then
	TARBALL_LINK="https://github.com/ardia-browser/ardia/releases/download/v$VERSION/Ardia-$VERSION-linux-$farch.tar.xz"
elif [ -n "${GITHUB_TOKEN:-}" ]; then
	TARBALL_LINK=$(wget --retry-connrefused --tries=30 -qO- \
		--header="Authorization: Bearer $GITHUB_TOKEN" \
		https://api.github.com/repos/ardia-browser/ardia/releases/latest \
		| sed 's/[()",{} ]/\n/g' \
		| grep -o -m 1 "https.*/Ardia-.*-linux-$farch\.tar\.xz$")
else
	TARBALL_LINK=$(wget --retry-connrefused --tries=30 -qO- \
		https://api.github.com/repos/ardia-browser/ardia/releases/latest \
		| sed 's/[()",{} ]/\n/g' \
		| grep -o -m 1 "https.*/Ardia-.*-linux-$farch\.tar\.xz$")
fi

if [ -z "$TARBALL_LINK" ]; then
	echo "ERROR: could not resolve the latest Ardia tarball" >&2
	exit 1
fi

wget --retry-connrefused --tries=30 "$TARBALL_LINK" -O /tmp/ardia.tar.xz

mkdir -p ./AppDir/bin /tmp/ardia-extract
tar -xJf /tmp/ardia.tar.xz -C /tmp/ardia-extract --strip-components=1
rm -f /tmp/ardia.tar.xz

cp -a /tmp/ardia-extract/lib/ardia/. ./AppDir/bin/
cp -a /tmp/ardia-extract/share/applications/ardia.desktop ./AppDir/
cp -a /tmp/ardia-extract/share/icons/hicolor/256x256/apps/ardia.png ./AppDir/
rm -rf /tmp/ardia-extract

# An AppImage cannot carry Chromium's setuid sandbox helper
rm -f ./AppDir/bin/chrome-sandbox

# We can only bundle one Qt shim; only Qt6 is deployed
rm -f ./AppDir/bin/libqt5_shim.so

# Launch through the upstream launcher script from the desktop entry
sed -i 's|^Exec=ardia |Exec=ardia-launch |' ./AppDir/ardia.desktop

# Keep APPIMAGE/APPDIR valid for this AppDir layout (bin instead of lib/ardia)
sed -i 's|/lib/ardia" \]\]; then|/lib/ardia" \&\& "$here" != "$(readlink -f -- "$APPDIR" 2>/dev/null)/bin" ]]; then|' ./AppDir/bin/ardia-launch
grep -q '/bin" ]]; then' ./AppDir/bin/ardia-launch

echo "$TARBALL_LINK" | awk -F'/' '{gsub(/^v/, "", $(NF-1)); print $(NF-1); exit}' > ~/version
