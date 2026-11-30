#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
# Packs the three program archives of a release that the OCI packages on ghcr.io carry (release.yml, packages and
# packages-dry-run). Each archive holds the program and LICENSE, one archive layer per package.
#
#   scripts/release-packages.sh <binaries-dir> <out-dir> <licence-file>
#
# <binaries-dir> holds one directory per build artifact: package-x86_64-unknown-linux-gnu/loot-rs,
# package-x86_64-pc-windows-msvc/loot-rs.exe and package-universal-apple-darwin/loot-rs-universal-apple-darwin.tar.gz
# (the macOS archive is packed on macOS by the macos-asset job and passed through unchanged).
set -euo pipefail

if [[ $# -ne 3 ]]; then
  echo "usage: $0 <binaries-dir> <out-dir> <licence-file>" >&2
  exit 2
fi

bins="$1"
out="$2"
licence="$3"
mkdir -p "$out"
out="$(cd "$out" && pwd)"
licence="$(cd "$(dirname "$licence")" && pwd)/$(basename "$licence")"
stage="$(mktemp -d)"
chmod 0755 "$stage"
trap 'rm -rf "$stage"' EXIT

# Linux: the binary and the licence, as the release asset of this name has always carried them.
linux="$out/loot-rs-x86_64-unknown-linux-gnu.tar.gz"
install -m 0755 "$bins/package-x86_64-unknown-linux-gnu/loot-rs" "$stage/loot-rs"
cp "$licence" "$stage/LICENSE"
tar -czf "$linux" -C "$stage" .
rm -f "$stage/loot-rs" "$stage/LICENSE"
tar -tzf "$linux" >/dev/null

# Windows: the executable and the licence in one zip.
windows="$out/loot-rs-x86_64-pc-windows-msvc.zip"
cp "$bins/package-x86_64-pc-windows-msvc/loot-rs.exe" "$stage/loot-rs.exe"
cp "$licence" "$stage/LICENSE"
(cd "$stage" && zip -q -r "$windows" loot-rs.exe LICENSE)
rm -f "$stage/loot-rs.exe" "$stage/LICENSE"
unzip -tq "$windows" >/dev/null

# macOS: the universal archive that macos-asset built and checked, unchanged.
macos="$out/loot-rs-universal-apple-darwin.tar.gz"
cp "$bins/package-universal-apple-darwin/loot-rs-universal-apple-darwin.tar.gz" "$macos"
tar -tzf "$macos" >/dev/null

ls -l "$out"
