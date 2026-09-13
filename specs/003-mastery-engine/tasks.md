---

description: "Task list template for feature implementation"
---

# Tasks: Mastery Engine

**Input**: Design documents from `/specs/003-mastery-engine/` (spec.md, plan.md, research.md,
data-model.md, contracts/mastery-engine.api.md, quickstart.md)

**Tests**: Included. ADR-0004 sets a hard 95%+ line/branch coverage gate for every
`packages/core/*` package, and Constitution Principle VI (Determinism & Testability,
NON-NEGOTIABLE) requires mastery calculations to be heavily unit-tested — this is a project-wide
standard, not an ad hoc choice for this feature.

**Organization**: Tasks are grouped by user story (spec.md User Story 1 = P1, User Story 2 = P2)
so each can be implemented and tested independently. All paths are relative to the
`learncoreskills/app` repo (not this `specs` repo).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2)

## Path Conventions

Single npm workspace package, per plan.md's Project Structure:
`packages/core/mastery-engine/{src,tests}` inside the `learncoreskills/app` repo, depending on the
already-implemented `packages/core/plugin-engine` (spec 004) and `packages/core/competency-model`
(spec 001).

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Scaffold the new workspace package.

- [x] T001 Create `packages/core/mastery-engine/package.json` (name
  `@learncoreskills/mastery-engine`, `private: true`, two runtime dependencies —
  `@learncoreskills/plugin-engine` and `@learncoreskills/competency-model`, both via npm
  workspaces' `"*"` version range — plus `vitest` + `@vitest/coverage-v8` as devDependencies,
  `test`/`coverage` npm scripts) and `packages/core/mastery-engine/tsconfig.json` extending the
  workspace root's strict TS config (`strict: true`, no implicit `any`, per ADR-0001/0004). No
  change to the root `package.json` `workspaces` array is needed — `packages/core/*` already
  matches this path.
- [x] T002 [P] Add a `vitest.config.ts` in `packages/core/mastery-engine/` with a coverage
  threshold of 95% lines/branches (`coverage.thresholds.lines = 95`, `branches = 95`), per
  ADR-0004's hard gate

**Checkpoint**: `npm test --workspace packages/core/mastery-engine` runs (with zero tests) and
`npm run coverage --workspace packages/core/mastery-engine` is wired up.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The shared type definitions both user stories build on.

**⚠️ CRITICAL**: Both user stories produce/consume these same result shapes — they must exist
first.

- [x] T003 Define `TierMastery` (`competencyId: string`, `tier: number`, `percentage: number |
  "not-started"`, `attemptsConsidered: number`, `mastered: boolean`) and `CompetencyMastery`
  (`competencyId: string`, `percentage: number`, `tiers: TierMastery[]`) interfaces in
  `packages/core/mastery-engine/src/types.ts`, exactly per `data-model.md`'s field tables
- [x] T004 Create empty `packages/core/mastery-engine/src/tier-mastery.ts`,
  `packages/core/mastery-engine/src/competency-mastery.ts`, and
  `packages/core/mastery-engine/src/rank.ts` (module scaffolds, no logic yet) and
  `packages/core/mastery-engine/src/index.ts` barrel file re-exporting `./types` (US1/US2 add
  exports to it incrementally)

**Checkpoint**: Types compile under strict mode; both user stories can now build on them
independently.

---

## Phase 3: User Story 1 - See a trustworthy mastery percentage (Priority: P1) 🎯 MVP

**Goal**: Per-tier mastery reports "not started" below 5 attempts, an accurate percentage (and
mastered flag at ≥90%) at 5+ attempts using at most the last 10, and per-competency mastery
averages across every tier the competency defines — unattempted tiers count as 0%, never excluded.

**Independent Test**: Feed synthetic `MasterySignal[]` sequences into `computeTierMastery` and
`computeCompetencyMastery` and assert the resulting percentages match the expected calculation —
matches `quickstart.md` Scenarios 1–3 and the zero-attempts / more-than-10-attempts / determinism
edge cases.

