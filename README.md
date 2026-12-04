# FastLinux

A custom Arch Linux distribution based on Arch Linux, currently built with GNOME.

FastLinux is an experimental x86_64 Linux distribution based on Arch Linux.

## Planned defaults

- **Base:** Arch Linux
- **Desktop:** GNOME (current build profile; KDE Plasma selection is planned)
- **Display manager:** GDM
- **Installer:** Calamares (planned; not yet integrated)
- **Architecture:** x86_64
- **ISO tooling:** archiso

## Status

Early development. The profile contains BIOS (Syslinux) and UEFI (systemd-boot) bootloader configurations, the required Archiso initramfs package, Fastfetch with a yellow lightning logo, and automatic GDM, NetworkManager and switcheroo-control service setup. Feral GameMode is included for on-demand game performance optimisations. After these changes, rebuild the ISO; the new image still needs UEFI/BIOS and live-session testing. Calamares is not included; see [the installer status](docs/CALAMARES_STATUS.md).

## Build locally

On an up-to-date Arch Linux system:

```bash
sudo pacman -S --needed archiso git
git clone https://github.com/Dai56764/FastLinux.git
cd FastLinux
sudo bash scripts/build-iso.sh
```

The build script prepares the live systemd service links and then runs `mkarchiso`. The generated ISO is placed in `out/`. Each build receives a unique UTC timestamp in its filename, so previous ISO images are preserved. The temporary build directory is removed after a successful build. Test it in a disposable virtual machine before considering any real-hardware use.

## Project layout

- `archiso/profile/`: archiso profile, bootloader configuration, and live-system package list
- `scripts/`: profile preparation and local build helpers
- `docs/`: project and installer status notes
- `.github/workflows/`: repository validation

## Roadmap

1. Build the ISO on an Arch Linux host.
2. Boot-test UEFI and BIOS modes in a virtual machine.
3. Test the GNOME live session, Fastfetch branding, networking and hybrid-GPU menu.
4. Add a supported KDE Plasma build/installer choice and validate both desktop variants.
5. Integrate and validate Calamares with a FastLinux-specific configuration.
6. Add release automation.

## Important

FastLinux is experimental. Do not install it on a machine containing important data. Back up files before testing any operating-system installer.
