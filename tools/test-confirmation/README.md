# Team PonyLang test-confirmation image

This directory builds the general Pony test image. It uses Fedora 45, Pony `0.78.2-a94e6eae4`, Corral 0.9.2, Clang, Make, Python, OpenSSL development files, and the PostgreSQL client. The container runs as unprivileged UID 1000 so permission-denial tests are not bypassed by root.

The image packages the exact checked-in toolchain instead of downloading an unverified compiler or an old nightly. `prepare-toolchain.sh` copies required runtime files and strips symbols from copies when rebuilding the archive on a verified host.

## Build

```sh
cd "$TEAM_PONYLANG_ROOT/tools/test-confirmation"
docker compose build
```

The `.toolchain` directory is generated during validation. Set `PONY_TOOLCHAIN_ROOT` or `CORRAL_BINARY` before running `prepare-toolchain.sh` only when intentionally selecting another exact toolchain.

## Confirm the toolchain

```sh
docker compose run --rm --no-deps pony ponyc --version
docker compose run --rm --no-deps pony corral version
```

## Test a project

The default command compiles and runs the bundle's `teamcheck` smoke test:

```sh
docker compose run --rm pony
```

Mount another project:

```sh
PROJECT_HOST_DIR=/path/to/project TEST_COMMAND='corral run -- make test' docker compose run --rm pony
```

Use a disposable checkout when generated build files must not touch the source workspace. Record image tag, actual compiler version, command, and result. Do not claim that a version query proves runtime behavior.

## Rebuild after a toolchain change

Run `./prepare-toolchain.sh` and `./package-toolchain.sh`, then use `docker compose build --no-cache`. Record the new compiler and dependency versions before treating results as comparable with earlier runs.
