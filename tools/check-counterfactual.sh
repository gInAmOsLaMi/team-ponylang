#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
root=${TEAM_PONYLANG_ROOT:-$(cd "$script_dir/.." && pwd)}
work="$root/temp/counterfactual"
build="$work/build"
compiler="$root/tools/test-confirmation/.toolchain/bin/ponyc"

rm -rf "$work"
mkdir -p "$build"
cp -a "$root/examples/teamcheck" "$work/"
sed -i 's/assert_eq\[USize\](2, 1 + 1)/assert_eq[USize](3, 1 + 1)/' "$work/teamcheck/main.pony"
"$compiler" -o "$build" -b teamcheck "$work/teamcheck"
if "$build/teamcheck" --sequential; then
  printf 'Counterfactual unexpectedly passed\n' >&2
  exit 1
else
  printf 'Counterfactual failed as expected\n'
fi

cp -a "$root/examples/teamcheck/main.pony" "$work/teamcheck/main.pony"
"$compiler" -o "$build" -b teamcheck "$work/teamcheck"
"$build/teamcheck" --sequential
printf 'Restored smoke test passed\n'
