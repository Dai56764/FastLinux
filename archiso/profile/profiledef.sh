#!/usr/bin/env bash
# FastLinux archiso profile definition

iso_name="fastlinux"
iso_label="FASTLINUX_$(date +%Y%m)"
iso_publisher="FastLinux"
iso_application="FastLinux Live Environment"
iso_version="${FASTLINUX_BUILD_ID:-$(date +%Y.%m.%d)}"
install_dir="fastlinux"

buildmodes=('iso')
bootmodes=('bios.syslinux' 'uefi.systemd-boot')
arch=('x86_64')

pacman_conf="pacman.conf"
airootfs_image_type="squashfs"

file_permissions=()
