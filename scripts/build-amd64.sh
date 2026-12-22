#!/usr/bin/env bash
set -euo pipefail

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
cd "${ROOT}"

if [[ "$(dpkg --print-architecture)" != amd64 ]]; then
  echo "Build must run on an AMD64 Debian host." >&2
  exit 1
fi
if [[ "$(id -u)" -ne 0 ]]; then
  echo "Run as root: sudo ./scripts/build-amd64.sh" >&2
  exit 1
fi

# Run the checked-in live-build configuration explicitly; GitHub's file API
# does not preserve executable bits on newly created files.
bash auto/config
chmod 0755 config/hooks/normal/0100-install-carbonyl.hook.chroot config/hooks/normal/0200-enable-serial-console.hook.chroot

lb build 2>&1 | tee build.log

mkdir -p dist
ISO="$(find . -maxdepth 1 -type f -name '*.iso' -print -quit)"
if [[ -z "${ISO}" ]]; then
  echo "live-build completed but no ISO was produced." >&2
  exit 1
fi
cp "${ISO}" dist/minimal-debian-amd64.iso
sha256sum dist/minimal-debian-amd64.iso > dist/SHA256SUMS
