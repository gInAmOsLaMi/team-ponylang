---
name: Pony Test Environment
description: Build and use the Team PonyLang reproducible test environment, run project tests with the exact checked-in Pony toolchain, or validate the relocatable installer. Use this skill for reproducible Pony test confirmation, the shared Fedora image, or the team installer.
compatibility: Linux x86-64, Docker with Compose v2, Bash
---

# Pony test environment

Use the checked-in archive and shared image instead of downloading an unverified Pony image or substituting another compiler.

## Locate the installation

The launcher sets `TEAM_PONYLANG_ROOT` to the bundle root. Read `$TEAM_PONYLANG_ROOT/docs/INSTALL.md` for installation and relocation, then `$TEAM_PONYLANG_ROOT/PROCESS.md` for the workflow and `$TEAM_PONYLANG_ROOT/docs/STATUS.md` for verified status.

Image-specific commands are in `$TEAM_PONYLANG_ROOT/tools/test-confirmation/README.md`.

## Install or update

From the bundle root, run `./install-team-ponylang.sh`. Use `--prefix` for another new or empty installation directory and `--skip-system-deps` only when leaving native packages unchanged is intentional. The installer verifies the archive checksum before extraction and does not copy an existing `.env` or database dump.

## Run project confirmation

```sh
cd "$TEAM_PONYLANG_ROOT/tools/test-confirmation"
PROJECT_HOST_DIR=/path/to/project TEST_COMMAND='corral run -- make test' docker compose run --rm pony
```

Use a disposable checkout when generated build files must not touch the source workspace. Record the image tag, actual compiler version, command, and result. Do not claim that a version query proves compilation or runtime behavior.

If the exact packaged toolchain is unavailable, stop and report it. Do not silently substitute an old nightly or a different compiler.

## Source and credential boundaries

Keep temporary artifacts under `$TEAM_PONYLANG_ROOT/temp`, never `/tmp`. Do not print `.env`, place passwords in command lines, or store credentials in images, skills, process documents, or logs. The optional database service is separate from application data design and is not required for Pony test confirmation.
