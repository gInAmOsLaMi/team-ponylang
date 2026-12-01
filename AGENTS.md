# Team PonyLang — Agent Instructions

## Required Pony skills

- Load `pony-skills` at the start of work in a Pony project.
- Load `pony-ref` before writing, modifying, reviewing, or documenting Pony code, or for questions about the language, runtime, testing, stdlib, or performance.
- Load `team-ponylang` for work that uses this bundle's development process.
- Use EGM for one bounded design review and one resolve before implementation. Do not turn a component review into an open-ended review loop.
- Load `web-research` for research tasks and save cited results under `research/`. Use `ponylang-coding-source` for local Pony reference sources before web research.
- Load `web-ui-ux` for general website UI/UX and `desktop-ui` for desktop application work. Load `google-material-ui` for Google Material Design 3 and safe AJAX behavior. Load `icon-svg-design` for icons and SVG assets.

## Scope

Project source belongs in an independent project, not in the team bundle. Read the project's own instructions, `corral.json`, `Makefile`, roadmap, and current verification status before selecting work. Use the exact checked-in toolchain for verification rather than substituting an unverified compiler or image.

## Commands

- Full tests: `corral run -- make test`
- Focused test: `corral run -- make test-one TEST=<registered-name>`
- Package typecheck: `ponyc --pass expr <package-path>`
- Lint when available: `pony-lint <target>`
- Bundle validation: `make check`
- Bundle smoke test: `make smoke-test`
- MCP protocol check: `make protocol-check`
- Native dependency report: `make check-pony-deps`

Use the project's Makefile and documented commands when they differ. Do not run Git commands unless the project allows them and the user requests the operation.

## Team conventions

- At most two coding subagents run concurrently, with disjoint file ownership.
- New subagents use only `subagent1`–`subagent4`; never use primary model. Web search is allowed when local sources are insufficient.
- Record assignments and outcomes in the project's `.opencode/agent-log.md` and `TEAMPONYLANG.md`.
- Store temporary probes, logs, backups, and scratch files under `$TEAM_PONYLANG_ROOT/temp`, never `/tmp`.
- Run `tools/ensure-pony-sources.sh` when sources are missing. It preserves existing checkouts and does not install system packages. Run `install-team-ponylang.sh` for full setup or `--skip-system-deps` to leave the host unchanged.
- Preserve credentials and secret files outside prompts, logs, source, and generated artifacts.
- Treat each counterfactual failure as required evidence for new behavior, then restore the source and rerun the full suite.
