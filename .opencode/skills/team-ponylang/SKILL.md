---
name: Team PonyLang
description: Route Pony development through the Team PonyLang workflow, Pony skills, EGM review/resolve, bounded delegation, and exact-toolchain test confirmation. Load for work in team-ponylang or when the user asks for the TEAMPONYLANG process.
compatibility: Linux x86-64, Pony, Corral, Python 3, OpenCode V2, opencode-egm
---

# Team PonyLang

Read `$TEAM_PONYLANG_ROOT/PROCESS.md` for the full workflow and `$TEAM_PONYLANG_ROOT/TEAMPONYLANG.md` for team assignments.

## Route each task

1. Load `pony-skills` and `pony-ref`, plus task-specific skills. Follow project instructions where they add stricter requirements.
2. Select a bounded scope and read the project's instructions, `corral.json`, `Makefile`, roadmap, and existing evidence.
3. Run one bounded EGM review and one resolve before implementation. Record exact files, APIs, reference capabilities, validation, errors, exclusions, vectors, and focused tests.
4. Delegate at most two coding agents with disjoint file ownership. Use only `subagent1`–`subagent4`, never primary Kimi K3.1 Pro. Every Pony coding agent loads `pony-skills` and `pony-ref`.
5. Run `corral run -- make test` and focused `corral run -- make test-one TEST=<registered-name>` sequentially. Use `pony-lint` when configured.
6. Require a counterfactual failure for every new behavior, restore the source, and rerun the full suite.
7. Record actual commands, versions, results, and limits in the project log and `TEAMPONYLANG.md`.

Use `$TEAM_PONYLANG_ROOT/temp` for scratch artifacts, never `/tmp`. Do not run global MCP registration or edit global OpenCode configuration unless the user requests it.

## Local tools

The `pony-dev` MCP provides `pony_check`, `pony_lint`, and `pony_test`, plus filesystem, shell, environment, notification, and web tools. Use the project's documented build commands when they are more specific than the MCP defaults.
