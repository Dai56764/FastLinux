#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE_DIR="${ROOT_DIR}/archiso/profile"
WORK_ROOT="${ROOT_DIR}/work"
OUT_DIR="${ROOT_DIR}/out"

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run this script with sudo: sudo bash scripts/build-iso.sh" >&2
  exit 1
fi

if ! command -v mkarchiso >/dev/null 2>&1; then
  echo "mkarchiso was not found. Install archiso first: pacman -S --needed archiso" >&2
  exit 1
fi

# Use a unique build ID so repeated builds never overwrite an older ISO.
BUILD_ID="$(date -u +%Y%m%d-%H%M%S)-$$"
export FASTLINUX_BUILD_ID="${BUILD_ID}"
WORK_DIR="${WORK_ROOT}/build-${BUILD_ID}"

# Generate the systemd enablement links required by the live image.
bash "${ROOT_DIR}/scripts/prepare-profile.sh" "${PROFILE_DIR}"

mkdir -p "${WORK_ROOT}" "${OUT_DIR}"

echo "Building FastLinux version: ${FASTLINUX_BUILD_ID}"
echo "Temporary work directory: ${WORK_DIR}"
echo "Output directory: ${OUT_DIR}"

# -r removes this unique work directory after a successful build.
# Existing ISO files in out/ are never deleted.
mkarchiso -v -r -w "${WORK_DIR}" -o "${OUT_DIR}" "${PROFILE_DIR}"

echo "Build finished. Available ISO images:"
find "${OUT_DIR}" -maxdepth 1 -type f -name '*.iso' -printf '%f\n' | sort
