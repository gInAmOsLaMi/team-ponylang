# Install Team PonyLang on Linux

The installer supports the current bundle location or a new installation prefix. It does not hardcode a user home directory and does not require Git metadata in the bundle itself.

## Requirements

- Linux on x86-64 for the packaged compiler archive
- `bash`, `git`, `python3`, `opencode`, and `tar`
- Clang, Make, OpenSSL, and zlib development files for native builds
- Node.js/npm only when EGM dependencies cannot be reused from an existing cache
- Docker with Compose v2 only when container confirmation is requested

Another CPU architecture needs a separately built and verified toolchain archive. Do not substitute an unverified compiler or an old nightly image.

## Install in place

```sh
./install-team-ponylang.sh
```

## Install at another path

The prefix must be new or empty:

```sh
./install-team-ponylang.sh --prefix /path/to/team-ponylang
```

The installer copies the bundle, including downloaded source checkouts, and validates the new location. Existing nonempty prefixes are refused rather than overwritten.

## Options

```text
--skip-sources      Validate without cloning missing source repositories
--skip-system-deps  Do not install native operating-system packages
--register-mcp      Register pony-dev globally with the OpenCode CLI
```

The default installer also installs native dependencies through `apt`, `dnf`, `pacman`, `zypper`, or `apk`. Package installation may request root authorization through `sudo` or `pkexec`. Global MCP registration is never done by default.

## Start OpenCode

```sh
./team-ponylang
```

The launcher sets `TEAM_PONYLANG_ROOT` and adds the packaged compiler tools to `PATH`. It starts an isolated OpenCode server so environment substitution uses the bundle root instead of the shared server's environment. OpenCode uses the root variable for skills, EGM, and the Pony MCP paths, so the bundle can be moved between users and distributions.

## Validate

```sh
make check
make check-pony-deps
make smoke-test
make protocol-check
```

`make check` validates sources, configuration, archive checksum, and compiler versions. `make check-pony-deps` reports native requirements without changing packages. `make smoke-test` compiles and runs a small Pony test. `make protocol-check` checks MCP initialization and tool discovery.

See `docs/NATIVE-DEPS.md` before expecting native applications or container confirmation to work on other targets.
