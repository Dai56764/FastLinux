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

Early development. The initial archiso profile is a starting point for building a live ISO. It has not yet been validated on physical hardware and is not a production installer.

## Build locally

On an up-to-date Arch Linux system:

```bash
sudo pacman -S --needed archiso git
git clone https://github.com/Dai56764/FastLinux.git
cd FastLinux
sudo bash scripts/build-iso.sh
```

The generated ISO is placed in `out/`. Test it in a virtual machine before using it on real hardware.

## Project layout

- `archiso/profile/`: archiso profile and live-system package list
- `scripts/`: local build helper
- `.github/workflows/`: repository validation

## Roadmap

1. Build and boot the GNOME live ISO.
2. Configure and test the live session, networking, and GDM.
3. Integrate and test Calamares.
4. Add project branding, documentation, and release automation.

## Important

FastLinux is experimental. Do not install it on a machine containing important data. Back up files before testing any operating-system installer.
