# Calamares package review

## Reviewed source

- Package: `calamares`
- Version: `3.4.2-2`
- Packaging source: Arch User Repository, read-only mirror branch `calamares` in `archlinux/aur`
- Upstream source: https://codeberg.org/Calamares/calamares
- Upstream release archive is pinned by SHA-256 in [PKGBUILD](../packages/calamares/PKGBUILD).

The PKGBUILD was reviewed before being copied into this repository. It builds the Qt 6 variant with CMake/Ninja and skips modules that are not required for the initial installer scope.

## Important status

This is packaging groundwork only. Calamares is not yet added to the ISO package list, and no desktop launcher is installed yet. A package existing does not mean FastLinux has a working installation workflow.

AUR packaging is community-maintained and is not part of Arch Linux's official repositories. Review package changes before updating this file or building it. The upstream Calamares project recommends keeping distribution configuration separate from the installer framework and placing it under `/etc/calamares`.

## Remaining integration work

1. Build the package on a clean Arch build environment and verify the resulting package.
2. Identify and validate the install modules available in the built package.
3. Design the target filesystem deployment method. The live ISO image must not simply be copied wholesale to the target.
4. Configure locale, keyboard, users, fstab, initramfs, services, and bootloader for the installed system.
5. Add FastLinux branding and a GNOME desktop launcher only after the installation sequence is complete.
6. Test UEFI installation, reboot, first login, and failure handling in a disposable VM before enabling the installer in release images.
