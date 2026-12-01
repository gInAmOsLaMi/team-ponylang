#!/usr/bin/env bash
set -euo pipefail

root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
test -f "$root/.toolchain/PONY_VERSION"
version=$(cat "$root/.toolchain/PONY_VERSION")
test "$version" = '0.78.2-a94e6eae4'
test "$(uname -m)" = 'x86_64'

mkdir -p "$root/dist"
archive="$root/dist/teamginamos-toolchain-$version-x86_64.tar.gz"
tmp="$archive.tmp"
trap 'rm -f -- "$tmp"' EXIT
tar -C "$root" -czf "$tmp" .toolchain
mv -f -- "$tmp" "$archive"
(
  cd "$root/dist"
  sha256sum "$(basename "$archive")" > "$(basename "$archive").sha256"
)
trap - EXIT
ls -lh "$archive" "$archive.sha256"