### Tests for User Story 1

- [x] T005 [P] [US1] Write unit tests in
  `packages/core/mastery-engine/tests/tier-mastery.test.ts` for: fewer than 5 signals at a
  `{ competencyId, tier }` → `percentage: "not-started"`, `mastered: false`,
  `attemptsConsidered` equal to the actual count (AS-1); 10 signals with 9 correct → `percentage:
  90`, `mastered: true`, `attemptsConsidered: 10` (AS-2); exactly 5 signals (boundary) reports a
  numeric percentage, not "not-started"
- [x] T006 [P] [US1] Write unit tests in
  `packages/core/mastery-engine/tests/tier-mastery.test.ts` for: more than 10 signals at a
  `{ competencyId, tier }` — only the most recent 10 (by `timestamp`, regardless of input array
  order) are considered, confirmed by constructing older all-wrong + newer all-correct signals and
  asserting the result reflects only the newer 10 (edge case); signals for a different
  `competencyId` or `tier` are excluded from the count
- [x] T007 [P] [US1] Write unit tests in
  `packages/core/mastery-engine/tests/competency-mastery.test.ts` for: a competency with 5 tiers
  where only 2 have ≥5 attempts (each 100%) — `computeCompetencyMastery(...).percentage === 40`
  (`(100 + 100 + 0 + 0 + 0) / 5`), proving unattempted tiers are averaged in as 0%, not excluded
  (AS-3); zero signals at all for the competency — `percentage === 0`, every entry in `tiers` has
  `percentage: "not-started"` (zero-attempts edge case)
- [x] T008 [P] [US1] Write a unit test in
  `packages/core/mastery-engine/tests/competency-mastery.test.ts` for determinism: calling
  `computeCompetencyMastery` twice with the same `signals` array (any number of times) returns a
  deep-equal `CompetencyMastery` both times (FR-005, SC-001)

### Implementation for User Story 1

- [x] T009 [US1] Implement `computeTierMastery(signals: MasterySignal[], competencyId: string,
  tier: number): TierMastery` in `packages/core/mastery-engine/src/tier-mastery.ts` (import
  `MasterySignal` from `@learncoreskills/plugin-engine`) — filters by `competencyId`/`tier`, sorts
  by `timestamp` ascending, takes the last `min(10, count)`, returns `"not-started"` below 5
  considered, else `(correctCount / attemptsConsidered) * 100` with `mastered` at `>= 90` (depends
  on T003; makes T005/T006 pass)
- [x] T010 [US1] Implement `computeCompetencyMastery(signals: MasterySignal[], competency:
  Competency): CompetencyMastery` in `packages/core/mastery-engine/src/competency-mastery.ts`
  (import `Competency` from `@learncoreskills/competency-model`) — calls `computeTierMastery`
  (T009) once per tier `1..competency.tierCount`, averages each tier's `percentage` treating
  `"not-started"` as `0` (depends on T009; makes T007/T008 pass)
- [x] T011 [US1] Export `TierMastery`, `CompetencyMastery`, `computeTierMastery`,
  `computeCompetencyMastery` from `packages/core/mastery-engine/src/index.ts`

**Checkpoint**: User Story 1 is fully functional and testable independently — trustworthy,
deterministic per-tier and per-competency mastery percentages, with unattempted tiers never
inflating the average.

---

## Phase 4: User Story 2 - Prioritize weaknesses for practice (Priority: P2)

**Goal**: A set of `CompetencyMastery` results can be ranked from weakest to strongest.

**Independent Test**: Compute mastery for several mock competencies and confirm
`rankWeakestCompetencies` returns them ordered from lowest to highest `percentage` — matches
`quickstart.md` Scenario 4.

### Tests for User Story 2

- [x] T012 [P] [US2] Write unit tests in `packages/core/mastery-engine/tests/rank.test.ts` for:
  `rankWeakestCompetencies` given competencies with percentages `[80, 20, 50]` returns them ordered
  `[20, 50, 80]` (AS-1); the input array is not mutated (the function returns a new array); an
  empty input returns an empty array

