#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"
if [[ ${EUID:-$(id -u)} -ne 0 ]]; then echo "Run as root: sudo bash ./build.sh" >&2; exit 1; fi
required=(lb debootstrap xorriso mksquashfs grub-mkrescue)
missing=(); for cmd in "${required[@]}"; do command -v "$cmd" >/dev/null 2>&1 || missing+=("$cmd"); done
if (( ${#missing[@]} )); then printf 'Missing tools: %s\n' "${missing[*]}" >&2; exit 2; fi
[[ "$(dpkg --print-architecture)" == amd64 ]] || { echo 'amd64 host required'; exit 3; }
export DEBIAN_FRONTEND=noninteractive
export SOURCE_DATE_EPOCH="${SOURCE_DATE_EPOCH:-1796169600}"
sh ./auto/config
lb build
mkdir -p dist
mapfile -t images < <(find . -maxdepth 2 -type f -name '*.iso' -not -path './dist/*' -print | sort)
(( ${#images[@]} )) || { echo 'No ISO generated'; exit 4; }
cp -f "${images[0]}" dist/nebula-lite-0.1.0-amd64.iso
sha256sum dist/nebula-lite-0.1.0-amd64.iso | tee dist/SHA256SUMS
