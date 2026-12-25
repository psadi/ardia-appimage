#!/bin/sh

set -eu

ARCH=$(uname -m)
APPDIR=${APPDIR:-$PWD/AppDir}
export ARCH APPDIR
export OUTPATH=./dist
export ADD_HOOKS="self-updater.hook:fix-namespaces.hook"
export UPINFO="gh-releases-zsync|${GITHUB_REPOSITORY%/*}|${GITHUB_REPOSITORY#*/}|latest|*$ARCH.AppImage.zsync"
export DEPLOY_QT=1
export DEPLOY_OPENGL=1
export DEPLOY_VULKAN=1
export DEPLOY_PIPEWIRE=1
export DEPLOY_P11KIT=1
export URUNTIME_PRELOAD=1
export STRACE_BINARY=ardia
export STRACE_FLAGS='about:blank --no-sandbox'

# Deploy dependencies
quick-sharun \
	./AppDir/bin/ardia                \
	./AppDir/bin/ardia-launch         \
	./AppDir/bin/ardia-update         \
	./AppDir/bin/ardia-update-verify  \
	./AppDir/bin/chrome               \
	./AppDir/bin/chrome_crashpad_handler \
	/usr/lib/libQt6Widgets.so*        \
	/usr/lib/libgtk-3.so*             \
	/usr/lib/libsecret-1.so*          \
	/usr/lib/libxkbcommon-x11.so*

# Additional changes can be done in between here
rm -rf "$APPDIR/lib$APPDIR/bin" "$APPDIR/bin/extensions"
"$APPDIR"/sharun -g

# Turn AppDir into AppImage
quick-sharun --make-appimage

# Full test under Xvfb needs llvmpipe, which debloated Mesa omits;
# use --simple-test for loader checks instead
quick-sharun --simple-test ./dist/*.AppImage --no-sandbox
