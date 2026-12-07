#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE_DIR="${ROOT_DIR}/archiso/profile"
WORK_ROOT="${ROOT_DIR}/work"
OUT_DIR="${ROOT_DIR}/out"
REPO_DIR="${ROOT_DIR}/repo"
CALAMARES_PACKAGE="${ROOT_DIR}/packages/calamares/calamares-3.4.2-2-x86_64.pkg.tar.zst"

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run this script with sudo: sudo bash scripts/build-iso.sh" >&2
  exit 1
fi

for cmd in mkarchiso repo-add; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "$cmd was not found. Install archiso and pacman-contrib/base-devel as appropriate." >&2
    exit 1
  fi
done

if [[ ! -f "$CALAMARES_PACKAGE" ]]; then
  echo "Calamares package not found: $CALAMARES_PACKAGE" >&2
  echo "Build it first as a regular user:" >&2
  echo "  cd \"$ROOT_DIR/packages/calamares\" && makepkg -s --cleanbuild" >&2
  exit 1
fi

BUILD_ID="$(date -u +%Y%m%d-%H%M%S)-$$"
export FASTLINUX_BUILD_ID="$BUILD_ID"

WORK_DIR="${WORK_ROOT}/build-${BUILD_ID}"
PACMAN_CONF="${WORK_ROOT}/pacman-${BUILD_ID}.conf"

mkdir -p "$WORK_ROOT" "$OUT_DIR" "$REPO_DIR"
trap 'rm -f "$PACMAN_CONF"' EXIT

# Put the package beside the repository database so Pacman can retrieve it.
install -m 0644 "$CALAMARES_PACKAGE" "${REPO_DIR}/"

# Refresh the local FastLinux repository from the package stored in repo/.
repo-add "${REPO_DIR}/fastlinux.db.tar.gz" "${REPO_DIR}/$(basename "$CALAMARES_PACKAGE")"

# Preserve the profile's official Arch repositories and add FastLinux locally.
cp "${PROFILE_DIR}/pacman.conf" "$PACMAN_CONF"

cat >> "$PACMAN_CONF" <<PACMAN_EOF

[fastlinux]
SigLevel = Optional
Server = file://${REPO_DIR}
PACMAN_EOF

# Generate systemd enablement links for the live environment.
bash "${ROOT_DIR}/scripts/prepare-profile.sh" "$PROFILE_DIR"

echo "Building FastLinux version: ${FASTLINUX_BUILD_ID}"
echo "Temporary work directory: ${WORK_DIR}"
echo "Output directory: ${OUT_DIR}"
echo "Using local repository: ${REPO_DIR}"

# Keep previous ISO files; remove only this build's work directory on success.
mkarchiso -v -r -C "$PACMAN_CONF" -w "$WORK_DIR" -o "$OUT_DIR" "$PROFILE_DIR"

echo "Build finished. Available ISO images:"
find "$OUT_DIR" -maxdepth 1 -type f -name '*.iso' -printf '%f\n' | sort
