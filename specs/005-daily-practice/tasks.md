---

description: "Task list template for feature implementation"
---

# Tasks: Daily Practice

**Input**: Design documents from `/specs/005-daily-practice/` (spec.md, plan.md, research.md,
data-model.md, contracts/daily-practice.api.md, quickstart.md)

**Tests**: Included. ADR-0004 sets a hard 95%+ line/branch coverage gate for every
`packages/core/*` package, and Constitution Principle VI (Determinism & Testability,
NON-NEGOTIABLE) requires this kind of deterministic, trust-critical logic to be heavily
unit-tested — this is a project-wide standard, not an ad hoc choice for this feature.

**Organization**: Tasks are grouped by user story (spec.md User Story 1 = P1, User Story 2 = P2,
User Story 3 = P3) so each can be implemented and tested independently. All paths are relative to
the `learncoreskills/app` repo (not this `specs` repo).

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3)

## Path Conventions

Single npm workspace package, per plan.md's Project Structure:
`packages/core/daily-practice/{src,tests}` inside the `learncoreskills/app` repo, depending only
on the already-implemented `packages/core/mastery-engine` (spec 003) —
`@learncoreskills/competency-model` is not a dependency (`competencyId` is a plain `string`,
`tierCount` is read as `mastery.tiers.length`). No `apps/web` changes — UI is Out of Scope.

**Note on FR-005**: only the "not persisted" half of FR-005 is verified by this feature's tasks
(satisfied by this package never touching storage). The "regenerated on every app load, keyed by
the local calendar date" half has no task here by design — this package has no notion of "today"
or "app load" (see plan.md Scale/Scope); a future UI-wiring feature owns calling
`generateDailySession` at the right time and is where that half gets verified.

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Scaffold the new workspace package.

- [x] T001 Create `packages/core/daily-practice/package.json` (name
  `@learncoreskills/daily-practice`, `private: true`, `type: module`, `main`/`types` both
  `./src/index.ts`, one runtime dependency — `@learncoreskills/mastery-engine` via npm
  workspaces' `"*"` version range — plus `vitest` + `@vitest/coverage-v8` + `typescript` as
  devDependencies, `test`/`coverage`/`typecheck`/`lint` npm scripts matching
  `packages/core/mastery-engine/package.json`) and
  `packages/core/daily-practice/tsconfig.json` extending the workspace root's strict TS config.
  No change to the root `package.json` `workspaces` array is needed — `packages/core/*` already
  matches this path.
- [x] T002 [P] Add a `vitest.config.ts` in `packages/core/daily-practice/` with a coverage
  threshold of 95% lines/branches/functions/statements (`coverage.provider: "v8"`,
  `include: ["src/**/*.ts"]`), matching `packages/core/mastery-engine/vitest.config.ts` exactly,
  per ADR-0004's hard gate

**Checkpoint**: `npm test --workspace packages/core/daily-practice` runs (with zero tests) and
`npm run coverage --workspace packages/core/daily-practice` is wired up.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The shared type definitions and scaffolding every user story builds on.

**⚠️ CRITICAL**: All three user stories produce/consume the same `DailySession` result shape —
it must exist first.

