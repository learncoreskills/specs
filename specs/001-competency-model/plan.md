# Implementation Plan: Competency Model

**Branch**: `001-competency-model` | **Date**: 2026-09-13 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/001-competency-model/spec.md`

**Note**: This template is filled in by the `/speckit-plan` command; its definition describes the execution workflow.

## Summary

Define the core, subject- and language-agnostic `Competency`/`Subject` data model — the atomic
unit every other V1 system (exercise plugins, mastery engine, daily practice, curriculum content)
addresses. Implemented as a zero-dependency, framework-agnostic TypeScript package
(`packages/core/competency-model`) per ADR-0006, exposing typed data plus pure validation
functions (uniqueness, grade-count bounds, cycle detection over the prerequisite graph). No
storage, no network call, no UI — just the contract other packages and the React app import
directly.

## Technical Context

**Language/Version**: TypeScript 5.x, strict mode (`strict: true`, no implicit `any`), Node 20+ toolchain

**Primary Dependencies**: none at runtime (zero-dependency data/validation package); Vitest for
tests (ADR-0001/0004); the package exposes translation *keys* only — resolving them is
`apps/web`'s concern via react-i18next (ADR-0007), not this package's

**Storage**: N/A — in-memory data structures only; no persistence (recording/reading mastery
signals against a competency+grade pair is `specs/003-mastery-engine`'s concern, out of scope here)

**Testing**: Vitest unit tests; 95%+ line/branch coverage hard gate (ADR-0004, core package)

**Target Platform**: Browser, via the React app shell (ADR-0006/0007) — but the package itself is
plain TypeScript with no DOM/React/Angular dependency, so it is portable to a future Node context
(e.g. spec 007's worksheet generator) without a rewrite

**Project Type**: library — npm workspace package inside the single `learncoreskills/app` repo
(ADR-0006 package layout)

**Performance Goals**: N/A — small in-memory lookups/graph traversal over a curriculum-sized
competency set (tens to low hundreds of nodes for V1); no perf-sensitive path

**Constraints**: zero runtime dependencies beyond TypeScript itself; zero network calls; must not
structurally assume a single subject or a single language (Constitution Principle VII); must not
assume every competency has the same grade count or that prerequisites form a tree rather than a
general graph (FR-006, FR-007)

**Scale/Scope**: V1 curriculum content defines exactly one competency (`math.addition.mental`,
subject `mathematics`, 5 grades, no prerequisites) — see `docs/product/CURRICULUM.md` — but the
model itself must generalize to many subjects/competencies with no schema change (SC-001, SC-002)

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Check | Status |
|---|---|---|
| III. Progressive, Non-Linear Difficulty | Grades are owned per-competency (not a fixed global count); prerequisites are a graph a child may work across in parallel, never a hard linear gate | PASS — model has no "current grade"/progression state at all, only static grade count |
| V. Plugin Architecture for Exercises | This package is a pure data/validation contract with no dependency on `plugin-engine` or any exercise plugin — plugins depend on it, never the reverse | PASS |
| VI. Determinism & Testability | Validation functions (uniqueness check, cycle detection) are pure functions over plain data; heavily unit-tested per ADR-0004's 95% gate | PASS |
| VII. Multilingual, Multi-Subject by Design | `name`/`description` are translation-key references, never literal strings; `subject` is a first-class reference, not a hardcoded enum of "mathematics" | PASS |
| IV. Local-First Privacy | N/A — this package holds curriculum *content*, never per-child data | N/A |
| VIII. Free Core, Paid Convenience | N/A — no monetization surface in this package | N/A |

No violations. Complexity Tracking table below is left empty.

## Project Structure

### Documentation (this feature)

```text
specs/[###-feature]/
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
    competency-model/          # This feature
      package.json
      src/
        types.ts               # Competency, Subject types
        validate.ts            # uniqueness / grade-bounds / cycle-detection over prerequisites
        index.ts                # public package entry point (barrel export)
      tests/
        validate.test.ts
        index.test.ts
```

**Structure Decision**: New standalone npm workspace package `packages/core/competency-model` in
the `learncoreskills/app` repo (not the `specs` repo, which holds only spec/plan/tasks artifacts).
No `apps/web` changes in this feature — the React app importing/rendering competency data is
deferred to the exercise-plugin (004) and mastery-engine (003) features that actually consume it.
No `contract/` or `integration/` test folders: this is an internal library with no
process/network boundary, so "contract" here means the package's exported TypeScript
types/functions (see `contracts/`), verified by the unit tests in `tests/`.

## Post-Design Constitution Check

*Re-evaluated after Phase 1 (`data-model.md`, `contracts/`, `quickstart.md`).*

The finalized design (plain-data `Subject`/`Competency` types, translation-key fields, per-entity
`gradeCount`, directed acyclic `prerequisiteIds` graph, pure validation functions with no I/O)
matches every gate from the pre-design check above with no new deviations introduced during
design. Still PASS across the board; no complexity to justify.

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

No violations — table intentionally left empty.
