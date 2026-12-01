# Pony and EGM skill routing

## Always start with the router

Load `pony-skills` at the start of work in a Pony project. Load `pony-ref` before writing, modifying, reviewing, or documenting Pony code, or for questions about the language, runtime, testing, stdlib, or performance.

## Common routes

| Task | Skill or reference |
|---|---|
| Changing code in a Pony project | `pony-code-principles` |
| Building, dependencies, stale Corral state | `pony-skills/references/build.md` |
| Prose that ships with code | `pony-prose` |
| Comments and docstrings | `pony-comments` |
| `AGENTS.md` or `CLAUDE.md` | `pony-agents-md` |
| APIs, types, features, or system boundaries | `pony-software-design` |
| Code review or pre-PR review | `pony-code-review` |
| Documentation-only review | `pony-docs-review` |
| Incidental problems outside the current change | `pony-vet-suspected-issues` |
| Pony test conventions | `pony-ref/references/tests.md` |
| Test planning or test-quality review | `pony-test-design` |
| Property-based or generative tests | `pony-pbt-patterns` |
| Non-trivial debugging | `pony-debug` |
| Release-note eligibility and user-facing changes | `pony-release-notes` |
| Library README | `pony-library-readme` |
| Examples or examples README | `pony-examples-readme` |
| Explicit ensemble workflow | `pony-ensemble` |
| Ensemble synthesis | `pony-synthesize` |
| General website UI/UX | `web-ui-ux` |
| General desktop UI | `desktop-ui` |
| Research and evidence collection | `web-research` |
| Google Material Design 3 and AJAX | `google-material-ui` |
| Icons and SVG assets | `icon-svg-design` |

## EGM route

1. `egm-review` runs the selected bounded design-review flow.
2. `egm-design` supplies adversarial design criticism.
3. `egm-resolve` classifies findings and records accepted textual fixes.
4. `egm-synthesizer` consolidates multiple reviewer reports when the selected flow requires it.

The orchestrator integrates changes. Reviewer agents stay read-only. Use the question tool for EGM gates and write large artifacts to the project.
