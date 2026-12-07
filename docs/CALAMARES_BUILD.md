# Building FastLinux with Calamares

FastLinux uses a locally built Calamares package so the ISO build does not depend on an AUR helper or an external binary repository.

## 1. Build the Calamares package

Run this as a regular user, not as root:

```bash
cd packages/calamares
makepkg -s --cleanbuild
```

The expected package is:

```
packages/calamares/calamares-3.4.2-2-x86_64.pkg.tar.zst
```

The package archive and its build directory are local build artifacts and are intentionally not committed to Git.

## 2. Build the ISO

From the repository root:

```bash
sudo bash scripts/build-iso.sh
```

The build script updates the local `repo/` repository with the Calamares package, creates a temporary Pacman configuration that includes the official Arch repositories and the local FastLinux repository, and passes that configuration to `mkarchiso` with `-C`.

Previous ISO files in `out/` are not deleted. The script uses a unique work directory for each build.

## Important status note

Including the Calamares package in the Live ISO does not yet make the distribution installer ready. FastLinux still needs a reviewed Calamares configuration, module settings, branding, and end-to-end installation testing in a disposable virtual machine before the installer should be considered usable.