### Implementation for User Story 2

- [x] T013 [US2] Implement `rankWeakestCompetencies(masteries: CompetencyMastery[]):
  CompetencyMastery[]` in `packages/core/mastery-engine/src/rank.ts` — returns a new array sorted
  ascending by `percentage` (depends on T003; makes T012 pass)
- [x] T014 [US2] Export `rankWeakestCompetencies` from `packages/core/mastery-engine/src/index.ts`

**Checkpoint**: Both user stories are independently functional — US1's per-tier/per-competency
calculations are untouched, and weakness ranking now works over their output.

---

## Phase 5: Polish & Cross-Cutting Concerns

**Purpose**: Confirm the package meets the project's quality bar end-to-end.

- [x] T015 Run `npm run coverage --workspace packages/core/mastery-engine` and confirm
  `src/tier-mastery.ts`, `src/competency-mastery.ts`, `src/rank.ts`, and `src/index.ts` are at or
  above the 95% line/branch threshold from T002; add any missing edge-case test to close a gap
  (ADR-0004)
- [x] T016 [P] Run `npx eslint packages/core/mastery-engine` and
  `npx tsc --noEmit -p packages/core/mastery-engine/tsconfig.json`; fix any lint or strict-mode
  type error (ADR-0004: ESLint + Prettier + `strict: true` workspace-wide)
- [x] T017 Walk through every scenario in `quickstart.md` against the finished package (Scenarios
  1–4 plus all three edge cases) and confirm each expected outcome holds

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — start immediately.
- **Foundational (Phase 2)**: Depends on Setup — BLOCKS both user stories.
- **User Story 1 (Phase 3)**: Depends on Foundational only. No dependency on US2.
- **User Story 2 (Phase 4)**: Depends on Foundational only for its own types (`CompetencyMastery`)
  — does not require US1's functions to exist to be tested in isolation (T012 constructs
  `CompetencyMastery` fixtures directly), though it is naturally exercised together with US1's
  output in practice.
- **Polish (Phase 5)**: Depends on both user stories being complete.

### Parallel Opportunities

- T002 can run alongside T001 (Setup).
- T005, T006 (US1 tier-mastery tests, same file but non-overlapping blocks) can be drafted in
  parallel then merged; T007, T008 similarly for competency-mastery tests.
- T012 (US2) can be drafted in parallel with any US1 task once Foundational (Phase 2) is done,
  since it lives in a separate test file and only needs `CompetencyMastery` fixtures.
- T016 can run in parallel with T015/T017 (Polish).

---

## Parallel Example: User Story 1

```bash
# After Phase 2 (Foundational) completes:
Task: "Write tier-mastery threshold/percentage tests in tests/tier-mastery.test.ts"
Task: "Write tier-mastery recency-window tests in tests/tier-mastery.test.ts"
Task: "Write competency-mastery averaging tests in tests/competency-mastery.test.ts"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1 (Setup) + Phase 2 (Foundational).
2. Complete Phase 3 (User Story 1) — trustworthy per-tier/per-competency mastery is already
   independently useful and is the number every other consumer (UI display, weakness ranking)
   needs first.
3. **STOP and VALIDATE**: run `quickstart.md` Scenarios 1–3 and the zero-attempts /
   more-than-10-attempts / determinism edge cases.
4. Proceed to Phase 4 (User Story 2) to prove weakness ranking before moving on — V1's build order
   (`specs/README.md`) has no further core packages after this one; remaining V1 work is
   `006-accounts-privacy` (partial).

### Incremental Delivery

1. Setup + Foundational → package scaffolded, types compile.
2. User Story 1 → per-tier and per-competency mastery work, mergeable on its own.
3. User Story 2 → weakness ranking proven, no earlier code touched.
4. Polish → coverage/lint gates green, quickstart fully walked.
