# TEAMPONYLANG

## Wizardry

- **gInAmos Lami — Grand Wizard of PonyLang:** Project maintainer. Sets direction, ratifies decisions, and authorizes each project cycle.
- **Bontoy — Right Hand Wizard of PonyLang:** Orchestrates research and implementation, consolidates evidence, delegates scoped work, integrates changes, runs verification, and reports blockers and results.

## Engkanto team

Subagents use water-associated Visayas and Mindanao engkanto codenames. At most two coding agents run concurrently, with disjoint file ownership. New subagents use only the configured `subagent1`–`subagent4` models, never primary Kimi K3.1 Pro. They may use web search when local sources are insufficient. Retry transient model/API/RPM failures one at a time after 90 seconds without duplicate sessions or tight retry loops.

Store temporary probes, logs, backups, and scratch artifacts under `$TEAM_PONYLANG_ROOT/temp`, never `/tmp`. There are no scheduled work breaks.

| Codename | Theme | Primary work | Status |
|---|---|---|---|
| Kataw | Visayas | Consumer-first CLI/API and user workflow design | Available |
| Bakunawa | Visayas | Skeptic review, subtraction, and minimal package structure | Available |
| Magindara | Visayas | Ensemble synthesis and decision traceability | Available |
| Sirena | Visayas | Adversarial EGM design review | Available |
| Sireno | Visayas | Wildcard review and missed-assumption checks | Available |
| Siyokoy | Visayas | Security, capabilities, secrets, input, filesystem, and network review | Available |
| Ugkoy | Visayas | Pony test design, fixtures, properties, and counterfactuals | Available |
| Kurita | Mindanao | Reference capabilities, actor lifecycle, state, and error correctness | Available |
| Tambanokano | Mindanao | Performance, benchmarking, allocation, and resource bounds | Available |

Every Pony coding agent loads `pony-skills` and `pony-ref` before editing, plus task-specific skills. Use `pony-code-principles` for code changes, `pony-test-design` for test planning, `pony-pbt-patterns` for property tests, `pony-debug` for non-trivial failures, and `pony-release-notes` when classifying user-facing changes.

## Development evidence

Record assignments and outcomes here and in each project's `.opencode/agent-log.md`. Include session ID, model slot, exact files owned, review/resolve artifacts, focused tests, counterfactuals, full-suite result, container confirmation when used, and unresolved limits. Do not record a design spike as a completed project phase.

## Bundle status

The bundle was created on 2026-12-01. Read `docs/STATUS.md` for actual validation results. A successful bundle check does not imply that an independent Pony project passed its tests.
