# Implementation Plan: Exercise Plugin Engine

**Branch**: `004-exercise-plugin-engine` | **Date**: 2026-09-13 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/004-exercise-plugin-engine/spec.md`

**Note**: This template is filled in by the `/speckit-plan` command; its definition describes the execution workflow.

## Summary

Define the one stable contract every exercise plugin implements (`generateQuestion`,
`validateAnswer`, optional `toPrintable`), the single shared `MasterySignal` shape every plugin
emits, and a static registry that validates a set of plugins against `001-competency-model`'s
`Competency[]` (rejecting duplicate plugin ids and references to unknown competency ids). Adding a
plugin is then: write one module implementing `Plugin`, add one line to the registry array — no
other file changes. Implemented as a zero-dependency-at-runtime TypeScript package
(`packages/core/plugin-engine`) per ADR-0006, depending only on `@learncoreskills/competency-model`
for the `Competency` type and grade bounds it validates against.

## Technical Context

**Language/Version**: TypeScript 5.x, strict mode (`strict: true`, no implicit `any`), Node 20+ toolchain

**Primary Dependencies**: `@learncoreskills/competency-model` (workspace package, spec 001) — used
only for the `Competency` type and its `gradeCount`/`id` fields, to validate registry references and
grade bounds; no other runtime dependency. Vitest for tests (ADR-0001/0004).

**Storage**: N/A — in-memory registry only; a plugin's `Question`/answer state lives in the
caller's memory for the duration of one question, never persisted by this package (persisting
mastery signals is `003-mastery-engine`'s concern).

**Testing**: Vitest unit tests; 95%+ line/branch coverage hard gate (ADR-0004, core package).
Determinism repeat-call tests are mandatory per FR-003/SC-003.

**Target Platform**: Browser, via the React app shell (ADR-0006/0007) — plain TypeScript, no
DOM/React dependency, so it is portable to a future Node context (e.g. spec 007's worksheet
generator) without a rewrite.

**Project Type**: library — npm workspace package inside the single `learncoreskills/app` repo
(ADR-0006 package layout).

**Performance Goals**: N/A — registry lookups over a curriculum-sized plugin set (single digits
for V1); no perf-sensitive path.

**Constraints**: zero network calls; `generateQuestion(grade, seed)` and `validateAnswer(question,
answer)` MUST be pure/deterministic (Constitution Principle VI) — this package cannot enforce a
plugin's internal purity, but provides a shared, tested `isValidGrade` guard so every plugin rejects
out-of-range grades the same way rather than each reinventing the check; registry validation MUST be
a pure function (mirrors `001`'s `validateCompetencyModel`) plus a thin throwing wrapper for the
"fail loudly at startup" requirement (FR duplicate-id edge case) so callers don't have to remember
to check a result before using the registry.

**Scale/Scope**: V1 registers exactly one plugin (`002-mental-addition-exercise`, training
`math.addition.mental`) — see `specs/README.md` V1 scope — but the registry and `Plugin` interface
must generalize to many plugins/competencies with no schema change (SC-001).

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Check | Status |
|---|---|---|
| III. Progressive, Non-Linear Difficulty | Grades are read from the competency's own `gradeCount` (spec 001), never a plugin-invented scale; `isValidGrade` enforces this per FR-002 | PASS |
| V. Plugin Architecture for Exercises | This is the plugin contract itself — one interface, one static registry, zero coupling from the registry back to any specific plugin's internals | PASS |
| VI. Determinism & Testability | `generateQuestion`/`validateAnswer` contractually required deterministic (FR-003), tested via same-seed repeat-call tests; registry validation is a pure function | PASS |
| VII. Multilingual, Multi-Subject by Design | `Question`/`PrintableQuestion` are opaque, plugin-owned shapes with no hardcoded subject/language assumption; `competencyIds` is a plain string array, not an enum | PASS |
| IV. Local-First Privacy | N/A — this package holds no per-child data; `MasterySignal` is a shape definition only, persistence is out of scope here (003's concern) | N/A |
| VIII. Free Core, Paid Convenience | N/A — no monetization surface in this package | N/A |

No violations. Complexity Tracking table below is left empty.

## Project Structure

### Documentation (this feature)

```text
specs/004-exercise-plugin-engine/
├── plan.md              # This file (/speckit-plan command output)
├── research.md          # Phase 0 output (/speckit-plan command)
├── data-model.md        # Phase 1 output (/speckit-plan command)
├── quickstart.md        # Phase 1 output (/speckit-plan command)
├── contracts/           # Phase 1 output (/speckit-plan command)
└── tasks.md             # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root)

```text
# learncoreskills/app repo — npm workspace, per ADR-0006 package layout
packages/
  core/
    competency-model/            # Spec 001 (dependency, unchanged)
    plugin-engine/                # This feature
      package.json                # depends on @learncoreskills/competency-model (npm workspace, "*")
      src/
        types.ts                  # Question, PrintableQuestion, Plugin, MasterySignal
        grade.ts                   # isValidGrade(competency, grade) shared guard
        registry.ts                # validatePluginRegistry, createRegistry, PluginRegistry
        index.ts                   # public package entry point (barrel export)
      tests/
        grade.test.ts
        registry.test.ts
        index.test.ts              # includes a trivial no-op test plugin proving US1/SC-001
```

**Structure Decision**: New standalone npm workspace package `packages/core/plugin-engine` in the
`learncoreskills/app` repo, depending on `packages/core/competency-model` (spec 001, already
implemented) as a workspace dependency. No `apps/web` changes in this feature — the React app
wiring a running practice session to a registered plugin is deferred to whichever feature first
needs a live UI session (002's exercise, then the app shell). No `contract/`/`integration/` test
folders: internal library, no process/network boundary — "contract" here is the exported
TypeScript surface (see `contracts/`), verified by unit tests in `tests/`.

## Post-Design Constitution Check

*Re-evaluated after Phase 1 (`data-model.md`, `contracts/`, `quickstart.md`).*

The finalized design (opaque plugin-owned `Question`/`PrintableQuestion`, one shared
`MasterySignal` shape, pure `validatePluginRegistry`/`isValidGrade` plus a throwing `createRegistry`
convenience wrapper, zero coupling to any specific plugin) matches every gate from the pre-design
check above with no new deviations introduced during design. Still PASS across the board; no
complexity to justify.

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

No violations — table intentionally left empty.
