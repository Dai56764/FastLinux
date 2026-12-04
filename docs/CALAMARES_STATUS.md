# Calamares integration status

Calamares is not yet included in the FastLinux ISO.

## Why it is not enabled yet

- The Calamares configuration is distribution-specific; installing the framework alone does not produce a working installer.
- The package must be sourced and maintained deliberately. AUR packages are community-maintained build recipes and are not part of the official Arch repositories.
- The installer must have a tested target filesystem layout, bootloader configuration, package deployment method, and branding before it can safely be offered.

## Integration gate

Do not add a Calamares launch icon or enable installation until all of these are implemented and tested in a disposable virtual machine:

1. A reviewed and reproducible Calamares package source.
2. FastLinux-specific `settings.conf`, branding, and module configuration.
3. A working install target and package deployment plan.
4. UEFI bootloader installation and a documented BIOS support decision.
5. A complete install, reboot, and first-login test in a virtual machine.

The current ISO profile is a live desktop prototype, not an installer image. Back up important data and do not test an unvalidated installer on a machine containing personal files.
