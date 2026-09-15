# Implementation Plan: Mental Addition Exercise (First Exercise Plugin)

**Branch**: `002-mental-addition-exercise` | **Date**: 2026-09-13 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/002-mental-addition-exercise/spec.md`

**Note**: This template is filled in by the `/speckit-plan` command; its definition describes the execution workflow.

## Summary

The first real exercise plugin, proving the plugin architecture (004) end-to-end. Implements
`Plugin<AdditionQuestion, number>` from `@learncoreskills/plugin-engine`: deterministic addition
question generation across the 5 grades defined in FR-001 (digit count / carrying rules), single-
attempt answer validation, and a `MasterySignal` per answered question. Also exposes a
`createSession(grade, seed)` helper producing the fixed 10-question set FR-003 requires. Pure
TypeScript package (`packages/exercises/mental-addition`) per ADR-0006 — no UI (explicitly out of
scope; `apps/web` wires this to a screen in a later feature).

## Technical Context

**Language/Version**: TypeScript 5.x, strict mode (`strict: true`, no implicit `any`), Node 20+ toolchain

**Primary Dependencies**: `@learncoreskills/plugin-engine` (workspace package, spec 004) — for the
`Plugin`/`Question`/`MasterySignal` types this plugin implements. No dependency on
`@learncoreskills/competency-model` is needed: this plugin's grade count (5) and rules are fixed by
FR-001 in its own spec table, not looked up dynamically from curriculum content that doesn't exist
as loadable data yet (see research.md #1). Vitest for tests (ADR-0001/0004).

**Storage**: N/A — in-memory question/session generation only; persisting mastery signals is
`003-mastery-engine`'s concern, and assembling/storing them during a live session is `apps/web`'s
concern (Execution Architecture note in spec.md).

**Testing**: Vitest unit tests; 95%+ line/branch coverage hard gate (ADR-0004, core/exercise
package). Determinism repeat-call tests mandatory (FR-005, SC-003).

**Target Platform**: Browser, via the React app shell (ADR-0006/0007) — plain TypeScript, no
DOM/React dependency.

**Project Type**: library — npm workspace package inside the single `learncoreskills/app` repo
(ADR-0006 package layout, `packages/exercises/*`).

**Performance Goals**: N/A — generating 10 small arithmetic questions per session; no
perf-sensitive path.

**Constraints**: zero network calls; `generateQuestion`/`validateAnswer` MUST be deterministic
(same seed/grade → same question; same question/answer → same result) per Constitution Principle
VI; Grade 1 generation MUST construct sums ≤ 9 directly (never filter post hoc) so the "sum of
exactly 10" boundary case cannot occur (spec edge case); no visible timer to the child (FR-007) —
this package only captures `timeMs` as a plain number input to `createMasterySignal`, it does not
measure wall-clock time itself (that's the caller's job, since this package has no UI).

**Scale/Scope**: Exactly one plugin, one competency (`math.addition.mental`), 5 fixed grades,
10-question sessions — no other operation (subtraction, multiplication, ...) in scope (spec Out of
Scope).

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Check | Status |
|---|---|---|
| I. Exercise-First, Not Lesson-First | This is a pure practice loop (question → answer → feedback) with no lesson/explanation gate | PASS |
| III. Progressive, Non-Linear Difficulty | 5 grades per FR-001, addressed by the same `grade: 1..5` scale `math.addition.mental` (spec 001) already defines; grade is a session input, not internal state this package owns | PASS |
| V. Plugin Architecture for Exercises | Implements `Plugin` from `004-exercise-plugin-engine` without redefining it (FR-010); zero changes needed to `plugin-engine` or `competency-model` to add this plugin | PASS |
| VI. Determinism & Testability | `generateQuestion`/`validateAnswer` pure and deterministic per seed/inputs; heavily unit-tested per ADR-0004's 95% gate | PASS |
| VII. Multilingual, Multi-Subject by Design | No hardcoded display strings — this package produces only numeric data (`operandA`, `operandB`, `correctSum`); any UI copy is `apps/web`'s i18n concern | PASS |
| IV. Local-First Privacy | N/A — no per-child data touches this package; it only shapes a `MasterySignal`, storage happens elsewhere | N/A |
| VIII. Free Core, Paid Convenience | N/A — no monetization surface | N/A |

No violations. Complexity Tracking table below is left empty.

## Project Structure

### Documentation (this feature)

```text
specs/002-mental-addition-exercise/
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
  exercises/
    mental-addition/                # This feature
      package.json                  # depends on @learncoreskills/plugin-engine (npm workspace, "*")
      src/
        rng.ts                      # local seeded PRNG (mulberry32) — determinism, not shared across plugins (004 research #3)
        types.ts                    # AdditionQuestion, AdditionSession
        generate.ts                  # generateAdditionQuestion(grade, seed) — per-grade operand construction (FR-001)
        plugin.ts                    # mentalAdditionPlugin: Plugin<AdditionQuestion, number>, createSession, createMasterySignal
        index.ts                      # public package entry point (barrel export)
      tests/
        rng.test.ts
        generate.test.ts
        plugin.test.ts
```

**Structure Decision**: New standalone npm workspace package `packages/exercises/mental-addition`
in the `learncoreskills/app` repo, depending on `packages/core/plugin-engine` (spec 004, already
implemented). No `apps/web` changes in this feature — per spec.md's Out of Scope, the exercise
screen UI is a later feature. No `contract/`/`integration/` test folders: internal library, no
process/network boundary.

## Post-Design Constitution Check

*Re-evaluated after Phase 1 (`data-model.md`, `contracts/`, `quickstart.md`).*

The finalized design (deterministic seeded generation constructing grade constraints directly
rather than rejection-sampling/filtering, a pure `validateAnswer`, and a `createMasterySignal`
helper producing exactly the FR-008 shape) matches every gate from the pre-design check above with
no new deviations introduced during design. Still PASS across the board; no complexity to justify.

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

No violations — table intentionally left empty.
