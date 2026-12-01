# Native Pony dependencies on Linux

The repositories in `repo/` and `ponylang-coding-source/` are source references. They do not supply the complete native development environment for every Linux distribution.

## Detect the current machine

```sh
cd "$TEAM_PONYLANG_ROOT"
make check-pony-deps
```

The report covers Clang, Make, Git, Python, Node.js/npm, OpenSSL, zlib, `pkg-config`, Docker, and Docker Compose. It changes no packages and does not prove that an application works.

## Install from current upstream instructions

Use the target distribution's package manager and current official guides for the compiler and libraries used by the project. The default installer maps native requirements to `apt`, `dnf`, `pacman`, `zypper`, and `apk`; only the mappings actually executed on a distribution are verified.

The packaged compiler archive supports x86-64 only. Another architecture needs a separately built and verified archive. Do not substitute an old nightly compiler or an unverified image.

## Container boundary

The Fedora 45 test-confirmation image provides the exact compiler, Corral, Clang, Make, Python, OpenSSL development files, and the PostgreSQL client. Use it when the host cannot supply the required environment or when the same result must be reproduced on another distro.

Use a disposable checkout when generated build files must not touch the source workspace. Record image tag, actual compiler version, command, and result. Container success on one architecture does not prove support on another.
