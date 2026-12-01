#!/usr/bin/env bash
set -euo pipefail

source_root=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
target_root=$source_root
register_mcp=false
skip_sources=false
skip_system_deps=false

usage() {
  cat <<'EOF'
Usage: ./install-team-ponylang.sh [options]

Install Team PonyLang, its source checkouts, and native dependencies.

--prefix PATH       Install into a new or empty directory instead of this bundle.
--skip-sources      Do not clone missing source repositories.
--skip-system-deps  Do not install native operating-system packages.
--register-mcp      Register pony-dev globally with the OpenCode CLI.
-h, --help          Show this help.
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --prefix)
      [ "$#" -ge 2 ] || { printf '--prefix requires a path\n' >&2; exit 2; }
      target_root=$2
      shift 2
      ;;
    --skip-sources)
      skip_sources=true
      shift
      ;;
    --skip-system-deps)
      skip_system_deps=true
      shift
      ;;
    --register-mcp)
      register_mcp=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'Unknown option: %s\n' "$1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if [ "$(uname -s)" != "Linux" ]; then
  printf 'Team PonyLang installation requires Linux.\n' >&2
  exit 1
fi
if [ "$(uname -m)" != "x86_64" ]; then
  printf 'The packaged toolchain requires x86-64 Linux; another architecture needs a separately verified archive.\n' >&2
  exit 1
fi

for command_name in bash git python3 opencode tar sha256sum; do
  if ! command -v "$command_name" >/dev/null 2>&1; then
    printf 'Required command not found: %s\n' "$command_name" >&2
    exit 1
  fi
done

if [ "$target_root" != "$source_root" ]; then
  if [ -e "$target_root" ] && [ ! -d "$target_root" ]; then
    printf 'Installation prefix is not a directory: %s\n' "$target_root" >&2
    exit 1
  fi
  if [ -d "$target_root" ] && [ -n "$(ls -A "$target_root")" ]; then
    printf 'Installation prefix must be new or empty: %s\n' "$target_root" >&2
    exit 1
  fi
  mkdir -p "$target_root"
  for source_item in "$source_root"/* "$source_root"/.[!.]*; do
    [ -e "$source_item" ] || continue
    [ "$(basename "$source_item")" = "temp" ] && continue
    cp -a --reflink=auto "$source_item" "$target_root/"
  done
fi

export TEAM_PONYLANG_ROOT="$target_root"
export PATH="$target_root/tools/test-confirmation/.toolchain/bin:$target_root/tools/bin:$PATH"
mkdir -p "$target_root/temp" "$target_root/tools/bin"

cat > "$target_root/team-ponylang" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
export TEAM_PONYLANG_ROOT="$script_dir"
export PATH="$script_dir/tools/test-confirmation/.toolchain/bin:$script_dir/tools/bin:$PATH"
exec opencode "$@"
EOF

chmod +x \
  "$target_root/team-ponylang" \
  "$target_root/tools/check-environment.sh" \
  "$target_root/tools/check-pony-dependencies.sh" \
  "$target_root/tools/check-counterfactual.sh" \
  "$target_root/tools/ensure-pony-sources.sh" \
  "$target_root/tools/pony_dev_mcp.py"

run_as_root() {
  if [ "$(id -u)" -eq 0 ]; then
    "$@"
  elif command -v sudo >/dev/null 2>&1 && sudo -n true 2>/dev/null; then
    sudo -n "$@"
  elif command -v pkexec >/dev/null 2>&1; then
    pkexec "$@"
  else
    printf 'Root privileges are required for native packages. Authenticate with sudo -v and rerun, or use --skip-system-deps.\n' >&2
    exit 1
  fi
}

install_native_dependencies() {
  if command -v apt-get >/dev/null 2>&1; then
    run_as_root apt-get update
    run_as_root env DEBIAN_FRONTEND=noninteractive apt-get install -y \
      clang make libatomic1 libssl-dev zlib1g-dev python3 git curl ca-certificates nodejs npm
  elif command -v dnf >/dev/null 2>&1; then
    run_as_root dnf install -y \
      clang gcc libatomic make openssl-devel zlib-devel python3 git curl ca-certificates nodejs npm
  elif command -v pacman >/dev/null 2>&1; then
    run_as_root pacman -S --needed --noconfirm \
      clang gcc libatomic make openssl zlib python git curl ca-certificates nodejs npm
  elif command -v zypper >/dev/null 2>&1; then
    run_as_root zypper --non-interactive install --no-recommends \
      clang gcc libatomic1 make libopenssl-devel zlib-devel python3 git curl ca-certificates nodejs npm
  elif command -v apk >/dev/null 2>&1; then
    run_as_root apk add \
      clang gcc libatomic make openssl-dev zlib-dev python3 git curl ca-certificates nodejs npm
  else
    printf 'Unsupported package manager. Install native dependencies using docs/NATIVE-DEPS.md, then rerun with --skip-system-deps.\n' >&2
    exit 1
  fi
}

if [ "$skip_system_deps" = false ]; then
  if "$target_root/tools/check-pony-dependencies.sh" | grep '^MISSING' >/dev/null; then
    install_native_dependencies
  fi
fi

if [ "$skip_sources" = false ]; then
  "$target_root/tools/ensure-pony-sources.sh"
fi

"$target_root/tools/check-environment.sh"
"$target_root/tools/check-pony-dependencies.sh"

if [ "$register_mcp" = true ]; then
  opencode mcp add pony-dev --global -- python3 "$target_root/tools/pony_dev_mcp.py"
  opencode mcp list
fi

printf '\nTeam PonyLang is installed at: %s\n' "$target_root"
printf 'Start OpenCode with: %s/team-ponylang\n' "$target_root"
printf 'Run smoke and counterfactual checks with: make -C %s smoke-test counterfactual\n' "$target_root"
if [ "$register_mcp" = false ]; then
  printf 'No global MCP registration was changed.\n'
fi
