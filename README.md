# Team PonyLang

Team PonyLang is a relocatable OpenCode workspace for Pony development. It combines the Pony skill catalog, EGM design review and resolution, bounded delegation, an exact checked-in compiler toolchain, and a Pony MCP server. Project source stays outside the bundle.

## Requirements

- Linux on x86-64 for the packaged compiler archive
- Bash, Git, Python 3, and OpenCode V2
- Clang, Make, OpenSSL, and zlib development files for native builds
- Node.js/npm only when EGM dependencies cannot be reused from an existing cache
- Docker with Compose v2 only when container confirmation is requested

The packaged archive contains Pony `0.78.2-a94e6eae4`, Corral 0.9.2, and Pony development tools. Another CPU architecture needs a separately built and verified toolchain; do not substitute an old nightly image.

## Install

```sh
./install-team-ponylang.sh
```

For a new or empty installation prefix:

```sh
./install-team-ponylang.sh --prefix /path/to/team-ponylang
```

The default installer also installs native build dependencies through `apt`, `dnf`, `pacman`, `zypper`, or `apk`. Use `--skip-system-deps` to leave the host unchanged and `--skip-sources` to avoid cloning missing repositories.

Start OpenCode through the launcher so all paths resolve relative to the installation. The launcher uses an isolated OpenCode server so the background service does not discard the bundle-root environment variable:

```sh
./team-ponylang
```

## Validate

```sh
make check
make check-pony-deps
make smoke-test
make protocol-check
```

`make check` validates configuration, source inventory, archive checksums, and compiler versions. `make check-pony-deps` reports native dependencies without changing packages. `make smoke-test` compiles and runs a small Pony test. `make protocol-check` checks MCP initialization and tool discovery.

## Included

- `pony-skills`, `pony-ref`, and the other Pony workflow skills
- Local EGM source and dependencies
- `pony-dev` MCP with filesystem, shell, web, environment, Pony typecheck, lint, and test tools
- Exact compiler and Corral binaries in `tools/test-confirmation/dist`
- A Fedora 45 test-confirmation image for reproducible checks when Docker is available
- Relocatable installer, launcher, process documents, and assignment logs
- `web-research` for saving cited research under `research/`
- [`web-ui-ux`](.opencode/skills/web-ui-ux/SKILL.md) for Pony-backed websites and browser applications
- [`desktop-ui`](.opencode/skills/desktop-ui/SKILL.md) for verified Pony native, FFI, WebView, and browser-based desktop architectures
- [`google-material-ui`](.opencode/skills/google-material-ui/SKILL.md) for Material Design 3, with an [AJAX helper](.opencode/skills/google-material-ui/assets/ajax.js) and [AJAX guidance](.opencode/skills/google-material-ui/references/ajax.md)
- [`icon-svg-design`](.opencode/skills/icon-svg-design/SKILL.md) for accessible icons and SVG assets
- `ponylang-coding-source` for local Pony API and ecosystem reference sources

Read `PROCESS.md` before development and `TEAMPONYLANG.md` for team assignments. See `docs/INSTALL.md`, `docs/NATIVE-DEPS.md`, and `docs/STATUS.md` for current requirements and verified results.

## Acknowledgments

See [ACKNOWLEDGMENTS.md](ACKNOWLEDGMENTS.md) for the upstream projects and their sources.

## Author

**Albert L. Delima aka gInAmOs LaMi** — Project maintainer.

## Boundaries

Temporary artifacts belong in `$TEAM_PONYLANG_ROOT/temp`, never `/tmp`. Credentials, project databases, and generated project artifacts do not belong in the bundle. Do not run global MCP registration or change global OpenCode configuration unless requested. The bundle does not claim that an independent Pony project passed its tests.
