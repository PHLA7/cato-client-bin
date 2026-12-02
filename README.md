# cato-client-bin

Arch Linux package for the [Cato Networks](https://www.catonetworks.com/) Linux VPN client (`cato-sdp`, GUI and CLI). It repackages the official `.deb` published by Cato. Current version: **6.0.1.9678**.

This is a fork of the AUR package `cato-client-bin`, hosted on GitHub because AUR account registration is currently closed. The package is **not** in the AUR, so an AUR helper must be pointed at this repository.

## Install

Choose one of the install options below, then continue to the Post-install section to enable the services.

### Option 1: paru

AUR helpers cannot install from an arbitrary Git URL by name, so clone first and build from the directory:

```
git clone https://github.com/PHLA7/cato-client-bin.git
cd cato-client-bin
paru -Bi .        # paru: build and install from the local PKGBUILD
```

### Option 2: yay

```
git clone https://github.com/PHLA7/cato-client-bin.git
cd cato-client-bin
yay -Bi .         # yay: build and install from the local PKGBUILD
```

### Option 3: plain makepkg (no helper)

```
git clone https://github.com/PHLA7/cato-client-bin.git
cd cato-client-bin
makepkg -si
```

Pacman installs the dependencies (GTK3, `libayatana-appindicator`, and others) automatically.

## Post-install

```
sudo systemctl enable --now cato-client.service cato-dem.service
cato-sdp          # CLI, or launch the "Cato SDP" desktop app
```

Verify the version: `cato-sdp version`.

## Updating

```
cd cato-client-bin
git pull
paru -Bi .        # or: yay -Bi .  /  makepkg -si
sudo systemctl restart cato-client.service cato-dem.service
```

Restart the "Cato SDP" tray app too if it is running.

## Notes

- The Cato root CA is registered through p11-kit (`/usr/share/ca-certificates/trust-source/anchors/`).
- `cato-sdp-ui` is installed setuid root; the launcher requires it.
- Linux DEM (`cato-demd`) needs the account property `vpn_client_dem_linux_enable`, which Cato Support enables per tenant. Without it, `cato-dem.service` runs but DEM stays off.
- Binaries are proprietary Cato software, downloaded from `clients.catonetworks.com` at build time. The checksum in `PKGBUILD` is verified by `makepkg`.

## AI Disclaimer

AI was used to update the PKGBUILD so that it repackages the new files added in the `.deb`. The PKGBUILD is about 55 lines long, and you should audit it before installing. The package itself is simple: Cato delivers proprietary binaries in its `.deb`, so the PKGBUILD only downloads the specified version from Cato's servers, declares the dependencies, moves files and folders into place, sets permissions and installs the services.
