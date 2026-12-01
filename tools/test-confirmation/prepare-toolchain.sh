#!/usr/bin/env bash
set -euo pipefail

root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
src=${PONY_TOOLCHAIN_ROOT:-/usr/local/lib/pony/0.78.2-a94e6eae4}
corral=${CORRAL_BINARY:-/usr/local/bin/corral}
out="$root/.toolchain"

"$src/bin/ponyc" --version | grep -F '0.78.2-a94e6eae4' >/dev/null
test -x "$corral"
command -v strip >/dev/null

case "$out" in
  "$root/.toolchain") ;;
  *) printf 'Unexpected toolchain output path\n' >&2; exit 1 ;;
esac
rm -rf -- "$out"
mkdir -p "$out/bin" "$out/lib/native" "$out/lib"

cp -a "$src/bin/." "$out/bin/"
cp -a "$src/include" "$out/"
cp -a "$src/packages" "$out/"
cp -a "$src/lib/clang" "$out/lib/"
cp -a "$src/lib/native/." "$out/lib/native/"
rm -f -- "$out/lib/native/libponyc-standalone.a"
cp -a "$corral" "$out/bin/corral"
printf '%s\n' '0.78.2-a94e6eae4' > "$out/PONY_VERSION"

find "$out/bin" -type f -exec strip {} +
printf 'Prepared exact Pony toolchain in %s\n' "$out"
du -sh "$out"
