#!/usr/bin/env bash
set -euo pipefail

printf 'Pony dependency report (detection only; no packages are changed by this report)\n'

for command_name in clang make git python3 node npm docker tar gzip sha256sum; do
  if command -v "$command_name" >/dev/null 2>&1; then
    printf 'FOUND command: %s\n' "$command_name"
  else
    printf 'MISSING command: %s\n' "$command_name"
  fi
done

if command -v docker >/dev/null 2>&1; then
  if docker compose version >/dev/null 2>&1; then
    printf 'FOUND: Docker Compose\n'
  else
    printf 'MISSING: Docker Compose\n'
  fi
fi

if command -v pkg-config >/dev/null 2>&1; then
  for module in openssl zlib; do
    if pkg-config --exists "$module"; then
      printf 'FOUND pkg-config: %s\n' "$module"
    else
      printf 'MISSING pkg-config: %s\n' "$module"
    fi
  done
else
  printf 'MISSING command: pkg-config\n'
fi

printf 'Compiler and library checks do not prove that an independent project works. Use the exact packaged toolchain for verification.\n'
