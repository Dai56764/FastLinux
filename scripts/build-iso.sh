#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE_DIR="${ROOT_DIR}/archiso/profile"
WORK_DIR="${ROOT_DIR}/work"
OUT_DIR="${ROOT_DIR}/out"

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run this script with sudo: sudo bash scripts/build-iso.sh" >&2
  exit 1
fi

if ! command -v mkarchiso >/dev/null 2>&1; then
  echo "mkarchiso was not found. Install archiso first: pacman -S --needed archiso" >&2
  exit 1
fi

# Generate the systemd enablement links required by the live image.
bash "${ROOT_DIR}/scripts/prepare-profile.sh" "${PROFILE_DIR}"

mkdir -p "${WORK_DIR}" "${OUT_DIR}"
mkarchiso -v -w "${WORK_DIR}" -o "${OUT_DIR}" "${PROFILE_DIR}"

echo "Build finished. Check the ISO image in: ${OUT_DIR}"
