#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
root=${TEAM_PONYLANG_ROOT:-$(cd "$script_dir/.." && pwd)}
export TEAM_PONYLANG_ROOT="$root"
repo_root="$root/repo"
test_dir="$root/tools/test-confirmation"
version='0.78.2-a94e6eae4'
archive="$test_dir/dist/teamginamos-toolchain-$version-x86_64.tar.gz"
checksum="$archive.sha256"
mkdir -p "$repo_root" "$root/temp"

clone_if_missing() {
  local name=$1
  local url=$2
  local ref=$3
  local destination=$4
  if [ -d "$destination/.git" ]; then
    printf '%s: present; skipping\n' "$name"
    return
  fi
  if [ -e "$destination" ]; then
    printf '%s exists but is not a Git checkout; refusing to replace it\n' "$destination" >&2
    exit 1
  fi
  git clone --depth 1 --branch "$ref" "$url" "$destination"
}

if [ -f "$root/docs/source-repositories.tsv" ]; then
  while IFS=$'\t' read -r kind name url commit; do
    case "$kind" in
      repo) destination="$repo_root/$name" ;;
      coding-source) destination="$root/ponylang-coding-source/$name" ;;
      *) printf 'Unknown source kind in manifest: %s\n' "$kind" >&2; exit 1 ;;
    esac
    if [ -d "$destination/.git" ]; then
      continue
    fi
    if [ -e "$destination" ]; then
      printf '%s exists but is not a Git checkout; refusing to replace it\n' "$destination" >&2
      exit 1
    fi
    git clone --depth 1 "$url" "$destination"
    git -C "$destination" fetch --depth 1 origin "$commit"
    git -C "$destination" checkout --detach "$commit"
  done < <(tail -n +2 "$root/docs/source-repositories.tsv")
fi

if [ ! -d "$repo_root/opencode-egm/.git" ]; then
  clone_if_missing opencode-egm https://github.com/AzadKshitij/opencode-egm.git main "$repo_root/opencode-egm"
fi

if [ ! -f "$repo_root/opencode-egm/node_modules/@opencode/plugin/package.json" ]; then
  egm_package=$(find "$HOME/.cache/opencode/npm" -path '*/node_modules/opencode-egm/package.json' -print -quit)
  if [ -n "$egm_package" ]; then
    egm_dir=$(dirname "$egm_package")
    cache_root=$(dirname "$egm_dir")
    mkdir -p "$repo_root/opencode-egm/node_modules"
    cp -a "$cache_root/." "$repo_root/opencode-egm/node_modules/"
    rm -rf "$repo_root/opencode-egm/node_modules/opencode-egm"
  elif command -v npm >/dev/null 2>&1; then
    (cd "$repo_root/opencode-egm" && npm install --ignore-scripts)
  else
    printf 'EGM dependencies are missing. Install Node.js/npm and run npm install --ignore-scripts in %s/opencode-egm\n' "$repo_root" >&2
    exit 1
  fi
fi

if [ ! -d "$repo_root/material-web/.git" ]; then
  clone_if_missing material-web https://github.com/material-components/material-web.git main "$repo_root/material-web"
fi

if [ ! -f "$root/.opencode/skills/pony-ref/SKILL.md" ]; then
  if [ -d "$HOME/llm-skills/pony-ref" ]; then
    cp -a "$HOME/llm-skills/pony-"* "$root/.opencode/skills/"
  else
    clone_if_missing llm-skills https://github.com/ponylang/llm-skills.git main "$root/temp/llm-skills"
    cp -a "$root/temp/llm-skills/pony-"* "$root/.opencode/skills/"
  fi
fi

if [ ! -f "$archive" ] || [ ! -f "$checksum" ]; then
  printf 'Versioned toolchain archive or checksum is missing: %s\n' "$archive" >&2
  exit 1
fi
(
  cd "$(dirname "$archive")"
  sha256sum -c "$(basename "$checksum")"
)

if [ ! -f "$test_dir/.toolchain/PONY_VERSION" ]; then
  tar -xzf "$archive" -C "$test_dir"
fi
if [ "$(cat "$test_dir/.toolchain/PONY_VERSION")" != "$version" ]; then
  printf 'Unexpected extracted Pony version\n' >&2
  exit 1
fi

{
  printf '# Pony source manifest\n\n'
  printf 'Generated on %s. Existing checkouts are preserved; missing sources are cloned with depth 1.\n\n' "$(date -u +%F)"
  printf '| Source | Commit |\n|---|---|\n'
  for name in ponyc corral opencode-egm material-web; do
    printf '| %s | `%s` |\n' "$name" "$(git -C "$repo_root/$name" rev-parse HEAD)"
  done
  if [ -d "$HOME/llm-skills/.git" ]; then
    printf '| llm-skills | `%s` |\n' "$(git -C "$HOME/llm-skills" rev-parse HEAD)"
  fi
  printf '\n## Additional ecosystem checkouts\n\n'
  for source in "$root/ponylang-coding-source"/*; do
    if [ -d "$source/.git" ]; then
      printf -- '- `%s`: `%s`\n' "$(basename "$source")" "$(git -C "$source" rev-parse HEAD)"
    fi
  done
  printf '\nThese are reference checkouts, not proof of native dependencies or application test success.\n'
} > "$repo_root/MANIFEST.md"

printf 'Pony source and toolchain checks are ready at %s\n' "$root"
