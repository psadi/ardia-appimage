# Troubleshooting

## Ardia can't start Chromium's sandbox

The AppImage cannot carry Chromium's setuid sandbox helper, so Ardia needs
unprivileged user namespaces to start. If they are disabled, Ardia exits with:

```
Ardia can't start Chromium's sandbox here: ...
```

**Fix:** enable unprivileged user namespaces for your user, or install
Ardia's `.deb` package which sets up the sandbox helper and its AppArmor
profile.

On distributions that restrict unprivileged user namespaces with AppArmor
(for example Ubuntu 24.04+):

```bash
sudo sysctl -w kernel.apparmor_restrict_unprivileged_userns=0
```

`fix-namespaces.hook` is included in the AppImage to help with restricted
user-namespace setups. As a last resort you can launch with `--no-sandbox`,
but the browser's sandbox will then be disabled.

## GPU or rendering problems

The AppImage bundles debloated Mesa OpenGL/Vulkan drivers. This build does not
include LLVM `llvmpipe` (software rendering), so Ardia needs a working GPU or
render node (`/dev/dri/renderD128`, etc.).

If the window does not appear, crashes, or fails to render:

- Make sure your user can access `/dev/dri` (for example, is in the `render`
  or `video` group).
- Try forcing a compositor backend explicitly:

```bash
ARDIA_OZONE_PLATFORM=wayland ./Ardia-*-anylinux-x86_64.AppImage
# or
ARDIA_OZONE_PLATFORM=x11 ./Ardia-*-anylinux-x86_64.AppImage
```

- On hybrid graphics systems, try setting the Vulkan device selection or
  running with the discrete GPU enabled.

## Updates in Ardia

Updates are provided through AppImage zsync metadata (`self-updater.hook` and
`*.AppImage.zsync`), so AppImageUpdate-compatible tools can update the
AppImage in place. The upstream Ardia in-app updater is inactive in this
repack; if your desktop notifies you about an Ardia update, download the new
AppImage from the [releases](https://github.com/psadi/ardia-appimage/releases)
page instead.

## "FUSE is not available" or mount errors

The AppImage uses pkgforge's `uruntime`, which falls back to a user-namespace
mount and then to extract-and-run when FUSE is unavailable. If mount problems
persist, run it explicitly in extract-and-run mode:

```bash
APPIMAGE_EXTRACT_AND_RUN=1 ./Ardia-*-anylinux-x86_64.AppImage
```

Note that extraction needs write access to `$TMPDIR` (usually `/tmp`).

## Command line options

The AppImage launcher passes arguments to Ardia. To launch without the
sandbox (not recommended), pass `--no-sandbox`. To use a specific data
directory, set `ARDIA_DATA_DIR=/path/to/data`.
