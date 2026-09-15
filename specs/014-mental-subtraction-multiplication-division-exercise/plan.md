# Implementation Plan: Mental Subtraction, Multiplication & Division Exercises

**Branch**: `014-mental-subtraction-multiplication-division-exercise` | **Date**: 2026-09-15 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/014-mental-subtraction-multiplication-division-exercise/spec.md`

**Note**: This template is filled in by the `/speckit-plan` command; its definition describes the execution workflow.

## Summary

Three new exercise plugins, following the proven pattern of `002-mental-addition-exercise` and
implementing `Plugin<TQuestion, number>` from `@learncoreskills/plugin-engine` (004): deterministic
subtraction/multiplication/division question generation across the 5 grades defined in spec.md
FR-001a/FR-001b, single-attempt answer validation, and a `MasterySignal` per answered question for
each of `math.subtraction.mental`, `math.multiplication.mental`, and `math.division.mental`.
Subtraction questions are generated from the same fact families as the matching addition grade
(minuend = subtrahend + difference), reusing `002`'s already-shipped Grade 1–5 operand construction
unchanged. Division questions are generated from the same fact families as the matching
multiplication grade (dividend = divisor × quotient). Both inverse relationships guarantee exact,
non-negative/remainder-free results by construction. Three pure TypeScript packages
(`packages/exercises/mental-subtraction`, `packages/exercises/mental-multiplication`,
`packages/exercises/mental-division`) per ADR-0006 — no UI (out of scope; `apps/web` wires these to
screens in a later feature).

## Technical Context

**Language/Version**: TypeScript 5.x, strict mode (`strict: true`, no implicit `any`), Node 20+ toolchain — same as `002-mental-addition-exercise`.

**Primary Dependencies**: `@learncoreskills/plugin-engine` (workspace package, spec 004) — for the
`Plugin`/`Question`/`MasterySignal` types all three plugins implement. No dependency on
`@learncoreskills/competency-model`, for the same reason as 002 (research.md #1): each plugin's
5-grade scale is fixed directly by spec.md FR-001a/FR-001b, not looked up from not-yet-loadable
curriculum content. None of the three packages depend on each other or on
`@learncoreskills/mental-addition` — `mental-subtraction` reconstructs addition's Grade 1–5 operand
logic locally (research.md #6) rather than importing `002`'s package; `mental-division` and
`mental-multiplication` likewise share a fact-family *shape* by convention only. Vitest for tests
(ADR-0001/0004).

**Storage**: N/A — in-memory question/session generation only; persisting mastery signals is
`003-mastery-engine`'s concern, and assembling/storing them during a live session is `apps/web`'s
concern (Execution Architecture note in spec.md).

**Testing**: Vitest unit tests; 95%+ line/branch coverage hard gate (ADR-0004, core/exercise
package), for all three packages independently. Determinism repeat-call tests mandatory (mirroring
002's FR-005/SC-003 precedent) for `generateQuestion`/`createSession` in each package.

**Target Platform**: Browser, via the React app shell (ADR-0006/0007) — plain TypeScript, no
DOM/React dependency.

**Project Type**: library — three npm workspace packages inside the single `learncoreskills/app`
repo (ADR-0006 package layout, `packages/exercises/*`).

**Performance Goals**: N/A — generating 10 small arithmetic questions per session; no
perf-sensitive path.

**Constraints**: zero network calls; `generateQuestion`/`validateAnswer` MUST be deterministic
(same seed/grade → same question; same question/answer → same result) per Constitution Principle
VI, for all three operations. Subtraction grades MUST reuse addition's exact digit-count/borrowing
construction (research.md #6) so `minuend = subtrahend + correctDifference` always holds and
`correctDifference` is never negative. Division grades MUST construct `divisor`/`quotient` directly
(never 0 for divisor, per FR-003); grade 5 division questions MUST draw `divisor` from `1..9` and
`quotient` from `11..20` (dividend up to 180) per the spec's Clarifications session. No visible
timer to the child (FR-008) — these packages only capture `timeMs` as a plain number input to
`createMasterySignal`, they do not measure wall-clock time themselves (that's the caller's job,
since these packages have no UI).

**Scale/Scope**: Exactly three plugins, three competencies (`math.subtraction.mental`,
`math.multiplication.mental`, `math.division.mental`), 5 fixed grades each, 10-question sessions per
competency — no mixed-operation sessions, no remainders, no negative differences, no other
operations beyond the four basic ones (addition already shipped) (spec Out of Scope).

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Check | Status |
|---|---|---|
| I. Exercise-First, Not Lesson-First | All three are pure practice loops (question → answer → feedback) with no lesson/explanation gate | PASS |
| III. Progressive, Non-Linear Difficulty | 5 grades per FR-001a/FR-001b for each competency, addressed by the same `grade: 1..5` scale pattern `math.addition.mental` (spec 001/002) already established; grade is a session input, not internal state any package owns | PASS |
| V. Plugin Architecture for Exercises | All three implement `Plugin` from `004-exercise-plugin-engine` without redefining it (FR-011); zero changes needed to `plugin-engine` or `competency-model` to add these plugins | PASS |
| VI. Determinism & Testability | `generateQuestion`/`validateAnswer` pure and deterministic per seed/inputs, for all three packages; heavily unit-tested per ADR-0004's 95% gate | PASS |
| VII. Multilingual, Multi-Subject by Design | No hardcoded display strings — these packages produce only numeric data (`minuend`/`subtrahend`/`correctDifference`, `factorA`/`factorB`/`correctProduct`, `dividend`/`divisor`/`correctQuotient`); any UI copy is `apps/web`'s i18n concern | PASS |
| IV. Local-First Privacy | N/A — no per-child data touches these packages; they only shape a `MasterySignal`, storage happens elsewhere | N/A |
| VIII. Free Core, Paid Convenience | N/A — no monetization surface | N/A |

No violations. Complexity Tracking table below is left empty.

## Project Structure

### Documentation (this feature)

```text
specs/014-mental-subtraction-multiplication-division-exercise/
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
    plugin-engine/                   # Spec 004 (dependency, unchanged)
  exercises/
    mental-addition/                  # Spec 002 (existing, unchanged)
    mental-subtraction/               # This feature
      package.json                    # depends on @learncoreskills/plugin-engine (npm workspace, "*")
      src/
        rng.ts                        # local seeded PRNG (mulberry32) — same pattern as mental-addition (004 research #3)
        types.ts                      # SubtractionQuestion, SubtractionSession
        generate.ts                    # generateSubtractionQuestion(grade, seed) — reuses addition's Grade 1-5 operand construction, relabeled (research.md #6)
        plugin.ts                      # mentalSubtractionPlugin: Plugin<SubtractionQuestion, number>, createSession, createMasterySignal
        index.ts                        # public package entry point (barrel export)
      tests/
        rng.test.ts
        generate.test.ts
        plugin.test.ts
    mental-multiplication/            # This feature
      package.json                    # depends on @learncoreskills/plugin-engine (npm workspace, "*")
      src/
        rng.ts                        # local seeded PRNG (mulberry32) — same pattern as mental-addition (004 research #3)
        types.ts                      # MultiplicationQuestion, MultiplicationSession
        generate.ts                    # generateMultiplicationQuestion(grade, seed) — per-grade factor construction (FR-001b)
        plugin.ts                      # mentalMultiplicationPlugin: Plugin<MultiplicationQuestion, number>, createSession, createMasterySignal
        index.ts                        # public package entry point (barrel export)
      tests/
        rng.test.ts
        generate.test.ts
        plugin.test.ts
    mental-division/                  # This feature
      package.json                    # depends on @learncoreskills/plugin-engine (npm workspace, "*")
      src/
        rng.ts                        # local seeded PRNG (mulberry32) — same pattern as mental-addition (004 research #3)
        types.ts                      # DivisionQuestion, DivisionSession
        generate.ts                    # generateDivisionQuestion(grade, seed) — per-grade divisor/quotient construction (FR-001b, FR-003)
        plugin.ts                      # mentalDivisionPlugin: Plugin<DivisionQuestion, number>, createSession, createMasterySignal
        index.ts                        # public package entry point (barrel export)
      tests/
        rng.test.ts
        generate.test.ts
        plugin.test.ts
```

**Structure Decision**: Three new standalone npm workspace packages, `packages/exercises/mental-subtraction`,
`packages/exercises/mental-multiplication`, and `packages/exercises/mental-division`, in the
`learncoreskills/app` repo, each depending only on `packages/core/plugin-engine` (spec 004, already
implemented) — mirroring `002-mental-addition-exercise`'s structure exactly, including its
per-package local `rng.ts` (duplicated, not extracted into a shared package — see research.md for
why this is still the right call now that a fourth, fifth, and sixth instance of this file exist).
No `apps/web` changes in this feature — per spec.md's Out of Scope, the exercise screen UI is a
later feature. No `contract/`/`integration/` test folders: internal library, no process/network
boundary.

## Post-Design Constitution Check

*Re-evaluated after Phase 1 (`data-model.md`, `contracts/`, `quickstart.md`).*

The finalized design (deterministic seeded generation constructing each grade's operand/factor/
divisor range directly rather than rejection-sampling/filtering, pure `validateAnswer` in all three
packages, and a `createMasterySignal` helper per package producing exactly the FR-009 shape with
the correct `competencyId`) matches every gate from the pre-design check above with no new
deviations introduced during design. Still PASS across the board; no complexity to justify.

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

No violations — table intentionally left empty.
