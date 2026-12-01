# Team PonyLang status

## Publication

- Repository: https://github.com/gInAmOsLaMi/team-ponylang
- Author: **Albert L. Delima aka gInAmOs LaMi**
- License: **BSD-2-Clause**
- Published commit: `0271178` on `main`
- The compatible compiler archive is tracked with Git LFS.
- `ACKNOWLEDGMENTS.md` lists 44 upstream projects and their license/attribution boundary.

## Bundle created and verified

Team PonyLang was created on 2026-12-01 at the relocatable path selected by the installer. The launcher sets `TEAM_PONYLANG_ROOT` to its own directory, and no user home directory is embedded in the bundle configuration.

## Source inventory

- `repo/ponyc` and `ponylang-coding-source/ponyc`: official `ponylang/ponyc` at commit `a94e6eae498bfc8245fa680fa248cde761be1e0f`, version 0.78.2.
- `repo/corral` and `ponylang-coding-source/corral`: official `ponylang/corral` at commit `24331edaf9cbbfb7a4dd61836d67261022eab2fa`, version 0.9.2.
- `ponylang-coding-source` contains 29 additional ecosystem checkouts. Existing sources are preserved; no duplicate downloads were needed.
- Pony skills were copied from the official `ponylang/llm-skills` checkout at commit `14fe449e2d85481873b4d156067207820e0ea209`.
- EGM 0.1.3 and its dependency tree were copied from the existing Team Golang source.
- The original archive required glibc 2.44 and could not run on this host's glibc 2.41. It was rebuilt from the installed compatible Pony toolchain with the identical compiler commit. The previous archive is preserved in `dist/backup-previous`.
- The rebuilt archive contains Pony, Corral, pony-lint, pony-lsp, pony-doc, pony-dep, pony-mutate, pony-agent-server, and ponylink.

## Verified

- `make check` passed: JSON and Python syntax, 24 bundle skills, EGM dependency tree, archive checksum, compiler 0.78.2-a94e6eae4, Corral 0.9.2, and Docker Compose configuration.
- `make smoke-test` compiled and passed `TeamPonyEnvironmentReady`.
- `make counterfactual` changed the expected value, produced the expected assertion failure, then passed after restoration.
- `make protocol-check` returned `pony-dev-mcp` 1.0.0 and 15 tools.
- `make check-pony-deps` found Clang, Make, Git, Python, Node.js/npm, Docker, Docker Compose, OpenSSL, and zlib.
- Fedora 45 container confirmation compiled and passed `TeamPonyEnvironmentReady` using `teampanylang/test-confirmation:0.78.2`.
- OpenCode global configuration was restored to valid JSON and `slac-dev` is connected.
- Tidepool was restarted from `/media/ginamos/trabaho/ponylangprojects/tracker` and is healthy on loopback.
- The source sync completed. Comparison found intentional path updates, not missing project files.
- Stale Chrome probe `Singleton*` links were removed after confirming no Chrome process used the profile.

## Additional capabilities verified

- Relocated-prefix installation passed structural checks, compiler checks, launcher startup, and `wails3 doctor`.
- `web-research` saved a Material Web source and `sources.json` metadata with the source URL and retrieved content.
- `google-material-ui`, `web-ui-ux`, and `desktop-ui` provide Google Material 3 and general UI guidance with safe AJAX examples.

## Remaining verification and limits
- Only the Debian `apt` native dependency mapping was executed. `dnf`, `pacman`, `zypper`, and `apk` mappings require testing on their distributions.
- The packaged archive supports x86-64 only. Other architectures need a separately built and verified toolchain.
- EGM source and dependencies are structurally validated; an isolated EGM plugin-runtime smoke test was not performed.
- No independent Pony project test result is implied by bundle checks.
