# Implementation Plan: Mastery Engine

**Branch**: `003-mastery-engine` | **Date**: 2026-09-13 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/003-mastery-engine/spec.md`

**Note**: This template is filled in by the `/speckit-plan` command; its definition describes the execution workflow.

## Summary

The v1 (explicitly provisional, per Constitution Principle II) mastery formula: per-grade accuracy
over the last `min(10, attempts)` answers (≥5 attempts required to report a percentage at all,
≥90% to count as "mastered"), averaged across every grade a competency defines — unattempted grades
count as 0%, never excluded — to produce a per-competency mastery percentage, plus a ranking
function to surface a child's weakest competencies. Pure, stateless TypeScript package
(`packages/core/mastery-engine`) per ADR-0006: takes the append-only `MasterySignal[]` log and a
`Competency` as input, recomputes from scratch every call, no stored/mutable aggregate (FR-004).

## Technical Context

**Language/Version**: TypeScript 5.x, strict mode (`strict: true`, no implicit `any`), Node 20+ toolchain

**Primary Dependencies**: `@learncoreskills/plugin-engine` (spec 004, for the `MasterySignal` type
— the only input this engine reads) and `@learncoreskills/competency-model` (spec 001, for the
`Competency` type — specifically `id`/`gradeCount`, to know how many grades to average over per
FR-008). Vitest for tests (ADR-0001/0004).

**Storage**: N/A — pure functions over a caller-supplied signal array; no storage read/write. Per
FR-004, the append-only log itself lives wherever the caller persists it (browser storage,
per-profile per spec 006) — this package never touches storage directly.

**Testing**: Vitest unit tests; 95%+ line/branch coverage hard gate (ADR-0004, core package).
Determinism repeat-call tests mandatory (FR-005, SC-001).

**Target Platform**: Browser, via the React app shell (ADR-0006/0007) — plain TypeScript, no
DOM/React dependency.

**Project Type**: library — npm workspace package inside the single `learncoreskills/app` repo
(ADR-0006 package layout, `packages/core/*`).

**Performance Goals**: N/A — filtering/averaging over a per-child signal log sized for V1 (one
competency, low hundreds of signals at most); no perf-sensitive path.

**Constraints**: zero network calls; every exported function MUST be pure and deterministic (same
signal log → same result, run any number of times) per Constitution Principle VI/FR-005/SC-001; no
decay/forgetting model applied to a stored percentage (FR-010 — there is no stored percentage at
all, only a recomputation, so this is automatically satisfied by the "always recompute from the
log" design); v1 formula MUST be clearly provisional per Constitution Principle II — reflected in
this plan/spec's language, not by an in-code "TODO", so replacing it later is a pure
implementation swap behind the same function signatures.

**Scale/Scope**: V1 has exactly one competency (`math.addition.mental`, 5 grades) to compute
mastery for, but the formula itself is generic over any `Competency`/signal log (SC-001-003 make no
single-competency assumption).

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Check | Status |
|---|---|---|
| II. Mastery Over Completion | Requires ≥5 attempts before reporting any percentage at all (never from a lucky streak); "mastered" requires ≥90% over up to the last 10 attempts, not a single pass; explicitly labeled provisional per FR-007's own placeholder framing | PASS |
| III. Progressive, Non-Linear Difficulty | Averages across every grade a competency defines (FR-008) rather than only the easiest attempted one — no linear gating assumed | PASS |
| V. Plugin Architecture for Exercises | No dependency on any specific plugin — reads only the shared `MasterySignal` shape from `004`, works identically regardless of which plugin produced a signal | PASS |
| VI. Determinism & Testability | Every function pure, no I/O, no mutable state; same input always yields the same output, heavily unit-tested | PASS |
| VII. Multilingual, Multi-Subject by Design | Operates on `competencyId`/`Competency` generically — no hardcoded assumption of `math.addition.mental` anywhere in the implementation | PASS |
| IV. Local-First Privacy | N/A — this package computes from a signal array the caller supplies; it never reads/writes storage itself, so it has no privacy surface of its own | N/A |
| VIII. Free Core, Paid Convenience | N/A — no monetization surface | N/A |

No violations. Complexity Tracking table below is left empty.

## Project Structure

### Documentation (this feature)

```text
specs/003-mastery-engine/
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
    plugin-engine/                 # Spec 004 (dependency, unchanged)
    competency-model/              # Spec 001 (dependency, unchanged)
    mastery-engine/                 # This feature
      package.json                  # depends on plugin-engine + competency-model (npm workspace, "*")
      src/
        types.ts                    # GradeMastery, CompetencyMastery
        grade-mastery.ts              # computeGradeMastery(signals, competencyId, grade)
        competency-mastery.ts        # computeCompetencyMastery(signals, competency)
        rank.ts                       # rankWeakestCompetencies(masteries)
        index.ts                       # public package entry point (barrel export)
      tests/
        grade-mastery.test.ts
        competency-mastery.test.ts
        rank.test.ts
```

**Structure Decision**: New standalone npm workspace package `packages/core/mastery-engine` in the
`learncoreskills/app` repo, depending on `packages/core/plugin-engine` (spec 004) and
`packages/core/competency-model` (spec 001), both already implemented. No `apps/web` changes in
this feature — FR-006's radar-chart-ready shape is satisfied by this package returning an array of
`CompetencyMastery`; actually rendering a chart is explicitly a later UI concern. No
`contract/`/`integration/` test folders: internal library, no process/network boundary.

## Post-Design Constitution Check

*Re-evaluated after Phase 1 (`data-model.md`, `contracts/`, `quickstart.md`).*

The finalized design (three small pure functions, no shared mutable state, "not-started" modeled
as a literal rather than a magic number so callers can't accidentally average it as 0 without
saying so explicitly) matches every gate from the pre-design check above with no new deviations
introduced during design. Still PASS across the board; no complexity to justify.

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

No violations — table intentionally left empty.
