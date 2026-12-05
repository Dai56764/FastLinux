# Calamares integration status

Calamares is not yet included in the FastLinux ISO. The reviewed package recipe is tracked in [the package review](CALAMARES_PACKAGE_REVIEW.md).

## Current stage

- [x] Review a pinned Calamares 3.4.2 AUR package recipe.
- [x] Track the package recipe and upstream source checksum in this repository.
- [ ] Build and verify the package in a clean Arch build environment.
- [ ] Confirm the installed Calamares modules and their runtime dependencies.
- [ ] Implement a FastLinux-specific installation workflow.
- [ ] Add branding and the GNOME desktop launcher.
- [ ] Complete UEFI installation, reboot, and first-login tests in a disposable VM.

## Why the installer is not enabled yet

Calamares is a framework, not a ready-made Arch installer. Its configuration determines the ordered sequence of UI and installation jobs. The target filesystem deployment, bootloader setup, initramfs generation, users, locale, services, and package deployment must all agree.

The live ISO's root filesystem must not be copied wholesale to the target: it contains live-session configuration and a temporary live user. The installer needs a deliberate target-system deployment plan.

## Safety gate

Do not add a launch icon or enable installation until the full sequence is implemented and tested. Keep testing inside a disposable virtual machine with no personal data attached. Never select a host disk as an installation target during development.
