#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
root=${TEAM_PONYLANG_ROOT:-$(cd "$script_dir/.." && pwd)}
export TEAM_PONYLANG_ROOT="$root"
export PATH="$root/tools/test-confirmation/.toolchain/bin:$root/tools/bin:$PATH"
test_dir="$root/tools/test-confirmation"
version='0.78.2-a94e6eae4'
archive="$test_dir/dist/teamginamos-toolchain-$version-x86_64.tar.gz"
checksum="$archive.sha256"

for command_name in git python3 opencode tar; do
  command -v "$command_name" >/dev/null
done

for executable in \
  "$root/install-team-ponylang.sh" \
  "$root/team-ponylang" \
  "$root/tools/ensure-pony-sources.sh" \
  "$root/tools/check-pony-dependencies.sh" \
  "$root/tools/pony_dev_mcp.py"; do
  if [ ! -x "$executable" ]; then
    printf 'Required file is not executable: %s\n' "$executable" >&2
    exit 1
  fi
done

for path in \
  "$root/opencode.json" \
  "$root/.opencode/skills/pony-ref/SKILL.md" \
  "$root/.opencode/skills/team-ponylang/SKILL.md" \
  "$root/tools/pony_dev_mcp.py" \
  "$root/repo/opencode-egm/package.json" \
  "$root/repo/opencode-egm/node_modules/@opencode/plugin/package.json" \
  "$archive" \
  "$checksum"; do
  if [ ! -e "$path" ]; then
    printf 'Missing required path: %s\n' "$path" >&2
    exit 1
  fi
done

python3 - "$root/opencode.json" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as handle:
    config = json.load(handle)
assert config["plugins"][0]["package"] == "{env:TEAM_PONYLANG_ROOT}/repo/opencode-egm"
assert config["mcp"]["servers"]["pony-dev"]["type"] == "local"
assert config["mcp"]["servers"]["pony-dev"]["command"][-1] == "{env:TEAM_PONYLANG_ROOT}/tools/pony_dev_mcp.py"
assert config["skills"] == ["{env:TEAM_PONYLANG_ROOT}/.opencode/skills"]
assert config["experimental"]["subagent_depth"] == 2
assert "provider" not in config
assert "plugin" not in config
print("opencode.json: valid JSON with native V2 fields")
PY

"$root/team-ponylang" debug config | python3 -c '
import json
from pathlib import Path
import sys

root = Path(sys.argv[1])
sources = json.load(sys.stdin)
project = next(item for item in sources if item.get("path") == str(root / "opencode.json"))
config = project["info"]
assert config["skills"] == [str(root / ".opencode" / "skills")]
assert config["plugins"][0]["package"] == str(root / "repo" / "opencode-egm")
assert config["mcp"]["servers"]["pony-dev"]["command"][-1] == str(root / "tools" / "pony_dev_mcp.py")
print("Standalone launcher: skill, plugin, and MCP paths resolved")
' "$root"

python3 - "$root/tools/pony_dev_mcp.py" <<'PY'
import ast
import sys

with open(sys.argv[1], encoding="utf-8") as handle:
    ast.parse(handle.read(), filename=sys.argv[1])
print("pony_dev_mcp.py: valid Python syntax")
PY

python3 - "$root" <<'PY'
from pathlib import Path
import re
import sys

root = Path(sys.argv[1])
skills_root = root / ".opencode" / "skills"
required = {
    "team-ponylang": (),
    "pony-ref": (),
    "pony-skills": (),
    "web-research": (),
    "web-ui-ux": ("references/stack.md", "references/checklist.md", "assets/tokens.css"),
    "desktop-ui": ("references/frameworks.md", "references/platforms.md", "references/testing.md"),
    "google-material-ui": ("references/material-design.md", "references/ajax.md", "assets/ajax.js"),
    "icon-svg-design": ("references/svg.md",),
}
for name, supporting_files in required.items():
    skill_file = skills_root / name / "SKILL.md"
    assert skill_file.is_file(), skill_file
    for relative in supporting_files:
        assert (skill_file.parent / relative).is_file(), skill_file.parent / relative

skill_files = list(skills_root.glob("*/SKILL.md"))
for skill_file in skill_files:
    assert re.fullmatch(r"[a-z0-9]+(?:-[a-z0-9]+)*", skill_file.parent.name), skill_file
    text = skill_file.read_text(encoding="utf-8")
    assert text.startswith("---\n"), skill_file
    frontmatter = text.split("---", 2)[1]
    assert "name:" in frontmatter, skill_file
    assert "description:" in frontmatter, skill_file
    for relative in re.findall(r"`((?:references|assets)/[^`]+)`", text):
        assert (skill_file.parent / relative).is_file(), skill_file.parent / relative

print(f"Bundle skills discovered and validated: {len(skill_files)}")
PY

if command -v node >/dev/null 2>&1; then
  node --input-type=module --check < "$root/.opencode/skills/google-material-ui/assets/ajax.js"
  printf 'AJAX helper: valid JavaScript module syntax\n'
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

"$test_dir/.toolchain/bin/ponyc" --version
"$test_dir/.toolchain/bin/corral" version

if command -v docker >/dev/null 2>&1 && docker compose version >/dev/null 2>&1; then
  (cd "$test_dir" && docker compose config --quiet)
  printf 'Docker Compose config: valid\n'
else
  printf 'Docker Compose unavailable; container confirmation was not run\n'
fi

printf 'Bundle root: %s\n' "$root"
printf 'Structural checks passed. No independent project test suite was executed.\n'