- [x] T003 Define `DailySessionBlock` (`competencyId: string`, `tier: number`, `questionCount:
  10`) and `DailySession` (`blocks: DailySessionBlock[]`) interfaces in
  `packages/core/daily-practice/src/types.ts`, exactly per `data-model.md`'s field tables — do
  not add `id`/`date`/`childId` fields (data-model.md: "No `id`, `date`, or `childId` field on
  `DailySession` itself... this package has no notion of 'today' or 'which child'")
- [x] T004 Create empty `packages/core/daily-practice/src/daily-session.ts` (module scaffold, no
  logic yet) and `packages/core/daily-practice/src/index.ts` barrel file re-exporting `./types`
  (US1/US2/US3 add exports to it incrementally)

**Checkpoint**: Types compile under strict mode; all three user stories can now build on them
independently.

---

## Phase 3: User Story 1 - Get a daily session that targets weaknesses (Priority: P1) 🎯 MVP

**Goal**: Generate exactly 5 fixed 10-question blocks (50 questions total) for one competency, 3
always at the child's derived current tier and 2 "swing" blocks placed at the next/previous tier
based on that tier's own mastery data, clamped at the Tier 1 floor and Tier 5 ceiling.

**Independent Test**: Construct synthetic `CompetencyMastery` fixtures (mastered / not-started /
attempted-not-mastered at various tiers) and assert `generateDailySession` places blocks exactly
per research.md Decisions 1-4 — matches `quickstart.md` Scenarios 1-3 and the floor edge case.

### Tests for User Story 1

- [x] T005 [P] [US1] Write unit tests in `packages/core/daily-practice/tests/allocation.test.ts`
  for deriving the current tier (research.md Decision 2): given a `CompetencyMastery` where tier 2
  is `mastered: true` and every other tier defaults to `"not-started"`, the derived current tier
  is 1 — NOT 2 — because tier 1 is also not mastered and is the lowest such tier (derivation picks
  the lowest-numbered tier with `mastered === false`, ignoring that tier 2 happens to be mastered);
  given every tier `mastered: true`, the derived current tier is `tiers.length` (the last tier),
  not tier 1
- [x] T006 [P] [US1] Write unit tests in `packages/core/daily-practice/tests/allocation.test.ts`
  for the swing-tier rule (research.md Decision 3) at a current tier with no floor/ceiling
  involved (e.g. tier 3 of 5): `percentage: "not-started"` (<5 attempts, tiers 1-2 mastered so
  derivation naturally lands on tier 3) → both swing blocks at tier 2 (previous); `percentage` a
  number with `mastered: false` (attempted, <90%, same natural derivation) → exactly 1 swing block
  at tier 4 and 1 at tier 2 (split evenly); `mastered: true` (≥90%) → both swing blocks at tier 4
  (next) — note natural derivation can never land currentTier on an already-mastered, non-ceiling
  tier (Decision 2 always skips past a mastered tier), so this sub-case must use `forcedTier: 3`
  with tier 3 itself mastered to exercise the branch in isolation
- [x] T007 [P] [US1] Write unit tests in `packages/core/daily-practice/tests/allocation.test.ts`
  for floor/ceiling redirection (research.md Decision 4, spec Edge Cases): current tier = 1 with
  `percentage: "not-started"` → all 5 blocks at tier 1 (both swing blocks, which would target
  tier 0, redirect to tier 1 instead — quickstart.md Scenario 2); current tier = `tiers.length`
  (5) with `mastered: true` → 3 blocks at tier 5, 2 blocks at tier 4 (both swing blocks, which
  would target tier 6, redirect to tier 4 instead — quickstart.md edge case "Tier 5 ceiling")
- [x] T008 [P] [US1] Write unit tests in `packages/core/daily-practice/tests/allocation.test.ts`
  for the fixed output shape (data-model.md Validation rules, SC-001): for any valid mastery
  fixture, `session.blocks.length === 5` exactly; `session.blocks.reduce((n, b) => n +
  b.questionCount, 0) === 50` exactly; every block's `competencyId` equals the `competencyId`
  argument passed in and every block's `tier` satisfies `1 <= tier <= mastery.tiers.length`; and
  determinism — calling `generateDailySession` twice with the same arguments returns a deep-equal
  `DailySession` both times (Constitution VI)

### Implementation for User Story 1

- [x] T009 [US1] Implement an internal (non-exported) `deriveCurrentTier(mastery:
  CompetencyMastery): number` helper in `packages/core/daily-practice/src/daily-session.ts` —
  returns the lowest tier index (1-based) in `mastery.tiers` where `mastered === false`, or
  `mastery.tiers.length` if every tier is mastered (depends on T003; makes T005 pass)
- [x] T010 [US1] Implement an internal `selectSwingTiers(mastery: CompetencyMastery, currentTier:
  number): [number, number]` helper in `packages/core/daily-practice/src/daily-session.ts` per
  research.md Decision 3 (not-started → `[previous, previous]`; attempted-not-mastered →
  `[next, previous]`; mastered → `[next, next]`) and Decision 4 (any tier `< 1` redirects to
  `currentTier`; any tier `> mastery.tiers.length` redirects to the previous tier) (depends on
  T009; makes T006/T007 pass)
- [x] T011 [US1] Implement `generateDailySession(competencyId: string, mastery:
  CompetencyMastery): DailySession` in `packages/core/daily-practice/src/daily-session.ts` —
  throws if `mastery.tiers.length === 0` (data-model.md Validation rules); computes `currentTier`
  via T009; builds exactly 5 blocks of `questionCount: 10`: 3 at `currentTier` plus one block per
  entry of the pair from T010; every block carries the given `competencyId` (depends on T009,
  T010; makes T008 pass)
- [x] T012 [US1] Export `DailySessionBlock`, `DailySession`, `generateDailySession` from
  `packages/core/daily-practice/src/index.ts`

**Checkpoint**: User Story 1 is fully functional and testable independently — a daily session
that always targets the child's current tier and swings toward the next/previous tier based on
mastery, correctly clamped at both ends of the tier range.

---

## Phase 4: User Story 2 - Review previously learned skills (Priority: P2)

**Goal**: Confirm the swing-block mechanism built in User Story 1 satisfies the review
requirement (FR-003/SC-002) on its own — no new production code, only verification that the
already-implemented allocation rule provides at least 1 previous-tier block whenever a previous
tier exists and the current tier isn't mastered, rising to at least 2 for the not-started and
Tier-5-ceiling-mastered cases. The Tier 1 floor (no previous tier at all) is explicitly excluded
from this guarantee — that case is already covered by User Story 1's T007.

**Independent Test**: Construct `CompetencyMastery` fixtures for all three current-tier states at
a tier greater than 1 — not-started, attempted-but-not-mastered, and the Tier 5 ceiling already
mastered — and confirm the previous-tier block count matches SC-002's two guarantee levels in
every case — matches `quickstart.md` Scenario 4 and the "Tier 5 ceiling" edge case.

### Tests for User Story 2

- [x] T013 [P] [US2] Write a unit test in `packages/core/daily-practice/tests/review.test.ts` for
  SC-002's not-started case at a tier greater than 1 (spec.md User Story 2 AS-1) — e.g. via
  `forcedTier: 3` with tier 3 `"not-started"`: 2 of the 5 returned blocks are at the previous tier
  (tier 2), satisfying "at least 2 of the 5 blocks ... at the previous tier." (The Tier 1 floor
  case — where there is no previous tier and all 5 blocks land on tier 1 instead — is US1's T007,
  not a review claim.)
- [x] T014 [P] [US2] Write a unit test in `packages/core/daily-practice/tests/review.test.ts` for
  the Tier 5 ceiling edge case (spec.md User Story 2 AS-1): current tier = `tiers.length` (5),
  `mastered: true` — assert exactly 2 of the 5 blocks are at tier 4 (previous), satisfying "at
  least 2 blocks (20 questions) at the previous tier" even though the current tier is already at
  the mastery ceiling with nowhere to progress to
- [x] T015 [P] [US2] Write a unit test in `packages/core/daily-practice/tests/review.test.ts` for
  SC-002's general (weaker) guarantee, the attempted-but-not-mastered case (spec.md User Story 2
  AS-2, `quickstart.md` Scenario 4): current tier attempted with `mastered: false` (e.g. 60%), not
  at the floor or ceiling — assert exactly 1 of the 5 blocks is at the previous tier and 1 at the
  next tier (research.md Decision 3's 1/1 split), satisfying "at least 1 block (10 questions) at
  the previous tier whenever the current tier isn't mastered" — this is the case `/speckit-analyze`
  flagged as previously untested and inconsistent with an earlier, stronger SC-002 wording

### Implementation for User Story 2

No new implementation — User Story 1's `generateDailySession` (T009-T011) already produces this
behavior by construction (research.md Decisions 3-4). This phase is test-only, closing the loop
on FR-003/SC-002 as an explicitly verified property rather than an incidental side effect.

**Checkpoint**: Both User Story 1 and User Story 2 are independently verified — the same
implementation satisfies both the weakness-targeting and review requirements, with no
story-specific code branch needed.

---

## Phase 5: User Story 3 - Parent overrides the starting tier (Priority: P3)

**Goal**: A parent/user-supplied tier, when provided, is used as the current tier instead of the
mastery-derived one (FR-006) — the same 3-current/2-swing allocation and floor/ceiling handling
from User Story 1 then runs around it unchanged.

**Independent Test**: Call `generateDailySession` with a `forcedTier` that differs from what
mastery data would derive, and confirm the forced tier — not the derived one — is used as the
current tier, with swing blocks computed around it exactly as in User Story 1 — matches
`quickstart.md` Scenario 5.

### Tests for User Story 3

- [x] T016 [P] [US3] Write unit tests in `packages/core/daily-practice/tests/override.test.ts`
  for FR-006: given a mastery fixture that would derive current tier = 1, calling
  `generateDailySession(competencyId, mastery, { forcedTier: 3 })` produces 3 blocks at tier 3
  (not tier 1), with the 2 swing blocks placed per the same Decision 3 rule evaluated against
  `mastery.tiers[2]` (tier 3's own `TierMastery`) — matches `quickstart.md` Scenario 5 exactly
  (`{ 2: 2, 3: 3 }` for a "not-started" tier 3); given no `options` argument (or `options` without
  `forcedTier`), behavior is unchanged from User Story 1 (current tier is still derived)
- [x] T017 [P] [US3] Write a unit test in `packages/core/daily-practice/tests/override.test.ts`
  for the out-of-range case (contracts/daily-practice.api.md, data-model.md Validation rules):
  calling `generateDailySession(competencyId, mastery, { forcedTier: 0 })` and `{ forcedTier:
  mastery.tiers.length + 1 }` both throw — "MUST throw if `options.forcedTier` is supplied and
  outside `1..mastery.tiers.length`"

### Implementation for User Story 3

- [x] T018 [US3] Define `GenerateDailySessionOptions` (`forcedTier?: number`) in
  `packages/core/daily-practice/src/types.ts` and extend `generateDailySession`'s signature in
  `packages/core/daily-practice/src/daily-session.ts` to `generateDailySession(competencyId:
  string, mastery: CompetencyMastery, options?: GenerateDailySessionOptions): DailySession` —
  when `options?.forcedTier` is present, validate it is an integer in `1..mastery.tiers.length`
  (throw otherwise) and use it directly as `currentTier`, skipping the T009 `deriveCurrentTier`
  call entirely; all downstream logic (T010's swing selection, block assembly) is unchanged
  (depends on T009-T011; makes T016/T017 pass)
- [x] T019 [US3] Export `GenerateDailySessionOptions` from
  `packages/core/daily-practice/src/index.ts`

**Checkpoint**: All three user stories are independently functional — derived allocation (US1),
the review property it guarantees (US2), and a parent's ability to override the starting tier
without changing any of the surrounding adaptive behavior (US3).

---

## Phase 6: Polish & Cross-Cutting Concerns

**Purpose**: Confirm the package meets the project's quality bar end-to-end.

- [x] T020 Run `npm run coverage --workspace packages/core/daily-practice` and confirm
  `src/daily-session.ts` and `src/index.ts` are at or above the 95% line/branch threshold from
  T002; add any missing edge-case test to close a gap (ADR-0004)
- [x] T021 [P] Run `npx eslint packages/core/daily-practice` and `npx tsc --noEmit -p
  packages/core/daily-practice/tsconfig.json`; fix any lint or strict-mode type error (ADR-0004:
  ESLint + Prettier + `strict: true` workspace-wide)
- [x] T022 Walk through every scenario in `quickstart.md` against the finished package (Scenarios
  1-5 plus all three edge cases) and confirm each expected outcome holds exactly, including the
  exact `byTier` counts shown in each scenario

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — start immediately.
- **Foundational (Phase 2)**: Depends on Setup — BLOCKS all three user stories.
- **User Story 1 (Phase 3)**: Depends on Foundational only. No dependency on US2/US3.
- **User Story 2 (Phase 4)**: Depends on User Story 1's implementation (T009-T011) existing —
  unlike `003-mastery-engine`'s US2, this story adds no new production code, only tests that
  verify a property of US1's own implementation, so it cannot start before T011 lands.
- **User Story 3 (Phase 5)**: Depends on User Story 1's implementation (T009-T011) — it extends
  `generateDailySession`'s signature, so T018 must follow T011. Independent of US2.
- **Polish (Phase 6)**: Depends on all three user stories being complete.

### Parallel Opportunities

- T002 can run alongside T001 (Setup).
- T005, T006, T007, T008 (US1 tests, same file `allocation.test.ts` but non-overlapping
  describe blocks) can be drafted in parallel then merged.
- T013, T014, T015 (US2 tests) can be drafted in parallel with each other once T011 lands, in
  their own file (`review.test.ts`) — no conflict with `allocation.test.ts`.
- T016, T017 (US3 tests) can be drafted in parallel with each other and with US2's tests once T011
  lands, in their own file (`override.test.ts`).
- T021 can run in parallel with T020/T022 (Polish).

---

## Parallel Example: User Story 1

```bash
# After Phase 2 (Foundational) completes:
Task: "Write current-tier derivation tests in tests/allocation.test.ts"
Task: "Write swing-tier rule tests in tests/allocation.test.ts"
Task: "Write floor/ceiling redirection tests in tests/allocation.test.ts"
Task: "Write fixed-shape/determinism tests in tests/allocation.test.ts"
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1 (Setup) + Phase 2 (Foundational).
2. Complete Phase 3 (User Story 1) — the core weakness-targeted allocation is already
   independently useful and is what every other story (US2's review property, US3's override)
   builds on.
3. **STOP and VALIDATE**: run `quickstart.md` Scenarios 1-3 and the floor edge case.
4. Proceed to Phase 4 (User Story 2) to formally verify the review property, then Phase 5 (User
   Story 3) to add the parent override, before Phase 6 Polish.

### Incremental Delivery

1. Setup + Foundational → package scaffolded, types compile.
2. User Story 1 → weakness-targeted allocation works, mergeable on its own as the MVP.
3. User Story 2 → review property formally verified, no US1 code touched.
4. User Story 3 → parent-forced starting tier added, extending (not replacing) US1's function.
5. Polish → coverage/lint gates green, quickstart fully walked.
