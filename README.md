<h1><p align="center">
  <img src="./assets/ardia.png" alt="Ardia Logo" width="128">
  <img src="./assets/appimage.png" alt="AppImage Logo" width="128">
  <br>Ardia AppImage<br>
  <img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT">
  <img src="https://github.com/psadi/ardia-appimage/actions/workflows/appimage.yml/badge.svg" alt="Build Status">
  <img src="https://img.shields.io/github/v/release/psadi/ardia-appimage" alt="GitHub Release">
  <img src="https://img.shields.io/github/release-date/psadi/ardia-appimage" alt="GitHub Release Date">
  <img src="https://img.shields.io/github/downloads/psadi/ardia-appimage/total" alt="GitHub Downloads (all assets, all releases)">
  <img src="https://img.shields.io/github/downloads/psadi/ardia-appimage/latest/total" alt="GitHub Downloads (all assets, latest release)">
</p></h1>

This repository provides build scripts to create a Universal AppImage for [Ardia](https://ardia.dev/). This unofficial build offers an executable AppImage compatible with any Linux distribution (including musl-based ones).

**Ardia Source Code:** [Click Here](https://github.com/ardia-browser/ardia)

**Ardia Website:** [Click Here](https://ardia.dev/)

## 🚀 Quick Start

1. Download the latest AppImage from the [releases](https://github.com/psadi/ardia-appimage/releases) section.
2. Follow the installation instructions below to run the AppImage.

## 📦 Builds

1. Ardia AppImages are available for both **x86_64** and **aarch64** systems.
2. Stable builds are repacked from upstream Ardia releases. The CI checks upstream every 6 hours and publishes a new release when a new version is available.
3. The AppImage is built with [quick-sharun](https://github.com/pkgforge-dev/Anylinux-AppImages/blob/main/useful-tools/quick-sharun.sh) and bundles glibc, GTK3, Qt6 (with theme plugins), NSS, GStreamer/PipeWire/PulseAudio pieces, and debloated Mesa/Vulkan drivers so it does not depend on host libraries.

## ⚙️ Installation

<details>
  <summary><b>Command Line (Manual)</b></summary>

Run the following commands in your terminal:

```bash
# Replace VERSION with the release you want (for example 0.2.53)
VERSION=0.2.53
ARCH=x86_64

# Download the latest AppImage package from releases
wget "https://github.com/psadi/ardia-appimage/releases/latest/download/Ardia-${VERSION}-anylinux-${ARCH}.AppImage"

# Make the AppImage executable
chmod +x "Ardia-${VERSION}-anylinux-${ARCH}.AppImage"

# Run the AppImage
"./Ardia-${VERSION}-anylinux-${ARCH}.AppImage"

# Optionally, add the AppImage to your PATH for easier access

# With sudo for system wide availability
sudo install "./Ardia-${VERSION}-anylinux-${ARCH}.AppImage" /usr/local/bin/ardia

# Without sudo, XDG base spec mandate
install "./Ardia-${VERSION}-anylinux-${ARCH}.AppImage" "$HOME/.local/bin/ardia"

# Now you can run Ardia from anywhere using the command:
ardia
```

</details>

<details>
  <summary><b>Command Line (Automatic)</b></summary>

Ardia AppImage can be managed through [**Soar**](https://github.com/pkgforge/soar) or [**AM**](https://github.com/ivan-hc/AM)/[**AppMan**](https://github.com/ivan-hc/AppMan) once it is listed in their package databases. These tools automate the installation process, configure the PATH, and integrate with your desktop environment when installing AppImages.

1. Using [**Soar**](https://github.com/pkgforge/soar)

   ```bash
   # Install
   soar install ardia

   # Upgrade
   soar update ardia

   # Uninstall
   soar remove ardia
   ```

1. Using [**AM**](https://github.com/ivan-hc/AM) or [**AppMan**](https://github.com/ivan-hc/AppMan) _(Choose one as appropriate)_

   ```bash
   # Install
   am -i ardia

   # Upgrade
   am -u ardia

   # Uninstall
   am -r ardia
   ```

> **🛈 NOTE**
> If Ardia is not yet available in your manager's database, add the release URL manually or use the manual installation instructions above.

_Note: Ensure you have the necessary permissions to run these commands. For more detailed usage, refer to the documentation of each tool._

</details>

<details>
  <summary><b>Graphical (Manual)</b></summary>

1. Download the latest AppImage package from the [releases](https://github.com/psadi/ardia-appimage/releases) section.
2. Locate the downloaded file in your file explorer (e.g., Nautilus, Thunar, PCManFM).
3. Right-click the downloaded file and select **Properties**.
4. Navigate to the **Permissions** tab and check the box that says **Allow executing file as program/Executable as Program**.
5. Close the properties window and double-click the AppImage file to run it.

</details>

<details>
  <summary><b>Graphical (Automatic)</b></summary>

Ardia AppImage can easily be managed using graphical tools such as [AppManager](https://github.com/kem-a/AppManager) and [Gear Lever](https://github.com/mijorus/gearlever).

1. **Using [AppManager](https://github.com/kem-a/AppManager)**
   - Download the latest AppImage package from the [releases](https://github.com/psadi/ardia-appimage/releases) section.
   - Simply drag and drop the files from your file manager into the AppManager application.
   - Follow the on-screen instructions to configure the setup as a one-time installation process.

2. **Using [Gear Lever](https://github.com/mijorus/gearlever)**
   - Download the latest AppImage package from the [releases](https://github.com/psadi/ardia-appimage/releases) section.
   - Simply drag and drop the files from your file manager into the Gear Lever application.
   - Follow the on-screen instructions to configure the setup as a one-time installation process.

> **🛈 NOTE**
> Ensure the necessary prerequisites are satisfied for these applications. For more detailed usage, refer to the documentation of each tool.

> **🛈 NOTE**
> Gear Lever does not support delta updates with zsync and you may need to give it the URL to update manually.

> **🛈 NOTE**
> Gear Lever does not have official AppImage releases. You can use [this one](https://github.com/pkgforge-dev/Gear-Lever-AppImage) however.

</details>

## ⏫ Updating

Since AppImages are self-contained executables, there is no formal installation process beyond setting executable permissions.

<details>
  <summary><b>Update (Manual)</b></summary>

1. Download the latest AppImage package from the [releases](https://github.com/psadi/ardia-appimage/releases) section.
1. Follow the same steps as in the [Installation](#️-installation) section to make it executable and run it.

</details>

<details>
  <summary><b>Update (Automatic)</b></summary>

1. Use [AppImageUpdate](https://github.com/AppImageCommunity/AppImageUpdate) which reads the update information in the AppImage. This is a low level tool and uses zsync delta updates.
1. Use a higher level tool that uses AppImageUpdate, like [AppImageLauncher](https://github.com/TheAssassin/AppImageLauncher), [AM](https://github.com/ivan-hc/AM) or [appimaged](https://github.com/probonopd/go-appimage/blob/master/src/appimaged/README.md) daemon, these tools also automatically handle desktop integration.

> **🛈 NOTE**
> Updates are handled by pkgforge's zsync updater. The upstream Ardia in-app updater is inactive in this repack; use AppImageUpdate or download the new release from this repository instead.

</details>

## 🛠️ Troubleshooting

See [TROUBLESHOOTING.md](TROUBLESHOOTING.md) for known issues and fixes.

## 🤝 Contributing

Contributions & Bugfixes are welcome. If you like to contribute, please feel free to fork the repository and submit a pull request.

For any questions or discussions, please open an issue in the repository.

## 🙏 Credits

- [Ardia](https://github.com/ardia-browser/ardia) by the Ardia Browser project (GPL-3.0)
- [pkgforge-dev/TEMPLATE-AppImage](https://github.com/pkgforge-dev/TEMPLATE-AppImage) and [Anylinux-AppImages](https://github.com/pkgforge-dev/Anylinux-AppImages)
