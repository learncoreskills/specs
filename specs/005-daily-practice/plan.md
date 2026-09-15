# Implementation Plan: Daily Practice

**Branch**: `005-daily-practice` | **Date**: 2026-09-14 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/005-daily-practice/spec.md`

## Summary

Generate a child's "Today's Practice" plan as 5 fixed 10-question blocks (50 questions total,
reusing the existing single-grade session unit from `002-mental-addition-exercise` unchanged): 3
blocks always at the child's current grade, and 2 "swing" blocks whose grade is chosen from that
grade's existing mastery data (`003-mastery-engine`'s `≥90%` threshold) — next grade if mastered,
previous grade if not, split 1/1 if attempted-but-not-mastered — clamped at the Grade 1 floor and
Grade 5 ceiling. The current grade itself is either derived this way or, when a parent/user
supplies one, taken directly from that override (FR-006) — the swing/clamping logic runs
identically either way. Delivered as a new pure, dependency-light package,
`packages/core/daily-practice`, mirroring the existing `mastery-engine`/`profiles` packages: no
storage, no UI (both explicitly out of scope per the spec), computed fresh from whatever
`CompetencyMastery` snapshot the caller passes in.

## Technical Context

**Language/Version**: TypeScript ^7.0.2 (ES2022 target, ESM, `strict`, per `tsconfig.base.json`)

**Primary Dependencies**: `@learncoreskills/mastery-engine` (`CompetencyMastery`, `GradeMastery`)
only — an already-shipped package, no new external dependencies. `competencyId` is a plain
`string` parameter and `gradeCount` is read as `mastery.grades.length`, so no dependency on
`@learncoreskills/competency-model` is needed (a correction made during implementation — the
initial plan draft listed it unnecessarily).

**Storage**: N/A — per spec FR-005 this package is a pure function with no persistence of its
own; it reads only the `CompetencyMastery` object the caller passes in.

**Testing**: Vitest (`vitest run` / `vitest run --coverage`, `@vitest/coverage-v8`), matching every
other `packages/core/*` package.

**Target Platform**: Browser, client-side only (per ADR-0006 / Constitution IV — no backend). The
package itself is platform-agnostic (pure TS, no DOM API), consumed later by `apps/web`.

**Project Type**: Single new package inside the existing npm-workspaces monorepo (web frontend +
independent core packages).

**Performance Goals**: N/A — synchronous computation over at most `gradeCount` (5) `GradeMastery`
records; no measurable performance target needed.

**Constraints**: MUST be deterministic given its input (Constitution VI) — same `CompetencyMastery`
in, same `DailySession` out, no clock/RNG dependency inside the package itself (FR-005's "keyed by
the local calendar date" is the caller's concern, not this package's).

**Scale/Scope**: One new package (`packages/core/daily-practice`), ~2 source files + tests. No
`apps/web` changes in this feature — UI for displaying the daily plan is explicitly Out of Scope
in the spec, matching how `003-mastery-engine`/`004-exercise-plugin-engine`/`006-accounts-privacy`
(V1 slice) shipped as standalone packages before `009-v1-app-shell` wired any of them into the UI.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Check | Status |
|---|---|---|
| I. Exercise-First, Not Lesson-First | Only schedules existing practice blocks; introduces no lessons and gates nothing | N/A |
| II. Mastery Over Completion | Allocation reads mastery from `003-mastery-engine`'s already-provisional, explicitly-labeled formula; this feature doesn't compute or report mastery itself, so it inherits that labeling rather than duplicating it | PASS |
| III. Progressive, Non-Linear Difficulty | The grade-swing rule is a same-competency, same-child recommendation only; never assumes strict linear cross-competency progression, and with one competency in V1 there's no cross-competency ordering to violate | PASS |
| IV. Local-First Privacy | No storage, no I/O — computes only from the `CompetencyMastery` object the caller passes in; has no privacy surface of its own | N/A |
| V. Plugin Architecture for Exercises | Depends only on `mastery-engine` and `competency-model`, never on `mental-addition` or any other plugin. Outputs `(competencyId, grade, questionCount)` blocks, not concrete questions — instantiating an actual `AdditionSession` from a block remains the caller's job via the existing plugin contract | PASS |
| VI. Determinism & Testability | Pure function, no I/O; ≥95% coverage thresholds match sibling core packages (see Project Structure) | PASS |
| VII. Multilingual, Multi-Subject by Design | Operates generically on a `competencyId: string` parameter and `CompetencyMastery`/`GradeMastery` — no hardcoded assumption of `math.addition.mental` or any language anywhere in the design | PASS |
| VIII. Free Core, Paid Convenience | Core practice-loop scheduling, not a monetizable add-on | N/A |

No violations requiring justification. Complexity Tracking table is not needed.

*Post-Phase-1 re-check*: Design artifacts (research.md, data-model.md, contracts/) confirm the
same package boundary and dependency set assumed above — no new dependency, storage, or UI was
introduced during design. Gates above still pass unchanged.

## Project Structure

### Documentation (this feature)

```text
specs/005-daily-practice/
├── plan.md              # This file (/speckit-plan command output)
├── research.md           # Phase 0 output (/speckit-plan command)
├── data-model.md         # Phase 1 output (/speckit-plan command)
├── quickstart.md         # Phase 1 output (/speckit-plan command)
├── contracts/            # Phase 1 output (/speckit-plan command)
│   └── daily-practice.api.md
└── tasks.md              # Phase 2 output (/speckit-tasks command - NOT created by /speckit-plan)
```

### Source Code (repository root: `learncoreskills/app`)

```text
packages/core/daily-practice/     # NEW — mirrors packages/core/mastery-engine's layout
├── package.json                  # name: @learncoreskills/daily-practice
├── tsconfig.json
├── vitest.config.ts              # coverage thresholds: 95% lines/branches/functions/statements
├── src/
│   ├── types.ts                  # DailySessionBlock, DailySession
│   ├── daily-session.ts          # generateDailySession() + internal grade-selection helpers
│   └── index.ts                  # public exports
└── tests/
    ├── allocation.test.ts        # US1: current-grade derivation, swing rule, floor/ceiling, shape
    ├── review.test.ts            # US2: review-guarantee verification (no new src/ code)
    └── override.test.ts          # US3: forcedGrade
```

No changes to `apps/web` or any other existing package in this feature — the spec's Out of Scope
section excludes UI for displaying the daily plan, and this package has no storage of its own to
wire up (FR-005).

**Structure Decision**: Single new package, `packages/core/daily-practice`, added as an npm
workspace member (root `package.json` workspaces glob `packages/core/*` already covers it — no
root config change needed). Depends on the two existing packages named above; consumed by
`apps/web` in a later feature, not this one.

## Complexity Tracking

*No Constitution Check violations — this section is intentionally empty.*
