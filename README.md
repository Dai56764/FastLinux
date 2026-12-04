# FastLinux

A custom Arch Linux distribution powered by GNOME.

FastLinux is an experimental x86_64 Linux distribution based on Arch Linux.

## Planned defaults

- **Base:** Arch Linux
- **Desktop:** GNOME
- **Display manager:** GDM
- **Installer:** Calamares (planned; not yet integrated)
- **Architecture:** x86_64
- **ISO tooling:** archiso

## Status

Early development. The profile now contains BIOS (Syslinux) and UEFI (systemd-boot) bootloader configurations, the required Archiso initramfs package, and automatic GDM/NetworkManager service setup. The ISO has not yet been built or boot-tested. Calamares is not included; see [the installer status](docs/CALAMARES_STATUS.md).

## Build locally

On an up-to-date Arch Linux system:

```bash
sudo pacman -S --needed archiso git
git clone https://github.com/Dai56764/FastLinux.git
cd FastLinux
sudo bash scripts/build-iso.sh
```

The build script prepares the live systemd service links and then runs `mkarchiso`. The generated ISO is placed in `out/`. Test it in a disposable virtual machine before considering any real-hardware use.

## Project layout

- `archiso/profile/`: archiso profile, bootloader configuration, and live-system package list
- `scripts/`: profile preparation and local build helpers
- `docs/`: project and installer status notes
- `.github/workflows/`: repository validation

## Roadmap

1. Build the ISO on an Arch Linux host.
2. Boot-test UEFI and BIOS modes in a virtual machine.
3. Test the GNOME live session and networking.
4. Integrate and validate Calamares with a FastLinux-specific configuration.
5. Add project branding and release automation.

## Important

FastLinux is experimental. Do not install it on a machine containing important data. Back up files before testing any operating-system installer.
