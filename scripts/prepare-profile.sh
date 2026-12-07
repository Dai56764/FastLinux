#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
PROFILE_DIR="${1:-${ROOT_DIR}/archiso/profile}"
SYSTEMD_DIR="${PROFILE_DIR}/airootfs/etc/systemd/system"

mkdir -p "${SYSTEMD_DIR}/multi-user.target.wants"

# Start NetworkManager in the live environment.
ln -sfn /usr/lib/systemd/system/NetworkManager.service \
  "${SYSTEMD_DIR}/multi-user.target.wants/NetworkManager.service"

# Enable switcheroo-control for hybrid-GPU application launching.
ln -sfn /usr/lib/systemd/system/switcheroo-control.service \
  "${SYSTEMD_DIR}/multi-user.target.wants/switcheroo-control.service"

# Enable Bluetooth support.
ln -sfn /usr/lib/systemd/system/bluetooth.service \
  "${SYSTEMD_DIR}/multi-user.target.wants/bluetooth.service"

# Compile system-wide GNOME favorites before GDM starts.
ln -sfn /usr/lib/systemd/system/fastlinux-dconf.service \
  "${SYSTEMD_DIR}/multi-user.target.wants/fastlinux-dconf.service"

# Use GDM as the system display manager.
ln -sfn /usr/lib/systemd/system/gdm.service \
  "${SYSTEMD_DIR}/display-manager.service"

# Boot into the graphical target so GDM is started.
ln -sfn /usr/lib/systemd/system/graphical.target \
  "${SYSTEMD_DIR}/default.target"

echo "Live profile prepared: NetworkManager, switcheroo-control and GDM enabled; graphical.target selected."
