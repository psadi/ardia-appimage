# Ardia AppImage

Unofficial portable Linux AppImage for
[Ardia](https://github.com/ardia-browser/ardia), repacked from the upstream
prebuilt release tarball using
[pkgforge-dev/TEMPLATE-AppImage](https://github.com/pkgforge-dev/TEMPLATE-AppImage)
(`quick-sharun`, `sharun`, uruntime + DwarFS).

No compilation is done: the upstream Linux tarball is unpacked and its
launcher, desktop entry and icon are reused. Extra libraries and hardware
drivers come from Arch Linux and pkgforge's debloated packages.

## Download

Grab the latest AppImage (and optional `.zsync` delta metadata) from
[Releases](https://github.com/pkgforge-dev/ardia-appimage/releases/latest):

- `Ardia-<version>-anylinux-x86_64.AppImage`
- `Ardia-<version>-anylinux-aarch64.AppImage`
- `Ardia-<version>-anylinux-<arch>.AppImage.zsync`

```sh
chmod +x Ardia-*-anylinux-x86_64.AppImage
./Ardia-*-anylinux-x86_64.AppImage
```

## Features

- Works without FUSE via pkgforge `uruntime`, falling back to a namespace
  mount or extract-and-run.
- Bundles glibc/`ld-linux`, GTK3, Qt6, NSS, GStreamer/PipeWire/PulseAudio
  pieces, fontconfig, CA certificates and other runtime dependencies via
  `quick-sharun`, so it does not depend on the host's glibc or desktop
  libraries.
- Bundles debloated Mesa OpenGL/Vulkan drivers from pkgforge's
  `--add-common --prefer-nano` packages, so GPUI and Chromium do not depend on
  the host GPU stack. A GPU/render node is required; the debloated Mesa build
  omits LLVM `llvmpipe`.
- Bundles debloated Qt6 (`qt6-base-mini`), its theme plugins
  (`qt6ct`, `kvantum`, `lxqt-qtplugin`) and GTK3 (`gtk3-mini`).
- Includes zsync update metadata and pkgforge's `self-updater.hook`, so
  AppImageUpdate-compatible tools can update in place. The upstream in-app
  updater is intentionally inactive in this repack; updates are owned by zsync.
- The Chromium sandbox still needs unprivileged user namespaces (no AppImage
  can carry a setuid `chrome-sandbox`); `fix-namespaces.hook` is included for
  distributions that restrict them.

## Size

At version 0.2.53 the AppImage is about 278 MiB, versus about 240 MiB for the
official upstream AppImage. The difference is the fully bundled glibc, GTK3,
Qt6, Mesa/Vulkan and media stack, which removes host-library requirements.

## Automated upstream tracking

`.github/workflows/appimage.yml` keeps the package up to date:

- Runs on every push to `main`, every 6 hours on a schedule, and manually via
  `workflow_dispatch`.
- Resolves the latest stable [upstream Ardia release](https://github.com/ardia-browser/ardia/releases)
  from the GitHub API.
- On scheduled runs, skips the build when `LATEST_VERSION` already matches the
  latest upstream version.
- Builds `x86_64` and `aarch64` AppImages inside
  `ghcr.io/pkgforge-dev/archlinux:latest` and tests them.
- Publishes a new GitHub release and updates `LATEST_VERSION` via
  `pkgforge-dev/make-stable-appimage-release`.

## Local build

Builds run in `ghcr.io/pkgforge-dev/archlinux:latest` with the tools from
`pkgforge-dev/anylinux-setup-action`. From the repository root, inside that
container:

```sh
/bin/sh ./get-dependencies.sh
/bin/sh ./make-appimage.sh
```

## Files

- `get-dependencies.sh` — installs Arch build dependencies and debloated
  packages (Mesa/Vulkan, GTK3, Qt6 base and theme plugins, NSS, media stack),
  downloads and extracts the upstream Ardia tarball, stages `AppDir/`, and
  writes `~/version`.
- `make-appimage.sh` — template-style script: deploys dependencies with
  `quick-sharun`, builds the AppImage with update info, and runs
  `quick-sharun --simple-test`.
- `.github/workflows/appimage.yml` — build, upstream check, release workflow.

## Credits

- [Ardia](https://github.com/ardia-browser/ardia), GPL-3.0
- [pkgforge-dev/TEMPLATE-AppImage](https://github.com/pkgforge-dev/TEMPLATE-AppImage)
  and [Anylinux-AppImages](https://github.com/pkgforge-dev/Anylinux-AppImages)
