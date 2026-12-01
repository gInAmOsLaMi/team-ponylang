# TEAMPONYLANG development and test-confirmation process

This document defines the shared Pony development workflow and its supporting tools. Project source is not part of the bundle.

## Current verified checkpoint

Read `docs/STATUS.md` for actual validation results. A successful bundle check establishes configuration and tool availability only; it does not establish project correctness.

## Development cycle

1. **Select a bounded scope.** Read the project instructions, `corral.json`, `Makefile`, roadmap, current status, and open decisions. Do not implement against an unavailable provider, unratified storage/network policy, or guessed public API.
2. **Load the required skills.** Load `pony-skills` and `pony-ref`, plus task-specific skills. Load `team-ponylang` when using this process. Use `ponylang-coding-source` and other local sources before web research; web search is allowed when needed. Save cited research results under `research/` using `web-research`.
3. **Run one bounded review.** Identify concrete blockers and corrections. For a design document, use `egm-review` with an appropriate bounded preset and `egm-design` for adversarial review. Do not start an open-ended review loop.
4. **Run one resolve.** Use `egm-resolve` to classify findings as `CONTEST`, `ESCALATE`, `PROPOSE FIX`, or `DECLINE`. Before coding, record exact filenames, public APIs and reference capabilities, validation and error behavior, independent vectors, exclusions, and focused test names. Write the annotated report in the project and apply only accepted fixes.
5. **Delegate no more than two coding agents.** Use water-associated Visayas/Mindanao engkanto codenames and disjoint file ownership. New subagents use only `subagent1`–`subagent4`. Every Pony coding agent loads `pony-skills` and `pony-ref`, plus task-specific skills. Record assignments and outcomes in the project's `.opencode/agent-log.md` and `TEAMPONYLANG.md`.
6. **Handle failures deliberately.** Retry transient model/API/RPM failures one at a time after 90 seconds without duplicate sessions. Diagnose compiler and test failures normally instead of retrying blindly.
7. **Integrate and verify.** Run `corral run -- make test` and each new focused `corral run -- make test-one TEST=<registered-name>` sequentially. Fix concrete failures until green. Use `pony-lint` when configured.
8. **Check counterfactuals.** Mutate each new behavior in a focused test, require the expected failure, restore the source, and rerun the full suite and existing example. A passing counterfactual indicates weak evidence or a redundant guard and must be explained.
9. **Record only verified results.** Update project status, evidence, research notes, release notes, and team logs without promoting a spike to a completed roadmap step. Include actual compiler version, commands, and unresolved limits.
10. **Complete the project before celebration.** A green component is not project completion. Play audio only after the overall project meets its acceptance gates.

## Test policy

- Use `pony_test` conventions for registration, package-private `\nodoc\` test types, and resource disposal.
- Use named focused tests for exact behavior and property-based tests for invariants. Add explicit edge cases at boundaries.
- Keep unit tests independent of live services. Use fake transports for orchestration and real local integration tests for adapters.
- Close listeners, connections, processes, files, and timers so the runtime can exit.
- Run counterfactuals before reporting success. Restore the source and rerun the full suite.
- Measure performance before optimizing. Do not claim improvements from intuition.

## EGM boundary

Use one bounded review and one resolve per development cycle. Reviewer agents are read-only leaves. The orchestrator integrates accepted edits. Large briefs, design drafts, and reports belong in the project, not in chat. Use the question tool for every EGM gate, one question per call, and continue after the answer.

See `docs/EGM.md` for stage mapping and `docs/SKILLS.md` for Pony skill routing.

## Reusable capability changes

1. Keep project-specific constraints in the project.
2. Add a unique lowercase skill directory with a clear trigger description.
3. Add installation resources under `tools`, excluding projects, generated files, and credentials.
4. Update this process and the bundle README.
5. Validate commands on a clean path and record limits.
6. Point to shared instructions instead of copying a long workflow into every project.

## Bundle validation

Run:

```sh
make check
make check-pony-deps
make smoke-test
make protocol-check
```

The checks cover JSON and Python syntax, source inventory, compiler versions, archive checksum, native requirements, a small Pony test, and MCP discovery. They do not run an independent project suite.

## Container confirmation

Use `tools/test-confirmation` when reproducible confirmation is required. The image contains Fedora 45, Pony `0.78.2-a94e6eae4`, Corral 0.9.2, Clang, Make, Python, OpenSSL development files, and the PostgreSQL client. It runs as unprivileged UID 1000.

Set `PROJECT_HOST_DIR` to the project to mount and `TEST_COMMAND` when the default full suite is not appropriate:

```sh
cd "$TEAM_PONYLANG_ROOT/tools/test-confirmation"
PROJECT_HOST_DIR=/path/to/project TEST_COMMAND='corral run -- make test' docker compose run --rm pony
```

Use a disposable checkout when generated build files must not touch the source workspace. Record image tag, actual compiler version, command, and result. Do not claim that a version query proves compilation or runtime behavior.

## Source and tool resources

- Pony and Corral sources: `$TEAM_PONYLANG_ROOT/repo`
- Ecosystem sources: `$TEAM_PONYLANG_ROOT/ponylang-coding-source`
- Pony skill sources: `$TEAM_PONYLANG_ROOT/.opencode/skills`
- EGM: `$TEAM_PONYLANG_ROOT/repo/opencode-egm`
- Toolchain archive: `$TEAM_PONYLANG_ROOT/tools/test-confirmation/dist`
- Pony MCP: `$TEAM_PONYLANG_ROOT/tools/pony_dev_mcp.py`
- Temporary artifacts: `$TEAM_PONYLANG_ROOT/temp`
